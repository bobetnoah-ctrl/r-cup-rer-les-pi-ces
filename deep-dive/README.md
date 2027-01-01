# DEEP DIVE — Phase 1 : architecture

Cette phase fournit une base Luau fonctionnelle pour DEEP DIVE. Elle initialise un profil serveur pour chaque joueur et permet au client de demander ce profil en lecture seule.

## Livrable

- Configuration et noms réseau partagés.
- Types Luau du profil joueur.
- Gestion des profils en mémoire côté serveur.
- Création automatique du dossier `Remotes` et du `RemoteFunction` `GetPlayerData`.
- Initialisation serveur et client.
- Installation et test de fumée dans Roblox Studio.

## Arborescence Roblox cible

```text
ReplicatedStorage
└── DEEP_DIVE
    ├── Shared
    │   ├── GameConfig
    │   ├── GameTypes
    │   └── NetworkNames
    └── Remotes
        └── GetPlayerData

ServerScriptService
└── DEEP_DIVE
    ├── ServerBootstrap
    ├── PlayerManager
    └── NetworkManager

StarterPlayer
└── StarterPlayerScripts
    └── DEEP_DIVE
        └── ClientBootstrap
```

Le dossier `Remotes` et la `RemoteFunction` `GetPlayerData` sont créés automatiquement par le serveur. Il n’est pas nécessaire de les créer manuellement.

## Installation dans Roblox Studio

Créez une place vierge avec un `Baseplate`, puis créez les instances suivantes avec exactement les noms indiqués.

| Fichier source | Instance dans Roblox Studio | Type |
| --- | --- | --- |
| `src/ReplicatedStorage/DEEP_DIVE/Shared/GameConfig.lua` | `ReplicatedStorage > DEEP_DIVE > Shared > GameConfig` | `ModuleScript` |
| `src/ReplicatedStorage/DEEP_DIVE/Shared/GameTypes.lua` | `ReplicatedStorage > DEEP_DIVE > Shared > GameTypes` | `ModuleScript` |
| `src/ReplicatedStorage/DEEP_DIVE/Shared/NetworkNames.lua` | `ReplicatedStorage > DEEP_DIVE > Shared > NetworkNames` | `ModuleScript` |
| `src/ServerScriptService/DEEP_DIVE/PlayerManager.lua` | `ServerScriptService > DEEP_DIVE > PlayerManager` | `ModuleScript` |
| `src/ServerScriptService/DEEP_DIVE/NetworkManager.lua` | `ServerScriptService > DEEP_DIVE > NetworkManager` | `ModuleScript` |
| `src/ServerScriptService/DEEP_DIVE/ServerBootstrap.server.lua` | `ServerScriptService > DEEP_DIVE > ServerBootstrap` | `Script` |
| `src/StarterPlayer/StarterPlayerScripts/DEEP_DIVE/ClientBootstrap.client.lua` | `StarterPlayer > StarterPlayerScripts > DEEP_DIVE > ClientBootstrap` | `LocalScript` |

Pour chaque ligne :

1. Créez les dossiers parents si nécessaire.
2. Créez l’instance avec le nom exact indiqué.
3. Définissez son type.
4. Copiez le contenu du fichier source correspondant dans l’éditeur de Roblox Studio.

`ServerBootstrap` doit être le seul script serveur à démarrer la Phase 1. `ClientBootstrap` doit être le seul LocalScript client.

## Test de fumée dans Roblox Studio

1. Ouvrez la place configurée.
2. Cliquez sur `Play`.
3. Ouvrez la fenêtre `Output`.
4. Vérifiez l’absence d’erreurs Luau.
5. Vérifiez les messages suivants, dans un ordre potentiellement différent :

```text
[DEEP DIVE] Phase 1 architecture initialized
[DEEP DIVE] <NomDuJoueur> connected | money=0 | maxDepth=0
```

6. Dans `ReplicatedStorage > DEEP_DIVE`, vérifiez la présence de :
   - `Remotes`, de type `Folder`.
   - `Remotes > GetPlayerData`, de type `RemoteFunction`.
7. Lancez un second client si votre configuration Studio le permet et vérifiez que chaque joueur reçoit son propre profil avec les mêmes valeurs initiales.

## Comportement volontairement limité

- Les profils sont stockés en mémoire et sont réinitialisés au redémarrage du serveur.
- `DataStoreService` n’est pas utilisé avant la Phase 8.
- Aucun déplacement, oxygène, œuf, animal, équipement, événement ou interface n’est implémenté.
- Le client peut demander son profil, mais ne peut pas modifier les données serveur.

## Suite

La Phase 2 couvrira le bassin, le personnage et le système de plongée après validation de cette base.
