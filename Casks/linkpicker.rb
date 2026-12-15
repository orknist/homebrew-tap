cask "linkpicker" do
  version "1.0.0"
  sha256 "b2c372587481ce7f59ec5c664cf42ac3c194fea62ce4cd5efbdd3feae2b44173"

  url "https://github.com/orknist/linkpicker/releases/download/v#{version}/LinkPicker.zip"
  name "LinkPicker"
  desc "Choose a browser when another app opens a link"
  homepage "https://github.com/orknist/linkpicker"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "LinkPicker.app"

  uninstall quit:   "app.linkpicker.macos",
            script: {
              executable:   "#{appdir}/LinkPicker.app/Contents/MacOS/LinkPicker",
              args:         ["--unregister-login-item"],
              must_succeed: false,
            }

  zap trash: [
    "~/Library/Preferences/app.linkpicker.macos.plist",
    "~/Library/Preferences/app.linkpicker.macos.settings.plist",
    "~/Library/Saved Application State/app.linkpicker.macos.savedState",
  ]
end
