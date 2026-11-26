class BootstrapBreadcrumbsBuilder < BreadcrumbsOnRails::Breadcrumbs::Builder
  def render
    @context.content_tag(:nav, "aria-label": "breadcrumb") do
      @context.content_tag(:ol, class: "breadcrumb") do
        @elements.map { |e| render_element(e) }.join.html_safe
      end
    end
  end

  def render_element(element)
    current = @context.current_page?(compute_path(element))
    @context.content_tag(:li, class: "breadcrumb-item#{' active' if current}") do
      current ? compute_name(element) : @context.link_to(compute_name(element), compute_path(element))
    end
  end
end