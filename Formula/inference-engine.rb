class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.92"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.92/inference-engine-aarch64-apple-darwin.zip"
      sha256 "657eb807119f97be6f6c7c95fe6c71b5c18ee853ab49fc8523868749c7612cb1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.92/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "4a9e88ed0499991f0c2c854557bcbecd69d589bc05945521e9737583f0775830"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.92/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "9b787c57a7417378240eb3ca81279f5a417115edfe2394c26cb47b0bd0ec5f44"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
