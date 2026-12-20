class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.14"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.14/inference-engine-aarch64-apple-darwin.zip"
      sha256 "5d96b68651687289ca2213983dd64d0ceb9bf653cf7661231b450bb2816a7c52"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.14/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "9fe13cac6732abcb8910fd4d37bd6179f7e6f327ac6ee1eb4aa7cfb8c9a39242"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.14/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "e20536ec53791942e858282210506ab9c02d20f1422a0849745cbab726517b29"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
