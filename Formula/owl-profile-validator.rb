class OwlProfileValidator < Formula
  desc "Find out which OWL 2 profiles an ontology fits"
  homepage "https://legra-ai.github.io/owl-profile-validator/command-line/"
  version "0.0.49"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.49/owl-profile-validator-aarch64-apple-darwin.zip"
      sha256 "b0474f817cfef211fe987ba8afd2572c9b556e9db443e7453f0acd058f4ac666"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.49/owl-profile-validator-aarch64-unknown-linux-gnu.zip"
      sha256 "d04c7126a4653c455b5b7f8e76b4f860d2ae5295aad703d615adbf13c787261a"
    end
    on_intel do
      url "https://github.com/legra-ai/owl-profile-validator/releases/download/v0.0.49/owl-profile-validator-x86_64-unknown-linux-gnu.zip"
      sha256 "4cb72bdfe74f484b7e5e3ca2e5c0b7fe5486c8e461e2a662a462dd426d5c84a0"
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
