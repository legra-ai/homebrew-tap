class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.132"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.132/inference-engine-aarch64-apple-darwin.zip"
      sha256 "e4bea0263f681baac195a9706114c54915c4757c6f6afe924893c93ea9d260f0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.132/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "cfc153bc664c1c76f761f53ce2dfda0432c7a28b35ac4c9809bfe9b797f251bb"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.132/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "ea28e30934c38e9edee086965f3306818cddf0cd3a9516b0ef4155ee9abed45c"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
