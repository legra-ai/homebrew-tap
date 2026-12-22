class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.27"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.27/inference-engine-aarch64-apple-darwin.zip"
      sha256 "86e7f77796791b2a1450a701cca15910ac8ba3053f681e6669cf371e1e84750e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.27/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "a02f30563973968ac728207ce2cd79baad9654f5f426b6a3ab0cff252c3c60b4"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.27/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "b2074aa0cabceb0d965b94e43d89708eae577ff914a1f6e3c4987784e9c0a1fb"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
