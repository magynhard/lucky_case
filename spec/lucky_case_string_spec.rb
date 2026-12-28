require 'spec_helper'

RSpec.describe String do
  context 'Test Conversions' do
    it 'converts into several cases' do
      # require inside, to make not available in other tests but only here in this test case
      require 'lucky_case/string'
      expect("TestCase".snake_case).to eql('test_case')
      expect("TestCase".upper_snake_case).to eql('TEST_CASE')
      expect("test_case".pascal_case).to eql('TestCase')
      expect("test-case".camel_case).to eql('testCase')
      expect("TestCaseMore".dash_case).to eql('test-case-more')
      expect("TestCaseMore".upper_dash_case).to eql('TEST-CASE-MORE')
      expect("TestCaseMore".train_case).to eql('Test-Case-More')
      expect("TestCaseMore".upper_case).to eql('TESTCASEMORE')
      expect("TestCaseMore".lower_case).to eql('testcasemore')
      expect("TestCaseMore".swap_case).to eql('tESTcASEmORE')
      expect("Test-Case-More".swap_case).to eql('tEST_cASE_mORE')
      expect("test_Case-More".swap_case).to eql('TEST-cASE_mORE')
      expect("some".capital).to eql('Some')
    end
    it 'converts! into several cases' do
      # require inside, to make not available in other tests but only here in this test case
      require 'lucky_case/string'
      s = "TestCase"; s.snake_case!
      expect(s).to eql('test_case')
      s = "TestCase"; s.upper_snake_case!
      expect(s).to eql('TEST_CASE')
      s = "test_case"; s.pascal_case!
      expect(s).to eql('TestCase')
      s = "test-case"; s.camel_case!
      expect(s).to eql('testCase')
      s = "TestCaseMore"; s.dash_case!
      expect(s).to eql('test-case-more')
      s = "TestCaseMore"; s.upper_dash_case!
      expect(s).to eql('TEST-CASE-MORE')
      s = "TestCaseMore"; s.train_case!
      expect(s).to eql('Test-Case-More')
      s = "TestCaseMore"; s.upper_case!
      expect(s).to eql('TESTCASEMORE')
      s = "TestCaseMore"; s.lower_case!
      expect(s).to eql('testcasemore')
      s = "some"; s.capital!
      expect(s).to eql('Some')
      s = "some"; s.capitalize!
      expect(s).to eql('Some')
      s = "SoMe"; s.decapitalize!
      expect(s).to eql('soMe')
      s = "swap_it"; s.swap_case!
      expect(s).to eql('SWAP-IT')
      s = "SwapMore-Than_Him"; s.swap_case!
      expect(s).to eql('sWAPmORE_tHAN-hIM')
    end
    it 'constantizes' do
      # require inside, to make not available in other tests but only here in this test case
      require 'lucky_case/string'
      TestCaseString = 'salami'
      expect("TestCaseString".constantize).to eql('salami')
      module TestCaseModule end
      module TestCaseModule::SubModule end
      expect("TestCaseModule::SubModule".constantize).to eql(TestCaseModule::SubModule)
    end
    it 'detects cases' do
      # require inside, to make not available in other tests but only here in this test case
      require 'lucky_case/string'
      expect('snake_case_string'.letter_case).to eql(:snake_case)
      expect('UPPER_SNAKE_CASE_STRING'.letter_case).to eql(:upper_snake_case)
      expect('PascalCaseString'.letter_case).to eql(:pascal_case)
      expect('camelCaseString'.letter_case).to eql(:camel_case)
      expect('dash-case-string'.letter_case).to eql(:dash_case)
      expect('UPPER-DASH-CASE-STRING'.letter_case).to eql(:upper_dash_case)
      expect('Train-Case-String'.letter_case).to eql(:train_case)
      expect('mixed_Case-string'.letter_case).to eql(:mixed_case)
      expect('mi%&/xed_Case-string'.letter_case).to eql(nil)
    end
    it 'checks cases' do
      # require inside, to make not available in other tests but only here in this test case
      require 'lucky_case/string'
      expect('snake_case_string'.snake_case?).to eql(true)
      expect('UPPER_SNAKE_CASE_STRING'.upper_snake_case?).to eql(true)
      expect('PascalCaseString'.pascal_case?).to eql(true)
      expect('camelCaseString'.camel_case?).to eql(true)
      expect('dash-case-string'.dash_case?).to eql(true)
      expect('UPPER-DASH-CASE-STRING'.upper_dash_case?).to eql(true)
      expect('Train-Case-String'.train_case?).to eql(true)
      expect('mixed_Case-string'.mixed_case?).to eql(true)
    end
  end
