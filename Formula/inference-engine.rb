class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.0-alpha.21"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.21/inference-engine-aarch64-apple-darwin.zip"
      sha256 "0c8858d05582ad8cef389894bcf6339bf2eb536c04f968ec54c3651f32e8cdf9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.21/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "10f3291b1c9f00442fe778243d629aa396b57c169d3ac8eb74ab68005421e864"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.21/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "655b997a41c7b3c103956ca0b0bc1feb7fd24d8a30546c062f5f106df270ee2e"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
