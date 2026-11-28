class Department < ApplicationRecord
    extend FriendlyId
    friendly_id :name, use: :slugged
    has_many :students, dependent:  :destroy
    has_many :teachers, dependent: :destroy
    has_many :laboratories, dependent: :destroy

    def self.ransackable_attributes(_auth_object = nil)
        %w[name location]
    end

    def self.ransackable_associations(_auth_object = nil)
        []
    end

    validates :name, presence: true, uniqueness: { case_sensitive: false }
    validates :location, presence: true
end
