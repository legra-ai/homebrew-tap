class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.86"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.86/inference-engine-aarch64-apple-darwin.zip"
      sha256 "845d6f9db348fd5650dabcca579cdca53c6102735697c920ce962a192e57005a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.86/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "f2de4d886ad51523996cdbe7eed12ced450a0de39856176652d7237c007e3fa4"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.86/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "49ed70bc57a771a66f6de647ed8b5ef9af5c241cd06c13a3d01ce4cbc9a8f930"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
