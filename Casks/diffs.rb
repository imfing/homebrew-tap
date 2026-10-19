cask "diffs" do
  version "0.8.0"

  on_macos do
    on_arm do
      sha256 "fd6007f2f1f6cf3fd86eb286b06fc5e064b1282855a70c3841a531a4a0b26cc8"
      url "https://github.com/imfing/diffs-cli/releases/download/v#{version}/diffs-aarch64-apple-darwin.tar.gz"
    end
    on_intel do
      sha256 "8dc5396f5d4e9007b7a47a2480c5953b115da2331ac3a379b06e333a5a1cfc52"
      url "https://github.com/imfing/diffs-cli/releases/download/v#{version}/diffs-x86_64-apple-darwin.tar.gz"
    end
  end

  on_linux do
    on_arm do
      sha256 "510a25bb9e29a8b04aecd7ed7ec6777262e582e9235c7ed490d08e920f550110"
      url "https://github.com/imfing/diffs-cli/releases/download/v#{version}/diffs-aarch64-unknown-linux-gnu.tar.gz"
    end
    on_intel do
      sha256 "46f2f93f2bd98727128ed6df62052f667e5ddd70e82e57723fa8c6dbbf8597bb"
      url "https://github.com/imfing/diffs-cli/releases/download/v#{version}/diffs-x86_64-unknown-linux-gnu.tar.gz"
    end
  end

  name "diffs"
  desc "A tiny CLI for fast, beautiful local-first diffs in the browser"
  homepage "https://github.com/imfing/diffs-cli"

  binary "diffs"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/diffs"]
    end
  end
end
