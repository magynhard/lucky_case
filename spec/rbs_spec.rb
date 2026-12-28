require 'spec_helper'
require 'json'
require 'open3'
require 'lucky_case'

RSpec.describe 'RBS type signatures' do
  let(:root_dir) { File.expand_path('..', __dir__) }
  let(:sig_dir) { File.join(root_dir, 'sig') }
  let(:opt_dir) { File.join(root_dir, 'sig-optional') }

  def run_unbundled(cmd)
    if defined?(Bundler) && Bundler.respond_to?(:with_unbundled_env)
      Bundler.with_unbundled_env { Open3.capture3(*cmd) }
    else
      Open3.capture3(*cmd)
    end
  end

  def inspect_rbs(paths)
    script = <<~RUBY
      require 'json'
      require 'rbs'
      paths = JSON.parse(ARGV[0])
      loader = RBS::EnvironmentLoader.new
      paths.each { |p| loader.add(path: Pathname(p)) }
      env = RBS::Environment.from_loader(loader).resolve_type_names
      builder = RBS::DefinitionBuilder.new(env: env)
      lc_type = RBS::TypeName.new(name: :LuckyCase, namespace: RBS::Namespace.root)
      lc_singleton = builder.build_singleton(lc_type)
      str_type = RBS::TypeName.new(name: :String, namespace: RBS::Namespace.root)
      str_instance = builder.build_instance(str_type)
      consts = %i[VERSION CASES FORMATS].select do |c|
        env.constant_decls.key?(RBS::TypeName.new(name: c, namespace: lc_type.to_namespace))
      end
      classes = %i[InvalidCaseError InvalidConstantError].select do |c|
        env.class_decls.key?(RBS::TypeName.new(name: c, namespace: RBS::Namespace.root))
      end
      puts JSON.generate({
        lc_methods: lc_singleton.methods.keys.map(&:to_s),
        consts: consts.map(&:to_s),
        classes: classes.map(&:to_s),
        str_methods: str_instance.methods.keys.map(&:to_s)
      })
    RUBY

    stdout, stderr, status = run_unbundled(['ruby', '-rrbs', '-e', script, JSON.generate(paths)])
    expect(status.success?).to be(true), "RBS inspection failed: #{stderr}#{stdout}"
    JSON.parse(stdout)
  end

  it 'validates core sig/ without augmenting String' do
    stdout, stderr, status = run_unbundled(['rbs', '-I', sig_dir, 'validate'])
    expect(status.success?).to be(true), "rbs validate failed: #{stderr}#{stdout}"

    info = inspect_rbs([sig_dir])
    public_methods = (LuckyCase.singleton_methods(false) - %i[_case_match?]).map(&:to_s)
    public_methods.each do |method|
      expect(info['lc_methods']).to include(method), "Missing RBS signature for LuckyCase.#{method}"
    end

    expect(info['consts']).to match_array(%w[VERSION CASES FORMATS])
    expect(info['classes']).to match_array(%w[InvalidCaseError InvalidConstantError])
    expect(info['str_methods']).not_to include('snake_case')
    expect(info['str_methods']).not_to include('letter_case')
  end

  it 'validates sig/ + sig-optional/ and declares all 62 String methods' do
    stdout, stderr, status = run_unbundled(['rbs', '-I', sig_dir, '-I', opt_dir, 'validate'])
    expect(status.success?).to be(true), "rbs validate (with optional) failed: #{stderr}#{stdout}"

    info = inspect_rbs([sig_dir, opt_dir])
    string_rb = File.read(File.join(root_dir, 'lib/lucky_case/string.rb'))
    defined_methods = (string_rb.scan(/^\s*def\s+([a-zA-Z0-9_]+[?!]?)/).flatten - %w[set_self_value])
    expect(defined_methods.size).to eql(62)

    defined_methods.each do |method|
      expect(info['str_methods']).to include(method), "Missing RBS signature for String##{method}"
    end
  end
end
