class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.75"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.75/inference-engine-aarch64-apple-darwin.zip"
      sha256 "8d9d7223af27f1e9c1f46b177eefd2061f45f94baa244d48563e244d2646d5e3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.75/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "83cc5b66d8765976262eb97a09ff7b8703960f5b9f825e25e860c6393e858c21"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.75/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "45f4861955066089250592db8383cdd576d95131f7b060ead1fea1abc9f7d048"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
