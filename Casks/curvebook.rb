cask "curvebook" do
  version "0.1.0-beta.3"
  sha256 "a2891e321322e97b401dea39ee96ab79879a17e7c809d7958f803893cd17485f"

  url "https://github.com/HauserGroup/curvebook/releases/download/v#{version}/curvebook-#{version}-macos-universal.dmg",
      verified: "github.com/HauserGroup/curvebook/"
  name "CurveBook"
  desc "Biostatistics, nonlinear curve fitting, and scientific graphing"
  homepage "https://curvebook.org/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-(?:beta|rc)\.\d+)?)$/i)
    strategy :github_releases
  end

  depends_on macos: ">= :big_sur"

  app "CurveBook.app"
  binary "#{appdir}/CurveBook.app/Contents/MacOS/curvebook-cli"

  zap trash: [
    "~/Library/Application Support/CurveBook",
    "~/Library/Preferences/org.curvebook.CurveBook.plist",
    "~/Library/Saved Application State/org.curvebook.CurveBook.savedState",
  ]
end
