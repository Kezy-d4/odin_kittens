class KittensController < ApplicationController
  def index
    @kittens = Kitten.all
    respond_to do |format|
      format.html # index.html.erb
      format.json { render json: @kittens }
    end
  end

  def show
    set_kitten
    respond_to do |format|
      format.html # index.html.erb
      format.json { render json: @kitten }
    end
  end

  def new
    @kitten = Kitten.new
  end

  def create
    @kitten = Kitten.new(kitten_params)
    if @kitten.save
      flash[:notice] = "Kitten created successfully"
      redirect_to @kitten
    else
      flash[:alert] = "Kitten creation failed"
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    set_kitten
  end

  def update
    set_kitten
    if @kitten.update(kitten_params)
      flash[:notice] = "Kitten updated successfully"
      redirect_to @kitten
    else
      flash[:alert] = "Kitten update failed"
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    set_kitten
    @kitten.destroy
    flash[:notice] = "Kitten deleted successfully"
    redirect_to root_path
  end

  private

  def kitten_params
    params.expect(kitten: [ :name, :age, :cuteness, :softness ])
  end

  def set_kitten
    @kitten = Kitten.find(params[:id])
  end
end
