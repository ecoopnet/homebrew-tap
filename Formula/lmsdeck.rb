class Lmsdeck < Formula
  desc "Terminal model manager for LM Studio"
  homepage "https://github.com/ecoopnet/lmsdeck"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ecoopnet/lmsdeck/releases/download/v0.2.0/lmsdeck-0.2.0-darwin-arm64.tar.gz"
      sha256 "830c91691380b07b4c78468df4f36cf6ddaeec3a3f29653ef894be5f1f801f91"
    end
    on_intel do
      url "https://github.com/ecoopnet/lmsdeck/releases/download/v0.2.0/lmsdeck-0.2.0-darwin-x64.tar.gz"
      sha256 "d9ec59ef73b7f0fe88b1e5e235a376221d9ca47e9dfcc260ca72604c6f5c9d0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ecoopnet/lmsdeck/releases/download/v0.2.0/lmsdeck-0.2.0-linux-arm64.tar.gz"
      sha256 "94b560f4feb2ad308ec93ebfa89ef89d6ad9aa0bb1b29697902c08e77cc2e702"
    end
    on_intel do
      url "https://github.com/ecoopnet/lmsdeck/releases/download/v0.2.0/lmsdeck-0.2.0-linux-x64.tar.gz"
      sha256 "77cc542acf1fe2dcdf5d3145418e22d1994db0ee91c9f81e78ac564983383d8c"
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
