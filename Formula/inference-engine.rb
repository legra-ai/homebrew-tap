class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.63"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.63/inference-engine-aarch64-apple-darwin.zip"
      sha256 "3814fca87b5f3940384728ac9506c5e5c7bbebe0fc3e7f882adb8f29d6befbd4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.63/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "aae416e5dd5d5470b58164541486402bbc88c07adb9d74ac2516cbdadf46a9ec"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.63/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "f76ab978f882c79fcf9562cec6fd9122bfdf081b56e6400c5e3f69d36bd3a4e3"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
