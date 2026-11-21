class Sddvault < Formula
  desc "Command-line tool for SDD Vault, the hosted store for Spec Driven Development"
  homepage "https://sddvault.com"
  version "1.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://get.sddvault.com/releases/1.5.1/sddvault-1.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "5a3f0c380a4a6b5d599ac7839755df8795da294699849d936831a57e03242512"
    end
    on_intel do
      url "https://get.sddvault.com/releases/1.5.1/sddvault-1.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "2529f80785b6f83e2195328d4f69e147e17c572e95838adc5a120217bca46887"
    end
  end

  on_linux do
    on_arm do
      url "https://get.sddvault.com/releases/1.5.1/sddvault-1.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dd69fa3d076764380edac0709b5199c2c19454260e3c24e9cea5e580649a3506"
    end
    on_intel do
      url "https://get.sddvault.com/releases/1.5.1/sddvault-1.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c42cc68c89c61e9781abb947e1d875a335608cbfa8308c92d722eae6cac3f387"
    end
  end

  def install
    bin.install "sddvault"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sddvault --version")
  end
end
