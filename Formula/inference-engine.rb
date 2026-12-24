class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.59"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.59/inference-engine-aarch64-apple-darwin.zip"
      sha256 "0aa025ed34a98704cb249e83bfb00b3e2315cdcb5dc99109ad0bec53ba1868e8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.59/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "a6ffe9a621957c41405403119b494b447c0f2dea573224bef5bf50f991f227d2"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.59/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "8904306217e307050e0f880aef0d3c899e5268d3ed41fa74d6da7b0be28c26cd"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
