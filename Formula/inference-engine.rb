class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.85"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.85/inference-engine-aarch64-apple-darwin.zip"
      sha256 "fe0dc9fd4b14f00420e3742778cf3582ca5697090480dbb9fe31188eb71a62c5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.85/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "a12f764bbdbde5c91490b713489a9b383ace83c17334d0f5ad4e7214a2e70669"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.85/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "3920a389ce329d0e69426867ddea011cd55727299031a08b7a401447e56fc779"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
