class Lmsdeck < Formula
  desc "Terminal model manager for LM Studio"
  homepage "https://github.com/ecoopnet/lmsdeck"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ecoopnet/lmsdeck/releases/download/v0.3.0/lmsdeck-0.3.0-darwin-arm64.tar.gz"
      sha256 "80033695e46c036d6d94c8598f66eb4bd2efccdc1354351668459e03b0e5e49f"
    end
    on_intel do
      url "https://github.com/ecoopnet/lmsdeck/releases/download/v0.3.0/lmsdeck-0.3.0-darwin-x64.tar.gz"
      sha256 "5cde2b4450ae82fe8c3e998b3487552563da2db62c15b2474d30c9ba9433bb29"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ecoopnet/lmsdeck/releases/download/v0.3.0/lmsdeck-0.3.0-linux-arm64.tar.gz"
      sha256 "3cdaabb92b075fa2312040aa47f03aeaa23bea23a2f544c6c946db912b87ebf0"
    end
    on_intel do
      url "https://github.com/ecoopnet/lmsdeck/releases/download/v0.3.0/lmsdeck-0.3.0-linux-x64.tar.gz"
      sha256 "68e7ad8d01a3e62521850a0c1ae8c7a5157414ee72d8926d0dc6a37636a88b86"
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
