class Endereco < ApplicationRecord
  UFS = %w[ AC AL AM AP BA CE DF ES GO MA MG MS MT PA PB PE PI PR RJ RN RO RR RS SC SE SP TO ].freeze

  belongs_to :municipe

  normalizes :zipcode, with: ->(cep) { cep.gsub(/\D/, "") }
  normalizes :state, with: ->(uf) { uf.strip.upcase }

  validates :zipcode, :address, :complement, :neighborhood, :city, :state, presence: true
  validates :zipcode, cep: true, allow_blank: true
  validates :state, inclusion: { in: UFS }, allow_blank: true
end
