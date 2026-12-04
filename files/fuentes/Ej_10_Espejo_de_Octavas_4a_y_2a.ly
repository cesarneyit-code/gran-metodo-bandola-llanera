\version "2.24.4"
#(set-global-staff-size 18.2)

\paper {
  paper-width = 174\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 13\mm
  short-indent = 5\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \small "Bandola" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 4/4
        a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Pos. II: La (0) y Si (II)" } a4\upbow b,4-1\downbow^\markup { \tiny \italic "ap." } b4-1\upbow | cis4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Do# (IV) y Re (V)" } cis'4-3\upbow d4-4\downbow^\markup { \tiny \italic "ap." } d'4-4\upbow | bes,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Pos. I (Dm): Sib (I) ↔ Do# (IV)" } bes4-1\upbow cis4-4\downbow^\markup { \tiny \italic "ap." } cis'4-4\upbow | d4\downbow^\markup { \sans \bold \small "Octava Re (3ª y 2ª)" } d'4-4\upbow d2\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <a,\4>4 <a\2>4 <b,\4>4 <b\2>4 | <cis\4>4 <cis'\2>4 <d\4>4 <d'\2>4 | <bes,\4>4 <bes\2>4 <cis\4>4 <cis'\2>4 | <d\3>4 <d'\2>4 <d\3>2 | \bar "|."
      }
    >>
    
  >>
  \layout {
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
  }
}
