class AddMeshes < ActiveRecord::Migration[6.1]
  def change
    create_table :meshes do |t|
      t.string :name
      t.integer :object_type
      t.float :width
      t.float :depth
      t.float :height
      t.float :rot_x
      t.float :rot_y
      t.float :rot_z
      t.float :x
      t.float :y
      t.float :z

      t.timestamps
    end
  end
end
