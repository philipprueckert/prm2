class Contact < ApplicationRecord
  has_many :interactions, dependent: :destroy

  enum frequency_cluster: {
    daily: 0,
    weekly: 1,
    monthly: 2,
    quarterly: 3,
    yearly: 4
  }
end
