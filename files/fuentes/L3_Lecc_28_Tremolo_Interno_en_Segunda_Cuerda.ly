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
      instrumentName = \markup { \bold \normalsize "28" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 58
        \key d \minor
        \time 2/4
        d16\downbow^\markup { \sans \bold \small "Dm" } d'16-4_\markup { \italic \bold "c↑" } d'16-4_\markup { \italic \bold "a↑" } d'16-4_\markup { \italic \bold "m↑" } d16-3\downbow^\markup { \tiny \italic "ap." } d'16-4_\markup { \italic \bold "c↑" } d'16-4_\markup { \italic \bold "a↑" } d'16-4_\markup { \italic \bold "m↑" } | g16-3\downbow^\markup { \sans \bold \small "Gm" } d'16-4_\markup { \italic \bold "c↑" } d'16-4_\markup { \italic \bold "a↑" } d'16-4_\markup { \italic \bold "m↑" } d16\downbow bes16-1_\markup { \italic \bold "c↑" } bes16-1_\markup { \italic \bold "a↑" } bes16-1_\markup { \italic \bold "m↑" } | bes,16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb → A7" } d'16-4_\markup { \italic \bold "c↑" } d'16-4_\markup { \italic \bold "a↑" } d'16-4_\markup { \italic \bold "m↑" } a,16\downbow^\markup { \tiny \italic "ap." } cis'16-3_\markup { \italic \bold "c↑" } cis'16-3_\markup { \italic \bold "a↑" } cis'16-3_\markup { \italic \bold "m↑" } | d16\downbow^\markup { \sans \bold \small "Dm" } d'16-4_\markup { \italic \bold "c↑" } d'16-4_\markup { \italic \bold "a↑" } d'16-4_\markup { \italic \bold "m↑" } d4\downbow^\markup { \tiny \italic "ap." } | \break c16-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C → F" } c'16-3_\markup { \italic \bold "c↑" } c'16-3_\markup { \italic \bold "a↑" } c'16-3_\markup { \italic \bold "m↑" } f16-2\downbow d'16-4_\markup { \italic \bold "c↑" } d'16-4_\markup { \italic \bold "a↑" } d'16-4_\markup { \italic \bold "m↑" } | g16-3\downbow^\markup { \sans \bold \small "Gm → A7" } d'16-4_\markup { \italic \bold "c↑" } d'16-4_\markup { \italic \bold "a↑" } d'16-4_\markup { \italic \bold "m↑" } a,16\downbow^\markup { \tiny \italic "ap." } cis'16-3_\markup { \italic \bold "c↑" } cis'16-3_\markup { \italic \bold "a↑" } cis'16-3_\markup { \italic \bold "m↑" } | d16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm → A7" } f'16-1_\markup { \italic \bold "c↑" } f'16-1_\markup { \italic \bold "a↑" } f'16-1_\markup { \italic \bold "m↑" } a,16\downbow^\markup { \tiny \italic "ap." } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } | d16\downbow^\markup { \sans \bold \small "Dm" } d'16-4_\markup { \italic \bold "c↑" } d'16-4_\markup { \italic \bold "a↑" } d'16-4_\markup { \italic \bold "m↑" } <d a f'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        <d\3>16 <d'\2>16 <d'\2>16 <d'\2>16 <d\4>16 <d'\2>16 <d'\2>16 <d'\2>16 | <g\3>16 <d'\2>16 <d'\2>16 <d'\2>16 <d\3>16 <bes\2>16 <bes\2>16 <bes\2>16 | <bes,\4>16 <d'\2>16 <d'\2>16 <d'\2>16 <a,\4>16 <cis'\2>16 <cis'\2>16 <cis'\2>16 | <d\3>16 <d'\2>16 <d'\2>16 <d'\2>16 <d\3>4 | <c\4>16 <c'\2>16 <c'\2>16 <c'\2>16 <f\3>16 <d'\2>16 <d'\2>16 <d'\2>16 | <g\3>16 <d'\2>16 <d'\2>16 <d'\2>16 <a,\4>16 <cis'\2>16 <cis'\2>16 <cis'\2>16 | <d\3>16 <f'\1>16 <f'\1>16 <f'\1>16 <a,\4>16 <e'\1>16 <e'\1>16 <e'\1>16 | <d\3>16 <d'\2>16 <d'\2>16 <d'\2>16 <d\3 a\2 f'\1>4 | \bar "|."
      }
    >>
    
  >>
  \layout {
    \context {
      \Voice
      \override TupletBracket.direction = #DOWN
    }
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
    \context {
      \TabVoice
      \override TextScript.stencil = #ly:text-interface::print
      \override TextScript.direction = #UP
      \override TextScript.staff-padding = #0.9
    }
  }
}
