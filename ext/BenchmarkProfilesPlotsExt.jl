module BenchmarkProfilesPlotsExt

using BenchmarkProfiles
import BenchmarkProfiles: performance_profile_plot, data_profile_plot, powertick
import Plots

"""
Keyword arguments specific to the `PlotsBackend` backend:

* `linestyles::Vector{Symbol}`: a list of line styles.

Other keyword arguments are passed to `Plots.plot!` for each solver. To give each solver
its own color, use `palette` (for example `palette = [:black, :red, :blue]`); a single
`color` applies to every line.
"""
BenchmarkProfiles.performance_profile

function performance_profile_plot(
  ::PlotsBackend,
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
  linestyles = pop!(kwargs, :linestyles, Symbol[])
  profile = Plots.plot(
    xlabel = xlabel,
    ylabel = ylabel,
    title = title,
    xlims = (logscale ? 0.0 : 1.0, 1.1 * max_ratio),
    ylims = (0, 1.1),
  )  # initial plot
  for s = 1:length(labels)
    if length(linestyles) > 0
      kwargs[:linestyle] = linestyles[s]
    end
    Plots.plot!(x_plot[s], y_plot[s], t = :steppost, label = labels[s]; kwargs...)  # add to initial plot
  end
  if logscale
    for xt in Plots.xticks(profile)
      Plots.plot!(xticks = (xt[1], map(x -> powertick(x), xt[2])))
      Plots.plot!(xtickfontsize = 10)
    end
  end
  return profile
end

function data_profile_plot(
  ::PlotsBackend,
  T,
  xs,
  max_data,
  xlabel,
  ylabel,
  labels,
  title;
  kwargs...,
)
  profile = Plots.plot()  # initial empty plot
  for s = 1:size(T, 2)
    Plots.plot!(T[:, s], xs, t = :steppost, label = labels[s]; kwargs...)
  end
  Plots.xlims!(0.0, 1.1 * max_data)
  Plots.ylims!(0, 1.1)
  Plots.xlabel!(xlabel)
  Plots.ylabel!(ylabel)
  Plots.title!(title)
  return profile
end

end
