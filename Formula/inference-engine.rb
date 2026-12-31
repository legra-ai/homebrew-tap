class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.131"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.131/inference-engine-aarch64-apple-darwin.zip"
      sha256 "804c6393573e5cbde93815fedc52973553b178384b788b091322448da1a07959"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.131/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "373171846ee66072644afcd69a88f03d7482644db042a0ef6767d3800f064745"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.131/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "05eea78c84b62185f24a2dca3109b34bedac392d8d1bbf1a9c5705226da9eedf"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
