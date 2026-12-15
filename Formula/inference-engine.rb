class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.2/inference-engine-aarch64-apple-darwin.zip"
      sha256 "b33076f63804f28ff0abd7df3c895a9cb8280c9f60cb83b63a10823ffb6292ad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.2/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "fc270b9ac67b911c6b9c935823d2e510d67ccb172c07e31712ece4b75efd0ab1"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.2/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "29bf1d8bf63c64f33b11dab09d25ba167718863f0acaaa0ea5c89db0f63488b4"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
