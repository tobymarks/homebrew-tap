cask "inlaut" do
  version "0.7.0"

  language "de" do
    sha256 "c6ce3fffd8206125a863ab24b5724519ea9b7478ef58e316d083b4fef59b1cf6"
    ""
  end
  language "en", default: true do
    sha256 "dd588810a4d7e6e201983e32f09af619041037283d219ce2d8706ea5ff756da8"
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
