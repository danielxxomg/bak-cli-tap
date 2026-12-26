cask "bak" do
  version "2.0.1"

  on_macos do
    on_intel do
      sha256 "37cbd65e186aced78e216b17afcb7083b7aaa296c4f745bf3c44b032bb994834"
      url "https://github.com/danielxxomg/bak-cli/releases/download/v#{version}/bak-#{version}-x86_64-apple-darwin.tar.gz"
      binary "bak-#{version}-x86_64-apple-darwin/bak"
    end
    on_arm do
      sha256 "eee691c1354786eed6bfbc4b4718625d2bc77113b5d54ec41beea6b5626f494c"
      url "https://github.com/danielxxomg/bak-cli/releases/download/v#{version}/bak-#{version}-aarch64-apple-darwin.tar.gz"
      binary "bak-#{version}-aarch64-apple-darwin/bak"
    end
  end

  on_linux do
    on_intel do
      sha256 "06c39a3e1d66dcc5acf71ed19c63cceed8679e3b8c6f49a85fcb8e6c4b666ad0"
      url "https://github.com/danielxxomg/bak-cli/releases/download/v#{version}/bak-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      binary "bak-#{version}-x86_64-unknown-linux-gnu/bak"
    end
    on_arm do
      sha256 "a90156ad3417c9d701d0a90e332c32f5426c950a8ad57e6c81c49dbf7450bbd5"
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
