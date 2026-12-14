cask "inlaut" do
  version "0.7.1"

  language "de" do
    sha256 "9598fe3395568eb1d831ca4c812e71e5986c2f51051a3c2ce9924dba4451132e"
    ""
  end
  language "en", default: true do
    sha256 "b4f012f44db98524fa4235cfd73198eb3089195033b5432f87ef94d225535702"
    "-en"
  end

  url "https://github.com/tobymarks/inlaut/releases/download/v#{version}/Inlaut-#{version}#{language}.dmg"
  name "inlaut"
  desc "Menu bar dictation with on-device speech recognition for German and English"
  homepage "https://inlaut.de/en"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Inlaut.app"

  zap trash: [
    "~/Library/Application Support/Inlaut",
    "~/Library/Caches/de.tobymarks.inlaut",
    "~/Library/HTTPStorages/de.tobymarks.inlaut",
    "~/Library/Preferences/de.tobymarks.inlaut.plist",
  ]
end
