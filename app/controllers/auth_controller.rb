require "net/http"

class AuthController < ApplicationController
  skip_before_action :authenticate_user!

  def google
    payload = verify_google_token(params[:credential])
    return render json: { error: "Invalid token" }, status: :unauthorized unless payload

    user = User.from_google(
      uid: payload["sub"],
      email: payload["email"],
      name: payload["name"],
      picture: payload["picture"]
    )

    token = JWT.encode(
      { user_id: user.id, exp: 30.days.from_now.to_i },
      Rails.application.secret_key_base,
      "HS256"
    )

    render json: { token: token, user: serialize_user(user) }
  end

  def sign_out
    render json: { message: "Signed out" }
  end

  private

  def verify_google_token(credential)
    return nil if credential.blank?

    uri = URI("https://oauth2.googleapis.com/tokeninfo?id_token=#{credential}")
    response = Net::HTTP.get_response(uri)
    return nil unless response.is_a?(Net::HTTPSuccess)

    data = JSON.parse(response.body)
    return nil unless data["aud"] == Rails.application.credentials.dig(:google, :client_id)

    data
  rescue StandardError
    nil
  end

  def serialize_user(user)
    { id: user.id, email: user.email, name: user.name, picture: user.picture }
  end
end
