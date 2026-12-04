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
      instrumentName = \markup { \bold \normalsize "30" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 64
        \key g \major
        \time 6/8
        <d' b'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "G (Llamado de Gavilán)" } <d' b'>8_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <c' a'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <b g'>8_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <c' a'>8_\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "C → D7" } a8\downbow e8-1\upbow d8\downbow-> fis8-3\upbow a8\downbow | g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G (Segundeo)" } g'8-2_\markup { \italic \bold "c↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } | d8\downbow->^\markup { \sans \bold \small "D7 → G" } a8\upbow c'8-2\downbow <d g d' b'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d'\2 b'\1>4 <d'\2 b'\1>8 <c'\2 a'\1>4 <b\2 g'\1>8 | <c'\2 a'\1>8 <a\2>8 <e\3>8 <d\3>8 <fis\3>8 <a\2>8 | <g\3>8 <g'\1>8 <fis\3>8 <g'\1>8 <e\3>8 <g'\1>8 | <d\3>8 <a\2>8 <c'\2>8 <d\4 g\3 d'\2 b'\1>4. | \bar "|."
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
