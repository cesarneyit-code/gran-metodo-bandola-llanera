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
      instrumentName = \markup { \bold \normalsize "6" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 76
        \key d \major
        \time 6/8
        d8\downbow^\markup { \sans \bold \small "D (Campanella ↗)" } e8-3\downbow fis8-1_\markup { \italic \bold "m↑" } g8-4\downbow a8_\markup { \italic \bold "a↑" } b8-3_\markup { \italic \bold "m↑" } | cis'8^\markup { \tiny \bold "-1" }_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "A7 → D" } a8-4\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "c↑" } fis'8-4_\markup { \italic \bold "m↑" } g'8^\markup { \tiny \bold "-1" }_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "m↑>" } | b'8-3_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "G" } g'8-4_\markup { \italic \bold "m↑" } a'8-1_\markup { \italic \bold "a↑" } fis'8-4_\markup { \italic \bold "m↑" } g'8^\markup { \tiny \bold "-1" }_\markup { \italic \bold "a↑" } e'8-4_\markup { \italic \bold "m↑" } | fis'8-1_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "A7 → D" } d'8-4_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } cis'8-3_\markup { \italic \bold "m↑" } d'4-4\downbow^\markup { \tiny \italic "ap." } | \break b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm" } fis8-3_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "a↑" } b8-4\downbow^\markup { \tiny \italic "ap." } d'8-1_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } | e'8-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em → A7" } e'8_\markup { \italic \bold "c↑" } fis'8-4\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "c↑" } cis'4^\markup { \tiny \bold "-1" }\downbow^\markup { \tiny \italic "ap." } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D → G → A7" } d'8-4_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } e'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } cis'8^\markup { \tiny \bold "-1" }_\markup { \italic \bold "m↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } d'8-4_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "c↑>" } <d a fis'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <e\4>8 <fis\3>8 <g\4>8 <a\2>8 <b\3>8 | <cis'\2>8 <a\3>8 <e'\1>8 <fis'\2>8 <g'\1>8 <a'\2>8 | <b'\1>8 <g'\2>8 <a'\1>8 <fis'\2>8 <g'\1>8 <e'\2>8 | <fis'\1>8 <d'\2>8 <e'\1>8 <cis'\2>8 <d'\2>4 | <b,\4>8 <fis\3>8 <a\2>8 <b\3>8 <d'\2>8 <e'\1>8 | <e'\2>8 <e'\1>8 <fis'\2>8 <e'\1>8 <cis'\2>4 | <d\3>8 <d'\2>8 <e'\1>8 <e'\2>8 <e'\1>8 <cis'\2>8 | <d\3>8 <d'\2>8 <fis'\1>8 <d\3 a\2 fis'\1>4. | \bar "|."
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
