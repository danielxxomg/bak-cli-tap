cask "bak" do
  version "2.1.0"

  on_macos do
    on_intel do
      sha256 "039bbfc1a28e32bfe05965bc5f6881d1463d1071237f4b078ba72757f27dcdf4"
      url "https://github.com/danielxxomg/bak-cli/releases/download/v#{version}/bak-#{version}-x86_64-apple-darwin.tar.gz"
      binary "bak-#{version}-x86_64-apple-darwin/bak"
    end
    on_arm do
      sha256 "035a705ab66f591a33a5ebe54c6e941ff09fcdd1146bb45f8b467bb3a0016541"
      url "https://github.com/danielxxomg/bak-cli/releases/download/v#{version}/bak-#{version}-aarch64-apple-darwin.tar.gz"
      binary "bak-#{version}-aarch64-apple-darwin/bak"
    end
  end

  on_linux do
    on_intel do
      sha256 "3f2ae7f45bc418d6caec9589cf043e2092608ddaf146abe3f6bf2fc05b14a01d"
      url "https://github.com/danielxxomg/bak-cli/releases/download/v#{version}/bak-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      binary "bak-#{version}-x86_64-unknown-linux-gnu/bak"
    end
    on_arm do
      sha256 "477ea7784e0eb9412d5b8f6b2a60a47e3d09980792f0f9d50a05e9b6b3c32b96"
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
