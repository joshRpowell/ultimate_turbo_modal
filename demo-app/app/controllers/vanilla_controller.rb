class VanillaController < ApplicationController
  # Use vanilla_standalone for index, let turbo-rails handle modal layout
  layout :choose_layout

  # Override the SetFlavor concern - force vanilla
  before_action do
    UltimateTurboModal.flavor = :vanilla
  end

  def index
  end

  def modal
  end

  private

  def choose_layout
    # For Turbo Frame requests, use turbo_rails/frame layout (automatic)
    # For regular requests, use vanilla_standalone
    turbo_frame_request? ? "turbo_rails/frame" : "vanilla_standalone"
  end
end
