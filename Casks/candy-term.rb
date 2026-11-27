cask "candy-term" do
  arch arm: "arm64", intel: "x64"

  version "0.2.1"
  sha256 arm:   "sha256:42e0fac044eb639b9444a80a89c736870ef57fa72fdbeb6d945863479c873e0d",
         intel: "sha256:b0f69c908baea39de24eeb07d3d50121671bdbae031b3387bb1157ff94b3bfee"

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