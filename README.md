# Dotfiles macOS

Retrouver les outils terminal essentiels et les réglages de confort macOS sur
un nouveau Mac. Neovim et les outils de revue Git restent optionnels.

## Installer

Prérequis sur macOS avec Zsh — Git et [Homebrew](https://brew.sh/).

```sh
git clone https://github.com/bfqr/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

Ouvrir un nouveau terminal. La base n'installe ni application graphique, ni
runtime de langage, ni outil propre à une mission.

| Commande | Effet |
| --- | --- |
| `./install.sh` ou `./install.sh base` | Outils de base, shell et réglages macOS |
| `./install.sh --no-macos` | Base sans changer les préférences macOS |
| `./install.sh nvim` | Neovim et ripgrep uniquement |
| `./install.sh review` | tuicr, Delta, Lazygit, alias Zsh et binaire Neovim pour éditer |
| `./install.sh all` | Base + Neovim + revue Git |
| `./install.sh --no-brew --no-macos` | Relie la configuration de base sans installer ni changer macOS |

Le script utilise Homebrew sans demander de mise à jour des logiciels existants.
Il ajoute les lignes de chargement nécessaires à `~/.zshrc`, sans remplacer
ce fichier. Le profil `review` ajoute aussi une inclusion Git globale.
Identités Git, authentifications et configurations de mission restent locales.

## Base réplicable

- **Outils** : zoxide, starship, fzf, ripgrep, tree, tig, git et gh.
- **Shell** (`zsh/base.zsh`) : `cd` intelligent via zoxide, prompt Starship,
  raccourcis et complétion fzf, alias `t` pour `tig --all`.
- **Dock** : masquage automatique, délai d'apparition nul, facteur de durée
  d'animation `0.4`, en bas, taille 50, sans grossissement, réduction vers
  l'icône de l'application et sans réorganisation automatique des bureaux.
- **Clavier rapide** : `KeyRepeat = 1`, `InitialKeyRepeat = 10`.
- **Vitesse souris et trackpad** : `1.5`.

Les préférences sont définies dans `macos/defaults.sh`. Le Dock redémarre lors
de leur application ; une reconnexion de session peut être nécessaire pour
le clavier et le pointeur. Chaque exécution crée un script de restauration des
anciennes valeurs dans `~/.dotfiles-backups/macos-*/restore.sh` : le lancer
avec `bash` pour annuler les réglages de cette exécution.

Sur un shell déjà personnalisé, retirer les anciennes initialisations zoxide,
Starship et fzf pour éviter de les charger deux fois. La base fonctionne sans
Oh My Zsh. Les outils et applications de mission s'installent séparément.
Pour GitHub, lancer `gh auth login` sur le nouveau Mac ; aucun secret n'est copié.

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

Après `./install.sh nvim`, lancer `nvim .`. Au premier démarrage, Lazy
télécharge les extensions : une connexion réseau est nécessaire.

La configuration est testée sous Neovim 0.13. Lazy charge les extensions
de `nvim/lua/plugins/` aux versions de `nvim/lazy-lock.json`. Le menu et ses
raccourcis sont définis dans `nvim/lua/review.lua`. Les autres raccourcis
sont dans `nvim/lua/keymaps.lua`.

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
| `zsh/base.zsh` | `~/.config/base.zsh` |
| `starship/starship.toml` | `~/.config/starship.toml` |
| `starship/starship-light.toml` | `~/.config/starship-light.toml` |
| `nvim/` | `~/.config/nvim` |
| `tuicr/config.toml` | `~/.config/tuicr/config.toml` |
| `git/review.gitconfig` | `~/.config/git/review.gitconfig` |
| `zsh/review.zsh` | `~/.config/review.zsh` |
| `lazygit/config.yml` | `config.yml` dans le dossier indiqué par `lazygit --print-config-dir` |

Avant de remplacer un fichier, le script le sauvegarde sous
`~/.dotfiles-backups/<date-identifiant>/` en conservant son chemin relatif.
Pour revenir en arrière, vérifier chaque lien avec `ls -l`, retirer le lien
avec `unlink`, puis remettre la sauvegarde à son emplacement initial.
Si nécessaire, enlever les chargements de `base.zsh` / `review.zsh` dans `~/.zshrc` et
l’inclusion de `review.gitconfig` dans la configuration Git globale.
