cask "remote-mac" do
  version "0.3.4"
  sha256 "171ebc9721ee60436802c97f591f0310b9350e314e6c83a854870a2e1d852467"

  url "https://remotemac.selamet.dev/RemoteMac-#{version}.dmg"
  name "Remote Mac"
  desc "Low-latency remote control from phones, tablets and other computers"
  homepage "https://remotemac.selamet.dev/"

  livecheck do
    url "https://github.com/selamet/homebrew-tap"
    skip "Updated by scripts/update-tap.sh in selamet/remote-mac"
  end

  depends_on macos: :tahoe

  app "Remote Mac.app"
  binary "#{appdir}/Remote Mac.app/Contents/MacOS/remote-mac"
  bash_completion "#{appdir}/Remote Mac.app/Contents/Resources/completions/remote-mac.bash"
  zsh_completion "#{appdir}/Remote Mac.app/Contents/Resources/completions/_remote-mac"
  fish_completion "#{appdir}/Remote Mac.app/Contents/Resources/completions/remote-mac.fish"

  uninstall quit: "com.selametsamli.remotemac"

  zap trash: [
    "~/Library/Application Support/RemoteMac",
    "~/Library/Preferences/com.selametsamli.remotemac.plist",
  ]
end
