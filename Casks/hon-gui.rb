cask "hon-gui" do
  version "0.2.1"
  sha256 "6da8a6ad4c540bed3f1a614ce9cdf11ce49d92cfeb54ddd61caeec1d9e6f5fae"

  url "https://github.com/OseSem/hon/releases/download/v#{version}/hon-gui-macos.zip"
  name "hon"
  desc "Manga and comic reader for the desktop"
  homepage "https://github.com/OseSem/hon"

  depends_on macos: :big_sur

  app "hon.app"
  binary "#{appdir}/hon.app/Contents/MacOS/hon-gui"

  # hon.app is signed ad hoc, not notarized, so Gatekeeper would block the first start.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/hon.app"]
  end
end
