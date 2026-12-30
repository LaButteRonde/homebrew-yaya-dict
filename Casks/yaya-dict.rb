cask "yaya-dict" do
  version "0.34.0"
  sha256 "a2b9e907b6f2af0f7118aa05b53beb13587a8056d033a22246f36924d28ebf53"

  url "https://github.com/LaButteRonde/homebrew-yaya-dict/releases/download/v#{version}/Yaya-dict-darwin-arm64-#{version}.zip"
  name "Yaya-dict"
  desc "Dictée vocale 100 % locale pour macOS, gratuite"
  homepage "https://github.com/LaButteRonde/homebrew-yaya-dict"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "Yaya-dict.app"

  # Mise à jour : Homebrew quitte proprement l'instance en cours (TERM en filet), puis la rouvre lui-même.
  # L'ancien identifiant (Murmure, avant 0.22.0) est quitté aussi : au premier
  # lancement, Yaya-dict déplace ses dossiers et Murmure ne doit plus tourner.
  uninstall quit:   ["fr.yayadev.yaya-dict", "com.murmur.app"],
            signal: [["TERM", "fr.yayadev.yaya-dict"], ["TERM", "com.murmur.app"]]

  # Homebrew garde le dossier de l'ancienne version, et macOS y a retenu l'ancien signataire : il refuserait
  # d'ouvrir l'app, signée autrement depuis la 0.34.0. On la recopie dans un dossier neuf, sans toucher à sa
  # quarantaine : macOS la contrôle toujours.
  postflight_steps do
    run "/bin/sh", args: [
      "-c",
      'cp -pR "$1" "$2/neuf" && mv "$1" "$2/ancien" && { mv "$2/neuf" "$1" || mv "$2/ancien" "$1"; }; ' \
      'for d in neuf ancien; do [ ! -e "$2/$d" ] || rm -r "$2/$d"; done',
      "dossier-neuf", "{{appdir}}/Yaya-dict.app", "{{staged_path}}"
    ], must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/fr.yayadev.yaya-dict",
    "~/Library/Caches/fr.yayadev.yaya-dict",
    "~/Library/WebKit/fr.yayadev.yaya-dict",
    "~/Library/Preferences/fr.yayadev.yaya-dict.plist",
    "~/Library/Application Support/com.murmur.app",
    "~/Library/Caches/com.murmur.app",
    "~/Library/WebKit/com.murmur.app",
    "~/Library/Preferences/com.murmur.app.plist",
  ]

  caveats <<~EOS
    Mise à jour depuis une version d'avant la 0.34.0 : macOS redemande une fois les autorisations
    « Micro » et « Accessibilité ».

    Pour démarrer Yaya-dict après une première installation :
      open "#{appdir}/Yaya-dict.app"
  EOS
end
