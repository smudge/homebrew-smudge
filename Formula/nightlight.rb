class Nightlight < Formula
  desc "A CLI for configuring 'Night Shift' on macOS & Linux 🌕🌖🌗🌘"
  homepage "https://github.com/smudge/nightlight"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/smudge/nightlight/releases/download/v1.2.0/nightlight-v1.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "343677ec83f380eb4ad1197b86f2e973e95438041cd32be7dc2c241875aad20b"
    end
    on_intel do
      url "https://github.com/smudge/nightlight/releases/download/v1.2.0/nightlight-v1.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "83b44e8aa25aa204d6b408fada948a40da26892b5f52966f199d171cdc8ddaa5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/smudge/nightlight/releases/download/v1.2.0/nightlight-v1.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "55a19ca3c09f8e542e8ffa8128b76f02ce74483f7888ca37c0aef9c3737524d0"
    end
    on_intel do
      url "https://github.com/smudge/nightlight/releases/download/v1.2.0/nightlight-v1.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b61575103c88b66cde841639190988077b874453e22361a1fcce90b83fab2655"
    end
  end

  def install
    bin.install "nightlight"
  end

  test do
    assert_match "nightlight v#{version}", shell_output("#{bin}/nightlight --help")
  end
end
