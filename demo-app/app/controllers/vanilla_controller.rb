class VanillaController < ApplicationController
  layout "vanilla_standalone"

  # Override the SetFlavor concern - force vanilla
  before_action do
    UltimateTurboModal.flavor = :vanilla
  end

  def index
  end

  def modal
  end
end
