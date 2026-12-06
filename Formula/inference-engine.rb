class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.0-alpha.23"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.23/inference-engine-aarch64-apple-darwin.zip"
      sha256 "ac554d97fbb9fd6d0a6bdcb4b2b43dca33209b5aa62ad80fcff73c2603bb8df2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.23/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "9bb4a909443cb0a9a18695f5e8cefae3774438a1efb6820db5476153425047df"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.23/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "296b6902be004a310ac3bce4d50626c16f9415604d4543ff2331c0a2eb52c7cb"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
