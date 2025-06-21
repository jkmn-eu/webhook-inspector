# This model is the endpoint, assigned to a User, on which they can send requests

class WebhookEndpoint < ApplicationRecord
  belongs_to :user

  before_create :define_uuid, unless: :uuid?

  private

  def define_uuid
    self.uuid = SecureRandom.uuid
  end

end
