cask "koi" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.2"
  sha256 arm:   "abe68aa6b5ae57e48de1a921354de0da1ae40f1e065c5187b40bbbb9344641ff",
         intel: "308edbeaeaf04ef08cd65c453a23e403073bb98232185f9104bbc9e38dc3e154"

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
