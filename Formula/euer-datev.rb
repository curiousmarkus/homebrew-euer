class EuerDatev < Formula
  include Language::Python::Virtualenv

  desc "DATEV-kompatibler Export (EXTF 700) für euer"
  homepage "https://euer-buchhaltung.de/datev"
  url "https://files.pythonhosted.org/packages/4b/14/c8803cef60feabb63c2628aa292fbcb5c09230eb87c6000628fc968543c1/euer_datev-0.6.0.tar.gz"
  sha256 "3dfb54fa7c494d390a7c3ad4b8ae7d34ba787b7968e506e9721920c546278960"
  license :cannot_represent

  depends_on "python"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/euer-datev --version")
    assert_match "[datev]", shell_output("#{bin}/euer-datev init-skr --skr 03")
  end
end
