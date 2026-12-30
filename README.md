# Yaya-dict

**Dictée vocale pour Mac, qui tourne entièrement sur votre machine.** Un raccourci, vous parlez, le texte
s'écrit là où se trouve votre curseur, dans n'importe quelle application. Votre voix n'est envoyée nulle
part. Gratuit.

![Les Réglages de Yaya-dict](captures/reglages.png)

## Ce qu'il vous faut

- Un Mac à puce Apple (M1 ou plus récent), sous macOS 11 (Big Sur) ou plus récent. Pour le vérifier :
  menu Pomme › À propos de ce Mac, lignes « Puce » et « macOS ».
- [Homebrew](https://brew.sh), l'installateur d'applications gratuit : sa page d'accueil donne la ligne à
  copier dans le Terminal (l'app Terminal est dans Applications › Utilitaires).
- Environ 1,6 Go de place pour le modèle de transcription recommandé, téléchargé une fois au premier
  lancement. La correction par un second modèle (environ 4,4 Go de plus) est facultative.
- La dictée en direct, facultative elle aussi, demande macOS 26 ou plus récent ; tout le reste marche dès
  macOS 11.

Yaya-dict est signée « Yaya dev » et validée par Apple : macOS la contrôle à l'installation, puis l'ouvre
sans alerte de sécurité. Elle est distribuée uniquement par ce dépôt ; son code source n'est pas public.

## Installer

Dans le Terminal :

```sh
brew tap labutteronde/yaya-dict
brew install --cask yaya-dict
```

Au premier lancement, un assistant vous guide : choix du modèle, accès au micro, autorisation de coller,
puis une dictée d'essai. Le modèle se télécharge une seule fois, depuis l'application ; ensuite tout
fonctionne sans connexion. Yaya-dict vit dans la barre de menus, en haut de l'écran.

## Dicter

1. Placez votre curseur là où le texte doit apparaître.
2. Appuyez sur **⌥ Espace** (Option + Espace) et parlez. Une bulle montre que Yaya-dict vous écoute.
3. Appuyez de nouveau sur **⌥ Espace** : le texte est transcrit, puis collé.

![La bulle de Yaya-dict pendant l'écoute](captures/bulle.png)

**Échap** annule tant que rien n'est collé. Le raccourci se change dans Réglages › Dictée. Chaque dictée
reste aussi dans le presse-papiers et dans Réglages › Historique.

**Vos mots justes.** Ajoutez vos noms de produits, sigles et anglicismes dans Réglages › Glossaire : ils
sont donnés au modèle avant chaque dictée. Pour aller plus loin, Réglages › Modèles propose une
correction par un second modèle, toujours sur votre Mac (2 à 5 secondes de plus par dictée, environ 4,4 Go
à télécharger).

**La dictée en direct** (macOS 26 ou plus récent) : activez « Écrire pendant que je parle » dans
Réglages › Modèles pour voir le texte s'écrire pendant que vous parlez. C'est la reconnaissance vocale de
macOS qui écoute, sur votre Mac ; le texte se colle à la fin. Les mots de votre glossaire se remettent en
place aussitôt ; si l'un d'eux reste mal écrit, corrigez-le dans Réglages › Historique (« Corriger un
mot ») : la dictée en direct s'en souviendra.

## Les autorisations demandées, et pourquoi

| Autorisation | Pourquoi |
|---|---|
| Micro | Entendre votre voix pour la transcrire. Le son ne quitte pas votre Mac. |
| Accessibilité | Coller le texte dans l'application où se trouve votre curseur (en tapant ⌘V à votre place). |
| Automatisation de « System Events » | Même raison : c'est par lui que le collage passe. |
| Reconnaissance vocale | Seulement si vous activez la dictée en direct. La reconnaissance se fait sur votre Mac. |

Toutes se règlent dans Réglages Système › Confidentialité et sécurité (rubriques Micro, Accessibilité,
Automatisation, Reconnaissance vocale). L'assistant du premier lancement vous y emmène ; pour y revenir :
Yaya-dict › Réglages › Général › Relancer l'assistant de configuration. Sans l'autorisation de coller, le
texte reste dans le presse-papiers : ⌘V le colle où vous voulez.

## Vie privée

Tout se passe sur votre Mac : l'audio, les transcriptions, l'historique et le glossaire n'en sortent
jamais. Ni compte, ni publicité, ni mesure d'audience. Yaya-dict ne se connecte à internet que pour
télécharger un modèle, quand vous le demandez, et pour vérifier s'il existe une nouvelle version.

## Mettre à jour

Yaya-dict vous prévient quand une nouvelle version sort. Pour l'installer :

```sh
brew update && brew upgrade --cask yaya-dict
```

**Depuis une version d'avant la 0.34.0, une seule fois** : l'app a changé de signature. macOS peut vous
demander de confirmer l'ouverture, puis redemande les autorisations « Micro » et « Accessibilité ». Vos
réglages, votre glossaire et votre historique sont gardés.

**Homebrew répond « Refusing to load cask … from untrusted tap »** : il demande désormais votre accord pour
chaque application qui ne vient pas de son propre catalogue. Donnez-le une fois, puis relancez la mise à jour :

```sh
brew trust --cask labutteronde/yaya-dict/yaya-dict
```

## Désinstaller

```sh
brew uninstall --cask yaya-dict          # retire l'application
brew uninstall --zap --cask yaya-dict    # retire aussi les modèles et les réglages (plusieurs Go)
```

## Un souci, une idée

Ouvrez un ticket sur [la page des tickets de ce dépôt](https://github.com/LaButteRonde/homebrew-yaya-dict/issues)
(un compte GitHub gratuit suffit). Les réponses se font au mieux, sans délai garanti. Le bouton « Signaler
un souci » de Réglages › À propos y mène aussi.

## Contrat et licences

- [Contrat d'utilisation](CONTRAT-UTILISATION.md) : utilisation gratuite, personnelle ou professionnelle.
- [Composants libres](THIRD-PARTY.md) : la liste des composants open source embarqués et le texte de leurs
  licences. On les retrouve dans l'application, Réglages › À propos.
