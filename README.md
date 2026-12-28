# FMToken — Mini-projet Blockchain

Token ERC-20 à offre fixe, développé avec Solidity et OpenZeppelin.

## Déploiement Sepolia

- [Contrat FMToken](https://sepolia.etherscan.io/address/0x62d4d2792443061ed8ae69b3c3438df2ad653bce)
- [Transaction de déploiement](https://sepolia.etherscan.io/tx/0x08310078ac3e633f337162f57b61267e1b654fc92c8c8d0e4c758d655a1d429a)

## Fichiers

- [FMToken.sol](FMToken.sol) contient le contrat Solidity.
- [Rapport_FMToken.md](Rapport_FMToken.md) décrit la conception et les neuf tests réalisés en simulation locale.

## Utilisation dans Remix

Ouvrir [Remix](https://app.remix.live/), importer `FMToken.sol` et compiler avec une version compatible avec `^0.8.24`. Le contrat utilise OpenZeppelin Contracts 5.6.1. Pour reproduire exactement le déploiement, confirmer les réglages du compilateur utilisés dans Remix.

Le déploiement est disponible sur Sepolia. La vérification du code sur Etherscan et les tests sur Sepolia restent à effectuer.
