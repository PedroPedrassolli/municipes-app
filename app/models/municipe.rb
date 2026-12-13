class Municipe < ApplicationRecord
  FORMATOS_DE_FOTO = %w[ image/png image/jpeg image/webp ].freeze
  TAMANHO_MAXIMO_DA_FOTO = 5.megabytes
  NOME_COMPLETO = /\A\p{L}[\p{L}'’-]*(\s+\p{L}[\p{L}'’.-]*)+\z/

  has_one :endereco, dependent: :destroy
  has_one_attached :photo
  accepts_nested_attributes_for :endereco

  normalizes :name, with: ->(nome) { nome.squish }
  normalizes :email, with: ->(email) { email.strip.downcase }
  normalizes :cpf, :cns, :phone, with: ->(numero) { numero.gsub(/\D/, "") }

  validates :name, :cpf, :cns, :email, :birthdate, :phone, :photo, :endereco, presence: true
  validates :name, format: { with: NOME_COMPLETO }, allow_blank: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
  validates :cpf, cpf: true, allow_blank: true
  validates :cns, cns: true, allow_blank: true
  validates :phone, telefone: true, allow_blank: true
  validates :cpf, :cns, :email, :phone, uniqueness: true, allow_blank: true
  validates :status, inclusion: { in: [ true, false ] }
  validate :nascimento_nos_ultimos_120_anos, if: :birthdate
  validate :foto_aceita, if: -> { photo.attached? }

  private

  def nascimento_nos_ultimos_120_anos
    return if birthdate.between?(120.years.ago.to_date, Date.yesterday)

    errors.add(:birthdate, :fora_do_intervalo)
  end

  def foto_aceita
    errors.add(:photo, :formato) unless photo.blob.content_type.in?(FORMATOS_DE_FOTO)
    errors.add(:photo, :tamanho) if photo.blob.byte_size > TAMANHO_MAXIMO_DA_FOTO
  end
end
