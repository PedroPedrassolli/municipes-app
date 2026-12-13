class MunicipesController < ApplicationController
  before_action :set_municipe, only: %i[ show edit update ]

  def index
    @municipes = Municipe.order(:name).map { |municipe| MunicipeDecorator.new(municipe) }
  end

  def show
    @municipe = MunicipeDecorator.new(@municipe)
  end

  def new
    @municipe = Municipe.new(endereco: Endereco.new)
  end

  def edit
  end

  def create
    @municipe = Municipe.new(municipe_params)

    if @municipe.save
      redirect_to @municipe, notice: "Cadastro salvo."
    else
      render :new, status: :unprocessable_content
    end
  end

  def update
    if @municipe.update(municipe_params)
      redirect_to @municipe, notice: "Cadastro atualizado."
    else
      render :edit, status: :unprocessable_content
    end
  end

  private

  def set_municipe
    @municipe = Municipe.find(params[:id])
  end

  def municipe_params
    params.expect(municipe: [
      :name, :cpf, :cns, :email, :birthdate, :phone, :photo, :status,
      endereco_attributes: [ :id, :zipcode, :address, :complement, :neighborhood, :city, :state ]
    ])
  end
end
