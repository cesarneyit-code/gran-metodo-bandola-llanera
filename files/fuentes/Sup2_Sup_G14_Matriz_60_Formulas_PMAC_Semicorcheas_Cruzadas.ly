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
      instrumentName = \markup { \bold \normalsize "G.14" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 66
        \key a \minor
        \time 2/4
        a,16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am (P-m-c-a)" } e16-1_\markup { \italic \bold "m↑" } a'16-4_\markup { \italic \bold "c↑>" } c'16-2_\markup { \italic \bold "a↑" } a,16\downbow^\markup { \tiny \italic "ap." } e16-1_\markup { \italic \bold "m↑" } e'16_\markup { \italic \bold "c↑" } c'16-2_\markup { \italic \bold "a↑" } | d16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (P-a-c-m)" } c'16-2_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "c↑>" } f16-2_\markup { \italic \bold "m↑" } d16\downbow^\markup { \tiny \italic "ap." } c'16-2_\markup { \italic \bold "a↑" } f'16-1_\markup { \italic \bold "c↑" } f16-2_\markup { \italic \bold "m↑" } | b,16\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" }^\markup { \sans \bold \small "G7 (P-c-m-a)" } g'16-3_\markup { \italic \bold "c↑>" } f16-2_\markup { \italic \bold "m↑" } b16-1_\markup { \italic \bold "a↑" } b,16\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" } f'16-1_\markup { \italic \bold "c↑" } f16-2_\markup { \italic \bold "m↑" } a16_\markup { \italic \bold "a↑" } | c16-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C → E7" } e16-1_\markup { \italic \bold "m↑" } c'16-3_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "c↑>" } b,16-1\downbow^\markup { \tiny \italic "ap." } e16-1_\markup { \italic \bold "m↑" } b16-1_\markup { \italic \bold "a↑" } gis'16-3_\markup { \italic \bold "c↑>" } | \break c16-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F (P-m-a-c-c-a-m)" } f16-2_\markup { \italic \bold "m↑" } c'16-2_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "c↑>" } f'16-1_\markup { \italic \bold "c↑" } c'16-2_\markup { \italic \bold "a↑" } f16-2_\markup { \italic \bold "m↑" } c'16-2_\markup { \italic \bold "a↑" } | d16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm → B7/D#" } c'16-2_\markup { \italic \bold "m↑" } f'16-1_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "c↑>" } dis16-1\downbow^\markup { \tiny \italic "ap." } cis'16-3_\markup { \italic \bold "m↑" } fis'16-1_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "c↑>" } | e16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am/E → E7" } c'16-2_\markup { \italic \bold "m↑" } e'16_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "c↑>" } b,16-1\downbow^\markup { \tiny \italic "ap." } dis16-1_\markup { \italic \bold "m↑" } b16-2_\markup { \italic \bold "a↑" } gis'16-4_\markup { \italic \bold "c↑>" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am" } c'8-2_\markup { \italic \bold "m↑" } <a, e c' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        <a,\4>16 <e\3>16 <a'\1>16 <c'\2>16 <a,\4>16 <e\3>16 <e'\1>16 <c'\2>16 | <d\3>16 <c'\2>16 <a'\1>16 <f\3>16 <d\3>16 <c'\2>16 <f'\1>16 <f\3>16 | <b,\4>16 <g'\1>16 <f\3>16 <b\2>16 <b,\4>16 <f'\1>16 <f\3>16 <a\2>16 | <c\4>16 <e\3>16 <c'\2>16 <e'\1>16 <b,\4>16 <e\3>16 <b\2>16 <gis'\1>16 | <c\4>16 <f\3>16 <c'\2>16 <a'\1>16 <f'\1>16 <c'\2>16 <f\3>16 <c'\2>16 | <d\3>16 <c'\2>16 <f'\1>16 <a'\1>16 <dis\3>16 <cis'\2>16 <fis'\1>16 <a'\1>16 | <e\3>16 <c'\2>16 <e'\1>16 <a'\1>16 <b,\4>16 <dis\3>16 <b\2>16 <gis'\1>16 | <a,\4>8 <c'\2>8 <a,\4 e\3 c'\2 a'\1>4 | \bar "|."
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
