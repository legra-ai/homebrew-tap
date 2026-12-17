class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.9"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.9/inference-engine-aarch64-apple-darwin.zip"
      sha256 "2c7762d5eb4b70ed686ec83013371d3cf6ca53b660d47014e9f3bc32e46e5598"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.9/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "3f945cd921f5257bc0195cc5369a27a3890db18538838962c479c2b8e9f39c91"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.9/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "a6e3c87f1286b4789d75a54201f752ee3bfdd27aef2115e4a61bb420c112ed32"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
