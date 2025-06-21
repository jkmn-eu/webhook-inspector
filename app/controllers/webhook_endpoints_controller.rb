class WebhookEndpointsController < ApplicationController
  def show
    @endpoint = params[:endpoint]
  end
end
