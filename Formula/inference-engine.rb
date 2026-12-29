class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.99"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.99/inference-engine-aarch64-apple-darwin.zip"
      sha256 "cd0c61ab79f02a560d2bba9c4ca1dbe2a1ee27be18365cb55ac41122263c9b34"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.99/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "13af45f957cfa0281c7d2ada64576268fcc51b8548cbb93e8f8e4373c9c7a645"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.99/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "f8e100947bd3f05ba82d0c76a9f1f87ed3c2ef1aaa1259bdf37eb3cae6430774"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
