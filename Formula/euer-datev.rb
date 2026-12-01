class EuerDatev < Formula
  include Language::Python::Virtualenv

  desc "DATEV-kompatibler Export (EXTF 700) für euer"
  homepage "https://euer-buchhaltung.de/datev"
  url "https://files.pythonhosted.org/packages/b7/32/65bb6f71472875cb5907a07a98107cd95102c9ce883d590565a6d3a618e8/euer_datev-0.7.0.tar.gz"
  sha256 "df1eaa27de0ef20f9ed6888d23d06e455f2df4d8d3cbf1291482303189b4bdb5"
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
