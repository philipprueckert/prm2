require "test_helper"

class InteractionTest < ActiveSupport::TestCase
  test "belongs to contact" do
    reflection = Interaction.reflect_on_association(:contact)
    assert_equal :belongs_to, reflection.macro
  end
end
