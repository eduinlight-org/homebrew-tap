class Sddvault < Formula
  desc "Command-line tool for SDD Vault, the hosted store for Spec Driven Development"
  homepage "https://sddvault.com"
  version "1.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://get.sddvault.com/releases/1.7.0/sddvault-1.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "9989efea74d81e024e38c31e6bf5a62077e728e62216a95e284b4b41e75a2fdb"
    end
    on_intel do
      url "https://get.sddvault.com/releases/1.7.0/sddvault-1.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "8cfe8997d995e07e870399ed0e528cf48b569f4af24a876d2950b503cbade172"
    end
  end

  on_linux do
    on_arm do
      url "https://get.sddvault.com/releases/1.7.0/sddvault-1.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "18bf967fa0f4eed776907faa3edea4192b4a8efba19779616c023a5ec8de6bed"
    end
    on_intel do
      url "https://get.sddvault.com/releases/1.7.0/sddvault-1.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fd6cd22ae7f570aee3a77c47bbaa9bc5948cc61c2f2ca98526f28614cc4a711e"
    end
  end

  def install
    bin.install "sddvault"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sddvault --version")
  end
end
