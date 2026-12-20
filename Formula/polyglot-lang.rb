class PolyglotLang < Formula
  desc "Rust-like language with multiple backends"
  homepage "https://github.com/Tony123-tech/Polyglot-lang"
  url "https://github.com/Tony123-tech/Polyglot-lang/archive/refs/tags/v0.5.0.tar.gz"
  license "MIT"

  depends_on "python@3.14"
  depends_on "rust"

  def install
    libexec.install Dir["*"]
    (bin/"polyglot").write_env_script libexec/"main.py", PYTHONPATH: libexec
  end

  test do
    (testpath/"hello.poly").write <<~POLY
      print("hello brew")
    POLY
    system bin/"polyglot", "run", "hello.poly"
  end
end

