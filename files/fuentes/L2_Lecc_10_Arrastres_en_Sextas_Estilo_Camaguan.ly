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
      instrumentName = \markup { \bold \normalsize "10" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key d \major
        \time 3/4
        <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "D (Sextas II→IV→V)" }\glissando <cis' a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }\glissando <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <e' cis''>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "G → D" }\glissando <d' b'>2_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (Terceras)" } <cis e>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" }\glissando <d fis>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } | <cis' a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "D" }\glissando <d' b'>2_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <b\2 g'\1>4\glissando <cis'\2 a'\1>4\glissando <d'\2 b'\1>4 | <e'\2 cis''\1>4\glissando <d'\2 b'\1>2 | <a,\4>4 <cis\4 e\3>4\glissando <d\4 fis\3>4 | <cis'\2 a'\1>4\glissando <d'\2 b'\1>2 | \bar "|."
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
