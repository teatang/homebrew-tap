cask "candy-world" do
  arch arm: "arm64", intel: "x64"

  version "0.2.4"
  sha256 arm:   "0ff2825e1d2573cea76acf56d7bc0a0f977e945a65b6b263c9955857d565c0a1",
         intel: "a495c1757ab69d9305a9011dfda27b1910711676eec27594f6157877f0717c7a"

  url "https://github.com/teatang/candy-world/releases/download/v#{version}/Candy.World_#{version}_macos_#{arch}.dmg"
  name "Candy World"
  desc "AI Agent 3D modeling studio powered by Sculta"
  homepage "https://github.com/teatang/candy-world"

  depends_on macos: ">= :catalina"

  app "Candy World.app"

  zap trash: [
    "~/Library/Application Support/io.candyworld.studio",
    "~/Library/Caches/io.candyworld.studio",
    "~/Library/Preferences/io.candyworld.studio.plist",
    "~/Library/Saved Application State/io.candyworld.studio.savedState",
    "~/Library/WebKit/io.candyworld.studio",
  ]

  caveats <<~EOS
    由于应用暂未配置 Apple 开发者签名与公证，若首次打开提示“已损坏”或“无法验证开发者”，
    请执行：
      xattr -cr "/Applications/Candy World.app"
    或在「系统设置 → 隐私与安全性」中点击“仍要打开”。
  EOS
end