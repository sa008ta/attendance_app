class TeachersController < ApplicationController
  def new
    @teacher = Teacher.new
  end

  def create
    @teacher = Teacher.new(teacher_params)
    if @teacher.save
      puts "ハロー"
      session[:teacher_id] = @teacher.id
      redirect_to teacher_path(@teacher), notice: "Signed in"
    else
      puts @teacher
      render :new
    end
  end

  def show
    @teacher = Teacher.find(params[:id])    
  end

  private
  def teacher_params
    params.require(:teacher).permit(:name, :teacher_number, :password, :password_confirmation)
  end
end
