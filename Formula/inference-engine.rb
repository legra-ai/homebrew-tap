class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.67"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.67/inference-engine-aarch64-apple-darwin.zip"
      sha256 "b279a2595dfb1f99066de695435c1ecea8a1cbe79d5fe424b5acf8250f16c203"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.67/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "d81ea204ff2ed49530f94533eb19c419f32ebbc47be306525c84101a43bc9d93"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.67/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "652138140a68481c8c38a8df633d4335c6ffdcd849042fdfa0a9d01ff145412c"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
