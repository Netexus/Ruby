class LinksController < ApplicationController
  allow_unauthenticated_access only: :show

  def create
    @link = Current.user.links.build(link_params)

    if @link.save
      redirect_to dashboard_path, notice: "Link shortened successfully!"
    else
      redirect_to dashboard_path, alert: "Invalid URL. Make sure it starts with http or https."
    end
  end

  def show
    @link = Link.find_by!(short_code: params[:short_code])
    @link.increment!(:clicks_count)
    redirect_to @link.original_url, allow_other_host: true
  end

  private

  def link_params
    params.require(:link).permit(:original_url)
  end
end