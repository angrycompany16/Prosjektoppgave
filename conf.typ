



#let statement(title: "", type: "Theorem", ignoreProof: false, content, proof) = block[
  #context counter(type).step()

  #if title != "" [
    * #type #context counter(type).display():* (#title)
  ] else [
    * #type #context counter(type).display():*
  ]

  #block[
    #set text(style: "italic")
    #content
  ]

  #if not ignoreProof [
    *Proof:*

    #proof
    #h(1fr)
    #sym.square.filled.medium
  ]
]

