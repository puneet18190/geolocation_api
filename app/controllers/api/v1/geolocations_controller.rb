module Api
  module V1
    class GeolocationsController < ApplicationController
      before_action :authenticate!

      def create
        return render_error("query is required", :bad_request) if params[:query].blank?

        record = GeolocationService.new.create(params[:query])

        render json: GeolocationSerializer.new(record), status: :created

      rescue ActiveRecord::RecordInvalid => e
        render_error(e.message, :unprocessable_content)

      rescue StandardError => e
        render_error("Geolocation service failed: #{e.message}", :unprocessable_content)
      end

      def show
        return render_error("query is required", :bad_request) if params[:query].blank?

        record = Geolocation.find_by!(query: params[:query])

        render json: GeolocationSerializer.new(record), status: :ok

      rescue ActiveRecord::RecordNotFound
        render_error("Geolocation not found", :not_found)
      end

      def destroy
        return render_error("query is required", :bad_request) if params[:query].blank?

        record = Geolocation.find_by!(query: params[:query])

        record.destroy!

        head :no_content

      rescue ActiveRecord::RecordNotFound
        render_error("Geolocation not found", :not_found)
      end

      private

      def authenticate!
        token = request.headers["Authorization"]

        return if token == ENV["API_TOKEN"]

        render json: { error: "Unauthorized" }, status: :unauthorized
      end

      def render_error(message, status)
        render json: {
          errors: [
            {
              detail: message,
              status: Rack::Utils::SYMBOL_TO_STATUS_CODE[status].to_s
            }
          ]
        }, status: status
      end
    end
  end
end
