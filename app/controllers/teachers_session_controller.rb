class TeachersSessionController < ApplicationController
  def new
  end

  def create
    @Teacher = Teacher.find_by(teacher_number: params[:teacher_number])
    if @Teacher && @Teacher.authenticate(params[:password])
      session[:teacher_id] = @Teacher.id
      redirect_to @Teacher, notice: "ログインしました"
    else
      flash.now[:alert] = "ユーザーIDかパスワードが違います"
      render :new
    end
  end

  def destroy
    session[:teacher_id] = nil
    redirect_to root_path, notice: "ログアウトしました"
  end


end
