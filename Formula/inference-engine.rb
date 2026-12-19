class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.13"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.13/inference-engine-aarch64-apple-darwin.zip"
      sha256 "2cf0d75b98010ef3e683ed4a8a710f15433eb0b75b1a686993f6179e93e56ead"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.13/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "588178d6de07f7a7fb0402b07b467ca6740410bae9a9e4ea0e8cf09db8206fab"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.13/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "be87d98f1dfffd0eb79d1db5d92913bec3cd2c61326b782fc7820a1c93883d8f"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
