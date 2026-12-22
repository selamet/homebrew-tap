cask "remote-mac" do
  version "0.3.1"
  sha256 "9bf903b0da63cfbf90dfd973c76986d7b1dd3b645e74912d26f4702ce1cd9a74"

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
