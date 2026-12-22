cask "remote-mac" do
  version "0.3.0"
  sha256 "3e1e78a82b3c96dd284f827acc4ce1a8f6b6f62062a6fc1fcd084960554ec6f6"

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
  fish_completion "#{appdir}/Remote Mac.app/Contents/Resources/completions/remote-mac.fish"
  zsh_completion "#{appdir}/Remote Mac.app/Contents/Resources/completions/_remote-mac"

  uninstall quit: "com.selametsamli.remotemac"

  zap trash: [
    "~/Library/Application Support/RemoteMac",
    "~/Library/Preferences/com.selametsamli.remotemac.plist",
  ]
end
