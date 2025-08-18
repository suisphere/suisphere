# 🌐 SuiSphere: Red Social + Marketplace On-Chain

**SuiSphere** es una red social descentralizada con un marketplace integrado, construida sobre **Sui Blockchain**. Permite a los usuarios crear publicaciones, monetizar su contenido y vender activos digitales directamente desde sus posts, todo en cadena y con propiedad real.

> 🔗 Vive la web3 como debería ser: rápida, escalable y centrada en el usuario.

---

## 🚀 Visión

Crear una plataforma donde:
- Los creadores **posean su contenido**.
- Los fans **compren directamente** sin intermediarios.
- Las interacciones sean **rápidas, baratas y seguras** gracias a Sui.

---

## 🧩 Características

✅ **Publicaciones on-chain**  
Cada post es un objeto en Sui con contenido, imagen y metadatos.

✅ **Monetización directa**  
Los posts pueden estar a la venta. Los compradores pagan en SUI y el vendedor recibe el dinero al instante.

✅ **Eventos en tiempo real**  
Cada venta emite un evento `NFTSold`, ideal para indexar y mostrar en el feed.

✅ **Bajo costo y alta velocidad**  
Gracias a Sui, las transacciones son casi instantáneas y cuestan menos de $0.01.

---

## 🧱 Arquitectura

### Contrato Move
- **Módulo**: `suisphere::post`
- **Objetos clave**:
  - `Post`: Publicación con contenido y precio.
  - `NFTSold`: Evento de venta (para indexación).
- **Funciones principales**:
  - `create_post`: Crea una nueva publicación.
  - `buy_nft_from_post`: Compra el "NFT" de un post a la venta.

### Tecnologías
- 📦 **Move**: Lenguaje de Sui para smart contracts.
- ⚡ **Sui Blockchain**: Alta velocidad, bajo costo, modelo de objetos.
- 🌐 **React + Sui.js**: Frontend interactivo.
- 🔐 **Sui Wallet**: Conexión segura del usuario.

---

## 🛠️ Cómo usar (Desarrolladores)

### 1. Clonar y compilar
```bash
git clone https://github.com/tu-usuario/suisphere.git
cd suisphere

# Compilar el contrato
sui move build --skip-fetch-latest-git-deps

```
### Proximos Pasos  

## Publicar en testnet
bash
``` 
sui client publish --gas-budget 100000000 --skip-fetch-latest-git-deps
```

### Guarda el packageId resultante → será necesario para el frontend.

 📦 Contrato Desplegado (Testnet) 

Sui Testnet
0x...
(reemplaza con tu packageId después del deploy)


#### Utiliza test y sigue los pasos para verificar  

```
./test
``` 


#### Devnet 

https://devnet.suivision.xyz/package/0x4cff7d7181a85200ca2828a6bc74fa96980f6516837aa46ab13f0ded2fc3983c?tab=Transaction+Blocks 

#### Testnet

https://suiscan.xyz/testnet/object/0xa2ceb96f31a888a4b3e85c4bb8bc37ed482d166b8e1863b4132ca5378c405cc0/tx-blocks


### Mainnet

https://suiscan.xyz/mainnet/account/0xbc8e8e6bf6c157e9ab0d7337815afa3b04f1bf8cf73ae04f8724c60e43b0dc7a/portfolio


#### Package 

https://suivision.xyz/object/0x85145eaab6b913003a5076d389b1fb796fdc575625c9b0c57fa88774301d2356 


#### Move Registry 


https://www.moveregistry.com/package/@pkg/suisphere



### Author/s

Fernando Sosa 
https://suisphere.com/
sosafernandog@gmail.com
spheresui@gmail.com


🖥️ Frontend (próximamente)
Un frontend React permite:

Conectar billetera.
Crear publicaciones.
Ver el feed.
Comprar posts a la venta.
👉 Próximamente disponible en la rama frontend.

📄 Licencia
MIT License

