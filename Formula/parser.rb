class Parser < Formula
  desc "Turns ugly programming books into beautiful ones: PDF, HTML and Markdown"
  homepage "https://paradoxica.co.uk/parser/"
  url "https://github.com/Labern/parser/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "54e509d4a60a79d660cc664a4bd5ccc45d58759b05abf5db8613cb93c38275ca"

  bottle do
    root_url "https://github.com/Labern/homebrew-tap/releases/download/parser-1.0.0"
    sha256 cellar: :any, arm64_sequoia: "e71831fa9ca13fbcc89682344750636d8a9871b8be7b2a8eb4c293bd4e45843b"
    sha256 cellar: :any, arm64_linux:   "f33cc41a36bb7717de81585020adf8ca11892aacaa4f98dc70ac0bd5a2b8ca5d"
    sha256 cellar: :any, x86_64_linux:  "ff532f1b1abb3d7250a8841dd953afcd757b73548f11266f76be6e7a084e0408"
  end

  depends_on "clang-format"
  depends_on "python@3.15"

  # PyMuPDF's own build, at the version Parser++ is tested with.
  resource "pymupdf" do
    on_macos do
      on_arm do
        url "https://files.pythonhosted.org/packages/fa/01/3591f781b417b382a8487a2356e927acfe858b1043bab0ec47f6805bb109/pymupdf-1.28.2-cp310-abi3-macosx_11_0_arm64.whl"
        sha256 "7113846b35dbf0a033f088e4f4fb543dabeb4b0b12c112966a1ca1ee2d5eacae"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/b4/51/550c9a75c4ff3245cb4ecb7bb95cbe2ab7374230b8e2b7a1f7259444150b/pymupdf-1.28.2-cp310-abi3-macosx_10_15_x86_64.whl"
        sha256 "5fc315b425ff1f7afdd1ea2f348205cb19b806767daae7ce4d64115799c2bae1"
      end
    end
    on_linux do
      on_arm do
        url "https://files.pythonhosted.org/packages/d2/86/4a68f080b71b46802178346af46486e1697508e760855ff5f3b218a6dff7/pymupdf-1.28.2-cp310-abi3-manylinux_2_28_aarch64.whl"
        sha256 "3050a233dde1211efe89ada74e2add6238436434159f46097a1423aad2842545"
      end
      on_intel do
        url "https://files.pythonhosted.org/packages/c7/06/dace3e27af26690cb20bead80dbac42941b0841eb689b8aabbd67dde16f0/pymupdf-1.28.2-cp310-abi3-manylinux_2_28_x86_64.whl"
        sha256 "397d6715c1f0df7548a92d0afd8ce370fc48fa47aeefac16be2bc04a16a8227f"
      end
    end
  end

  resource "pygments" do
    url "https://files.pythonhosted.org/packages/1e/69/7571ad1e4f4bc84a53d917d18e4cf0b75c2c71b2ee5baeb44637a91c47f6/pygments-2.21.1-py3-none-any.whl"
    sha256 "25abec17e464ad42ce80606a0f2f9d9097c59868e168ec41f28620c1d74f15e6"
  end

  def install
    python = Formula["python@3.15"].opt_bin/"python3.15"
    libexec.install "parser.py", "fonts"
    resources.each do |r|
      wheel = buildpath/r.downloader.basename
      cp r.cached_download, wheel
      system python, "-m", "pip", "install", "--no-deps", "--no-index", "--no-compile",
                     "--target", libexec/"lib", wheel
    end
    (bin/"parser").write <<~SH
      #!/bin/sh
      PATH="#{Formula["clang-format"].opt_bin}:$PATH" PYTHONPATH="#{libexec}/lib" PYTHONDONTWRITEBYTECODE=1 exec "#{python}" "#{libexec}/parser.py" "$@"
    SH
  end

  test do
    (testpath/"make.py").write <<~PY
      import pymupdf
      book = pymupdf.open()
      page = book.new_page()
      page.insert_text((50, 80), "A loop, in prose.", fontname="tiro")
      page.insert_text((70, 110), "for(int i=0;i<3;++i) x+=i;", fontname="cour")
      book.save("book.pdf")
    PY
    with_env(PYTHONPATH: libexec/"lib") { system Formula["python@3.15"].opt_bin/"python3.15", "make.py" }
    system bin/"parser", "book.pdf"
    assert_path_exists testpath/"book/dark/book.pdf"
    assert_match "for (int i = 0; i < 3; ++i)", (testpath/"book/light/book.md").read
  end
end
