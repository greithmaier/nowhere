class AddThreeDFigures < ActiveRecord::Migration[6.1]
  def change
    create_table :three_d_figures do |t|
      t.string :name

      t.timestamps
    end
  end
end
