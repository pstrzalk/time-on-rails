module ApplicationHelper
  NAV_LINK_CLASSES = "flex items-center gap-3 rounded-lg px-3 py-2 text-sm font-medium transition-colors whitespace-nowrap".freeze
  NAV_LINK_ACTIVE_CLASSES = "bg-purple-600/20 text-purple-200 ring-1 ring-inset ring-purple-500/30".freeze
  NAV_LINK_INACTIVE_CLASSES = "text-plum-300 hover:bg-plum-800/60 hover:text-white".freeze

  # Navigation link that is highlighted while any action of +controller+ is rendered.
  def nav_link_to(label, path, controller:, icon:)
    active = controller_name == controller
    classes = [ NAV_LINK_CLASSES, active ? NAV_LINK_ACTIVE_CLASSES : NAV_LINK_INACTIVE_CLASSES ]

    link_to path, class: classes, aria: { current: ("page" if active) } do
      safe_join([ tag.span(icon, class: "text-base leading-none", aria: { hidden: true }), label ])
    end
  end
end
