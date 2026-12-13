class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.0-alpha.36"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.36/inference-engine-aarch64-apple-darwin.zip"
      sha256 "60b3b49153e3fe673b812425364e6f01e8ea47444641d785076c2d1928365add"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.36/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "2aa87123ea5193e223e75a756a2e18ab85e612b1a869971746a90163908a2432"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.0-alpha.36/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "d6377a79eb49c79afa8e6c4a1e00c7c3767be1316d2b55060ac2abb96d374776"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
