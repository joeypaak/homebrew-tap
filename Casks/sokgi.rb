cask "sokgi" do
  arch arm: "aarch64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "ae27075559fdd0d310564c659c146a27e999cb085158edb5ee793d7ee0b00d32",
         intel: "b0020f7933918f4ae954b6c4896b028f16480a5890c0e442925c1b853ef2426a"

  url "https://github.com/joeypaak/sokgi/releases/download/v#{version}/Sokgi_#{version}_#{arch}.dmg"
  name "Sokgi"
  desc "Local-first live transcription"
  homepage "https://sokgi.paak.sh"

  # The app updates itself; brew leaves it alone unless run with --greedy.
  auto_updates true
  depends_on macos: ">= :ventura"

  app "Sokgi.app"

  # Sokgi is not signed with an Apple Developer ID yet, so Gatekeeper would
  # report the downloaded app as damaged.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Sokgi.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.sokgi.app",
    "~/Library/Caches/com.sokgi.app",
    "~/Library/WebKit/com.sokgi.app",
  ]
end
