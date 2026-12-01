class Euer < Formula
  include Language::Python::Virtualenv

  desc "Lokale EÜR-Buchhaltung für Freelancer und Kleinunternehmer"
  homepage "https://github.com/curiousmarkus/euer"
  url "https://files.pythonhosted.org/packages/5e/58/7b9a23b9b5be8387e003ba1a21543e41ed0de3cbd17dfb340e7e3ba070b6/euer-0.17.0.tar.gz"
  sha256 "277baea6b0cf02df7c662e4051b87d0fb72695366c05b7ef5f8953292e7d2caf"
  license "AGPL-3.0-or-later"

  depends_on "python"

  # BEGIN AUTO-GENERATED PYTHON RESOURCES

  resource "et-xmlfile" do
    url "https://files.pythonhosted.org/packages/d3/38/af70d7ab1ae9d4da450eeec1fa3918940a5fafb9055e934af8d6eb0c2313/et_xmlfile-2.0.0.tar.gz"
    sha256 "dab3f4764309081ce75662649be815c4c9081e88f0837825f90fd28317d4da54"
  end

  resource "openpyxl" do
    url "https://files.pythonhosted.org/packages/3d/f9/88d94a75de065ea32619465d2f77b29a0469500e99012523b91cc4141cd1/openpyxl-3.1.5.tar.gz"
    sha256 "cf0e3cf56142039133628b5acffe8ef0c12bc902d2aadd3e0fe5878dc08d1050"
  end

  # END AUTO-GENERATED PYTHON RESOURCES

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/euer --version")

    database = testpath / "euer.db"
    output = testpath / "xlsx-output"
    system bin / "euer", "--db", database, "init", "--create", "--ignore-skill-version"
    system bin / "euer", "--db", database, "export", "--format", "xlsx", "--output", output, "--ignore-skill-version"
    assert_path_exists output / "EÜR_Ausgaben.xlsx"
  end
end
