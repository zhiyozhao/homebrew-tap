cask "maclip" do
  version "1.0.0"
  sha256 "9b65e8394c99ea6b9a07dcd8fa404afa84a72173232f1c72573ec8eb9dcb6292"

  url "https://github.com/zhiyozhao/Maclip/releases/download/v#{version}/Maclip-#{version}.dmg"
  name "Maclip"
  desc "Local clipboard history with fuzzy and pinyin search"
  homepage "https://zhiyozhao.github.io/Maclip/"

  depends_on macos: :sonoma

  app "Maclip.app"

  preflight_steps do
    terminate_process "Maclip"
  end

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Maclip.app"],
        must_succeed: false
  end

  uninstall quit: "com.zhiyozhao.maclip"

  zap trash: [
    "~/Library/Application Support/MacClip",
    "~/Library/Preferences/com.zhiyozhao.maclip.plist",
  ]

  caveats do
    unsigned_accessibility
  end
end
