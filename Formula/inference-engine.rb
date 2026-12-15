class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.1/inference-engine-aarch64-apple-darwin.zip"
      sha256 "f6f66f4caf43d3f4b732ad44f1a3607cb337b6831c9634c85ab3d3e4f1d8b0dd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.1/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "6ec4501871d4bd39224a89f490c4a3fae995459272845547d8e2b1254e9d81e3"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.1/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "f5fbd95fc317acf879a87b2d575501327e134f1223cdbbb1edf65c0ac0087fe9"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
