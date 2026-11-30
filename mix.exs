defmodule Kennitala.Mixfile do
  use Mix.Project

  def project do
    [
      app: :kennitala,
      version: "1.0.1",
      elixir: "~> 1.1",
      description: description(),
      package: package(),
      name: "Kennitala",
      source_url: "https://github.com/JonGretar/Kennitala.ex",
      homepage_url: "https://github.com/JonGretar/Kennitala.ex",
      docs: [extras: ["README.md", "CHANGELOG.md"]],
      deps: deps()
    ]
  end


  defp deps do
    [
      {:ex_doc, "~> 0.40.5", only: [:dev, :docs], runtime: false}
    ]
  end

  defp description do
    """
    Elixir library for validating and handling the Icelandic Kennitala identity number.
    """
  end

  defp package do
    [
      maintainers: ["Jón Grétar Borgþórsson"],
      licenses: ["MIT"],
      links: %{
        "GitHub": "https://github.com/JonGretar/Kennitala.ex",
        "Kennitala on Wikipedia": "https://en.wikipedia.org/wiki/Kennitala"
      }
    ]
  end
end
