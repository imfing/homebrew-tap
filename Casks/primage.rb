cask "primage" do
  version "0.3.0"

  on_macos do
    on_arm do
      sha256 "4a54afdb0e7edb3d7bcb7ed10a6e34fcc7818c4243fe69541e9044b0399557a0"
      url "https://github.com/imfing/primage/releases/download/v#{version}/primage-aarch64-apple-darwin.tar.gz"
    end
    on_intel do
      sha256 "274e6947c5be5861a2d87837aa609db3c1d557a22c4c5c872e3aa3de4fee770d"
      url "https://github.com/imfing/primage/releases/download/v#{version}/primage-x86_64-apple-darwin.tar.gz"
    end
  end

  on_linux do
    on_arm do
      sha256 "a262979999948a8008e0ee4d63322882576e92a39b63d94e8fc6290c692f5fcb"
      url "https://github.com/imfing/primage/releases/download/v#{version}/primage-aarch64-unknown-linux-gnu.tar.gz"
    end
    on_intel do
      sha256 "85ae18bb5918bb8b4e2656509a2c55f3b3266dbbdb72e91f90c6e07e9ad2deea"
      url "https://github.com/imfing/primage/releases/download/v#{version}/primage-x86_64-unknown-linux-gnu.tar.gz"
    end
  end

  name "primage"
  desc "A fast CLI for compressing and converting images"
  homepage "https://github.com/imfing/primage"

  binary "primage"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/primage"]
    end
  end
end
