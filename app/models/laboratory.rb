class Laboratory < ApplicationRecord
    extend FriendlyId
    friendly_id :name, use: :slugged
  belongs_to :department

  def self.ransackable_attributes(_auth_object = nil)
      %w[name location]
  end

  def self.ransackable_associations(_auth_object = nil)
      []
  end
  validates :name, presence: true
  validates :location, presence: true
  
end
