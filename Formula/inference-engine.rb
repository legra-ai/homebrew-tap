class InferenceEngine < Formula
  desc "Native RDF inference engine"
  homepage "https://legra-ai.github.io/inference-engine/"
  version "0.1.73"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.73/inference-engine-aarch64-apple-darwin.zip"
      sha256 "fc287cd0bc343840609e1a9987c873d1a14ce47a6b1827da4b7086eb17a66ac5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.73/inference-engine-x86_64-unknown-linux-gnu.zip"
      sha256 "4c8decd245628b55cbe7bfa87245ea64651fee385324989546644453876de61c"
    end
    on_arm do
      url "https://github.com/legra-ai/inference-engine/releases/download/v0.1.73/inference-engine-aarch64-unknown-linux-gnu.zip"
      sha256 "4c0aa915b99761b225481716113fe8a788f8dd5f4aec09f70be86f9a3730a133"
    end
  end

  def install
    bin.install "inference-engine"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inference-engine --version")
  end
end