end

#----------------------------------------------------------------------------------------------------

RSpec.describe String, '#valid_case_string?' do
  context 'check valid case strings: ' do
    it "recognizes valid case string 'snake_case'" do
      expect('snake_case'.valid_case_string?).to eql(true)
    end
    it "recognizes valid case string 'UPPER-DASH-CASE'" do
      expect('UPPER-DASH-CASE'.valid_case_string?).to eql(true)
    end
    it "recognizes valid case string 'word case string'" do
      expect('word case string'.valid_case_string?).to eql(true)
    end
    it "recognizes valid case string 'some Mixed-case_string'" do
      expect('some Mixed-case_string'.valid_case_string?).to eql(true)
    end
  end
  context 'check invalid case strings: ' do
    it "does not recognize invalid case string '4pple Cais'" do
      expect('4pple Cais'.valid_case_string?).to eql(false)
    end
    it "does not recognize invalid case string '$pecial'" do
      expect('$pecial'.valid_case_string?).to eql(false)
    end
    it "does not recognize invalid case string ')(§/$=)?'" do
      expect(')(§/$=)?'.valid_case_string?).to eql(false)
    end
  end
end

#----------------------------------------------------------------------------------------------------

RSpec.describe String, 'complete 62-method coverage' do
  before(:each) do
    require 'lucky_case/string'
  end

  it 'supports letter_case, lucky_case, letter_cases, and lucky_cases with allow_prefixed_underscores' do
    expect('_snake_case'.letter_case).to eql(:snake_case)
    expect('_snake_case'.letter_case(allow_prefixed_underscores: false)).to be_nil
    expect('_snake_case'.lucky_case).to eql(:snake_case)
    expect('_snake_case'.lucky_case(allow_prefixed_underscores: false)).to be_nil

    expect('_lotofcases'.letter_cases).to match_array(%i[snake_case dash_case camel_case word_case])
    expect('_lotofcases'.letter_cases(allow_prefixed_underscores: false)).to be_nil
    expect('_lotofcases'.lucky_cases).to match_array(%i[snake_case dash_case camel_case word_case])
    expect('_lotofcases'.lucky_cases(allow_prefixed_underscores: false)).to be_nil
    expect('$$$'.letter_cases).to be_nil
  end

  it 'supports convert_case and convert_case!' do
    expect('ExampleString'.convert_case(:snake_case)).to eql('example_string')
    expect('_ExampleString'.convert_case(:pascal_case, preserve_prefixed_underscores: false)).to eql('ExampleString')
    expect { 'ExampleString'.convert_case(:fantasia_case) }.to raise_error(InvalidCaseError)

    s = String.new('_ExampleString')
    s.convert_case!(:dash_case, preserve_prefixed_underscores: false)
    expect(s).to eql('example-string')
  end

  it 'supports upper_case? and lower_case?' do
    expect('HELLO'.upper_case?).to eql(true)
    expect('Hello'.upper_case?).to eql(false)
    expect('hello'.lower_case?).to eql(true)
    expect('Hello'.lower_case?).to eql(false)
  end

  it 'supports all converters and bang converters with preserve_prefixed_underscores' do
    expect('_TestCase'.snake_case(preserve_prefixed_underscores: false)).to eql('test_case')
    expect('_TestCase'.upper_snake_case(preserve_prefixed_underscores: false)).to eql('TEST_CASE')
    expect('_test_case'.pascal_case(preserve_prefixed_underscores: false)).to eql('TestCase')
    expect('_test-case'.camel_case(preserve_prefixed_underscores: false)).to eql('testCase')
    expect('_TestCase'.dash_case(preserve_prefixed_underscores: false)).to eql('test-case')
    expect('_TestCase'.upper_dash_case(preserve_prefixed_underscores: false)).to eql('TEST-CASE')
    expect('_TestCase'.train_case(preserve_prefixed_underscores: false)).to eql('Test-Case')
    expect('_TestCase'.word_case).to eql('_test case')
    expect('_TestCase'.word_case(preserve_prefixed_underscores: false)).to eql('test case')
    expect('_TestCase'.upper_word_case).to eql('_TEST CASE')
    expect('_TestCase'.upper_word_case(preserve_prefixed_underscores: false)).to eql('TEST CASE')
    expect('_TestCase'.capital_word_case).to eql('_Test Case')
    expect('_TestCase'.capital_word_case(preserve_prefixed_underscores: false)).to eql('Test Case')
    expect('_TestCase'.sentence_case).to eql('_Test case')
    expect('_TestCase'.sentence_case(preserve_prefixed_underscores: false)).to eql('Test case')

    s = String.new('TestCase'); s.word_case!; expect(s).to eql('test case')
    s = String.new('TestCase'); s.upper_word_case!; expect(s).to eql('TEST CASE')
    s = String.new('TestCase'); s.capital_word_case!; expect(s).to eql('Test Case')
    s = String.new('TestCase'); s.sentence_case!; expect(s).to eql('Test case')
  end

  it 'supports all checkers including allow_prefixed_underscores on mixed_case?' do
    checkers = {
      snake_case?: '_snake_case',
      upper_snake_case?: '_UPPER_SNAKE',
      pascal_case?: '_PascalCase',
      camel_case?: '_camelCase',
      dash_case?: '_dash-case',
      upper_dash_case?: '_UPPER-DASH',
      train_case?: '_Train-Case',
      word_case?: '_word case',
      upper_word_case?: '_UPPER WORD',
      capital_word_case?: '_Capital Word',
      sentence_case?: '_Sentence case',
      mixed_case?: '_mixed_Case'
    }

    checkers.each do |method, sample|
      expect(sample.public_send(method)).to eql(true)
      expect(sample.public_send(method, allow_prefixed_underscores: true)).to eql(true)
      expect(sample.public_send(method, allow_prefixed_underscores: false)).to eql(false)
    end
  end

  it 'supports mixed_case and mixed_case!' do
    res = '_example_string'.mixed_case
    expect(res).not_to eql('_example_string')
    expect(res.start_with?('_')).to eql(true)
    expect(res.mixed_case?).to eql(true)

    res_no_prefix = '_example_string'.mixed_case(preserve_prefixed_underscores: false)
    expect(res_no_prefix.start_with?('_')).to eql(false)
    expect(res_no_prefix.mixed_case?).to eql(true)

    s = String.new('example_string')
    s.mixed_case!
    expect(s).not_to eql('example_string')
    expect(s.mixed_case?).to eql(true)
  end

  it 'supports capital, capitalize, decapitalize, and capital predicates' do
    expect('example'.capitalize).to eql('Example')
    expect('_example'.capital(skip_prefixed_underscores: true)).to eql('_Example')
    expect('_example'.capitalize(skip_prefixed_underscores: true)).to eql('_Example')
    expect('_Example'.decapitalize(skip_prefixed_underscores: true)).to eql('_example')

    expect('Hello'.capital?).to eql(true)
    expect('hello'.capital?).to eql(false)
    expect('_Hello'.capital?(skip_prefixed_underscores: true)).to eql(true)
    expect('Hello'.capitalized?).to eql(true)
    expect('hello'.decapitalized?).to eql(true)
    expect('Hello'.decapitalized?).to eql(false)
    expect('_hello'.decapitalized?(skip_prefixed_underscores: true)).to eql(true)
    expect('hello'.not_capital?).to eql(true)
    expect('Hello'.not_capital?).to eql(false)
    expect('_hello'.not_capital?(skip_prefixed_underscores: true)).to eql(true)
  end

  it 'mutates strings safely with special regex replacement characters via replace' do
    s = String.new('a\\&b')
    s.upper_case!
    expect(s).to eql('A\\&B')
  end

  it 'supports swap_case with preserve_prefixed_underscores' do
    expect('_Example-Case'.swap_case).to eql('-eXAMPLE_cASE')
    expect('_Example-Case'.swap_case(preserve_prefixed_underscores: true)).to eql('_eXAMPLE_cASE')
  end

  it 'supports valid_case_string? with prefixed underscores and empty string' do
    expect('_snake_case'.valid_case_string?).to eql(true)
    expect(''.valid_case_string?).to eql(false)
  end
end