class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.33"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.33/inference-engine-aarch64-apple-darwin.zip"
      sha256 "ea70837b1260bf7e6205ceccfb4ab5183c21a281ee1d685a5fd59f571c2766ba"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.33/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "e9ac6f2925432c8ad50c3b43c3e56289c57263b5722b70c9fd794df261b9c0c7"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.33/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "b86ef427209ce43fda14963b28e0aa92d7a0385e4c66343d37d8c1941af741b9"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
