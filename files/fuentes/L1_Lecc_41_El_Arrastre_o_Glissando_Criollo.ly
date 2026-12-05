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
      instrumentName = \markup { \bold \normalsize "41" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Arrastre 2/5)" } b4-1\downbow\glissando d'4-1\downbow | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm" } d'4-4\downbow b4-1\downbow | e4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } b4-2\downbow\glissando d'4-2\downbow | cis'2-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } a,4\downbow^\markup { \tiny \italic "ap." } | \break d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Clímax en prima)" } fis'4-1\downbow\glissando a'4-1\downbow-> | g'4-2\downbow^\markup { \sans \bold \small "G" } fis'8-1\downbow(^\markup { \tiny \bold "P.O." } e'8) b4-1\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-3\downbow b8-1\upbow a4\downbow | b4-1\downbow^\markup { \sans \bold \small "D" }\glissando d'2-1\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <b\2>4\glissando <d'\2>4 | <b,\4>4 <d'\2>4 <b\2>4 | <e\3>4 <b\2>4\glissando <d'\2>4 | <cis'\2>2 <a,\4>4 | <d\3>4 <fis'\1>4\glissando <a'\1>4 | <g'\1>4 <fis'\1>8( <e'\1>8) <b\2>4 | <a,\4>4 <cis'\2>8 <b\2>8 <a\2>4 | <b\2>4\glissando <d'\2>2 | \bar "|."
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
