class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.65"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.65/inference-engine-aarch64-apple-darwin.zip"
      sha256 "730fe0ee7dcd9286f7e7a1f6bdc9b12b2ce62d24731ef75e14e3387971bad1e8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.65/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "db219327d2c9affa373bb8cd9cc7b8526d6ec2fc4dce3df3902abf9013d392d3"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.65/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "0d05014bac002b0cbdb869a6bb5880cc70b306d71e4648122a30356cb050b758"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
