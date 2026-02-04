class Post < ApplicationRecord
  belongs_to :category
  has_many :comments, dependent: :destroy

  validates :title, :body, :author, presence: true
end
