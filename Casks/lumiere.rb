cask "lumiere" do
  version "1.5.0"
  sha256 "f4cc3c7c2fbfff5484c6ddf6496bafb723fb1c70ac7169c447bc4a216f5db724"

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
