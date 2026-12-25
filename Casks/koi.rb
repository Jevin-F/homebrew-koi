cask "koi" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.6"
  sha256 arm:   "2cd30574106980fae61a01e687345b6634cd71635eed6c8019db5bab311c4810",
         intel: "1e4d77566f9cb4dfa04fca9bc1aaa427effd196dc9d153170d7a3cb69dac9646"

  url "https://github.com/Jevin-F/koi/releases/download/v#{version}/Koi-#{version}-#{arch}.dmg"
  name "Koi"
  desc "Run and watch many CLI coding agents from one window"
  homepage "https://github.com/Jevin-F/koi"

  depends_on macos: :ventura

  auto_updates true

  app "Koi.app"

  # Koi is ad-hoc signed and not notarized, so Gatekeeper would refuse to
  # open it while the download's quarantine flag is set.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Koi.app"],
        writable_paths: ["Koi.app"],
        writable_base:  :appdir
  end

  zap trash: "~/Library/Application Support/Koi"
end
