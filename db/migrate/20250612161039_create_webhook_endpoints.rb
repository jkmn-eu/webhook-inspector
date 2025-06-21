class CreateWebhookEndpoints < ActiveRecord::Migration[7.2]
  def change
    create_table :webhook_endpoints do |t|
      t.references :user, null: false, foreign_key: true
      t.string :uuid, null: false
      t.string :target_url
      t.json :transformation_config, default: {}

      t.timestamps
    end
    add_index :webhook_endpoints, [:uuid], unique: true
  end
end
