class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.12"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.12/inference-engine-aarch64-apple-darwin.zip"
      sha256 "233ea12d2f200cca420e6b3661017b9a29e95dde01763e094caa1a1cda9cc62c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.12/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "c58cbc952b2eabf5f76bd84fa0f46ec21e0a8c1fbfaaf7beac724b5419e069a2"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.12/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "116d79d236806f53a62bd4959bfab7cb2c3cee2bd3343659d2f7112f2ada671c"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
