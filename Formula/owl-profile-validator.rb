class OwlProfileValidator < Formula
  desc "Find out which OWL 2 profiles an ontology fits"
  homepage "https://legra-ai.github.io/owl-profile-validator/command-line/"
  version "0.0.46"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.46/owl-profile-validator-aarch64-apple-darwin.zip"
      sha256 "8e2671aa30d919a076e7ebb60f794f9c837ea9c37ab6f49ce120dec2aa7b5a42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.46/owl-profile-validator-aarch64-unknown-linux-gnu.zip"
      sha256 "e3641e8e4702ed57c0252d408efffe30d7b84d806e99f07149d745803e353c93"
    end
    on_intel do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.46/owl-profile-validator-x86_64-unknown-linux-gnu.zip"
      sha256 "a8bdea6a54aa979b701b157159115bee2b2f57057224f4364e42f3a3035cb31a"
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
