cask "lumiere" do
  version "1.1.0"
  sha256 "b59094f41fc8b528176e83b13f2f3d671f7dcb9484f81206a621cde084268b28"

  url "https://github.com/shineexxx/lumiere/releases/download/v#{version}/Lumiere-#{version}.dmg"
  name "Lumière"
  desc "Local video library with TMDB metadata and VLC playback"
  homepage "https://github.com/shineexxx/lumiere"

  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "Lumiere.app"

  # Приложение подписано ad-hoc: без снятия карантина macOS откажется его открыть.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Lumiere.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Lumiere",
    "~/Library/Caches/Lumiere",
    "~/Library/Logs/Lumiere",
    "~/Library/Preferences/com.arseny.Lumiere.plist",
  ]
end
