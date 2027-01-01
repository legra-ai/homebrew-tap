class OwlProfileValidator < Formula
  desc "Find out which OWL 2 profiles an ontology fits"
  homepage "https://legra-ai.github.io/owl-profile-validator/command-line/"
  version "0.0.51"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.51/owl-profile-validator-aarch64-apple-darwin.zip"
      sha256 "64c5a470cfbb1cf7c5f19e90592f2ce476404857b6a6de402dff0252473d523c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.51/owl-profile-validator-aarch64-unknown-linux-gnu.zip"
      sha256 "a92b6db168ecd34e0c6d58f410e003142ba9fc2b044676798f5e86152c24340b"
    end
    on_intel do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.51/owl-profile-validator-x86_64-unknown-linux-gnu.zip"
      sha256 "47378b4a2acd4b81ce5613e5e4e35227e813d5495ee053efb6b1279661b24827"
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
