class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.0-alpha.14"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.14/inference-engine-aarch64-apple-darwin.zip"
      sha256 "ecb230ebc554b99e874f21f6bf1f9137f0c91630ed408a1afc05a55c63d75ab2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.14/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "d35f756dbcbf2e806786edef5790c7db80d7c54a277ed313e08444306a87db5d"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.14/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "bb22cc50e2b356eb29916140979fb0608a3da2797a13fa0de402d8cdeae3623c"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
