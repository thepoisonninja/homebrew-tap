cask "converterator" do
  version "1.31.2"
  sha256 "ab7caa3bc09182ca32ce16a2d579717b19a85e7d01a24de0ed84e816e1f2ec0a"

  url "https://github.com/thepoisonninja/Converterator/releases/download/v#{version}/Converterator.zip"
  name "Converterator"
  desc "Converts disc images to CHD or PBP, with Redump checks and translation patches"
  homepage "https://github.com/thepoisonninja/Converterator"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Converterator.app"
  binary "#{appdir}/Converterator.app/Contents/MacOS/converterator-cli", target: "converterator"

  zap trash: [
    "~/Library/Application Support/Converterator",
    "~/Library/Preferences/local.converterator.plist",
  ]
end
