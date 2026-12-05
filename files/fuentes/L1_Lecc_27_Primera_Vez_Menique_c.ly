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
      instrumentName = \markup { \bold \normalsize "27" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 56
        \key d \major
        \time 6/8
        d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Salto 3ª + c↑)" } fis'8-1_\markup { \italic \bold "c↑" } d8\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "c↑" } d8\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "c↑" } | b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/B (4ª + a↑ + c↑)" } b8-2_\markup { \italic \bold "a↑" } g'8-3_\markup { \italic \bold "c↑" } b,8-1\downbow^\markup { \tiny \italic "ap." } b8-2_\markup { \italic \bold "a↑" } g'8-3_\markup { \italic \bold "c↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (Simpatía a–c)" } cis'8-3_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑" } a,8\downbow^\markup { \tiny \italic "ap." } cis'8-3_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Décima P+c)" } a8_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "c↑" } <d fis'>4._\markup { \halign #0.45 \tiny \italic \bold "P+c" } | \break b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm7" } a8_\markup { \italic \bold "a↑" } fis'8-2_\markup { \italic \bold "c↑" } b,8-1\downbow^\markup { \tiny \italic "ap." } d'8-4_\markup { \italic \bold "a↑" } fis'8-2_\markup { \italic \bold "c↑" } | e8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em (Clímax)" } b8-2_\markup { \italic \bold "a↑" } g'8-3_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } a8_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-3_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } cis8-3\downbow^\markup { \tiny \italic "ap." } a8_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Décima final)" } a8_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "c↑" } <d fis'>4._\markup { \halign #0.45 \tiny \italic \bold "P+c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <fis'\1>8 <d\3>8 <fis'\1>8 <d\3>8 <fis'\1>8 | <b,\4>8 <b\2>8 <g'\1>8 <b,\4>8 <b\2>8 <g'\1>8 | <a,\4>8 <cis'\2>8 <g'\1>8 <a,\4>8 <cis'\2>8 <e'\1>8 | <d\3>8 <a\2>8 <fis'\1>8 <d\3 fis'\1>4. | <b,\4>8 <a\2>8 <fis'\1>8 <b,\4>8 <d'\2>8 <fis'\1>8 | <e\3>8 <b\2>8 <g'\1>8 <e\3>8 <a\2>8 <e'\1>8 | <a,\4>8 <cis'\2>8 <e'\1>8 <cis\4>8 <a\2>8 <e'\1>8 | <d\3>8 <a\2>8 <fis'\1>8 <d\3 fis'\1>4. | \bar "|."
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
