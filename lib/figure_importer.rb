# frozen_string_literal: true

class FigureImporter
  def self.import
    Dir.foreach(Rails.root.join('3d_models')) do |gltf_file|
      name, ending = gltf_file.split('.')
      next unless ending == 'gltf'
    
      figure = ThreeDFigure.find_or_create_by(name: name)
      figure.gltf_file.purge if figure.gltf_file.attached?
      figure.gltf_file.attach(
        io: File.open(Rails.root.join("3d_models/#{gltf_file}")), 
        filename: "#{figure.id}.gltf"
      )
    end    
  end
end
