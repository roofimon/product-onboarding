class Auction < ApplicationRecord
  belongs_to :product
  belongs_to :provider, class_name: 'User'

  enum :status, {
    created: 0,
    approved: 1,
    opened: 2,
    closed: 3
  }, default: :created

  validates :start_date, :start_time, :end_date, :end_time, presence: true
  validates :status, presence: true
end
