class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.0-alpha.35"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.35/inference-engine-aarch64-apple-darwin.zip"
      sha256 "20119817c50146a62be10e66e9c5f7aae772fd5260f09d0df5b120e0777e8abe"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.35/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "7f6f4e07e12046027c43db34e6d030a3db80504a24e985ce6e190e6c4fc7700e"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.35/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "a77bd679ed72bb106de1a0bfcc1691118a1c049e8b9291c2ff7bc1c531ecf4a4"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
