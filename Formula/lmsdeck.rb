class Lmsdeck < Formula
  desc "Terminal model manager for LM Studio"
  homepage "https://github.com/ecoopnet/lmsdeck"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ecoopnet/lmsdeck/releases/download/v0.2.1/lmsdeck-0.2.1-darwin-arm64.tar.gz"
      sha256 "48134587b6e81eb9b48aad95613206c38c87d9a33708aba60f2044eccc7ee491"
    end
    on_intel do
      url "https://github.com/ecoopnet/lmsdeck/releases/download/v0.2.1/lmsdeck-0.2.1-darwin-x64.tar.gz"
      sha256 "46ca9ecbc281e5f293a67e22abaa869a6fc6b3117b9a0b24a2a79d00115bdef1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ecoopnet/lmsdeck/releases/download/v0.2.1/lmsdeck-0.2.1-linux-arm64.tar.gz"
      sha256 "3f4b7fba9e8c1a03b0ee3a2b4c7c6e5de484edcacd8b11126a1c7feb8fa10da8"
    end
    on_intel do
      url "https://github.com/ecoopnet/lmsdeck/releases/download/v0.2.1/lmsdeck-0.2.1-linux-x64.tar.gz"
      sha256 "1d064ca02dea4d5ea1bf9c04e47b01592e76fbbf8125b0bc218b73d63d7006a3"
    end
  end

  def install
    bin.install "lmsdeck"
    doc.install "THIRD-PARTY-NOTICES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lmsdeck --version")
    assert_path_exists doc/"THIRD-PARTY-NOTICES.txt"
  end
end
