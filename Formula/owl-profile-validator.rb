class OwlProfileValidator < Formula
  desc "Find out which OWL 2 profiles an ontology fits"
  homepage "https://legra-ai.github.io/owl-profile-validator/command-line/"
  version "0.0.43"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.43/owl-profile-validator-aarch64-apple-darwin.zip"
      sha256 "4fbad13983dd8f93c5ac7b05f8f277836b667a66e67d1501806955898898a2a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.43/owl-profile-validator-aarch64-unknown-linux-gnu.zip"
      sha256 "a8ce2774732db6df2442a21f820d8b1e0e3b55fdc29819eabdaca47ab24a2746"
    end
    on_intel do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.43/owl-profile-validator-x86_64-unknown-linux-gnu.zip"
      sha256 "0713c8d4f80088da343a754546b092f23066846da6dcb34ad92369fcc3942978"
    end
  end

  def install
    bin.install "owl-profile-validator"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/owl-profile-validator --version")
    (testpath/"o.ofn").write "Ontology(<http://example.org/o>)"
    assert_match "The ontology fits OWL 2 DL.", shell_output("#{bin}/owl-profile-validator o.ofn")
  end
end
