cask "sub2api-oauth-helper" do
  version "0.1.2"
  sha256 "0d8e3b0f1722e75e38d10d3cada2871c360934586e6c1e045db2ffdb164bba7e"

  url "https://github.com/Arc928/sub2api-oauth-helper/releases/download/v#{version}/Sub2API.OAuth.Helper-#{version}-arm64-mac.zip"
  name "Sub2API OAuth Helper"
  desc "Local desktop helper for semi-automated OpenAI OAuth login and Sub2API writeback"
  homepage "https://github.com/Arc928/sub2api-oauth-helper"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Sub2API OAuth Helper.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Sub2API OAuth Helper.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/sub2api-oauth-helper",
    "~/Library/Preferences/com.sub2api.oauthhelper.plist",
    "~/Library/Saved Application State/com.sub2api.oauthhelper.savedState",
  ]
end
