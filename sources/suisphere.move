/*
/// @file suisphere.move
/// @title SuiSphere: Red Social + Marketplace On-Chain
/// @author [Tu Nombre]
/// @notice Contrato que permite crear publicaciones y vender NFTs directamente en una red social descentralizada.
/// @dev Basado en el modelo de objetos de Sui. Compatible con Sui 2025+.*/

// sources/suisphere.move
module suisphere::post {
    // === Importaciones ===
    use sui::object::{Self, UID, ID};  // ✅ Ahora incluye ID
    use sui::transfer;
    use sui::tx_context::{Self, TxContext};
    use sui::coin::{Self, Coin};
    use sui::event;
    use std::string;

/*
    // === Estructura: Publicación (Post) ===
    /// @dev Representa una publicación en la red social.
    /// Cada post puede estar a la venta (si price_mist > 0).
    /// Es un objeto con 'key' (identificable) y 'store' (transferible).
    /// Habilidades Key store 
    // === Publicación ===
    */
    struct Post has key, store {
        id: UID,
        author: address,
        content: string::String,
        media_url: string::String,
        timestamp: u64,
        price_mist: u64,
    }

/*
    // === Evento de venta ===
    // === Estructura: Evento de Venta (NFTSold) ===
    /// @dev Evento que se emite cuando se compra el NFT asociado a una publicación.
    /// Este evento es 'copy + drop' para ser compatible con `event::emit`.
    /// Permite indexar ventas en frontends y herramientas de análisis.
*/
    struct NFTSold has drop, copy {
        post_id: ID,  // ✅ Ahora 'ID' está definido
        buyer: address,
        seller: address,
        price_mist: u64,
    }

/*
    // === Función: Crear Publicación ===
    /// @notice Crea una nueva publicación y la transfiere al autor.
    /// @param content Texto del post (como vector<u8>)
    /// @param media_url URL del contenido multimedia
    /// @param price_mist Precio en MIST. Si es 0, el post no está en venta.
    /// @param ctx Contexto de la transacción (debe ir al final en funciones entry)
    /// @dev Usa `object::new(ctx)` para crear un nuevo objeto Post.
    /// El post se transfiere directamente al autor con `transfer::public_transfer`.*/
    public entry fun create_post(
        content: vector<u8>,
        media_url: vector<u8>,
        price_mist: u64,
        ctx: &mut TxContext
    ) {
        let author = tx_context::sender(ctx);
        let timestamp = tx_context::epoch_timestamp_ms(ctx);

        let post = Post {
            id: object::new(ctx),
            author,
            content: string::utf8(content),
            media_url: string::utf8(media_url),
            timestamp,
            price_mist,
        };

        transfer::public_transfer(post, author);
    }
/*
    // === Función: Comprar NFT desde Publicación ===
    /// @notice Permite comprar el "NFT" de una publicación si está a la venta.
    /// @param post Referencia mutable al objeto Post
    /// @param payment Coin<SUI> que el comprador envía
    /// @param ctx Contexto de la transacción
    /// @dev 
    /// - Valida que el post esté a la venta (price_mist > 0).
    /// - Verifica que el pago sea suficiente.
    /// - Divide el Coin<SUI> para enviar el monto al vendedor.
    /// - Emite un evento `NFTSold` para registrar la venta.
    /// - El cambio se queda en el `payment` y lo retiene el comprador.
*/
    public entry fun buy_nft_from_post(
        post: &mut Post,
        payment: &mut Coin<0x2::sui::SUI>,
        ctx: &mut TxContext
    ) {
        // Validación 1: El post debe estar a la venta
        assert!(post.price_mist > 0, 0x1);

        // Validación 2: El pago debe ser suficiente
        let payment_amount = coin::value(payment);
        assert!(payment_amount >= post.price_mist, 0x2);

        // Dividimos el Coin<SUI> para enviar el monto exacto al vendedor
        let to_seller = coin::split(payment, post.price_mist, ctx);
        
        // Transferimos el pago al autor del post
        transfer::public_transfer(to_seller, post.author);
        // -------------------------------------------------------------------- ACA 

        // Emitimos un evento para registrar la venta
        // object::id(post) convierte &Post en ID (copyable)
        event::emit(NFTSold {
            post_id: object::id(post),  // Devuelve ID (copyable)
            buyer: tx_context::sender(ctx),
            seller: post.author,
            price_mist: post.price_mist,
        });

        // Nota: El cambio (payment) se queda en la función → el comprador lo retiene automáticamente
    }
}