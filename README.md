# Dotfiles macOS

Lire les changements Git dans le terminal, les commenter avec tuicr et ouvrir
le fichier dans Neovim pour une correction rapide.

## Installer

Prérequis sur macOS avec Zsh — Git et [Homebrew](https://brew.sh/).

```sh
git clone https://github.com/bfqr/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

Ouvrir un nouveau terminal, puis lancer `nvim .` dans un projet. Au premier
démarrage, Lazy télécharge les extensions. Une connexion réseau est nécessaire.

| Commande | Effet |
| --- | --- |
| `./install.sh` | Installe les outils et relie les configurations |
| `./install.sh nvim` | Neovim et ripgrep uniquement |
| `./install.sh review` | tuicr, Delta, Lazygit, alias Zsh et binaire Neovim pour éditer |
| `./install.sh --no-brew` | Crée les liens sans installer de logiciels |

Le script utilise Homebrew sans demander de mise à jour des logiciels existants.
Il ajoute une ligne de chargement à `~/.zshrc` et une inclusion Git globale si
elles manquent. Les réglages personnels restent hors du dépôt.

## Relire un changement

Dans un dépôt Git, lancer `review`. La vue inclut les fichiers indexés, modifiés
et non suivis. Elle se rafraîchit toutes les deux secondes.

| Touche | Action dans tuicr |
| --- | --- |
| `j` et `k` | Parcourir le code |
| `]c` et `[c` | Passer au bloc suivant ou précédent |
| `:diff` | Alterner entre vue unifiée et côte à côte |
| `e` | Ouvrir le fichier dans Neovim, puis `:wq` pour enregistrer et revenir |
| `c` puis Entrée | Ajouter un commentaire sur la ligne |
| `v` puis `c` | Commenter une sélection |
| `y` | Copier la revue pour la coller dans Codex ou Pi |
| `?` et `q` | Afficher l’aide ou quitter |

Pour une lecture rapide, Delta colore `git diff` et `git show`. Utiliser
`git diff --staged` pour les changements indexés ou `git --no-pager diff`
pour le rendu Git standard. Lazygit reste accessible via `lazygit`.

## Neovim

`nvim +Revue` ouvre directement Diffview. En mode normal, appuyer deux fois
sur Espace pour le menu, puis choisir une action. Les raccourcis directs sont
`Espace gr` pour la revue, `Espace gu` pour l’actualiser, `Espace ff` pour les
fichiers, `Espace fs` pour la recherche et `Espace tt` pour le thème GitHub.

À partir de Neovim 0.11, le profil de revue utilise `nvim/review-lock.json`.
Il conserve la recherche, la navigation, Git et l’édition, sans les anciens
modules Mason, LSP, Copilot et nvim-cmp. Le profil historique utilise
`nvim/lazy-lock.json`. Les deux profils ont des dossiers d’extensions distincts.

## Sauvegarder et restaurer

Les fichiers actifs sont des liens vers ce dépôt. Modifier un fichier dans
Neovim ou dans le dépôt revient donc au même. Examiner les changements avant
de publier, en particulier sur un dépôt public.

```sh
cd ~/.dotfiles
git status
git diff
git add -p
git commit -m "Ajuster les raccourcis de revue"
git push
```

Pour un nouveau fichier, ajouter explicitement son chemin avec `git add`.
Après un clone initial, utiliser `git pull --ff-only` puis `./install.sh`
pour récupérer d’éventuels nouveaux outils ou liens.

| Source | Chemin actif |
| --- | --- |
| `nvim/` | `~/.config/nvim` |
| `tuicr/config.toml` | `~/.config/tuicr/config.toml` |
| `git/review.gitconfig` | `~/.config/git/review.gitconfig` |
| `zsh/review.zsh` | `~/.config/review.zsh` |
| `lazygit/config.yml` | `config.yml` dans le dossier indiqué par `lazygit --print-config-dir` |

Avant de remplacer un fichier, le script le sauvegarde sous
`~/.dotfiles-backups/<date-identifiant>/` en conservant son chemin relatif.
Pour revenir en arrière, vérifier chaque lien avec `ls -l`, retirer le lien
avec `unlink`, puis remettre la sauvegarde à son emplacement initial.
Si nécessaire, enlever le chargement de `review.zsh` dans `~/.zshrc` et
l’inclusion de `review.gitconfig` dans la configuration Git globale.
