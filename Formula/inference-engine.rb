class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.81"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.81/inference-engine-aarch64-apple-darwin.zip"
      sha256 "ba252b53e1f093e0f7d5c152135f32608d072d94a12cd6ac965b05fafe6df548"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.81/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "5ad94482ae124930a462400474aa396d3ed73244668064c3512662b65216960c"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.81/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "53d52948ef81430d1d0ac66dc9a5327387b5b7e4377373161d8e06f8c591a218"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
