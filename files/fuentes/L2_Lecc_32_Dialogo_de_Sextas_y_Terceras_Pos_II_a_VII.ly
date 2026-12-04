\version "2.24.4"
#(set-global-staff-size 17.6)

\paper {
  paper-width = 175\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 12\mm
  short-indent = 5\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \normalsize "32" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key d \major
        \time 3/4
        <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "D (Pregunta en 6as)" } <e' cis''>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <d fis>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" }^\markup { \sans \bold \small "D (Respuesta en 3as)" } <cis e>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } <d fis>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } | <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "G → A7" } <a fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <e cis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } | <d fis>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" }^\markup { \sans \bold \small "D" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d'\2 b'\1>4 <e'\2 cis''\1>4 <d'\2 b'\1>4 | <d\4 fis\3>4 <cis\4 e\3>4 <d\4 fis\3>4 | <b\2 g'\1>4 <a\2 fis'\1>4 <e\3 cis'\2>4 | <d\4 fis\3>4 <d\4 fis\3 d'\2 a'\1>2 | \bar "|."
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
