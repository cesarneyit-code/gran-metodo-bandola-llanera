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
      instrumentName = \markup { \bold \normalsize "25" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 58
        \key d \major
        \time 6/8
        a,8\downbow^\markup { \sans \bold \small "D (4ª libre + 3ª m↑)" } d8_\markup { \italic \bold "m↑" } a,8\downbow d8_\markup { \italic \bold "m↑" } a,8\downbow d8_\markup { \italic \bold "m↑" } | d8\downbow^\markup { \sans \bold \small "D (3ª libre + 2ª m↑)" } a8_\markup { \italic \bold "m↑" } fis8-3\downbow a8_\markup { \italic \bold "m↑" } d8\downbow a8_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (salto ap. + m↑)" } cis'8-3_\markup { \italic \bold "m↑" } e8-1\downbow cis'8-3_\markup { \italic \bold "m↑" } a,8\downbow^\markup { \tiny \italic "ap." } cis'8-3_\markup { \italic \bold "m↑" } | d8\downbow^\markup { \sans \bold \small "D (Bicordio P+m)" } a8_\markup { \italic \bold "m↑" } fis8-3\downbow <d d'>4._\markup { \halign #0.45 \tiny \italic \bold "P+m" } | \break d8\downbow^\markup { \sans \bold \small "D (Jalao cantado)" } a8_\markup { \italic \bold "m↑" } fis8-3\downbow a8_\markup { \italic \bold "m↑" } g8-4\downbow a8_\markup { \italic \bold "m↑" } | b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/B" } b8-2_\markup { \italic \bold "m↑" } d8\downbow b8-2_\markup { \italic \bold "m↑" } g8-4\downbow b8-2_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-3_\markup { \italic \bold "m↑" } cis8-3\downbow^\markup { \tiny \italic "ap." } a8_\markup { \italic \bold "m↑" } e8-1\downbow cis'8-3_\markup { \italic \bold "m↑" } | d8\downbow^\markup { \sans \bold \small "D" } a8_\markup { \italic \bold "m↑" } fis8-3\downbow <d d'>4._\markup { \halign #0.45 \tiny \italic \bold "P+m" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <a,\4>8 <d\3>8 <a,\4>8 <d\3>8 <a,\4>8 <d\3>8 | <d\3>8 <a\2>8 <fis\3>8 <a\2>8 <d\3>8 <a\2>8 | <a,\4>8 <cis'\2>8 <e\3>8 <cis'\2>8 <a,\4>8 <cis'\2>8 | <d\3>8 <a\2>8 <fis\3>8 <d\3 d'\2>4. | <d\3>8 <a\2>8 <fis\3>8 <a\2>8 <g\3>8 <a\2>8 | <b,\4>8 <b\2>8 <d\3>8 <b\2>8 <g\3>8 <b\2>8 | <a,\4>8 <cis'\2>8 <cis\4>8 <a\2>8 <e\3>8 <cis'\2>8 | <d\3>8 <a\2>8 <fis\3>8 <d\3 d'\2>4. | \bar "|."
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
