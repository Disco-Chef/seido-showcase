# frozen_string_literal: true

class ButtonComponent < ApplicationComponent
  VARIANTS = {
    primary: "bg-primary-600 text-white hover:bg-primary-700 active:bg-primary-800 focus-visible:ring-primary-500",
    secondary: "bg-secondary-600 text-white hover:bg-secondary-700 active:bg-secondary-800 focus-visible:ring-secondary-500",
    success: "bg-success-600 text-white hover:bg-success-700 active:bg-success-800 focus-visible:ring-success-500",
    warning: "bg-warning-600 text-white hover:bg-warning-700 active:bg-warning-800 focus-visible:ring-warning-500",
    danger: "bg-danger-600 text-white hover:bg-danger-700 active:bg-danger-800 focus-visible:ring-danger-500",
    ghost: "bg-transparent text-gray-700 hover:bg-gray-100 active:bg-gray-200 focus-visible:ring-gray-500",
    ghost_danger: "bg-transparent text-gray-400 hover:text-danger-600 active:text-danger-700 focus-visible:ring-danger-500",
    outline_primary: "border-2 border-primary-600 text-primary-600 hover:bg-primary-50 active:bg-primary-100 focus-visible:ring-primary-500",
    outline_secondary: "border-2 border-secondary-600 text-secondary-600 hover:bg-secondary-50 active:bg-secondary-100 focus-visible:ring-secondary-500",
    outline_success: "border-2 border-success-600 text-success-600 hover:bg-success-50 active:bg-success-100 focus-visible:ring-success-500",
    outline_danger: "border-2 border-danger-600 text-danger-600 hover:bg-danger-50 active:bg-danger-100 focus-visible:ring-danger-500"
  }.freeze

  SIZES = {
    icon: "p-1 min-h-[40px] min-w-[44px]",
    sm: "px-3 py-1.5 text-sm min-h-[36px]",
    md: "px-4 py-2 text-sm min-h-[40px]",
    lg: "px-6 py-3 text-base min-h-[48px]"
  }.freeze

  def initialize(
    label: nil,
    variant: :primary,
    size: :md,
    icon: nil,
    icon_position: :left,
    href: nil,
    method: nil,
    type: "button",
    turbo_frame: nil,
    turbo_confirm: nil,
    disabled: false,
    full_width: false,
    classes: nil,
    **html_options
  )
    @label = label
    @variant = variant.to_sym
    @size = size.to_sym
    @icon = icon
    @icon_position = icon_position.to_sym
    @href = href
    @method = method
    @type = type
    @turbo_frame = turbo_frame
    @turbo_confirm = turbo_confirm
    @disabled = disabled
    @full_width = full_width
    @classes = classes
    @html_options = html_options
  end

  def call
    if @href
      link_or_button
    else
      button_tag
    end
  end

  private

  def link_or_button
    if @method && @method != :get
      button_to(@href, method: @method, class: css_classes, disabled: @disabled, data: data_attributes, **aria_attributes) do
        button_content
      end
    else
      link_to(@href, class: css_classes, data: data_attributes, **aria_attributes, **@html_options) do
        button_content
      end
    end
  end

  def button_tag
    tag.button(class: css_classes, disabled: @disabled, type: @type, **aria_attributes, **@html_options) do
      button_content
    end
  end

  def button_content
    parts = []
    parts << render_icon if @icon && @icon_position == :left
    parts << content_or_label
    parts << render_icon if @icon && @icon_position == :right
    safe_join(parts)
  end

  def content_or_label
    content || @label
  end

  def render_icon
    icon_classes = @icon_position == :left ? "mr-2 -ml-0.5" : "ml-2 -mr-0.5"
    render IconComponent.new(name: @icon, size: :sm, classes: icon_classes)
  end

  def css_classes
    class_names(
      "inline-flex items-center justify-center",
      "font-medium",
      "rounded-lg",
      "transition-colors duration-150",
      "focus:outline-none focus-visible:ring-2 focus-visible:ring-offset-2",
      "cursor-pointer",
      "disabled:opacity-50 disabled:cursor-not-allowed",
      "touch-action-manipulation",
      VARIANTS[@variant],
      SIZES[@size],
      @full_width ? "w-full" : nil,
      @classes
    )
  end

  def data_attributes
    data = {}
    data[:turbo_frame] = @turbo_frame if @turbo_frame
    data[:turbo_confirm] = @turbo_confirm if @turbo_confirm
    data.presence
  end

  def aria_attributes
    attrs = {}
    attrs[:"aria-disabled"] = "true" if @disabled
    attrs
  end
end
