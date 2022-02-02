# frozen_string_literal: true

namespace :figures do
  task import: :environment do
    FigureImporter.import
  end
end
