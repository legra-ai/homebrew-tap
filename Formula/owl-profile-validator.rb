class OwlProfileValidator < Formula
  desc "Find out which OWL 2 profiles an ontology fits"
  homepage "https://legra-ai.github.io/owl-profile-validator/command-line/"
  version "0.0.52"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.52/owl-profile-validator-aarch64-apple-darwin.zip"
      sha256 "0da07f7cc03a3dc4338e562333c77d7fabf32f654af2ce044da281d05b6dc6f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.52/owl-profile-validator-aarch64-unknown-linux-gnu.zip"
      sha256 "c2fd933d376ae2e167d9ab01d4d84474eee3551182d87021435948fe2c580dac"
    end
    on_intel do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.52/owl-profile-validator-x86_64-unknown-linux-gnu.zip"
      sha256 "9b0cb0fc145daa915f72d6e98234887291c402799329639b36d814c826662a3b"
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
