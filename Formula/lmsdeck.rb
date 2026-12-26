class Lmsdeck < Formula
  desc "Terminal model manager for LM Studio"
  homepage "https://github.com/ecoopnet/lmsdeck"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ecoopnet/lmsdeck/releases/download/v0.1.0/lmsdeck-0.1.0-darwin-arm64.tar.gz"
      sha256 "44fbff151eefc656cbd4e5eae40d2456b978cbd923c4ad456c4ec32e9176b020"
    end
    on_intel do
      url "https://github.com/ecoopnet/lmsdeck/releases/download/v0.1.0/lmsdeck-0.1.0-darwin-x64.tar.gz"
      sha256 "405c8f5853a17da565bfa6bb574af2b384bca25ed0c2fc441d1b6bb9a3b1630b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ecoopnet/lmsdeck/releases/download/v0.1.0/lmsdeck-0.1.0-linux-arm64.tar.gz"
      sha256 "a2f63b0657e1de3517dc41a6f985ac1db5124f68468d4a028ba6fa7ab08359f8"
    end
    on_intel do
      url "https://github.com/ecoopnet/lmsdeck/releases/download/v0.1.0/lmsdeck-0.1.0-linux-x64.tar.gz"
      sha256 "871bf0746b95ebc74ec67fd8a6d7528737fd0c15c103ac0c74fca511889b14a2"
    end
  end

  def install
    bin.install "lmsdeck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lmsdeck --version")
  end
end
