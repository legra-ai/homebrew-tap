class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.70"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.70/inference-engine-aarch64-apple-darwin.zip"
      sha256 "ebc1ac4718479e24b09605b2d1f3d42e44361e89f65ed2e20c74e6052457fc7b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.70/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "b8bf9b7c958c3a070b663d7b8d58bf027275d557549d787b8aa653374b641a70"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.70/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "cfda7c1b7c787c0cc71648c5cad6a01d42c9662040120d43fd4a3f4fdda41f7d"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
