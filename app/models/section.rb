class Section < ApplicationRecord
  extend FriendlyId
  friendly_id :name, use: :slugged
  belongs_to :subject, counter_cache: :section_count
  has_many :classlists, dependent: :destroy
  has_many :students, through: :classlists, dependent: :destroy

  def display_name
    [ subject&.name, name ].compact_blank.join(" - ")
  end

  def self.ransackable_attributes(_auth_object = nil)
    %w[name room timeslot]
  end

  def self.ransackable_associations(_auth_object = nil)
    []
  end
  validates :name, presence: true
  validates :room, presence: true
  validates :timeslot, presence: true

end
