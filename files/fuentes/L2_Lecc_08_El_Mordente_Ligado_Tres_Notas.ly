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
      instrumentName = \markup { \bold \normalsize "8" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key d \major
        \time 3/4
        \tuplet 3/2 { fis'16-1\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "D (1 golpe púa = 3 notas)" } g'16-2 fis'16)-1 } d'8-4\upbow a4\downbow d4\downbow^\markup { \tiny \italic "ap." } | \tuplet 3/2 { a'16-1\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "G (Pos. V)" } b'16-3 a'16)-1 } f'8-4\upbow g'4-1\downbow g4-3\downbow^\markup { \tiny \italic "ap." } | \tuplet 3/2 { b16-1\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "A7" } cis'16-3 b16)-1 } a8\upbow cis'4-3\downbow a,4\downbow^\markup { \tiny \italic "ap." } | \tuplet 3/2 { fis'16-1\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "D" } a'16-4 fis'16)-1 } e'8\upbow d'2-4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        \tuplet 3/2 { <fis'\1>16( <g'\1>16 <fis'\1>16) } <d'\2>8 <a\2>4 <d\3>4 | \tuplet 3/2 { <a'\1>16( <b'\1>16 <a'\1>16) } <f'\2>8 <g'\1>4 <g\3>4 | \tuplet 3/2 { <b\2>16( <cis'\2>16 <b\2>16) } <a\2>8 <cis'\2>4 <a,\4>4 | \tuplet 3/2 { <fis'\1>16( <a'\1>16 <fis'\1>16) } <e'\1>8 <d'\2>2 | \bar "|."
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
