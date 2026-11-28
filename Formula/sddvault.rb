class Sddvault < Formula
  desc "Command-line tool for SDD Vault, the hosted store for Spec Driven Development"
  homepage "https://sddvault.com"
  version "1.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://get.sddvault.com/releases/1.6.0/sddvault-1.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "de82a0e5b0b02d148513b203927fff6b7d585debde4b317478aefa9b4ff76e44"
    end
    on_intel do
      url "https://get.sddvault.com/releases/1.6.0/sddvault-1.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "57ccdf54a0e5dcf6d3e559542016f8184b87ecba0c8f26c7dc906c82797d6ef7"
    end
  end

  on_linux do
    on_arm do
      url "https://get.sddvault.com/releases/1.6.0/sddvault-1.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d446ce86d81cd9704c3517858f62b611dc657f778659685f4c66d2d318c859b1"
    end
    on_intel do
      url "https://get.sddvault.com/releases/1.6.0/sddvault-1.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0a4cb48f4835a0fb0f246fde65273f759dda2d35322d4a4fd7e8ad637df4f320"
    end
  end

  def install
    bin.install "sddvault"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sddvault --version")
  end
end
