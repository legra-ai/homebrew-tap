class OwlProfileValidator < Formula
  desc "Find out which OWL 2 profiles an ontology fits"
  homepage "https://legra-ai.github.io/owl-profile-validator/command-line/"
  version "0.0.45"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.45/owl-profile-validator-aarch64-apple-darwin.zip"
      sha256 "038f6ba17280a7472f2bb51a2a3073c0b5af77b847002aba936c1640edb4ab2a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.45/owl-profile-validator-aarch64-unknown-linux-gnu.zip"
      sha256 "ccbb260ff730ee351323f9041bfbbd75fa5381f71a2331146266542833836780"
    end
    on_intel do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.45/owl-profile-validator-x86_64-unknown-linux-gnu.zip"
      sha256 "4db966ca38b4432acd9c6abd4f8e2ba55008443124799b1174f01381faa7cccf"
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
