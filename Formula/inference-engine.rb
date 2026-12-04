class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.0-alpha.18"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.18/inference-engine-aarch64-apple-darwin.zip"
      sha256 "8ccb217c8b8d02b16a992d2256971fd186833f339bd705db0b1b63b7b18d8e2c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.18/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "c56c20717c4750e811e33a399a351d0a228197043d0b8531ce92590bca6dc9cf"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.18/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "d28841f9e6fabbcb87ac0530689b11f27a8290f5cacfcb2e1522197719e5caa0"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
