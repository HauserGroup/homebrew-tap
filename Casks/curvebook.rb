cask "curvebook" do
  version "0.1.0-beta.4"
  sha256 "2b213fe622cf2172b8d663cdc73b6cd7c7b1195bb2b0b19a8258f5989e86e42e"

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
