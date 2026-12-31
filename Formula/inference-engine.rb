class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.126"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.126/inference-engine-aarch64-apple-darwin.zip"
      sha256 "8decde5370ce9b20f160007c1d23a2ec873feffe89957d335dee49fcc11a065f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.126/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "c77d95931e6d624cb29f5c54270cfa7ad7def073836aa8f1c8c960a1cd243b15"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.126/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "5cbbbfbde1daadd5ef5753145daffffac2d79d167538d41d45d75eb176e947a2"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
