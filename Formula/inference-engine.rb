class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.0-alpha.15"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.15/inference-engine-aarch64-apple-darwin.zip"
      sha256 "d69505f4f1912eb564dd65b1f1a9f9d08af12175d50ab9c0d954099f21e5febf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.15/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "eecc51f5d7edef2c71eb7a0f2cfe09d24fc1c66b1a7439fa537130d0727221d9"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.15/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "45b87ad853d12411c769bbf0f85c649b33af0036736610929fbc99fc4a7ff089"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
