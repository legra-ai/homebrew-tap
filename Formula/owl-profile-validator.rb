class OwlProfileValidator < Formula
  desc "Find out which OWL 2 profiles an ontology fits"
  homepage "https://legra-ai.github.io/owl-profile-validator/command-line/"
  version "0.0.35"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.35/owl-profile-validator-aarch64-apple-darwin.zip"
      sha256 "fed1a3c2cd67cd15d48564db5048e66a8fc767aeba3c6dcaebfea89c06e1f19f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.35/owl-profile-validator-aarch64-unknown-linux-gnu.zip"
      sha256 "0ba99198d8335d492020c055140a93bf3982956393444df1ec145825019295af"
    end
    on_intel do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.35/owl-profile-validator-x86_64-unknown-linux-gnu.zip"
      sha256 "371b5e0698d74d931813ee2d9f1b7743f2c9abae2d7c54197757f46c5f2b25dd"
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
