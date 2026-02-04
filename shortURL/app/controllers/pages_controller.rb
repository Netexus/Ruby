class PagesController < ApplicationController
  allow_unauthenticated_access only: :home

    def home
      redirect_to dashboard_path if authenticated?
    end

    def dashboard
      redirect_to root_path unless authenticated?
      @links = Current.user.links.order(created_at: :desc)
    end

end