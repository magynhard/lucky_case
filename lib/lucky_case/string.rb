
require_relative '../lucky_case'

# LuckyCase version to add methods directly to string by monkey patching
#
#   can be included this way by
#   require 'lucky_case/string'
#

class String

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
  #   'example'.letter_case                                          # => :snake_case
  #   '_snake_case'.letter_case(allow_prefixed_underscores: false)   # => nil
  #
  # @param [Boolean] allow_prefixed_underscores
  # @return [Symbol,nil] symbol of type, nil if no match
  def letter_case(allow_prefixed_underscores: true)
    LuckyCase.case self, allow_prefixed_underscores: allow_prefixed_underscores
  end

  # Easter egg alias for #letter_case
  #
  # @example
  #   'example'.lucky_case                                           # => :snake_case
  #   '_snake_case'.lucky_case(allow_prefixed_underscores: false)    # => nil
  #
  # @param [Boolean] allow_prefixed_underscores
  # @return [Symbol,nil] symbol of type, nil if no match
  def lucky_case(allow_prefixed_underscores: true)
    LuckyCase.case self, allow_prefixed_underscores: allow_prefixed_underscores
  end

  # Get types of cases of string (keys of LuckyCase.CASES)
  #
  # @example
  #   'example'.letter_cases                                         # => [:snake_case, :camel_case, :dash_case, :word_case]
  #   '_lotofcases'.letter_cases(allow_prefixed_underscores: false)  # => nil
  #
  # @param [Boolean] allow_prefixed_underscores
  # @return [Array<Symbol>,nil] symbols of types, nil if no one matches
  def letter_cases(allow_prefixed_underscores: true)
    LuckyCase.cases self, allow_prefixed_underscores: allow_prefixed_underscores
  end

  # Easter egg alias for #letter_cases
  #
  # @example
  #   'example'.lucky_cases                                          # => [:snake_case, :camel_case, :dash_case, :word_case]
  #   '_lotofcases'.lucky_cases(allow_prefixed_underscores: false)   # => nil
  #
  # @param [Boolean] allow_prefixed_underscores
  # @return [Array<Symbol>,nil] symbols of types, nil if no one matches
  def lucky_cases(allow_prefixed_underscores: true)
    LuckyCase.cases self, allow_prefixed_underscores: allow_prefixed_underscores
  end

  # Convert a string into the given case type
  #
  # @example
  #   'some_snake'.convert_case(:pascal_case)                                    # => 'SomeSnake'
  #   'some_snake'.convert_case('DASH_CASE')                                     # => 'some-snake'
  #   '_some_snake'.convert_case(:camel_case, preserve_prefixed_underscores: false) # => 'someSnake'
  #
  # @param [Symbol,String] case_type case-insensitive case type name, e.g. :snake_case or 'SNAKE_CASE'
  # @param [Boolean] preserve_prefixed_underscores
  # @raise [InvalidCaseError] if case_type is not valid
  # @return [String]
  def convert_case(case_type, preserve_prefixed_underscores: true)
    LuckyCase.convert_case self, case_type, preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Convert the string in place into the given case type
  #
  # @example
  #   s = 'some_snake'
  #   s.convert_case!(:pascal_case) # => 'SomeSnake'
  #   s                             # => 'SomeSnake'
  #
  # @param [Symbol,String] case_type case-insensitive case type name
  # @param [Boolean] preserve_prefixed_underscores
  # @raise [InvalidCaseError] if case_type is not valid
  # @return [String] self
  def convert_case!(case_type, preserve_prefixed_underscores: true)
    set_self_value self.convert_case(case_type, preserve_prefixed_underscores: preserve_prefixed_underscores)
  end

  # Check if the string matches any of the available cases
  #
  # @example
  #   'snake_case'.valid_case_string? # => true
  #   '$pecial'.valid_case_string?    # => false
  #
  # @return [Boolean]
  def valid_case_string?()
    LuckyCase.case(self) != nil
  end

  #----------------------------------------------------------------------------------------------------
  # UPPER CASE
  #----------------------------------------------------------------------------------------------------

  # Convert all characters inside the string into upper case
  #
  # @example
  #   'this-isAnExample_string'.upper_case # => 'THIS-ISANEXAMPLE_STRING'
  #
  # @return [String]
  def upper_case()
    LuckyCase.upper_case self
  end

  # Convert all characters inside the string in place into upper case
  #
  # @example
  #   s = 'Example'
  #   s.upper_case! # => 'EXAMPLE'
  #   s             # => 'EXAMPLE'
  #
  # @return [String] self
  def upper_case!()
    set_self_value self.upper_case
  end

  # Check if all characters inside the string are upper case
  #
  # @example
  #   'UPPER50984'.upper_case? # => true
  #   'Upper'.upper_case?      # => false
  #
  # @return [Boolean]
  def upper_case?()
    LuckyCase.upper_case? self
  end

  #----------------------------------------------------------------------------------------------------
  # LOWER CASE
  #----------------------------------------------------------------------------------------------------

  # Convert all characters inside the string into lower case
  #
  # @example
  #   'this-isAnExample_string'.lower_case # => 'this-isanexample_string'
  #
  # @return [String]
  def lower_case()
    LuckyCase.lower_case self
  end

  # Convert all characters inside the string in place into lower case
  #
  # @example
  #   s = 'Example'
  #   s.lower_case! # => 'example'
  #   s             # => 'example'
  #
  # @return [String] self
  def lower_case!()
    set_self_value self.lower_case
  end

  # Check if all characters inside the string are lower case
  #
  # @example
  #   'lower_cheese'.lower_case? # => true
  #   'Lower'.lower_case?        # => false
  #
  # @return [Boolean]
  def lower_case?()
    LuckyCase.lower_case? self
  end

  #----------------------------------------------------------------------------------------------------
  # SNAKE CASE
  #----------------------------------------------------------------------------------------------------

  # Convert the string from any case into snake case
  #
  # @example
  #   'this-isAnExample_string'.snake_case                           # => 'this_is_an_example_string'
  #   '_ExampleString'.snake_case(preserve_prefixed_underscores: false) # => 'example_string'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def snake_case(preserve_prefixed_underscores: true)
    LuckyCase.snake_case self, preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Convert the string in place into snake case
  #
  # @example
  #   s = 'ExampleString'
  #   s.snake_case! # => 'example_string'
  #   s             # => 'example_string'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String] self
  def snake_case!(preserve_prefixed_underscores: true)
    set_self_value self.snake_case preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Check if the string is snake case
  #
  # @example
  #   'valid_snake_case'.snake_case?                              # => true
  #   '_snake_case'.snake_case?(allow_prefixed_underscores: false) # => false
  #
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def snake_case?(allow_prefixed_underscores: true)
    LuckyCase.snake_case? self, allow_prefixed_underscores: allow_prefixed_underscores
  end

  # Convert the string from any case into upper snake case
  #
  # @example
  #   'this-isAnExample_string'.upper_snake_case                           # => 'THIS_IS_AN_EXAMPLE_STRING'
  #   '_ExampleString'.upper_snake_case(preserve_prefixed_underscores: false) # => 'EXAMPLE_STRING'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def upper_snake_case(preserve_prefixed_underscores: true)
    LuckyCase.upper_snake_case self, preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Convert the string in place into upper snake case
  #
  # @example
  #   s = 'ExampleString'
  #   s.upper_snake_case! # => 'EXAMPLE_STRING'
  #   s                   # => 'EXAMPLE_STRING'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String] self
  def upper_snake_case!(preserve_prefixed_underscores: true)
    set_self_value self.upper_snake_case preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Check if the string is upper snake case
  #
  # @example
  #   'UPPER_SNAKE'.upper_snake_case?                                # => true
  #   '_UPPER_SNAKE'.upper_snake_case?(allow_prefixed_underscores: false) # => false
  #
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def upper_snake_case?(allow_prefixed_underscores: true)
    LuckyCase.upper_snake_case? self, allow_prefixed_underscores: allow_prefixed_underscores
  end

  #----------------------------------------------------------------------------------------------------
  # PASCAL CASE
  #----------------------------------------------------------------------------------------------------

  # Convert the string from any case into pascal case
  #
  # @example
  #   'this-isAnExample_string'.pascal_case                           # => 'ThisIsAnExampleString'
  #   '_example_string'.pascal_case(preserve_prefixed_underscores: false) # => 'ExampleString'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def pascal_case(preserve_prefixed_underscores: true)
    LuckyCase.pascal_case self, preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Convert the string in place into pascal case
  #
  # @example
  #   s = 'example_string'
  #   s.pascal_case! # => 'ExampleString'
  #   s              # => 'ExampleString'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String] self
  def pascal_case!(preserve_prefixed_underscores: true)
    set_self_value self.pascal_case preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Check if the string is upper pascal case
  #
  # @example
  #   'PascalCase'.pascal_case?                                    # => true
  #   '_PascalCase'.pascal_case?(allow_prefixed_underscores: false) # => false
  #
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def pascal_case?(allow_prefixed_underscores: true)
    LuckyCase.pascal_case? self, allow_prefixed_underscores: allow_prefixed_underscores
  end

  #----------------------------------------------------------------------------------------------------
  # CAMEL CASE
  #----------------------------------------------------------------------------------------------------

  # Convert the string from any case into camel case
  #
  # @example
  #   'this-isAnExample_string'.camel_case                           # => 'thisIsAnExampleString'
  #   '_example_string'.camel_case(preserve_prefixed_underscores: false) # => 'exampleString'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def camel_case(preserve_prefixed_underscores: true)
    LuckyCase.camel_case self, preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Convert the string in place into camel case
  #
  # @example
  #   s = 'example_string'
  #   s.camel_case! # => 'exampleString'
  #   s             # => 'exampleString'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String] self
  def camel_case!(preserve_prefixed_underscores: true)
    set_self_value self.camel_case preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Check if the string is camel case
  #
  # @example
  #   'camelCase'.camel_case?                                    # => true
  #   '_camelCase'.camel_case?(allow_prefixed_underscores: false) # => false
  #
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def camel_case?(allow_prefixed_underscores: true)
    LuckyCase.camel_case? self, allow_prefixed_underscores: allow_prefixed_underscores
  end

  #----------------------------------------------------------------------------------------------------
  # DASH CASE
  #----------------------------------------------------------------------------------------------------

  # Convert the string from any case into dash case
  #
  # @example
  #   'this-isAnExample_string'.dash_case                           # => 'this-is-an-example-string'
  #   '_ExampleString'.dash_case(preserve_prefixed_underscores: false) # => 'example-string'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def dash_case(preserve_prefixed_underscores: true)
    LuckyCase.dash_case self, preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Convert the string in place into dash case
  #
  # @example
  #   s = 'ExampleString'
  #   s.dash_case! # => 'example-string'
  #   s            # => 'example-string'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String] self
  def dash_case!(preserve_prefixed_underscores: true)
    set_self_value self.dash_case preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Check if the string is dash case
  #
  # @example
  #   'dash-case'.dash_case?                                    # => true
  #   '_dash-case'.dash_case?(allow_prefixed_underscores: false) # => false
  #
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def dash_case?(allow_prefixed_underscores: true)
    LuckyCase.dash_case? self, allow_prefixed_underscores: allow_prefixed_underscores
  end

  # Convert the string from any case into upper dash case
  #
  # @example
  #   'this-isAnExample_string'.upper_dash_case                           # => 'THIS-IS-AN-EXAMPLE-STRING'
  #   '_ExampleString'.upper_dash_case(preserve_prefixed_underscores: false) # => 'EXAMPLE-STRING'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def upper_dash_case(preserve_prefixed_underscores: true)
    LuckyCase.upper_dash_case self, preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Convert the string in place into upper dash case
  #
  # @example
  #   s = 'ExampleString'
  #   s.upper_dash_case! # => 'EXAMPLE-STRING'
  #   s                  # => 'EXAMPLE-STRING'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String] self
  def upper_dash_case!(preserve_prefixed_underscores: true)
    set_self_value self.upper_dash_case preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Check if the string is upper dash case
  #
  # @example
  #   'DASH-CASE'.upper_dash_case?                                    # => true
  #   '_DASH-CASE'.upper_dash_case?(allow_prefixed_underscores: false) # => false
  #
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def upper_dash_case?(allow_prefixed_underscores: true)
    LuckyCase.upper_dash_case? self, allow_prefixed_underscores: allow_prefixed_underscores
  end

  #----------------------------------------------------------------------------------------------------
  # TRAIN CASE
  #----------------------------------------------------------------------------------------------------

  # Convert the string from any case into train case
  #
  # @example
  #   'this-isAnExample_string'.train_case                           # => 'This-Is-An-Example-String'
  #   '_example_string'.train_case(preserve_prefixed_underscores: false) # => 'Example-String'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def train_case(preserve_prefixed_underscores: true)
    LuckyCase.train_case self, preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Convert the string in place into train case
  #
  # @example
  #   s = 'example_string'
  #   s.train_case! # => 'Example-String'
  #   s             # => 'Example-String'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String] self
  def train_case!(preserve_prefixed_underscores: true)
    set_self_value self.train_case preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Check if the string is train case
  #
  # @example
  #   'Train-Case'.train_case?                                    # => true
  #   '_Train-Case'.train_case?(allow_prefixed_underscores: false) # => false
  #
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def train_case?(allow_prefixed_underscores: true)
    LuckyCase.train_case? self, allow_prefixed_underscores: allow_prefixed_underscores
  end

  #----------------------------------------------------------------------------------------------------
  # WORD CASE
  #----------------------------------------------------------------------------------------------------

  # Convert the string from any case into word case
  #
  # @example
  #   'this-isAnExample_string'.word_case                           # => 'this is an example string'
  #   '_ExampleString'.word_case(preserve_prefixed_underscores: false) # => 'example string'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def word_case(preserve_prefixed_underscores: true)
    LuckyCase.word_case self, preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Convert the string in place into word case
  #
  # @example
  #   s = 'ExampleString'
  #   s.word_case! # => 'example string'
  #   s            # => 'example string'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String] self
  def word_case!(preserve_prefixed_underscores: true)
    set_self_value self.word_case preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Check if the string is word case
  #
  # @example
  #   'word case'.word_case?                                    # => true
  #   '_word case'.word_case?(allow_prefixed_underscores: false) # => false
  #
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def word_case?(allow_prefixed_underscores: true)
    LuckyCase.word_case? self, allow_prefixed_underscores: allow_prefixed_underscores
  end

  # Convert the string from any case into upper word case
  #
  # @example
  #   'this-isAnExample_string'.upper_word_case                           # => 'THIS IS AN EXAMPLE STRING'
  #   '_ExampleString'.upper_word_case(preserve_prefixed_underscores: false) # => 'EXAMPLE STRING'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def upper_word_case(preserve_prefixed_underscores: true)
    LuckyCase.upper_word_case self, preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Convert the string in place into upper word case
  #
  # @example
  #   s = 'ExampleString'
  #   s.upper_word_case! # => 'EXAMPLE STRING'
  #   s                  # => 'EXAMPLE STRING'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String] self
  def upper_word_case!(preserve_prefixed_underscores: true)
    set_self_value self.upper_word_case preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Check if the string is upper word case
  #
  # @example
  #   'UPPER WORD CASE'.upper_word_case?                            # => true
  #   '_UPPER WORD'.upper_word_case?(allow_prefixed_underscores: false) # => false
  #
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def upper_word_case?(allow_prefixed_underscores: true)
    LuckyCase.upper_word_case? self, allow_prefixed_underscores: allow_prefixed_underscores
  end

  # Convert the string from any case into capital word case
  #
  # @example
  #   'this-isAnExample_string'.capital_word_case                           # => 'This Is An Example String'
  #   '_example_string'.capital_word_case(preserve_prefixed_underscores: false) # => 'Example String'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def capital_word_case(preserve_prefixed_underscores: true)
    LuckyCase.capital_word_case self, preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Convert the string in place into capital word case
  #
  # @example
  #   s = 'example_string'
  #   s.capital_word_case! # => 'Example String'
  #   s                    # => 'Example String'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String] self
  def capital_word_case!(preserve_prefixed_underscores: true)
    set_self_value self.capital_word_case preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Check if the string is capital word case
  #
  # @example
  #   'Capital Word Case'.capital_word_case?                              # => true
  #   '_Capital Word'.capital_word_case?(allow_prefixed_underscores: false) # => false
  #
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def capital_word_case?(allow_prefixed_underscores: true)
    LuckyCase.capital_word_case? self, allow_prefixed_underscores: allow_prefixed_underscores
  end

  #----------------------------------------------------------------------------------------------------
  # SENTENCE CASE
  #----------------------------------------------------------------------------------------------------

  # Convert the string from any case into sentence case
  #
  # @example
  #   'this-isAnExample_string'.sentence_case                           # => 'This is an example string'
  #   '_example_string'.sentence_case(preserve_prefixed_underscores: false) # => 'Example string'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def sentence_case(preserve_prefixed_underscores: true)
    LuckyCase.sentence_case self, preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Convert the string in place into sentence case
  #
  # @example
  #   s = 'example_string'
  #   s.sentence_case! # => 'Example string'
  #   s                # => 'Example string'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String] self
  def sentence_case!(preserve_prefixed_underscores: true)
    set_self_value self.sentence_case preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Check if the string is sentence case
  #
  # @example
  #   'Sentence case string'.sentence_case?                              # => true
  #   '_Sentence case'.sentence_case?(allow_prefixed_underscores: false) # => false
  #
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def sentence_case?(allow_prefixed_underscores: true)
    LuckyCase.sentence_case? self, allow_prefixed_underscores: allow_prefixed_underscores
  end

  #----------------------------------------------------------------------------------------------------
  # CAPITALIZE
  #----------------------------------------------------------------------------------------------------

  # Convert the first character to capital
  #
  # @example
  #   'example'.capital                                 # => 'Example'
  #   '_example'.capital(skip_prefixed_underscores: true) # => '_Example'
  #
  # @param [Boolean] skip_prefixed_underscores
  # @return [String]
  def capital(skip_prefixed_underscores: false)
    LuckyCase.capitalize self, skip_prefixed_underscores: skip_prefixed_underscores
  end

  # Convert the first character to capital
  #
  # @example
  #   'exAmple'.capitalize                                 # => 'ExAmple'
  #   '_exAmple'.capitalize(skip_prefixed_underscores: true) # => '_ExAmple'
  #
  # @param [Boolean] skip_prefixed_underscores
  # @return [String]
  def capitalize(skip_prefixed_underscores: false)
    self.capital skip_prefixed_underscores: skip_prefixed_underscores
  end

  # Convert the first character in place to capital
  #
  # @example
  #   s = 'example'
  #   s.capital! # => 'Example'
  #   s          # => 'Example'
  #
  # @param [Boolean] skip_prefixed_underscores
  # @return [String] self
  def capital!(skip_prefixed_underscores: false)
    set_self_value self.capitalize skip_prefixed_underscores: skip_prefixed_underscores
  end

  # Convert the first character in place to capital
  #
  # @example
  #   s = 'exAmple'
  #   s.capitalize! # => 'ExAmple'
  #   s             # => 'ExAmple'
  #
  # @param [Boolean] skip_prefixed_underscores
  # @return [String] self
  def capitalize!(skip_prefixed_underscores: false)
    self.capital! skip_prefixed_underscores: skip_prefixed_underscores
  end

  # Check if the strings first character is a capital letter
  #
  # @example
  #   'Some'.capital?                                 # => true
  #   '_some'.capital?(skip_prefixed_underscores: true) # => false
  #
  # @param [Boolean] skip_prefixed_underscores
  # @return [Boolean]
  def capital?(skip_prefixed_underscores: false)
    LuckyCase.capital? self, skip_prefixed_underscores: skip_prefixed_underscores
  end

  # Check if the strings first character is a capital letter
  #
  # @example
  #   'Some'.capitalized?                                 # => true
  #   '_Some'.capitalized?(skip_prefixed_underscores: true) # => true
  #
  # @param [Boolean] skip_prefixed_underscores
  # @return [Boolean]
  def capitalized?(skip_prefixed_underscores: false)
    self.capital? skip_prefixed_underscores: skip_prefixed_underscores
  end

  # Convert the first character to lower case
  #
  # @example
  #   'ExAmple'.decapitalize                                 # => 'exAmple'
  #   '_ExAmple'.decapitalize(skip_prefixed_underscores: true) # => '_exAmple'
  #
  # @param [Boolean] skip_prefixed_underscores
  # @return [String]
  def decapitalize(skip_prefixed_underscores: false)
    LuckyCase.decapitalize self, skip_prefixed_underscores: skip_prefixed_underscores
  end

  # Convert the first character in place to lower case
  #
  # @example
  #   s = 'ExAmple'
  #   s.decapitalize! # => 'exAmple'
  #   s               # => 'exAmple'
  #
  # @param [Boolean] skip_prefixed_underscores
  # @return [String] self
  def decapitalize!(skip_prefixed_underscores: false)
    set_self_value self.decapitalize skip_prefixed_underscores: skip_prefixed_underscores
  end

  # Check if the strings first character is a lower letter
  #
  # @example
  #   'somE'.decapitalized?                                 # => true
  #   '_somE'.decapitalized?(skip_prefixed_underscores: true) # => true
  #
  # @param [Boolean] skip_prefixed_underscores
  # @return [Boolean]
  def decapitalized?(skip_prefixed_underscores: false)
    LuckyCase.decapitalized? self, skip_prefixed_underscores: skip_prefixed_underscores
  end

  # Check if the strings first character is a lower letter
  #
  # @example
  #   'soMe'.not_capital?                                 # => true
  #   '_some'.not_capital?(skip_prefixed_underscores: true) # => true
  #
  # @param [Boolean] skip_prefixed_underscores
  # @return [Boolean]
  def not_capital?(skip_prefixed_underscores: false)
    self.decapitalized? skip_prefixed_underscores: skip_prefixed_underscores
  end

  #----------------------------------------------------------------------------------------------------
  # MIXED CASE
  #----------------------------------------------------------------------------------------------------

  # Convert the string from any case into mixed case
  #
  # @example
  #   'this-isAnExample_string'.mixed_case                           # => e.g. 'This-Is_anExample-string'
  #   '_example_string'.mixed_case(preserve_prefixed_underscores: false) # => e.g. 'Example-STRING'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def mixed_case(preserve_prefixed_underscores: true)
    LuckyCase.mixed_case self, preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Convert the string in place into mixed case
  #
  # @example
  #   s = 'example_string'
  #   s.mixed_case! # => e.g. 'Example-STRING'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String] self
  def mixed_case!(preserve_prefixed_underscores: true)
    set_self_value self.mixed_case preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Check if the string is a valid mixed case (without special characters!)
  #
  # @example
  #   'mixed_Case'.mixed_case?                              # => true
  #   '_mixed_Case'.mixed_case?(allow_prefixed_underscores: false) # => false
  #
  # @param [Boolean] allow_prefixed_underscores
  # @return [Boolean]
  def mixed_case?(allow_prefixed_underscores: true)
    LuckyCase.mixed_case? self, allow_prefixed_underscores: allow_prefixed_underscores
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
  #   'this-isAnExample_string'.swap_case                           # => 'THIS_ISaNeXAMPLE-STRING'
  #   '_Example-Case'.swap_case(preserve_prefixed_underscores: true) # => '_eXAMPLE_cASE'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String]
  def swap_case(preserve_prefixed_underscores: false)
    LuckyCase.swap_case self, preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  # Swaps character cases in string in place
  #
  # @example
  #   s = 'Swap_It'
  #   s.swap_case! # => 'sWAP-iT'
  #   s            # => 'sWAP-iT'
  #
  # @param [Boolean] preserve_prefixed_underscores
  # @return [String] self
  def swap_case!(preserve_prefixed_underscores: false)
    set_self_value self.swap_case preserve_prefixed_underscores: preserve_prefixed_underscores
  end

  #----------------------------------------------------------------------------------------------------
  # CONSTANTIZE
  #----------------------------------------------------------------------------------------------------

  # Convert the string from any case into pascal case and casts it into a constant
  #
  # @example
  #   'this-isAnExample_string'.constantize # => ThisIsAnExampleString
  #   'this/is_an/example_path'.constantize # => This::IsAn::ExamplePath
  #
  # @return [Module,Object]
  def constantize()
    LuckyCase.constantize self
  end

  #----------------------------------------------------------------------------------------------------
  # HELPERS
  #----------------------------------------------------------------------------------------------------

  private

  def set_self_value(val)
    self.replace(val)
  end

end
