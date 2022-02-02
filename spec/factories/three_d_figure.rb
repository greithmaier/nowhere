FactoryBot.define do
  factory :three_d_figure do
    name          { Faker::Lorem.sentence }

    after(:create) do |figure|
      figure.gltf_file.attach(
        io: File.open(Rails.root.join('3d_models/Pferd.gltf')), 
        filename: "#{figure.id}.gltf"
      )
    end
  end
end
