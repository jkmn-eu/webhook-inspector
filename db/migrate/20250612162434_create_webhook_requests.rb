class CreateWebhookRequests < ActiveRecord::Migration[7.2]
  def change
    create_table :webhook_requests do |t|
      t.references :webhook_endpoint, null: false, foreign_key: true
      t.json :headers
      t.text :raw_body
      t.integer :status_code
      t.text :response_body
      t.datetime :received_at

      t.timestamps
    end
  end
end
