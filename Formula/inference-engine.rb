class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.0-alpha.31"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.31/inference-engine-aarch64-apple-darwin.zip"
      sha256 "7e3c0e0a2b4cbe16f7ba70105b9384ea4da2d7527e4cd01ff93f48560e6f5ecf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.31/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "6b29eb284390e25b7cb2e350fa8cf584f3dbfdf0ef1c7017ae4c0ac5c9a7859e"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.31/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "197ffd6bb5ca23626a5455f35ed4f0faabe539eeeb45ad0f2ef3559eb6e48d14"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
