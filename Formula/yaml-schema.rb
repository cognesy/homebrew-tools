class YamlSchema < Formula
  desc "Validate YAML documents against a YAML Schema"
  homepage "https://yaml-schema.net/"
  url "https://github.com/yaml-schema/yaml-schema/archive/refs/tags/v0.9.3.tar.gz"
  sha256 "70b1b61167c306bdfc9fce5475c62ffb39b13e46018f74d807395bbe03039727"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
    (bin / "ys").rename(bin / "yaml-schema-validator")
    bin.install_symlink "yaml-schema-validator" => "ysv"
  end

  test do
    assert_match "0.9.3", shell_output("#{bin}/yaml-schema-validator version")
    assert_match "0.9.3", shell_output("#{bin}/ysv version")

    (testpath / "schema.yaml").write <<~YAML
      type: object
      required:
        - name
      properties:
        name:
          type: string
    YAML

    (testpath / "document.yaml").write <<~YAML
      name: Homebrew
    YAML

    system bin / "yaml-schema-validator", "-f", testpath / "schema.yaml", testpath / "document.yaml"
  end
end
