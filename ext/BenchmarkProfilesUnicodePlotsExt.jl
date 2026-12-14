module BenchmarkProfilesUnicodePlotsExt

using BenchmarkProfiles
import BenchmarkProfiles: performance_profile_plot, data_profile_plot
import UnicodePlots

function performance_profile_plot(
  ::UnicodePlotsBackend,
  x_plot,
  y_plot,
  max_ratio,
  xlabel,
  ylabel,
  labels,
  title,
  logscale;
  kwargs...,
)
  kwargs = Dict{Symbol, Any}(kwargs)
  kwargs[:xlabel] = xlabel
  kwargs[:ylabel] = ylabel
  kwargs[:title] = title
  kwargs[:xlim] = logscale ? 0.0 : 1.0, round(max_ratio, digits = 1)
  kwargs[:ylim] = (0, 1.1)
  kwargs[:style] = :post
  profile = UnicodePlots.stairs(x_plot[1], y_plot[1], name = labels[1]; kwargs...)  # initial plot
  for s = 2:length(labels)
    UnicodePlots.stairs!(profile, x_plot[s], y_plot[s], name = labels[s])
  end
  return profile
end

function data_profile_plot(
  ::UnicodePlotsBackend,
  T,
  xs,
  max_data,
  xlabel,
  ylabel,
  labels,
  title;
  kwargs...,
)
  kwargs = Dict{Symbol, Any}(kwargs)
  kwargs[:xlabel] = xlabel
  kwargs[:ylabel] = ylabel
  kwargs[:title] = title
  kwargs[:xlim] = (1.0, round(max_data, digits = 1))
  kwargs[:ylim] = (0, 1.1)
  kwargs[:style] = :post
  profile = UnicodePlots.stairs(T[:, 1], xs, name = labels[1]; kwargs...)
  for s = 2:size(T, 2)
    UnicodePlots.stairs!(profile, T[:, s], xs, name = labels[s])
  end
  return profile
end

end
