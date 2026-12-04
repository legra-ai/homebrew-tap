class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.0-alpha.19"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.19/inference-engine-aarch64-apple-darwin.zip"
      sha256 "5850933b64c730cd7129317f504f1d90967e184a09e04ebad78baf6bf9f2c475"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.19/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "345f74caf7e670bd6c9984679b3de091ff1ce8fefd495b1a686ea5e3f29ab3db"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.19/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "d5dce394dc7526edefd2ca005aadfe2523a93d954dad6496e8b4cdfa925cee65"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
