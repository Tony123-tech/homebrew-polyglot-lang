class PolyglotLang < Formula
  desc "Rust-like language with multiple backends"
  homepage "https://github.com/Tony123-tech/Polyglot-lang"
  url "https://github.com/Tony123-tech/Polyglot-lang/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "33cd0e1c42f1a7176a5f1b9ecb3a386be5d5fe3b6ce29c762b975b557f880482"
  license "MIT"

  depends_on "python@3.14"
  depends_on "rust"

  def install
    libexec.install Dir["*"]
    python = Formula["python@3.14"].opt_bin / "python3.14"
    (bin/"polyglot").write_env_script python, [libexec/"main.py"], PYTHONPATH: libexec
  end

  test do
    (testpath/"hello.poly").write <<~POLY
      print("hello brew")
    POLY
    system bin/"polyglot", "run", "hello.poly"
  end
end

