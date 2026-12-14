module BenchmarkProfilesPGFPlotsXExt

using BenchmarkProfiles
import BenchmarkProfiles: performance_profile_plot, data_profile_plot
import PGFPlotsX

function performance_profile_plot(
  ::PGFPlotsXBackend,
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
  length(linestyles) > 0 && (@warn "linestyles are not yet supported")

  profile = PGFPlotsX.Axis(
    PGFPlotsX.Options(
      "xmode" => "normal",
      "xmin" => logscale ? 0.0 : 1.0,
      "xmax" => round(max_ratio, digits = 1),
      "ymin" => 0.0,
      "ymax" => 1.1,
      "xticklabel" =>
        logscale ? raw"$2^{\pgfmathprintnumber\tick}$" : raw"$\pgfmathprintnumber\tick$",
      "xmajorgrids" => true,
      "ymajorgrids" => true,
      "xlabel" => xlabel,
      "ylabel" => ylabel,
      "title" => title,
      "legend pos" => "south east",
      "width" => "16cm",
      "height" => "9cm",
      kwargs...,
    ),
  )
  for s = 1:length(labels)
    if length(y_plot[s]) > 1
      y_plot[s][end] = y_plot[s][end - 1]
    end
    push!(
      profile,
      PGFPlotsX.PlotInc(
        PGFPlotsX.Options("const plot" => true, "no marks" => true, "mark" => "none"),
        PGFPlotsX.Coordinates(x_plot[s], y_plot[s]),
      ),
    )
    push!(profile, PGFPlotsX.LegendEntry(labels[s]))
  end
  return profile
end

function data_profile_plot(
  ::PGFPlotsXBackend,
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
  linestyles = pop!(kwargs, :linestyles, Symbol[])
  length(linestyles) > 0 && (@warn "linestyles are not yet supported")

  profile = PGFPlotsX.Axis(
    PGFPlotsX.Options(
      "xmin" => 0.0,
      "xmax" => 1.1 * max_data,
      "ymin" => 0.0,
      "ymax" => 1.1,
      "xmajorgrids" => true,
      "ymajorgrids" => true,
      "xlabel" => xlabel,
      "ylabel" => ylabel,
      "title" => title,
      "legend pos" => "south east",
      "width" => "16cm",
      "height" => "9cm",
      kwargs...,
    ),
  )  # initial empty plot
  for s = 1:size(T, 2)
    push!(
      profile,
      PGFPlotsX.PlotInc(
        PGFPlotsX.Options("const plot" => true, "no marks" => true, "mark" => "none"),
        PGFPlotsX.Coordinates(T[:, s], xs),
      ),
    )
    push!(profile, PGFPlotsX.LegendEntry(labels[s]))
  end
  return profile
end

end
