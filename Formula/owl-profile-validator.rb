class OwlProfileValidator < Formula
  desc "Find out which OWL 2 profiles an ontology fits"
  homepage "https://legra-ai.github.io/owl-profile-validator/command-line/"
  version "0.0.36"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.36/owl-profile-validator-aarch64-apple-darwin.zip"
      sha256 "1e84c5be01c3794f11638afdb1387e25ff58ecb7be308fc1185bb9ce6ee98129"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.36/owl-profile-validator-aarch64-unknown-linux-gnu.zip"
      sha256 "2ae6a0bacc1a2cd6b8a87355010b5da1556d449026c35d20d1c152a5e5f2e482"
    end
    on_intel do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.36/owl-profile-validator-x86_64-unknown-linux-gnu.zip"
      sha256 "283152f8fd3b1baa45d4bfa066d456059b1570105674c319ec5572204ad64fab"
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
