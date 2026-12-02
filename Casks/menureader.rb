cask "menureader" do
  version "1.0"
  sha256 "9c453572027d02228864a8a25be607e56bbe3ba3456a9e213511d07840799776"

  url "https://github.com/zhiyozhao/menu-reader/releases/download/v#{version}/MenuReader-#{version}.dmg"
  name "MenuReader"
  desc "Read TXT novels in the menu bar"
  homepage "https://github.com/zhiyozhao/menu-reader"

  depends_on macos: :ventura

  app "MenuReader.app"

  preflight_steps do
    terminate_process "MenuReader"
  end

  # Self-signed, not notarized: remove the download quarantine so the app
  # opens directly. Keyboard shortcuts keep working because every build is
  # signed with the same stable DEV X certificate.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/MenuReader.app"],
        must_succeed: false
  end

  uninstall quit: "com.zhiyozhao.menureader"

  # Keep preferences, books, and reading progress on uninstall and upgrades.
end
