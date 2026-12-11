cask "yaya-dict" do
  version "0.31.0"
  sha256 "335fb1b96fc542628f6aee77ff432a6e46a4ad809fe93151e8653a3c1c3e4879"

  url "https://github.com/LaButteRonde/homebrew-yaya-dict/releases/download/v#{version}/Yaya-dict-darwin-arm64-#{version}.zip"
  name "Yaya-dict"
  desc "Dictée vocale 100 % locale pour macOS, gratuite"
  homepage "https://github.com/LaButteRonde/homebrew-yaya-dict"

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "Yaya-dict.app"

  # Mise à jour sans friction : l'instance en cours est quittée proprement
  # avant le remplacement (TERM en filet), puis relancée par le postflight.
  # L'ancien identifiant (Murmure, avant 0.22.0) est quitté aussi : au premier
  # lancement, Yaya-dict déplace ses dossiers et Murmure ne doit plus tourner.
  uninstall quit:   ["fr.yayadev.yaya-dict", "com.murmur.app"],
            signal: [["TERM", "fr.yayadev.yaya-dict"], ["TERM", "com.murmur.app"]]

  postflight do
    system_command "/usr/bin/xattr",
      args: ["-dr", "com.apple.quarantine", "#{appdir}/Yaya-dict.app"],
      sudo: false
    system_command "/usr/bin/open",
      args: ["-a", "#{appdir}/Yaya-dict.app"],
      sudo: false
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
end
