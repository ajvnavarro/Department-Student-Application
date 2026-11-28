class Student < ApplicationRecord
  extend FriendlyId
  friendly_id :name, use: :slugged
  belongs_to :department, counter_cache: :students_count
  has_many :classlists, dependent: :destroy
  has_many :sections, through: :classlists, dependent: :destroy
 
  def self.ransackable_attributes(_auth_object = nil)
    %w[name program year_level]
  end

  def self.ransackable_associations(_auth_object = nil)
    []
  end

  validates :name, presence: true, length: { maximum: 100 }
  validates :program, presence: true
  validates :year_level, presence: true,
            numericality: { only_integer: true, greater_than: 1, less_than_or_equal_to: 5 }
  
end