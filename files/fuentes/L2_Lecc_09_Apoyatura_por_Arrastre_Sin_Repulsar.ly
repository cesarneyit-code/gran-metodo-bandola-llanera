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
      instrumentName = \markup { \bold \normalsize "9" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key d \major
        \time 3/4
        cis'8-3\downbow(^\markup { \tiny \italic "arr." }^\markup { \sans \bold \small "D (Pulsa solo la 1ª)" }\glissando d'4.)-3 fis'4-1\downbow | a'8-3\downbow(^\markup { \tiny \italic "arr." }^\markup { \sans \bold \small "G" }\glissando b'4.)-3 g'4-1\downbow | b8-1\downbow(^\markup { \tiny \italic "arr." }^\markup { \sans \bold \small "A7" }\glissando cis'4.)-1 e'4\downbow | e'8\downbow^\markup { \sans \bold \small "D" } cis'8-3\upbow(^\markup { \tiny \italic "arr." }\glissando d'2)-3 | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <cis'\2>8(\glissando <d'\2>4.) <fis'\1>4 | <a'\1>8(\glissando <b'\1>4.) <g'\1>4 | <b\2>8(\glissando <cis'\2>4.) <e'\1>4 | <e'\1>8 <cis'\2>8(\glissando <d'\2>2) | \bar "|."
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
