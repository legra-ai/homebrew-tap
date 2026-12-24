class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.56"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.56/inference-engine-aarch64-apple-darwin.zip"
      sha256 "8594e69e759527d42b8077ddc15d6af2204e7dd3783d47703971d1fca9a405f8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.56/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "6f83e24872b8f4b8e9b4da2ded1d0990e2ad2ef8c5fc78e6ae498ce14a54ac60"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.56/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "3d16238b7a8001242a574e20823a61fa9b70d74b15e50a8f9ad5287aaef0b0a5"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
