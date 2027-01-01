# Architecture DEEP DIVE

## Principes

- Le serveur possède et valide toutes les données de progression.
- Les modules partagés ne contiennent que de la configuration, des types ou des noms réseau.
- Le client est léger et ne contient aucune logique de progression.
- L’initialisation est explicite depuis `ServerBootstrap`.
- Aucune boucle de rendu ou traitement périodique n’est nécessaire pour cette phase.

## Flux de données

1. `ServerBootstrap` charge `PlayerManager` et `NetworkManager`.
2. `PlayerManager.Initialize` crée les profils des joueurs déjà présents et écoute `PlayerAdded` et `PlayerRemoving`.
3. `NetworkManager.Initialize` crée `ReplicatedStorage > DEEP_DIVE > Remotes > GetPlayerData`.
4. `ClientBootstrap` appelle `GetPlayerData:InvokeServer()`.
5. Le serveur retourne une sérialisation du profil du joueur appelant.
6. Le client valide les champs essentiels et affiche un message de contrôle dans `Output`.

Roblox sérialise la table retournée par la `RemoteFunction`. Le client reçoit donc une copie et ne peut pas modifier la table conservée par `PlayerManager`.

## Profil joueur

| Champ | Type | Valeur initiale | Responsabilité future |
| --- | --- | --- | --- |
| `Money` | `number` | `0` | Économie et boutique |
| `MaxDepth` | `number` | `0` | Profondeur et classement |
| `OxygenTier` | `number` | `1` | Équipement d’oxygène |
| `FinsTier` | `number` | `1` | Équipement de déplacement |
| `Eggs` | table `string -> number` | vide | Inventaire des œufs |
| `Animals` | table `string -> number` | vide | Collection des animaux |

Les identifiants des œufs, animaux et équipements seront définis dans les phases consacrées à ces systèmes. Les tables d’inventaire associent un identifiant à une quantité.

## Séparation des responsabilités

### `GameConfig`

Contient les noms d’instances stables et la factory des profils initiaux. Chaque appel retourne une nouvelle table, y compris pour les inventaires.

### `GameTypes`

Déclare les types Luau partagés. Ce module n’a pas d’effet au runtime.

### `NetworkNames`

Centralise les noms des ressources réseau pour éviter les divergences entre serveur et client.

### `PlayerManager`

Crée, retourne et nettoie les profils serveur. Il ne communique pas directement avec les clients.

### `NetworkManager`

Crée les ressources réseau et délègue la lecture du profil à `PlayerManager`.

### `ServerBootstrap`

Initialise les managers dans l’ordre correct.

### `ClientBootstrap`

Attend les ressources nécessaires, demande le profil et effectue un contrôle de fumée.

## Sécurité et performance

- Seule la version serveur crée la `RemoteFunction` et définit `OnServerInvoke`.
- Le joueur appelant est fourni par Roblox ; le client ne fournit aucun identifiant à vérifier.
- Aucun RemoteEvent d’écriture n’existe encore.
- Les profils sont nettoyés avec `PlayerRemoving`.
- L’initialisation est pilotée par événements, sans boucle `RunService`.
- Les modules partagés restent petits et sont chargés une seule fois par contexte grâce au `require` de Roblox.

## Extensions prévues

- Phase 2 : instances de jeu dans `Workspace` et personnage dans `StarterCharacterScripts` si nécessaire.
- Phases 3 à 6 : logique serveur dans `ServerScriptService > DEEP_DIVE` et données partagées dans `ReplicatedStorage > DEEP_DIVE > Shared`.
- Phase 7 : interface dans `StarterGui`, avec une communication réseau via les modules réseau existants.
- Phase 8 : persistance serveur dans un manager de sauvegarde, sans exposer `DataStoreService` aux clients.
- Phase 9 : événements multijoueur avec validation serveur des actions.
