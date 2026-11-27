#import "@preview/headcount:0.1.1": dependent-numbering, reset-counter

// Some shit that I vibe coded. I need it to be able to reference statements.
#let setup(body) = {
  show ref: it => {
    let el = it.element
    if el != none and el.func() == metadata and type(el.value) == dictionary and "kind" in el.value {
      let v = el.value
      link(el.location(), [#v.kind #v.number])
    } else {
      it
    }
  }

  show figure.where(kind: "statement"): it => {
    set block(breakable: true)
    align(left, it.body)
  }

  body
}

#let statement-counter = counter("statement")




#let statement(title: "", type: "Theorem", label: none, ignoreProof: false, italicContent: true, boxed: false, content, proof) = {
  statement-counter.step()

  let box_args = if boxed {
    (stroke: 0.5pt + black, radius: 4pt, inset: 8pt, width: 100%)
  } else {
    (:)
  }

  let fig = figure(
    kind: "statement",
    supplement: type,
    numbering: (..) => statement-counter.display(dependent-numbering("1.1", levels: 2)),
    outlined: false,
    

    block[
      #block(..box_args)[
        #context [
          *#type #statement-counter.display(dependent-numbering("1.1", levels: 2)):*
          #if title != "" [(#title)]
        ]

        #set text(style: if italicContent { "italic" } else { "normal" })
        #content
      ]

      #if not ignoreProof [
        *Proof:*
        #proof
        #h(1fr)
        #sym.square.filled.medium
      ]
    ]
  )

  if label != none { [#fig#label] } else { fig }
}

#let definition(title, content, label:none) = statement(title: title, type: "Definition", label: label, ignoreProof: true, italicContent: false, boxed: true, content, [])
#let remark(content, label:none) = statement(title: "", type: "Remark", label: label, ignoreProof: true, italicContent: false, content, [])
#let example(title, content, label:none) = statement(title: title, type: "Example", label: label, ignoreProof: true, italicContent: false, content, [])
#let proposition(content, proof, label:none) = statement(title: "", type: "Proposition", label: label, ignoreProof: false, italicContent: true, boxed: true, content, proof)
#let namedproposition(title, content, proof, label:none) = statement(title: title, type: "Proposition", label: label, ignoreProof: false, italicContent: true, boxed: true, content, proof)
#let theorem(title, content, proof, label:none) = statement(title: title, type: "Theorem", label: label, ignoreProof: false, italicContent: true, boxed: true, content, proof)
#let lemma(content, proof, label:none) = statement(title: "", type: "Lemma", label: label, ignoreProof: false, italicContent: true, boxed: true, content, proof)
#let note(content, label:none) = statement(title: "", type: "Note", label: label, ignoreProof: true, italicContent: false, content, [])
#let problem(title, content, label:none) = statement(title: title, type: "Problem", label: label, ignoreProof: true, italicContent: false, boxed: true, content, [])
#let corollary(content, label:none) = statement(title: "", type: "Corollary", label: label, ignoreProof: true, italicContent: false, boxed: true, content, [])
#let proofcorollary(content, proof, label:none) = statement(title: "", type: "Corollary", label: label, ignoreProof: false, italicContent: false, boxed: true, content, proof)

// More random functions
#let evaluated(expr, size: 100%) = $lr(#expr|, size: #size)$
