class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.51"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.51/inference-engine-aarch64-apple-darwin.zip"
      sha256 "43cdc5aea449cf8a4b5b441e6d271b3eaf3d7b4a00846f9098f6677048a64166"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.51/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "d776247521ec9ef3971ca8f5943cf401c3f269ba54393c35605cb3d739227cb3"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.51/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "7e2d39542e949e93ff9f3e2217d8405d291d47ed9acedd2d5efe88b336217f5a"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
