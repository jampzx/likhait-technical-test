class Category < ApplicationRecord
  has_many :expenses, dependent: :destroy

  # Validations
  validates :name, presence: true, uniqueness: { case_sensitive: false }
  validates :name, length: { minimum: 2, maximum: 50 }

  # Scopes
  scope :ordered_by_name, -> { order(:name) }
end
