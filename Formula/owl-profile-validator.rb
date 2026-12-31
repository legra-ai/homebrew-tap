class OwlProfileValidator < Formula
  desc "Find out which OWL 2 profiles an ontology fits"
  homepage "https://legra-ai.github.io/owl-profile-validator/command-line/"
  version "0.0.48"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.48/owl-profile-validator-aarch64-apple-darwin.zip"
      sha256 "34b8f1bf5135378fabbadbb3877d00da8e85c7d7e58a34803bf489dc8f080f6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.48/owl-profile-validator-aarch64-unknown-linux-gnu.zip"
      sha256 "bf06d22c8295bd0e8c1bf49d2d3575c8f71776a9e31af7b3786da98cbd62e6ec"
    end
    on_intel do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.48/owl-profile-validator-x86_64-unknown-linux-gnu.zip"
      sha256 "c6396455fd0ccad9f18ae45e5f7ad29045c61edaec91b06f0d04c7c9f00d5589"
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
