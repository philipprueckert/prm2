class ActivityLog < ApplicationRecord
  self.record_timestamps = false

  belongs_to :item, polymorphic: true
end
