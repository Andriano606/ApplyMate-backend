class User < ApplicationRecord
  validates :email, presence: true, uniqueness: true
  validates :provider, :uid, presence: true

  def self.from_google(uid:, email:, name:, picture:)
    find_or_create_by(provider: "google", uid: uid).tap do |u|
      u.update!(email: email, name: name, picture: picture)
    end
  end
end
