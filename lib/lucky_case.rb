require 'lucky_case/version'

require_relative 'custom_errors/invalid_case_error'
require_relative 'custom_errors/invalid_constant_error'


# LuckyCase
#
# Convert and detect various letter cases in strings
#

module LuckyCase

  CASES = {
      snake_case: /^[[:lower:]]{1}[[:lower:]_0-9]+$/,
      upper_snake_case: /^[[:upper:]]{1}[[:upper:]_0-9]+$/,
      pascal_case: /^[[:upper:]]{1}[[:upper:][:lower:]0-9]+$/,
      camel_case: /^[[:lower:]]{1}[[:upper:][:lower:]0-9]+$/,
      dash_case: /^([[:lower:]]){1}[[:lower:]\-0-9]*[[:lower:]0-9]+$/,
      upper_dash_case: /^([[:upper:]]){1}[[:upper:]\-0-9]*[[:upper:]0-9]+$/,
      train_case: /^([[:upper:]][[:lower:]0-9]*\-|[0-9]+\-)*([[:upper:]][[:lower:]0-9]*)$/,
      word_case: /^[[:lower:]]{1}[[:lower:] 0-9]+$/,
      upper_word_case: /^[[:upper:]]{1}[[:upper:] 0-9]+$/,
      capital_word_case: /^([[:upper:]][[:lower:]0-9]*\ |[0-9]+\ )*([[:upper:]][[:lower:]0-9]*)$/,
      sentence_case: /^[[:upper:]]{1}[[:lower:] 0-9]+$/,
      mixed_case: /^[[:upper:][:lower:]][[:upper:][:lower:]_\-0-9 ]*$/,
  }

  FORMATS = {
      capital: /^[[:upper:]]{1}.*$/,
      upper_case: /^[^[:lower:]]+$/,
      lower_case: /^[^[:upper:]]+$/,
  }

  # Get type of case of string (one key of LuckyCase.CASES)
  #
  # If more than one case matches, the first match wins.
  # Match prio is the order of the regex in LuckyCase.CASES
  #
  # If you want or need to know all cases, use plural version of this method
  #
  # If you want to check explicitly for one case, use its check method,
  # e.g. snake_case? for snake_case, etc...
  #
  # @example
  #   LuckyCase.case('snake_case_string')                             # => :snake_case
  #   LuckyCase.case('_snake_case', allow_prefixed_underscores: false) # => nil
  #   LuckyCase.case('invalid$string')                                # => nil
  #
  # @param [String] string
  # @param [Boolean] allow_prefixed_underscores
  # @return [Symbol,nil] symbol of type, nil if no match
  def self.case(string, allow_prefixed_underscores: true)
    s = if allow_prefixed_underscores
          cut_underscores_at_start string
        else
          string
        end
    CASES.each do |case_type, regex|
      if s =~ regex
        return case_type
      end
    end
    nil
  end

  # Get types of cases of string (keys of LuckyCase.CASES)
  #
  # @example
  #   LuckyCase.cases('validformultiple')                              # => [:snake_case, :camel_case, :dash_case, :word_case]
  #   LuckyCase.cases('_lotofcases', allow_prefixed_underscores: false) # => nil
  #   LuckyCase.cases('invalid$string')                                # => nil
  #
  # @param [String] string
  # @param [Boolean] allow_prefixed_underscores
  # @return [Array<Symbol>,nil] symbols of types, nil if no one matches
  def self.cases(string, allow_prefixed_underscores: true)
    s = if allow_prefixed_underscores
          cut_underscores_at_start string
        else
          string
        end
    matched_cases = []
    CASES.each do |case_type, regex|
      if s =~ regex
        matched_cases.push case_type
      end
    end
    if matched_cases.empty?
      nil
    elsif matched_cases.size > 1
      # reject :mixed_case if there are other matches
      # because it would always be included if one other case matches
      matched_cases.reject { |e| e == :mixed_case }
    else
      matched_cases
    end
  end

  # Convert a string into the given case type
  #
  # @example
  #   LuckyCase.convert_case('some_snake', :pascal_case)                                    # => 'SomeSnake'
  #   LuckyCase.convert_case('some_snake', 'DASH_CASE')                                     # => 'some-snake'
  #   LuckyCase.convert_case('_some_snake', :camel_case, preserve_prefixed_underscores: false) # => 'someSnake'
  #
  # @param [String] string
  # @param [Symbol,String] case_type case-insensitive case type name, e.g. :snake_case or 'SNAKE_CASE'
  # @param [Boolean] preserve_prefixed_underscores
  # @raise [InvalidCaseError] if case_type is not valid
  # @return [String]
  def self.convert_case(string, case_type, preserve_prefixed_underscores: true)
    type = case_type.to_s.downcase.to_sym
    if CASES.key? type
      return self.send type, string, preserve_prefixed_underscores: preserve_prefixed_underscores
    end
    error_message = "Invalid case type '#{case_type}'. Valid types are: #{CASES.keys.join(', ')}"
    raise InvalidCaseError.new error_message
  end

  # Check if given case type is a valid case type
  #
  # @example
  #   LuckyCase.valid_case_type?(:snake_case) # => true
  #   LuckyCase.valid_case_type?(:apple_case) # => false
  #
  # @param [Symbol,String] case_type
  # @return [Boolean]
  def self.valid_case_type?(case_type)
    if CASES.keys.include? case_type.to_sym
      true
    else
      false
    end
  end

  # Check if the string matches any of the available cases
  #
  # @example
  #   LuckyCase.valid_case_string?('validString')   # => true
  #   LuckyCase.valid_case_string?('1nV4lid$tring') # => false
  #
  # @param [String] string
  # @return [Boolean]
  def self.valid_case_string?(string)
    self.case(string) != nil
  end

  #----------------------------------------------------------------------------------------------------
  # UPPER CASE
  #----------------------------------------------------------------------------------------------------

  # Convert all characters inside the string
  # into upper case
  #
  # @example
  #   LuckyCase.upper_case('this-isAnExample_string') # => 'THIS-ISANEXAMPLE_STRING'
  #   LuckyCase.upper_case('äöü')                     # => 'ÄÖÜ'
  #
  # @param [String] string to convert
  # @return [String]
  def self.upper_case(string)
    string.upcase
  end

  # Check if all characters inside the string are upper case
  #
  # @example
  #   LuckyCase.upper_case?('UPPER50984') # => true
  #   LuckyCase.upper_case?('Upper')      # => false
  #
  # @param [String] string to check
  # @return [Boolean]
  def self.upper_case?(string)
    string == upper_case(string)
  end

  #----------------------------------------------------------------------------------------------------
  # LOWER CASE
  #----------------------------------------------------------------------------------------------------

  # Convert all characters inside the string
  # into lower case
  #
  # @example
  #   LuckyCase.lower_case('this-isAnExample_string') # => 'this-isanexample_string'
  #   LuckyCase.lower_case('ÄÖÜ')                     # => 'äöü'
  #
  # @param [String] string to convert
  # @return [String]
  def self.lower_case(string)
    string.downcase
  end

  # Check if all characters inside the string are lower case
  #
  # @example
  #   LuckyCase.lower_case?('lower_cheese') # => true
  #   LuckyCase.lower_case?('Lower')        # => false
  #
  # @param [String] string to check
  # @return [Boolean]
  def self.lower_case?(string)
    string == lower_case(string)
  end

  #----------------------------------------------------------------------------------------------------
  # SNAKE CASE
  #----------------------------------------------------------------------------------------------------

  # Convert the given string from any case
  # into snake case
  #
  # @example
  #   LuckyCase.snake_case('this-isAnExample_string')                           # => 'this_is_an_example_string'
  #   LuckyCase.snake_case('_ExampleString')                                    # => '_example_string'
  #   LuckyCase.snake_case('_ExampleString', preserve_prefixed_underscores: false) # => 'example_string'
  #
  # @param [String] string to convert
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def self.snake_case(string, preserve_prefixed_underscores: true)
    a = split_case_string string
    converted = a.join('_')
    if preserve_prefixed_underscores
      underscores_at_start(string) + converted
    else
      converted
    end
  end

  # Check if the string is snake case
  #
  # @example
  #   LuckyCase.snake_case?('valid_snake_case')                              # => true
  #   LuckyCase.snake_case?('_snake_case', allow_prefixed_underscores: false) # => false
  #
  # @param [String] string to check
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def self.snake_case?(string, allow_prefixed_underscores: true)
    s = if allow_prefixed_underscores
          cut_underscores_at_start string
        else
          string
        end
    _case_match? s, :snake_case
  end

  # Convert the given string from any case
  # into upper snake case
  #
  # @example
  #   LuckyCase.upper_snake_case('this-isAnExample_string')                           # => 'THIS_IS_AN_EXAMPLE_STRING'
  #   LuckyCase.upper_snake_case('_ExampleString', preserve_prefixed_underscores: false) # => 'EXAMPLE_STRING'
  #
  # @param [String] string to convert
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def self.upper_snake_case(string, preserve_prefixed_underscores: true)
    a = split_case_string string
    converted = a.map { |e| upper_case e }.join('_')
    if preserve_prefixed_underscores
      underscores_at_start(string) + converted
    else
      converted
    end
  end

  # Check if the string is upper snake case
  #
  # @example
  #   LuckyCase.upper_snake_case?('UPPER_SNAKE')                                # => true
  #   LuckyCase.upper_snake_case?('_UPPER_SNAKE', allow_prefixed_underscores: false) # => false
  #
  # @param [String] string to check
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def self.upper_snake_case?(string, allow_prefixed_underscores: true)
    s = if allow_prefixed_underscores
          cut_underscores_at_start string
        else
          string
        end
    _case_match? s, :upper_snake_case
  end

  #----------------------------------------------------------------------------------------------------
  # PASCAL CASE
  #----------------------------------------------------------------------------------------------------

  # Convert the given string from any case
  # into pascal case
  #
  # @example
  #   LuckyCase.pascal_case('this-isAnExample_string')                           # => 'ThisIsAnExampleString'
  #   LuckyCase.pascal_case('_example_string', preserve_prefixed_underscores: false) # => 'ExampleString'
  #
  # @param [String] string to convert
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def self.pascal_case(string, preserve_prefixed_underscores: true)
    a = split_case_string string
    converted = a.map { |e| capital e }.join('')
    if preserve_prefixed_underscores
      underscores_at_start(string) + converted
    else
      converted
    end
  end

  # Check if the string is upper pascal case
  #
  # @example
  #   LuckyCase.pascal_case?('PascalCase')                                    # => true
  #   LuckyCase.pascal_case?('_PascalCase', allow_prefixed_underscores: false) # => false
  #
  # @param [String] string to check
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def self.pascal_case?(string, allow_prefixed_underscores: true)
    s = if allow_prefixed_underscores
          cut_underscores_at_start string
        else
          string
        end
    _case_match? s, :pascal_case
  end

  #----------------------------------------------------------------------------------------------------
  # CAMEL CASE
  #----------------------------------------------------------------------------------------------------

  # Convert the given string from any case
  # into camel case
  #
  # @example
  #   LuckyCase.camel_case('this-isAnExample_string')                           # => 'thisIsAnExampleString'
  #   LuckyCase.camel_case('_example_string', preserve_prefixed_underscores: false) # => 'exampleString'
  #
  # @param [String] string to convert
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def self.camel_case(string, preserve_prefixed_underscores: true)
    a = split_case_string string
    converted = a.empty? ? '' : ([a[0]] + a[1..-1].map { |e| capital e }).join('')
    if preserve_prefixed_underscores
      underscores_at_start(string) + converted
    else
      converted
    end
  end

  # Check if the string is camel case
  #
  # @example
  #   LuckyCase.camel_case?('camelCase')                                    # => true
  #   LuckyCase.camel_case?('_camelCase', allow_prefixed_underscores: false) # => false
  #
  # @param [String] string to check
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def self.camel_case?(string, allow_prefixed_underscores: true)
    s = if allow_prefixed_underscores
          cut_underscores_at_start string
        else
          string
        end
    _case_match? s, :camel_case
  end

  #----------------------------------------------------------------------------------------------------
  # DASH CASE
  #----------------------------------------------------------------------------------------------------

  # Convert the given string from any case
  # into dash case
  #
  # @example
  #   LuckyCase.dash_case('this-isAnExample_string')                           # => 'this-is-an-example-string'
  #   LuckyCase.dash_case('_ExampleString', preserve_prefixed_underscores: false) # => 'example-string'
  #
  # @param [String] string to convert
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def self.dash_case(string, preserve_prefixed_underscores: true)
    a = split_case_string string
    converted = a.join('-')
    if preserve_prefixed_underscores
      underscores_at_start(string) + converted
    else
      converted
    end
  end

  # Check if the string is dash case
  #
  # @example
  #   LuckyCase.dash_case?('dash-case')                                    # => true
  #   LuckyCase.dash_case?('_dash-case', allow_prefixed_underscores: false) # => false
  #
  # @param [String] string to check
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def self.dash_case?(string, allow_prefixed_underscores: true)
    s = if allow_prefixed_underscores
          cut_underscores_at_start string
        else
          string
        end
    _case_match? s, :dash_case
  end

  # Convert the given string from any case
  # into upper dash case
  #
  # @example
  #   LuckyCase.upper_dash_case('this-isAnExample_string')                           # => 'THIS-IS-AN-EXAMPLE-STRING'
  #   LuckyCase.upper_dash_case('_ExampleString', preserve_prefixed_underscores: false) # => 'EXAMPLE-STRING'
  #
  # @param [String] string to convert
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def self.upper_dash_case(string, preserve_prefixed_underscores: true)
    s = dash_case string, preserve_prefixed_underscores: preserve_prefixed_underscores
    upper_case s
  end

  # Check if the string is upper dash case
  #
  # @example
  #   LuckyCase.upper_dash_case?('DASH-CASE')                                    # => true
  #   LuckyCase.upper_dash_case?('_DASH-CASE', allow_prefixed_underscores: false) # => false
  #
  # @param [String] string to check
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def self.upper_dash_case?(string, allow_prefixed_underscores: true)
    s = if allow_prefixed_underscores
          cut_underscores_at_start string
        else
          string
        end
    _case_match? s, :upper_dash_case
  end

  #----------------------------------------------------------------------------------------------------
  # TRAIN CASE
  #----------------------------------------------------------------------------------------------------

  # Convert the given string from any case
  # into train case
  #
  # @example
  #   LuckyCase.train_case('this-isAnExample_string')                           # => 'This-Is-An-Example-String'
  #   LuckyCase.train_case('_example_string', preserve_prefixed_underscores: false) # => 'Example-String'
  #
  # @param [String] string to convert
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def self.train_case(string, preserve_prefixed_underscores: true)
    a = split_case_string string
    converted = a.map { |e| capital e }.join('-')
    if preserve_prefixed_underscores
      underscores_at_start(string) + converted
    else
      converted
    end
  end

  # Check if the string is train case
  #
  # @example
  #   LuckyCase.train_case?('Train-Case')                                    # => true
  #   LuckyCase.train_case?('_Train-Case', allow_prefixed_underscores: false) # => false
  #
  # @param [String] string to check
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def self.train_case?(string, allow_prefixed_underscores: true)
    s = if allow_prefixed_underscores
          cut_underscores_at_start string
        else
          string
        end
    _case_match? s, :train_case
  end

  #----------------------------------------------------------------------------------------------------
  # WORD CASE
  #----------------------------------------------------------------------------------------------------

  # Convert the given string from any case
  # into word case
  #
  # @example
  #   LuckyCase.word_case('this-isAnExample_string')                           # => 'this is an example string'
  #   LuckyCase.word_case('_ExampleString', preserve_prefixed_underscores: false) # => 'example string'
  #
  # @param [String] string to convert
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def self.word_case(string, preserve_prefixed_underscores: true)
    a = split_case_string string
    converted = a.join(' ')
    if preserve_prefixed_underscores
      underscores_at_start(string) + converted
    else
      converted
    end
  end

  # Check if the string is word case
  #
  # @example
  #   LuckyCase.word_case?('word case')                                    # => true
  #   LuckyCase.word_case?('_word case', allow_prefixed_underscores: false) # => false
  #
  # @param [String] string to check
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def self.word_case?(string, allow_prefixed_underscores: true)
    s = if allow_prefixed_underscores
          cut_underscores_at_start string
        else
          string
        end
    _case_match? s, :word_case
  end

  # Convert the given string from any case
  # into upper word case
  #
  # @example
  #   LuckyCase.upper_word_case('this-isAnExample_string')                           # => 'THIS IS AN EXAMPLE STRING'
  #   LuckyCase.upper_word_case('_ExampleString', preserve_prefixed_underscores: false) # => 'EXAMPLE STRING'
  #
  # @param [String] string to convert
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def self.upper_word_case(string, preserve_prefixed_underscores: true)
    a = split_case_string string
    converted = a.map { |e| upper_case e }.join(' ')
    if preserve_prefixed_underscores
      underscores_at_start(string) + converted
    else
      converted
    end
  end

  # Check if the string is upper word case
  #
  # @example
  #   LuckyCase.upper_word_case?('UPPER WORD CASE')                            # => true
  #   LuckyCase.upper_word_case?('_UPPER WORD', allow_prefixed_underscores: false) # => false
  #
  # @param [String] string to check
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def self.upper_word_case?(string, allow_prefixed_underscores: true)
    s = if allow_prefixed_underscores
          cut_underscores_at_start string
        else
          string
        end
    _case_match? s, :upper_word_case
  end

  # Convert the given string from any case
  # into capital word case
  #
  # @example
  #   LuckyCase.capital_word_case('this-isAnExample_string')                           # => 'This Is An Example String'
  #   LuckyCase.capital_word_case('_example_string', preserve_prefixed_underscores: false) # => 'Example String'
  #
  # @param [String] string to convert
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def self.capital_word_case(string, preserve_prefixed_underscores: true)
    a = split_case_string string
    converted = a.map { |e| capital e }.join(' ')
    if preserve_prefixed_underscores
      underscores_at_start(string) + converted
    else
      converted
    end
  end

  # Check if the string is capital word case
  #
  # @example
  #   LuckyCase.capital_word_case?('Capital Word Case')                              # => true
  #   LuckyCase.capital_word_case?('_Capital Word', allow_prefixed_underscores: false) # => false
  #
  # @param [String] string to check
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def self.capital_word_case?(string, allow_prefixed_underscores: true)
    s = if allow_prefixed_underscores
          cut_underscores_at_start string
        else
          string
        end
    _case_match? s, :capital_word_case
  end

  #----------------------------------------------------------------------------------------------------
  # SENTENCE CASE
  #----------------------------------------------------------------------------------------------------

  # Convert the given string from any case
  # into sentence case
  #
  # @example
  #   LuckyCase.sentence_case('this-isAnExample_string')                           # => 'This is an example string'
  #   LuckyCase.sentence_case('_example_string', preserve_prefixed_underscores: false) # => 'Example string'
  #
  # @param [String] string to convert
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def self.sentence_case(string, preserve_prefixed_underscores: true)
    a = split_case_string string
    converted = capital(a.join(' '))
    if preserve_prefixed_underscores
      underscores_at_start(string) + converted
    else
      converted
    end
  end

  # Check if the string is sentence case
  #
  # @example
  #   LuckyCase.sentence_case?('Sentence case string')                              # => true
  #   LuckyCase.sentence_case?('_Sentence case', allow_prefixed_underscores: false) # => false
  #
  # @param [String] string to check
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def self.sentence_case?(string, allow_prefixed_underscores: true)
    s = if allow_prefixed_underscores
          cut_underscores_at_start string
        else
          string
        end
    _case_match? s, :sentence_case
  end

  #----------------------------------------------------------------------------------------------------
  # CAPITALIZE
  #----------------------------------------------------------------------------------------------------

  # Convert the first character to capital
  #
  # @example
  #   LuckyCase.capital('example')                                  # => 'Example'
  #   LuckyCase.capital('_example')                                 # => '_example'
  #   LuckyCase.capital('_example', skip_prefixed_underscores: true) # => '_Example'
  #
  # @param [String] string to convert
  # @param [Boolean] skip_prefixed_underscores
  # @return [String]
  def self.capital(string, skip_prefixed_underscores: false)
    return string if string.empty?
    s = if skip_prefixed_underscores
          cut_underscores_at_start string
        else
          string
        end
    s = s[0].upcase + s[1..-1]
    if skip_prefixed_underscores
      underscores_at_start(string) + s
    else
      s
    end
  end

  # Convert the first character to capital
  #
  # @example
  #   LuckyCase.capitalize('exAmple')                                  # => 'ExAmple'
  #   LuckyCase.capitalize('_exAmple', skip_prefixed_underscores: true) # => '_ExAmple'
  #
  # @param [String] string to convert
  # @param [Boolean] skip_prefixed_underscores
  # @return [String]
  def self.capitalize(string, skip_prefixed_underscores: false)
    capital string, skip_prefixed_underscores: skip_prefixed_underscores
  end

  # Check if the strings first character is a capital letter
  #
  # @example
  #   LuckyCase.capital?('Some')                                 # => true
  #   LuckyCase.capital?('_some', skip_prefixed_underscores: true) # => false
  #
  # @param [String] string to check
  # @param [Boolean] skip_prefixed_underscores
  # @return [Boolean]
  def self.capital?(string, skip_prefixed_underscores: false)
    s = if skip_prefixed_underscores
          cut_underscores_at_start string
        else
          string
        end
    _case_match? s, :capital
  end

  # Check if the strings first character is a capital letter
  #
  # @example
  #   LuckyCase.capitalized?('Some')                                 # => true
  #   LuckyCase.capitalized?('some')                                 # => false
  #   LuckyCase.capitalized?('_Some', skip_prefixed_underscores: true) # => true
  #
  # @param [String] string to check
  # @param [Boolean] skip_prefixed_underscores
  # @return [Boolean]
  def self.capitalized?(string, skip_prefixed_underscores: false)
    capital? string, skip_prefixed_underscores: skip_prefixed_underscores
  end

  # Convert the first character to lower case
  #
  # @example
  #   LuckyCase.decapitalize('ExAmple')                                  # => 'exAmple'
  #   LuckyCase.decapitalize('_ExAmple', skip_prefixed_underscores: true) # => '_exAmple'
  #
  # @param [String] string to convert
  # @param [Boolean] skip_prefixed_underscores
  # @return [String]
  def self.decapitalize(string, skip_prefixed_underscores: false)
    return string if string.empty?
    s = if skip_prefixed_underscores
          cut_underscores_at_start string
        else
          string
        end
    s = s[0].downcase + s[1..-1]
    if skip_prefixed_underscores
      underscores_at_start(string) + s
    else
      s
    end
  end

  # Check if the strings first character is a lower letter
  #
  # @example
  #   LuckyCase.not_capital?('soMe')                                 # => true
  #   LuckyCase.not_capital?('Some')                                 # => false
  #   LuckyCase.not_capital?('_some', skip_prefixed_underscores: true) # => true
  #
  # @param [String] string to check
  # @param [Boolean] skip_prefixed_underscores
  # @return [Boolean]
  def self.not_capital?(string, skip_prefixed_underscores: false)
    decapitalized? string, skip_prefixed_underscores: skip_prefixed_underscores
  end

  # Check if the strings first character is a lower letter
  #
  # @example
  #   LuckyCase.decapitalized?('somE')                                 # => true
  #   LuckyCase.decapitalized?('SomE')                                 # => false
  #   LuckyCase.decapitalized?('_somE', skip_prefixed_underscores: true) # => true
  #
  # @param [String] string to check
  # @param [Boolean] skip_prefixed_underscores
  # @return [Boolean]
  def self.decapitalized?(string, skip_prefixed_underscores: false)
    !(capital? string, skip_prefixed_underscores: skip_prefixed_underscores)
  end

  #----------------------------------------------------------------------------------------------------
  # MIXED CASE
  #----------------------------------------------------------------------------------------------------

  # Convert the given string from any case
  # into mixed case.
  #
  # The new string is ensured to be different from the input.
  #
  # @example
  #   LuckyCase.mixed_case('this-isAnExample_string')                           # => e.g. 'This-Is_anExample-string'
  #   LuckyCase.mixed_case('_example_string', preserve_prefixed_underscores: false) # => e.g. 'Example-STRING'
  #
  # @param [String] string to convert
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def self.mixed_case(string, preserve_prefixed_underscores: true)
    a = split_case_string string
    converted = nil
    loop do
      converted = ''
      a.each do |part|
        converted += self.convert_case part, CASES.keys.sample, preserve_prefixed_underscores: preserve_prefixed_underscores
      end
      converted = self.convert_case converted, CASES.keys.sample, preserve_prefixed_underscores: preserve_prefixed_underscores
      break if converted != string && underscores_at_start(string) + converted != string
    end
    if preserve_prefixed_underscores
      underscores_at_start(string) + converted
    else
      converted
    end
  end

  # Check if the string is a valid mixed case (without special characters!)
  #
  # @example
  #   LuckyCase.mixed_case?('mixed_Case')                              # => true
  #   LuckyCase.mixed_case?('_mixed_Case', allow_prefixed_underscores: false) # => false
  #
  # @param [String] string to check
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def self.mixed_case?(string, allow_prefixed_underscores: true)
    s = if allow_prefixed_underscores
          cut_underscores_at_start string
        else
          string
        end
    _case_match? s, :mixed_case
  end

  #----------------------------------------------------------------------------------------------------
  # SWAP CASE
  #----------------------------------------------------------------------------------------------------

  # Swaps character cases in string
  #
  # lower case to upper case
  # upper case to lower case
  # dash to underscore
  # underscore to dash
  #
  # @example
  #   LuckyCase.swap_case('this-isAnExample_string')                           # => 'THIS_ISaNeXAMPLE-STRING'
  #   LuckyCase.swap_case('_Example-Case', preserve_prefixed_underscores: true) # => '_eXAMPLE_cASE'
  #
  # @param [String] string
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def self.swap_case(string, preserve_prefixed_underscores: false)
    s = if preserve_prefixed_underscores
          cut_underscores_at_start string
        else
          string
        end
    sp = s.split('')
    sp.each_with_index do |char, i|
      if char == '_'
        sp[i] = '-'
      elsif char == '-'
        sp[i] = '_'
      elsif lower_case? char
        sp[i] = upper_case char
      elsif upper_case? char
        sp[i] = lower_case char
      end
    end
    sp = sp.join('')
    if preserve_prefixed_underscores
      underscores_at_start(string) + sp
    else
      sp
    end
  end

  #----------------------------------------------------------------------------------------------------
  # CONSTANTIZE
  #----------------------------------------------------------------------------------------------------

  # Convert the string from any case
  # into pascal case and casts it into a constant
  #
  # @example
  #   LuckyCase.constantize('this-isAnExample_string') # => ThisIsAnExampleString
  #   LuckyCase.constantize('this/is_an/example_path') # => This::IsAn::ExamplePath
  #
  # @param [String] string to convert
  # @return [Module,Object]
  def self.constantize(string)
    s = string.gsub('/', '::')
    constants = if s.include? '::'
                  s.split('::')
                else
                  [s]
                end
    final_constant = constants.map { |e| pascal_case(e, preserve_prefixed_underscores: false) }.reject(&:empty?).join('::')
    Object.const_get(final_constant)
  end

  # Deconverts the constant back into specified target type
  #
  # @example
  #   LuckyCase.deconstantize(This::AweSome::Constant)                                  # => 'this/awe_some/constant'
  #   LuckyCase.deconstantize(This::AweSome::Constant, target: :string)                 # => 'This::AweSome::Constant'
  #   LuckyCase.deconstantize(This::AweSome::Constant, case_type: :camel_case)          # => 'this/aweSome/constant'
  #
  # @param [Module] constant to reconvert
  # @param [Symbol,String] target can be :path, :string
  # @param [Symbol,String,nil] case_type can be any valid case of CASES
  # @raise [InvalidConstantError] if constant is not a named Module or Class
  # @raise [InvalidCaseError] if case_type is not valid
  # @return [String]
  def self.deconstantize(constant, target: :path, case_type: nil)
    unless constant.is_a?(Module) && constant.name
      raise InvalidConstantError.new('Constant must be a named Module or Class')
    end
    # defaults if none is set, depending on target
    unless case_type
      case_type = case target.to_sym
                  when :path
                    :snake_case
                  when :string
                    :pascal_case
                  end
    end
    s = constant.name
    split = if s.include? '::'
              s.split('::')
            else
              [s]
            end
    reconverted_parts = split.map { |e| convert_case e, case_type }
    case target.to_sym
    when :path
      reconverted_parts.join('/')
    when :string
      reconverted_parts.join('::')
    end
  end

  #----------------------------------------------------------------------------------------------------
  # HELPERS
  #----------------------------------------------------------------------------------------------------

  # Return string without underscores at the start
  #
  # @example
  #   LuckyCase.cut_underscores_at_start('___hello') # => 'hello'
  #   LuckyCase.cut_underscores_at_start('hello')    # => 'hello'
  #
  # @param [String] string
  # @return [String] string without prefixed underscores
  def self.cut_underscores_at_start(string)
    underscore_counter = 0
    string.split('').each do |c|
      if c == '_'
        underscore_counter += 1
      else
        break
      end
    end
    string[underscore_counter..-1]
  end

  # Return the underscores at the start of the string
  #
  # @example
  #   LuckyCase.underscores_at_start('___hello') # => '___'
  #   LuckyCase.underscores_at_start('hello')    # => ''
  #
  # @param [String] string
  # @return [String] string of underscores or empty if none found
  def self.underscores_at_start(string)
    underscore_counter = 0
    string.split('').each do |c|
      if c == '_'
        underscore_counter += 1
      else
        break
      end
    end
    '_' * underscore_counter
  end

  # Split the string into parts
  # It is splitted by all (different) case separators
  #
  # @example
  #   LuckyCase.split_case_string('this-isAnExample_string') # => ['this', 'is', 'an', 'example', 'string']
  #   LuckyCase.split_case_string('UPPER_SNAKE_CASE')        # => ['upper', 'snake', 'case']
  #
  # @param [String] string
  # @return [Array<String>]
  def self.split_case_string(string)
    s = cut_underscores_at_start string
    s = s.gsub(/([[:upper:]])/, '_\1') unless upper_case? s # prepend all upper characters with underscore
    s = s.gsub(' ', '_') # replace all spaces with underscore
    s = s.gsub('-', '_') # replace all dashes with underscore
    s = cut_underscores_at_start s
    s.downcase.split('_').reject(&:empty?) # split everything by underscore
  end

  private

  # Check if the given case matches the string
  #
  # @param [String] string
  # @param [Symbol,String] case_type
  # @return [Boolean]
  def self._case_match?(string, case_type)
    type = case_type.to_sym
    if CASES.key?(type)
      !!(string =~ CASES[type])
    elsif FORMATS.key?(type)
      !!(string =~ FORMATS[type])
    else
      error_message = "Invalid case type '#{case_type}'. Valid types are: #{CASES.keys.join(', ')}"
      raise InvalidCaseError.new error_message
    end
  end

  #----------------------------------------------------------------------------------------------------

end