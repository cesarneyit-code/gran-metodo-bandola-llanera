\version "2.24.4"
#(set-global-staff-size 18.2)

\paper {
  paper-width = 174\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 13\mm
  short-indent = 5\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \small "Bandola" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 58
        \key d \major
        \time 6/8
        \mark \markup { \box \bold \small "Crosspick" } d8\downbow^\markup { \sans \bold \small "D" } a8\downbow fis'8-1\upbow fis8-3\downbow a8\downbow fis'8-1\upbow | b,8-1\downbow^\markup { \sans \bold \small "Bm (sin cejilla)" } d8\downbow b8-2\upbow fis'8-3\downbow b8-2\upbow d8\downbow | e8-1\downbow^\markup { \sans \bold \small "Em" } b8-2\downbow g'8-3\upbow e8-1\downbow b8-2\upbow e'8\downbow | a,8\downbow^\markup { \sans \bold \small "A7" } e8-1\upbow cis'8-3\downbow a4.\downbow^\markup { \tiny \italic "ap." } | \mark \markup { \box \bold \small "Rolls PMAC" } a,8\downbow^\markup { \sans \bold \small "D/A" } d8_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "c↑" } a8_\markup { \italic \bold "a↑" } d8_\markup { \italic \bold "m↑" } | b,8-1\downbow^\markup { \sans \bold \small "G/B" } d8_\markup { \italic \bold "m↑" } b8-2_\markup { \italic \bold "a↑" } g'8-3_\markup { \italic \bold "c↑" } b8-2_\markup { \italic \bold "a↑" } d8_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \sans \bold \small "A7" } e8-1_\markup { \italic \bold "m↑" } cis'8-3_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑" } cis'8-3_\markup { \italic \bold "a↑" } e8-1_\markup { \italic \bold "m↑" } | d8\downbow^\markup { \sans \bold \small "D (Plaqué 4=4)" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } <a, d a fis'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a\2>8 <fis'\1>8 <fis\3>8 <a\2>8 <fis'\1>8 | <b,\4>8 <d\3>8 <b\2>8 <fis'\1>8 <b\2>8 <d\3>8 | <e\3>8 <b\2>8 <g'\1>8 <e\3>8 <b\2>8 <e'\1>8 | <a,\4>8 <e\3>8 <cis'\2>8 <a\2>4. | <a,\4>8 <d\3>8 <a\2>8 <fis'\1>8 <a\2>8 <d\3>8 | <b,\4>8 <d\3>8 <b\2>8 <g'\1>8 <b\2>8 <d\3>8 | <a,\4>8 <e\3>8 <cis'\2>8 <g'\1>8 <cis'\2>8 <e\3>8 | <d\3>8 <a\2>8 <fis'\1>8 <a,\4 d\3 a\2 fis'\1>4. | \bar "|."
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
