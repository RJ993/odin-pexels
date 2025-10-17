class StaticPagesController < ApplicationController
  def index
    client = Pexels::Client.new(ENV["pexel_api_key"])
    @collection_id = params[:collection_id]

    if @collection_id.present?
      @photos = client.collections[@collection_id, type: "photos"].media
    end
  end
end
