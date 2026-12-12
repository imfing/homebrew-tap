cask "casterm" do
  version "0.1.0"

  on_macos do
    on_arm do
      sha256 "e90d92aabaebe89fc4fa26b9336442e4544cfff18c5f454fb2d9ebb6c101f590"
      url "https://github.com/imfing/casterm/releases/download/v#{version}/casterm-aarch64-apple-darwin.tar.gz"
    end
    on_intel do
      sha256 "11b57e6d7ab1f29f56d638529586502d625c005dc2c281b1a6e3c91fd1279d3c"
      url "https://github.com/imfing/casterm/releases/download/v#{version}/casterm-x86_64-apple-darwin.tar.gz"
    end
  end

  on_linux do
    on_arm do
      sha256 "6a3dfa58cfe0740adac1c74d5fa5db31da151627d53c4ce1c3231fd0a71c7ce4"
      url "https://github.com/imfing/casterm/releases/download/v#{version}/casterm-aarch64-unknown-linux-musl.tar.gz"
    end
    on_intel do
      sha256 "19b3ae203d22562efb11b79ddc828a9b32bec810dcc2d81cac386bb4f9e42b66"
      url "https://github.com/imfing/casterm/releases/download/v#{version}/casterm-x86_64-unknown-linux-musl.tar.gz"
    end
  end

  name "casterm"
  desc "Run your local shell in a browser tab"
  homepage "https://github.com/imfing/casterm"

  binary "casterm"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/casterm"]
    end
  end
end
