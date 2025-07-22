require "test_helper"

class ContactTest < ActiveSupport::TestCase
  test "enum mapping" do
    contact = Contact.new
    assert_equal 0, contact.frequency_cluster_before_type_cast
    contact.weekly!
    assert_equal "weekly", contact.frequency_cluster
  end
end
