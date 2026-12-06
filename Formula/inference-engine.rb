class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.0-alpha.24"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.24/inference-engine-aarch64-apple-darwin.zip"
      sha256 "45dcc62e9884fd541406c0637479ea2ea9671bf92a1f923efe91c56955ad068f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.24/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "d287d90990c1065c09e3952ec72e1aa949c73324a2bdce1052793ef7a6dbc890"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.24/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "adfd6bd545f3733481ab07e6c7caa9026978b8952066a72b48d9032f9473324a"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
