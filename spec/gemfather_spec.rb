require "fileutils"
require "open3"
require "tmpdir"
require "gemfather/cli/version"

RSpec.describe "gemfather flags" do
  def run_flag(flag)
    root = File.expand_path("..", __dir__)
    Dir.mktmpdir do |dir|
      out, err, status = Open3.capture3(
        RbConfig.ruby, "-I#{root}/lib", "#{root}/exe/gemfather", flag, chdir: dir
      )
      expect(status).to be_success, err
      expect(Dir.children(dir)).to be_empty
      out
    end
  end

  %w[-h --help].each do |flag|
    it "prints usage for #{flag} without prompting" do
      expect(run_flag(flag)).to include("Usage: gemfather", "--help", "--version")
    end
  end

  %w[-v --version].each do |flag|
    it "prints the gem version for #{flag} without prompting" do
      expect(run_flag(flag).strip).to eq("gemfather #{Gemfather::Cli::VERSION}")
    end
  end
end

RSpec.describe Gemfather::Cli::Runner do
  describe "run" do
    subject { described_class.new(settings_builder: settings_builder).call }

    let(:settings_builder) { instance_double("Gemfather::Cli::SettingsBuilder") }
    let(:settings_mock) do
      {
        name: "new_gem",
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

    it "runs successfuly" do
      subject

      expect(File).to exist("new_gem")
    end

    after do
      FileUtils.remove_dir("new_gem")
    end
  end
end
