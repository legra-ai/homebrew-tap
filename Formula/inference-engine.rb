class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.52"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.52/inference-engine-aarch64-apple-darwin.zip"
      sha256 "9d50e5d4ac082636759484abad5f4e6044b12641db53cd3ba38347f6ebe6e930"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.52/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "70858785dfd481d680b160003ef2620f6aa854e4f8d7dad6238278cdd4696cc9"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.52/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "c6b7e8fdd73a31fcc3d0bf7cdd4e7f2066bdf10c73c1312f5610ca2da3d052ef"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
