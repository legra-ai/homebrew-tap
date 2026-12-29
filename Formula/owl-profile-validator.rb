class OwlProfileValidator < Formula
  desc "Find out which OWL 2 profiles an ontology fits"
  homepage "https://legra-ai.github.io/owl-profile-validator/command-line/"
  version "0.0.38"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.38/owl-profile-validator-aarch64-apple-darwin.zip"
      sha256 "94b78072927d0fecc87207e77cde7d74573ffda5dd37a3e37dbcfaf3b28e5810"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.38/owl-profile-validator-aarch64-unknown-linux-gnu.zip"
      sha256 "debc6478ca35e46bd49d129702d6788ea6a6903396fbf29c3c412f879d494861"
    end
    on_intel do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.38/owl-profile-validator-x86_64-unknown-linux-gnu.zip"
      sha256 "b6158ad26a0bf2b8b2683effb74469f28afd2ee4a382129d6a01db18b6e61ee0"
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
