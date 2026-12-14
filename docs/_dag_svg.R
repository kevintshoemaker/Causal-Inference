# dag_svg(): draw a small DAG as inline SVG in the course's conventions.
# Source this from an .Rmd and call it in a chunk with echo = FALSE.
#
# nodes: data.frame with columns
#   id, label, x, y          (pixel coordinates; causality runs left to right)
#   type: "obs"    observed variable: bare label
#         "unobs"  unmeasured variable or latent construct: circled
#         "adj"    conditioned on / adjusted for: boxed
#         "error"  error term: small italic label (shown only when a lesson needs it)
#   Labels can use one subscript: "e_Y" draws e with subscript Y.
# edges: data.frame with columns from, to, and optionally
#   sign  ("+", "-", "?", "∩" hump, "∪" U shape, or "" for none)
#   curve (pixels to bow the arrow; positive bows up for a left-to-right arrow)
#   color (stroke color; default dark grey)
#   sign_at (where along a straight arrow its sign sits, 0 to 1; default 0.5)
# arcs:  data.frame with columns from, to, curve: dashed two-headed arcs (shorthand for
#        an unmeasured common cause), drawn as a curve.

dag_svg <- local({
  counter <- 0
  function(nodes, edges = NULL, arcs = NULL, width = 560, height = 200) {
    counter <<- counter + 1
    mid <- paste0("dagarrow", counter)
    ink <- "#2c3e50"
    nodes$type[is.na(nodes$type)] <- "obs"
    main <- sub("_.*$", "", nodes$label)
    nodes$w <- ifelse(nodes$type == "error", 22, nchar(main) * 8.3 + 16)
    nodes$h <- ifelse(nodes$type == "error", 20, 30)
    pos <- function(id) nodes[match(id, nodes$id), ]

    # distance from a node's centre to its edge along unit direction (ux, uy)
    reach <- function(n, ux, uy) {
      rx <- n$w / 2 + ifelse(n$type == "obs", 2, 7)
      ry <- n$h / 2 + ifelse(n$type == "obs", 1, 5)
      1 / sqrt((ux / rx)^2 + (uy / ry)^2)
    }
    unit <- function(dx, dy) { d <- sqrt(dx^2 + dy^2); c(dx / d, dy / d) }

    label_svg <- function(n) {
      parts <- strsplit(n$label, "_", fixed = TRUE)[[1]]
      italic <- if (n$type == "error") ' font-style="italic"' else ""
      txt <- parts[1]
      if (length(parts) > 1)
        txt <- sprintf('%s<tspan dy="5" font-size="11">%s</tspan>', parts[1], parts[2])
      sprintf('<text x="%.1f" y="%.1f" text-anchor="middle" font-size="%d"%s fill="%s">%s</text>',
              n$x, n$y + 5, ifelse(n$type == "error", 15, 15), italic, ink, txt)
    }

    shape_svg <- function(n) {
      if (n$type == "unobs")
        sprintf('<ellipse cx="%.1f" cy="%.1f" rx="%.1f" ry="%.1f" fill="white" stroke="%s" stroke-width="1.6"/>',
                n$x, n$y, n$w / 2 + 4, n$h / 2 + 3, ink)
      else if (n$type == "adj")
        sprintf('<rect x="%.1f" y="%.1f" width="%.1f" height="%.1f" fill="white" stroke="%s" stroke-width="1.6"/>',
                n$x - n$w / 2 - 2, n$y - n$h / 2 - 1, n$w + 4, n$h + 2, ink)
      else ""
    }

    # a straight or bowed connector between two nodes, trimmed to their edges
    connector <- function(a, b, curve = 0, at = 0.5) {
      if (curve == 0) {
        u <- unit(b$x - a$x, b$y - a$y)
        s <- c(a$x, a$y) + u * reach(a, u[1], u[2])
        e <- c(b$x, b$y) - u * (reach(b, u[1], u[2]) + 2)
        list(d = sprintf("M %.1f %.1f L %.1f %.1f", s[1], s[2], e[1], e[2]),
             mid = s + (e - s) * at, u = u)
      } else {
        u0 <- unit(b$x - a$x, b$y - a$y)
        nrm <- c(u0[2], -u0[1])                  # points "up" for a left-to-right arrow
        cp <- c((a$x + b$x) / 2, (a$y + b$y) / 2) + nrm * curve * 2
        ua <- unit(cp[1] - a$x, cp[2] - a$y)
        ub <- unit(b$x - cp[1], b$y - cp[2])
        s <- c(a$x, a$y) + ua * reach(a, ua[1], ua[2])
        e <- c(b$x, b$y) - ub * (reach(b, ub[1], ub[2]) + 2)
        list(d = sprintf("M %.1f %.1f Q %.1f %.1f %.1f %.1f", s[1], s[2], cp[1], cp[2], e[1], e[2]),
             mid = 0.25 * s + 0.5 * cp + 0.25 * e, u = u0)
      }
    }

    out <- c(sprintf('<svg viewBox="0 0 %d %d" width="%d" height="%d" role="img" style="max-width:100%%;height:auto;font-family:Lato,Helvetica,Arial,sans-serif">',
                     width, height, width, height),
             sprintf('<defs><marker id="%s" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0,0 L10,5 L0,10 z" fill="%s"/></marker></defs>',
                     mid, ink))

    if (!is.null(edges)) for (i in seq_len(nrow(edges))) {
      ed <- edges[i, ]
      curve <- if (!is.null(ed$curve) && !is.na(ed$curve)) ed$curve else 0
      col <- if (!is.null(ed$color) && !is.na(ed$color)) ed$color else ink
      at <- if (!is.null(ed$sign_at) && !is.na(ed$sign_at)) ed$sign_at else 0.5
      cn <- connector(pos(ed$from), pos(ed$to), curve, at)
      out <- c(out, sprintf('<path d="%s" fill="none" stroke="%s" stroke-width="1.6" marker-end="url(#%s)"/>',
                            cn$d, col, mid))
      sg <- if (!is.null(ed$sign) && !is.na(ed$sign)) ed$sign else ""
      if (nzchar(sg)) {
        p <- cn$mid + c(cn$u[2], -cn$u[1]) * 12
        sg_txt <- if (sg == "-") "−" else sg
        out <- c(out, sprintf('<text x="%.1f" y="%.1f" text-anchor="middle" font-size="16" font-weight="bold" fill="%s">%s</text>',
                              p[1], p[2] + 5, ink, sg_txt))
      }
    }

    if (!is.null(arcs)) for (i in seq_len(nrow(arcs))) {
      ar <- arcs[i, ]
      cn <- connector(pos(ar$from), pos(ar$to), ar$curve)
      out <- c(out, sprintf('<path d="%s" fill="none" stroke="%s" stroke-width="1.6" stroke-dasharray="6,4" marker-start="url(#%s)" marker-end="url(#%s)"/>',
                            cn$d, ink, mid, mid))
    }

    for (i in seq_len(nrow(nodes))) {
      out <- c(out, shape_svg(nodes[i, ]), label_svg(nodes[i, ]))
    }
    out <- out[nzchar(out)]
    # returned as htmltools HTML so pandoc leaves the SVG markup alone
    htmltools::HTML(paste0('<div class="dag-figure">', paste(out, collapse = ""), "</svg></div>"))
  }
})
