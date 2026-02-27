class SessionsController < ApplicationController
  def new
  end

  def create
    @user = User.find_by(student_num: params[:student_num])
    if @user && @user.authenticate(params[:password])
      session[:user_id] = @user.id
      redirect_to @user, notice: "ログインしました"
    else
      flash.now[:alert] = "学籍番号かパスワードが違います"
      render :new
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to root_path, notice: "ログアウトしました"
  end
end
