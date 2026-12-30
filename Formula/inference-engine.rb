class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.110"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.110/inference-engine-aarch64-apple-darwin.zip"
      sha256 "296f5a8551495a9efba437d9c24a27747dd78a960c77ee2706cd79a4092187a4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.110/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "05edb22a8a011b7d7fb0a93122bd333819ce862ab7ef92c6ff77bf6b2bb98ad9"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.110/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "46da627c5c27a1b31d428fa8c41c7fd5f65420741667c8497db2cbe7e79db9be"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
