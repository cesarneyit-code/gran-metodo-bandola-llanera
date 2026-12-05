\version "2.24.4"
#(set-global-staff-size 16.0)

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
        \tempo 4. = 74
        \key a \minor
        \time 6/8
        a,8\downbow^\markup { \sans \bold \small "Am (3 por cuerda)" } b,8-1\upbow c8-2\downbow^\markup { \tiny \bold "DSX↘" } d8\upbow e8-1\downbow f8-2\upbow | a8\downbow^\markup { \sans \bold \small "Dm → E7" } b8-1\upbow c'8-2\downbow^\markup { \tiny \bold "DSX↘" } e'8\upbow f'8-1\downbow gis'8-4\upbow-> | a'8-4\downbow->^\markup { \sans \bold \small "Am" } g'8-2\upbow e'8\downbow^\markup { \tiny \bold "DSX↘" } c'8-2\upbow b8-1\downbow a8\upbow | e8-1\downbow^\markup { \sans \bold \small "E7" } dis8-1\upbow e8-2\downbow^\markup { \tiny \bold "DSX↘" } a,4.\downbow^\markup { \tiny \italic "ap." } | \break g'8-2\downbow^\markup { \sans \bold \small "G → F" } f'8-1\upbow e'8\downbow^\markup { \tiny \bold "DSX↘" } c'8-3\upbow bes8-1\downbow a8\upbow | f8-3\downbow^\markup { \sans \bold \small "E7" } e8-2\upbow dis8-1\downbow^\markup { \tiny \bold "DSX↘" } b,4.-2\downbow^\markup { \tiny \italic "ap." } | a,8\downbow^\markup { \sans \bold \small "Am → E7" } e8-1\upbow c'8-2\downbow^\markup { \tiny \bold "DSX↘" } e'8\upbow gis'8-4\downbow-> e'8\upbow | a'8-4\downbow->^\markup { \sans \bold \small "Am" } c'8-2\upbow e8-1\downbow^\markup { \tiny \italic "ap." } <a, e c' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <a,\4>8 <b,\4>8 <c\4>8 <d\3>8 <e\3>8 <f\3>8 | <a\2>8 <b\2>8 <c'\2>8 <e'\1>8 <f'\1>8 <gis'\1>8 | <a'\1>8 <g'\1>8 <e'\1>8 <c'\2>8 <b\2>8 <a\2>8 | <e\3>8 <dis\3>8 <e\3>8 <a,\4>4. | <g'\1>8 <f'\1>8 <e'\1>8 <c'\2>8 <bes\2>8 <a\2>8 | <f\3>8 <e\3>8 <dis\3>8 <b,\4>4. | <a,\4>8 <e\3>8 <c'\2>8 <e'\1>8 <gis'\1>8 <e'\1>8 | <a'\1>8 <c'\2>8 <e\3>8 <a,\4 e\3 c'\2 a'\1>4. | \bar "|."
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
