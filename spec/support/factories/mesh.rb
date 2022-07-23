FactoryBot.define do
  factory :mesh do
    name            { Faker::Lorem.sentence }
    scaling_factor  { Faker::Number.positive }
    x               { Faker::Number.positive }
    y               { Faker::Number.positive }
    z               { Faker::Number.positive }

    three_d_figure
    board_session
  end
end
