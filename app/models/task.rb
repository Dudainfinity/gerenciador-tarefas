class Task < ApplicationRecord
  belongs_to :user

  # Prioridades: baixa (1), média (2), alta (3)
  enum :priority, { baixa: 1, media: 2, alta: 3 }, default: :baixa

  validates :title, presence: true, length: { maximum: 120 }
  validates :priority, presence: true

  scope :pendentes, -> { where(done: false) }
  scope :concluidas, -> { where(done: true) }
  scope :por_prazo, -> { order(Arel.sql("due_date IS NULL, due_date ASC")) }

  def atrasada?
    due_date.present? && !done && due_date < Date.current
  end
end
