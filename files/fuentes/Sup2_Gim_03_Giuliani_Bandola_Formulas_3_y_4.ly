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
      instrumentName = \markup { \bold \normalsize "G.3" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 58
        \key d \major
        \time 6/8
        a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Fórm. 3: D/A" } a8_\markup { \italic \bold "a↑" } d8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "c↑" } d8_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "a↑" } | b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/B" } b8-2_\markup { \italic \bold "a↑" } d8_\markup { \italic \bold "m↑" } g'8-3_\markup { \italic \bold "c↑" } d8_\markup { \italic \bold "m↑" } b8-2_\markup { \italic \bold "a↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-3_\markup { \italic \bold "a↑" } e8-1_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑" } e8-1_\markup { \italic \bold "m↑" } cis'8-3_\markup { \italic \bold "a↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } a8_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "c↑" } <a, d a fis'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Fórm. 4: D/A" } fis'8-1_\markup { \italic \bold "c↑" } d8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "c↑" } a8_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "c↑" } | b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/B" } g'8-3_\markup { \italic \bold "c↑" } d8_\markup { \italic \bold "m↑" } g'8-3_\markup { \italic \bold "c↑" } b8-2_\markup { \italic \bold "a↑" } g'8-3_\markup { \italic \bold "c↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } g'8-2_\markup { \italic \bold "c↑" } e8-1_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } cis'8-3_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } fis'8-1_\markup { \italic \bold "c↑" } a8_\markup { \italic \bold "a↑" } <a, d a fis'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <a,\4>8 <a\2>8 <d\3>8 <fis'\1>8 <d\3>8 <a\2>8 | <b,\4>8 <b\2>8 <d\3>8 <g'\1>8 <d\3>8 <b\2>8 | <a,\4>8 <cis'\2>8 <e\3>8 <g'\1>8 <e\3>8 <cis'\2>8 | <d\3>8 <a\2>8 <fis'\1>8 <a,\4 d\3 a\2 fis'\1>4. | <a,\4>8 <fis'\1>8 <d\3>8 <fis'\1>8 <a\2>8 <fis'\1>8 | <b,\4>8 <g'\1>8 <d\3>8 <g'\1>8 <b\2>8 <g'\1>8 | <a,\4>8 <g'\1>8 <e\3>8 <e'\1>8 <cis'\2>8 <e'\1>8 | <d\3>8 <fis'\1>8 <a\2>8 <a,\4 d\3 a\2 fis'\1>4. | \bar "|."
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
