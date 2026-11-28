class Teacher < ApplicationRecord
  extend FriendlyId
  friendly_id :name, use: :slugged

  belongs_to :department, counter_cache: :teachers_count
  has_many :subjects, dependent: :destroy
  has_many :sections, through: :subjects

  def self.ransackable_attributes(_auth_object = nil)
    %w[name email specialization]
  end

  def self.ransackable_associations(_auth_object = nil)
    []
  end
  
    validates :name, presence: true, uniqueness: { case_sensitive: false }
    validates :email, presence: true, uniqueness: true,
            format: { with: URI::MailTo::EMAIL_REGEXP }
    validates :specialization, presence: true

end