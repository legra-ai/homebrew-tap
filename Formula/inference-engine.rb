class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.78"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.78/inference-engine-aarch64-apple-darwin.zip"
      sha256 "396a7809deab79d9b64ba66e4425d26e123db24bc6071b4ccb6ec221c486cd82"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.78/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "5bb7b284e36dd2ac5394dcd00128715bafb2f4f4d95a9fce77c72a4c80fe80d1"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.78/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "467d8617b9640aafa596551034b330b95c30c022ea3f7c60694b3017fda00770"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
