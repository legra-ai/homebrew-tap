class OwlProfileValidator < Formula
  desc "Find out which OWL 2 profiles an ontology fits"
  homepage "https://legra-ai.github.io/owl-profile-validator/command-line/"
  version "0.0.31"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.31/owl-profile-validator-aarch64-apple-darwin.zip"
      sha256 "c4e95b88ae2e0f62479ae33dfc8152b0f39036704e3589cd3eac323abbb4e865"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.31/owl-profile-validator-aarch64-unknown-linux-gnu.zip"
      sha256 "0bbc669e79c26698cc0327393086c64cdc3e0035deb6a1ae60f27a6fb9e2c99e"
    end
    on_intel do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.31/owl-profile-validator-x86_64-unknown-linux-gnu.zip"
      sha256 "6ff62e80d63bb579170fefa420bc7f36135c518b1ce2436c974563f4a927860d"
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
