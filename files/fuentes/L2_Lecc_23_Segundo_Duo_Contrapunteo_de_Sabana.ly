\version "2.24.4"
#(set-global-staff-size 16.4)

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
      instrumentName = \markup { \bold \normalsize "23 (I)" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 62
        \key d \major
        \time 6/8
        d8\downbow->^\markup { \sans \bold \small "D (Pregunta I)" } a8\upbow fis'8-1\downbow a'4.-4\downbow^\markup { \tiny \italic "ap. aire" } | b'4.-3\downbow^\markup { \tiny \italic "ap. aire" }^\markup { \sans \bold \small "G (Respuesta II)" } a'8-1\downbow g'8-2\upbow fis'8-1\downbow | cis'8-3\downbow->^\markup { \sans \bold \small "A7 (Terceras unidas)" } b8-1\upbow a8\downbow g'8-2\downbow-> e'8\upbow cis'8-3\downbow | d'4.-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d' b'>4._\markup { \halign #0.45 \tiny \italic \bold "P+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a\2>8 <fis'\1>8 <a'\1>4. | <b'\1>4. <a'\1>8 <g'\1>8 <fis'\1>8 | <cis'\2>8 <b\2>8 <a\2>8 <g'\1>8 <e'\1>8 <cis'\2>8 | <d'\2>4. <d'\2 b'\1>4. | \bar "|."
      }
    >>
    
    \new StaffGroup \with {
      instrumentName = \markup { \bold \small "Bdla. II" }
      shortInstrumentName = \markup { \tiny "B.II" }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
        fontSize = #-1.5
        \override StaffSymbol.staff-space = #(magstep -1.5)
      } {
        \clef "treble_8"
        \key d \major
        \time 6/8
        d4.-4\downbow^\markup { \tiny \italic "ap." } d8\downbow-> a8\upbow d'8-4\downbow | g8-4\downbow-> b8-1\upbow d'8-4\downbow g4.-4\downbow^\markup { \tiny \italic "ap." } | e8-1\downbow-> d8\upbow cis8-3\downbow a8\downbow-> fis8-3\upbow e8-1\downbow | d4.\downbow^\markup { \tiny \italic "ap." } <d fis>4._\markup { \halign #0.45 \tiny \italic \bold "P+m" } |
        \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        fontSize = #-1.5
        \override StaffSymbol.staff-space = #(magstep -1.5)
      } {
        \time 6/8
        <d\4>4. <d\3>8 <a\2>8 <d'\2>8 | <g\3>8 <b\2>8 <d'\2>8 <g\3>4. | <e\3>8 <d\3>8 <cis\4>8 <a\2>8 <fis\3>8 <e\3>8 | <d\3>4. <d\4 fis\3>4. |
        \bar "|."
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
