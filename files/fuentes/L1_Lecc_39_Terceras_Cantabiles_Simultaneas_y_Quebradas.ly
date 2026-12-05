\version "2.24.4"
#(set-global-staff-size 15.8)

\paper {
  paper-width = 175\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 11\mm
  short-indent = 4\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \normalsize "39" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 3/4
        <d fis>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" }^\markup { \sans \bold \small "D (Simultáneas P+m)" } <cis e>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } <b, d>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } | <d g>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" }^\markup { \sans \bold \small "G → D" } <d fis>2_\markup { \halign #0.45 \tiny \italic \bold "P+m" } | <b, e>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" }^\markup { \sans \bold \small "Em → A7" } <cis e>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } <a, e>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } | <d fis>2_\markup { \halign #0.45 \tiny \italic \bold "P+m" }^\markup { \sans \bold \small "D" } a,4\downbow^\markup { \tiny \italic "ap." } | \break d8-4\downbow^\markup { \sans \bold \small "Quebradas (P + m↑)" } fis8-3_\markup { \italic \bold "m↑" } cis8-3\downbow e8-1_\markup { \italic \bold "m↑" } b,8-1\downbow d8_\markup { \italic \bold "m↑" } | b,8-1\downbow^\markup { \sans \bold \small "G/B" } d8_\markup { \italic \bold "m↑" } cis8-3\downbow e8-1_\markup { \italic \bold "m↑" } d8-4\downbow fis8-3_\markup { \italic \bold "m↑" } | cis8-3\downbow^\markup { \sans \bold \small "A7" } e8-1_\markup { \italic \bold "m↑" } b,8-1\downbow d8_\markup { \italic \bold "m↑" } a,8\downbow e8-1_\markup { \italic \bold "m↑" } | cis8-3\downbow^\markup { \sans \bold \small "D" } e8-1_\markup { \italic \bold "m↑" } <d fis>2_\markup { \halign #0.45 \tiny \italic \bold "P+m" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4 fis\3>4 <cis\4 e\3>4 <b,\4 d\3>4 | <d\4 g\3>4 <d\4 fis\3>2 | <b,\4 e\3>4 <cis\4 e\3>4 <a,\4 e\3>4 | <d\4 fis\3>2 <a,\4>4 | <d\4>8 <fis\3>8 <cis\4>8 <e\3>8 <b,\4>8 <d\3>8 | <b,\4>8 <d\3>8 <cis\4>8 <e\3>8 <d\4>8 <fis\3>8 | <cis\4>8 <e\3>8 <b,\4>8 <d\3>8 <a,\4>8 <e\3>8 | <cis\4>8 <e\3>8 <d\4 fis\3>2 | \bar "|."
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
