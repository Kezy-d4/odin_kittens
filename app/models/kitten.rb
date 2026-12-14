class Kitten < ApplicationRecord
  validates :name, :age, :cuteness, :softness, presence: true
  validates :cuteness, :softness, inclusion: { in: 1..10 }
  validates :age, inclusion: { in: 0.. }

  def to_s
    "#{name}, aged #{age}"
  end
end
