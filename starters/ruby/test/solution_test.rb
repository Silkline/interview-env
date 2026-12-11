require "minitest/autorun"
require "solution"

class SolutionTest < Minitest::Test
  def test_adds_two_numbers
    assert_equal 5, Solution.add(2, 3)
  end
end
