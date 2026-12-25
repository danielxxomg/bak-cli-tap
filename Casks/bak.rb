cask "bak" do
  version "2.0.0"

  on_macos do
    on_intel do
      sha256 "53d6c605eaabb3732d51a694f6c2d004f53eed6e410cd0331c596c15a6cc8a13"
      url "https://github.com/danielxxomg/bak-cli/releases/download/v#{version}/bak-#{version}-x86_64-apple-darwin.tar.gz"
      binary "bak-#{version}-x86_64-apple-darwin/bak"
    end
    on_arm do
      sha256 "ca6dcbde6cc541fe29ca163c9ad88b8dd91c3ffcba54902bbbfd70273604dc30"
      url "https://github.com/danielxxomg/bak-cli/releases/download/v#{version}/bak-#{version}-aarch64-apple-darwin.tar.gz"
      binary "bak-#{version}-aarch64-apple-darwin/bak"
    end
  end

  on_linux do
    on_intel do
      sha256 "6ed3c825dc7f606905a74f44b7836c0928bbb39957230d14bfc94d15d3cb2ab3"
      url "https://github.com/danielxxomg/bak-cli/releases/download/v#{version}/bak-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      binary "bak-#{version}-x86_64-unknown-linux-gnu/bak"
    end
    on_arm do
      sha256 "4dc13a50d88ce9617c28a7bd4ca95c20f10ca5cab8aee0b864e5888cb34779a0"
      url "https://github.com/danielxxomg/bak-cli/releases/download/v#{version}/bak-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      binary "bak-#{version}-aarch64-unknown-linux-gnu/bak"
    end
  end

  name "bak"
  desc "Local-first history, undo, and encrypted bundles for AI agent configs"
  homepage "https://github.com/danielxxomg/bak-cli"

  livecheck do
    url :url
    strategy :github_latest
  end

  postflight do
    if OS.mac?
      target_arch = Hardware::CPU.arm? ? "aarch64" : "x86_64"
      system_command "/usr/bin/xattr",
                     args: ["-dr", "com.apple.quarantine", "#{staged_path}/bak-#{version}-#{target_arch}-apple-darwin/bak"]
    end
  end

  # No zap stanza required
end
