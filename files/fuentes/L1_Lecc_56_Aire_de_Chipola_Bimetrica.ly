\version "2.24.4"
#(set-global-staff-size 15.6)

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
      instrumentName = \markup { \bold \normalsize "56" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 62
        \key d \major
        \time 6/8
        d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (3+3 Jalao)" } fis'8-1_\markup { \italic \bold "a↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "a↑" } a,8\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "a↑" } | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G (2+2+2)" } <b, d b g'>4\downbow^\markup { \tiny \bold "0°/90°" } <d b g'>4\downbow-.->^\markup { \tiny \bold "ch" } | a,8\downbow->^\markup { \sans \bold \small "A7 (3+3 Púa)" } e8-1\upbow cis'8-3\downbow g'8-2\downbow-> e'8\upbow cis'8-3\downbow | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (2+2+2)" } <a, d a fis'>4\downbow^\markup { \tiny \bold "0°/90°" } <d a fis'>4\downbow-.->^\markup { \tiny \bold "ch" } | \break fis'8-1\downbow->^\markup { \sans \bold \small "D (3+3 Prima)" } g'8-2\upbow a'8-4\downbow g'8-2\downbow-> fis'8-1\upbow e'8\downbow | e4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em (2+2+2)" } <e b e'>4\downbow^\markup { \tiny \bold "0°/90°" } <e b e'>4\downbow-.->^\markup { \tiny \bold "ch" } | a,8\downbow^\markup { \sans \bold \small "A7 (3+3 Roll)" } e8-1_\markup { \italic \bold "m↑" } cis'8-3_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑" } cis'8-3_\markup { \italic \bold "a↑" } e8-1_\markup { \italic \bold "m↑" } | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Corte)" } <a, d a fis'>2\downbow^\markup { \tiny \bold "0°/90°" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <fis'\1>8 <fis\3>8 <fis'\1>8 <a,\4>8 <fis'\1>8 | <g\3>4 <b,\4 d\3 b\2 g'\1>4 <d\3 b\2 g'\1>4 | <a,\4>8 <e\3>8 <cis'\2>8 <g'\1>8 <e'\1>8 <cis'\2>8 | <d\3>4 <a,\4 d\3 a\2 fis'\1>4 <d\3 a\2 fis'\1>4 | <fis'\1>8 <g'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 <e'\1>8 | <e\3>4 <e\3 b\2 e'\1>4 <e\3 b\2 e'\1>4 | <a,\4>8 <e\3>8 <cis'\2>8 <g'\1>8 <cis'\2>8 <e\3>8 | <d'\2>4 <a,\4 d\3 a\2 fis'\1>2 | \bar "|."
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
