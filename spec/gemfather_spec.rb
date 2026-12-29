require "fileutils"
require "tmpdir"

RSpec.describe Gemfather::Cli::Runner do
  describe "run" do
    subject { described_class.new(settings_builder: settings_builder).call }

    let(:settings_builder) { instance_double("Gemfather::Cli::SettingsBuilder") }
    let(:gem_name) { "new_gem" }
    let(:settings_mock) do
      {
        name: gem_name,
        summary: "new_summary",
        description: "new_description",
        homepage: "new_homepage",
        linter: "Rubocop",
        test: "RSpec",
        ci: "github",
        makefile: true,
        coc: true,
        debugger: "IRB"
      }
    end
    before do
      allow(settings_builder).to receive(:call).and_return(settings_mock)
    end

    around do |example|
      Dir.mktmpdir do |dir|
        Dir.chdir(dir) { example.run }
      end
    end

    it "adds Zeitwerk to the generated gem's runtime dependencies" do
      subject

      spec = Gem::Specification.load("new_gem/new_gem.gemspec")
      expect(spec.runtime_dependencies.map(&:name)).to include("zeitwerk")
    end

    it "autoloads a class in the generated namespace" do
      subject

      File.write("new_gem/lib/new_gem/example.rb", "class NewGem::Example; end")
      expect(system(RbConfig.ruby, "-Inew_gem/lib", "-rnew_gem", "-e", "NewGem::Example")).to be(true)
    end

    context "when the gem name contains a hyphen" do
      let(:gem_name) { "nested-example" }

      it "autoloads classes under the nested namespace" do
        subject

        File.write("nested-example/lib/nested/example/item.rb", "class Nested::Example::Item; end")
        expect(system(RbConfig.ruby, "-Inested-example/lib", "-rnested/example", "-e", "Nested::Example::Item")).to be(true)
      end
    end
  end
end
