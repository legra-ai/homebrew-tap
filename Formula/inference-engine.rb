class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.6/inference-engine-aarch64-apple-darwin.zip"
      sha256 "c3463c94d7aae29e7b313c026c7ef0602b524197a5a698cc3d162c59237aa5ff"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.6/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "dc0d185a29c83403263acf74d2af8133d246e13960c3828f77e5973666ed7a0f"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.6/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "c2ceb8b8bdb698a6de4e1eae7cda3579817ca81d17437f26ee86a70880b1d365"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
