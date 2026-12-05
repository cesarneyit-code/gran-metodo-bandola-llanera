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
      instrumentName = \markup { \bold \normalsize "31" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key g \major
        \time 4/4
        g8-4\downbow^\markup { \sans \bold \small "G (Pos. II: Do=2)" } a8\upbow b8-1\downbow c'8-2\upbow d'8-4\downbow e'8\upbow fis'8-1\downbow g'8-2\upbow | c4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C" } c'8-3\downbow b8-1\upbow a4\downbow e4-1\downbow | d8\downbow^\markup { \sans \bold \small "D7" } fis8-3\upbow a8\downbow c'8-2\upbow b8-1\downbow a8\upbow fis4-3\downbow^\markup { \tiny \italic "ap." } | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } d4\downbow g2-4\downbow^\markup { \tiny \italic "ap." } | \break e4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } b8-2\downbow e'8\upbow g'4-3\downbow-> e'4\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am → C" } c'8-2\downbow b8-1\upbow a4\downbow c4-2\downbow^\markup { \tiny \italic "ap." } | d8\downbow^\markup { \sans \bold \small "D7" } a8\upbow c'8-2\downbow fis'8-1\upbow d'4-4\downbow fis4-3\downbow^\markup { \tiny \italic "ap." } | b,8-1\downbow^\markup { \sans \bold \small "G" } d8\upbow g4-4\downbow^\markup { \tiny \italic "ap." } <b, d b g'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <g\3>8 <a\2>8 <b\2>8 <c'\2>8 <d'\2>8 <e'\1>8 <fis'\1>8 <g'\1>8 | <c\4>4 <c'\2>8 <b\2>8 <a\2>4 <e\3>4 | <d\3>8 <fis\3>8 <a\2>8 <c'\2>8 <b\2>8 <a\2>8 <fis\3>4 | <b,\4>4 <d\3>4 <g\3>2 | <e\3>4 <b\2>8 <e'\1>8 <g'\1>4 <e'\1>4 | <a,\4>4 <c'\2>8 <b\2>8 <a\2>4 <c\4>4 | <d\3>8 <a\2>8 <c'\2>8 <fis'\1>8 <d'\2>4 <fis\3>4 | <b,\4>8 <d\3>8 <g\3>4 <b,\4 d\3 b\2 g'\1>2 | \bar "|."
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
