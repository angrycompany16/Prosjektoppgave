#import "@preview/fletcher:0.5.8": diagram, node, edge
#set page(width: auto, height: auto, margin: 4pt)
#set text(size: 11pt)  // match your main doc

#diagram(cell-size: 15mm, $
 U edge(Phi, ->) edge("d", pi, ->) & T M edge("dl", pi_(T M), ->, label-side: #left) \
 M
$)

#pagebreak()

#diagram(cell-size: 15mm, $
  U times V edge(m, ->) edge("d", phi, ->) & 
  U times.o V edge("dl", exists space ! space psi, "-->", label-side: #left) \
  W 
$)

