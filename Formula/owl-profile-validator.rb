class OwlProfileValidator < Formula
  desc "Find out which OWL 2 profiles an ontology fits"
  homepage "https://legra-ai.github.io/owl-profile-validator/command-line/"
  version "0.0.32"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.32/owl-profile-validator-aarch64-apple-darwin.zip"
      sha256 "64ba012cc188e75e20e3ad4dc728d91c9982fdfbd416f7b14edf1fc6abdf7443"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.32/owl-profile-validator-aarch64-unknown-linux-gnu.zip"
      sha256 "a5c14a5c17d259392074e263399f181ac7ec0ec130ad5b1bf014699025f66884"
    end
    on_intel do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.32/owl-profile-validator-x86_64-unknown-linux-gnu.zip"
      sha256 "a11f5fb9b078bd8f060b056e3681e056176654e707f3bf280402e8580d22bbac"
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
