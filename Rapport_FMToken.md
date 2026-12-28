# Mini-projet Blockchain — FMToken sur Sepolia

**Étudiant :** Fadi Mechi  
**Classe :** à compléter  
**Date :** à compléter

## 1. Objectif

Concevoir un token ERC-20 à offre fixe, le compiler dans Remix, le déployer sur Sepolia et vérifier son fonctionnement.

## 2. Spécifications

| Paramètre | Valeur |
|---|---|
| Nom | FMToken |
| Symbole | FMT |
| Décimales | 18 |
| Offre initiale | 1 000 000 FMT |
| Offre en unités de base | 1000000000000000000000000 |
| Bénéficiaire | Adresse qui déploie le contrat |
| Réseau cible | Sepolia, chain ID 11155111 |
| Compilateur de la simulation locale | Solidity 0.8.30, optimisation activée, 200 runs |
| Bibliothèque | OpenZeppelin Contracts 5.6.1 |

## 3. Conception

Le contrat hérite de l’implémentation ERC-20 d’OpenZeppelin. Le constructeur crée l’offre initiale et l’attribue au déployeur. Aucune fonction publique ne permet de créer de nouveaux jetons. Les 18 décimales permettent de représenter les quantités sous forme d’entiers.

## 4. Compilation et déploiement

Un déploiement a été effectué dans Remix VM pour une première simulation. Une compilation avec Solidity 0.8.30 et les neuf tests ont réussi dans une simulation locale PyEVM. Le contrat FMToken a ensuite été déployé sur Sepolia depuis Remix avec MetaMask. La métadonnée du bytecode déployé indique Solidity 0.8.34. Les réglages d’optimisation du déploiement restent à confirmer.

## 5. Résultats sur Sepolia

Le financement du portefeuille de test a été confirmé sur Sepolia pour 0,05 ETH de test. [Transaction du faucet](https://sepolia.etherscan.io/tx/0x4a05b9edc3a13edbc886631f2ddcc8df67d46110e11152da82e569918d082686). Cette transaction correspond au financement du portefeuille, pas au déploiement du contrat.

| Élément | Valeur réelle |
|---|---|
| Adresse du créateur A | `0x287a8ac58d3fd72f7b3d90f8c7cd01b80859d996` |
| Adresse du contrat | `0x62d4d2792443061ed8ae69b3c3438df2ad653bce` |
| Hash du déploiement | `0x08310078ac3e633f337162f57b61267e1b654fc92c8c8d0e4c758d655a1d429a` |
| Lien Etherscan Sepolia | [Contrat FMToken](https://sepolia.etherscan.io/address/0x62d4d2792443061ed8ae69b3c3438df2ad653bce) |
| Hash du transfert T4 | À compléter |
| Hash du transferFrom T7 | À compléter |
| Vérification Etherscan | Source non vérifiée lors du contrôle |

## 6. Plan de tests

Les résultats ci-dessous ont été obtenus en simulation locale PyEVM. Ils restent à reproduire sur Sepolia. A désigne le créateur et B le second compte. Les montants saisis dans Remix sont exprimés en unités de base.

| Test | Action | Résultat attendu |
|---|---|---|
| T1 | name, symbol, decimals | FMToken, FMT, 18 |
| T2 | totalSupply | 1000000000000000000000000 |
| T3 | balanceOf(A) après déploiement | 1 000 000 FMT |
| T4 | A : transfer(B, 100000000000000000000) | A = 999 900 FMT, B = 100 FMT |
| T5 | A : approve(B, 50000000000000000000) | Événement Approval |
| T6 | allowance(A, B) | 50 FMT |
| T7 | B : transferFrom(A, B, 50000000000000000000) | A = 999 850 FMT, B = 150 FMT, autorisation = 0 |
| T8 | B : transfer(A, 1000000000000000000000) | Rejet pour solde insuffisant |
| T9 | B : transferFrom(A, B, 1000000000000000000) | Rejet pour autorisation insuffisante |

## 7. Vérification et captures

Après le déploiement sur Sepolia, vérifier le code sur Etherscan avec le même compilateur, les mêmes réglages et les mêmes sources. Ajouter les captures de compilation, déploiement, import du token dans MetaMask, vérification et tests, y compris un rejet. Ne jamais afficher la phrase de récupération du portefeuille.

## 8. Limites et conclusion

Le contrat est destiné à un exercice pédagogique. Une modification d’autorisation non nulle peut exposer à une double dépense. Il est prudent de remettre l’autorisation à zéro avant de la modifier et de vérifier les dépenses déjà effectuées. La validation finale sur Sepolia reste à terminer.
