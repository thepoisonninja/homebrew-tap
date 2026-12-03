cask "converterator" do
  version "1.31.1"
  sha256 "b0c1cf968829563e3b762876518cfafbc398c6e78291c383793b68c13f67780a"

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
