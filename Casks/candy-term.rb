cask "candy-term" do
  arch arm: "arm64", intel: "x64"

  version "0.2.2"
  sha256 arm:   "82fdf71f643a0602b673ff81ea690ba85508feaa09b9ad13aabb608c762f2669",
         intel: "c1b37827ea70cfe18e29ed68b2845c57ca629623b8a1b53d4dace5ee44ed460c"

  url "https://github.com/teatang/candy-term/releases/download/v#{version}/candy-term-mac-#{arch}-v#{version}.dmg"
  name "Candy Term"
  desc "Developer toolkit desktop app built with Tauri"
  homepage "https://github.com/teatang/candy-term"

  app "candy-term.app"

  zap trash: [
    "~/.candy-term",
    "~/Library/Application Support/com.teatang.candy-term",
    "~/Library/Caches/com.teatang.candy-term",
    "~/Library/Preferences/com.teatang.candy-term.plist",
    "~/Library/Saved Application State/com.teatang.candy-term.savedState",
  ]

  caveats <<~EOS
    由于应用暂未配置 Apple 开发者签名与公证，若首次打开提示“已损坏”或“无法验证开发者”，
    可使用 `brew install --cask --no-quarantine teatang/tap/candy-term` 安装，
    或执行 `xattr -cr /Applications/candy-term.app`。
  EOS
end