\version "2.24.4"
#(set-global-staff-size 15.4)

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
      instrumentName = \markup { \bold \normalsize "29" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 58
        \key a \minor
        \time 3/4
        a,16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am" } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } e16-1\downbow^\markup { \tiny \italic "ap." } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } c'16-2\downbow g'16-3_\markup { \italic \bold "c↑" } g'16-3_\markup { \italic \bold "a↑" } g'16-3_\markup { \italic \bold "m↑" } | d16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } f16-2\downbow^\markup { \tiny \italic "ap." } f'16-1_\markup { \italic \bold "c↑" } f'16-1_\markup { \italic \bold "a↑" } f'16-1_\markup { \italic \bold "m↑" } c'16-3\downbow f'16-1_\markup { \italic \bold "c↑" } f'16-1_\markup { \italic \bold "a↑" } f'16-1_\markup { \italic \bold "m↑" } | b,16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G7 → C" } g'16-3_\markup { \italic \bold "c↑" } g'16-3_\markup { \italic \bold "a↑" } g'16-3_\markup { \italic \bold "m↑" } f16-2\downbow^\markup { \tiny \italic "ap." } f'16-1_\markup { \italic \bold "c↑" } f'16-1_\markup { \italic \bold "a↑" } f'16-1_\markup { \italic \bold "m↑" } c16-2\downbow^\markup { \tiny \italic "ap." } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } | b,16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7" } gis'16-3_\markup { \italic \bold "c↑" } gis'16-3_\markup { \italic \bold "a↑" } gis'16-3_\markup { \italic \bold "m↑" } e16-1\downbow^\markup { \tiny \italic "ap." } gis'16-3_\markup { \italic \bold "c↑" } gis'16-3_\markup { \italic \bold "a↑" } gis'16-3_\markup { \italic \bold "m↑" } a,4\downbow^\markup { \tiny \italic "ap." } | \break a,16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am → A7" } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } e16-1\downbow^\markup { \tiny \italic "ap." } g'16-2_\markup { \italic \bold "c↑" } g'16-2_\markup { \italic \bold "a↑" } g'16-2_\markup { \italic \bold "m↑" } cis'16-3\downbow a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } | d16\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } bes'16-4_\markup { \italic \bold "c↑" } bes'16-4_\markup { \italic \bold "a↑" } bes'16-4_\markup { \italic \bold "m↑" } f16-1\downbow^\markup { \tiny \italic "ap." } a'16-3_\markup { \italic \bold "c↑" } a'16-3_\markup { \italic \bold "a↑" } a'16-3_\markup { \italic \bold "m↑" } c'16-2\downbow f'16-1_\markup { \italic \bold "c↑" } f'16-1_\markup { \italic \bold "a↑" } f'16-1_\markup { \italic \bold "m↑" } | e16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am/E → E7" } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } b,16-1\downbow^\markup { \tiny \italic "ap." } gis'16-4_\markup { \italic \bold "c↑" } gis'16-4_\markup { \italic \bold "a↑" } gis'16-4_\markup { \italic \bold "m↑" } gis16-3\downbow^\markup { \tiny \italic "ap." } e'16_\markup { \italic \bold "c↑" } e'16_\markup { \italic \bold "a↑" } e'16_\markup { \italic \bold "m↑" } | a,16\downbow^\markup { \box \tiny \bold "Z4 (Eco)" }^\markup { \sans \bold \small "Am (Z4 Eco)" } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } <a, e c' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <a,\4>16 <a'\1>16 <a'\1>16 <a'\1>16 <e\3>16 <a'\1>16 <a'\1>16 <a'\1>16 <c'\2>16 <g'\1>16 <g'\1>16 <g'\1>16 | <d\3>16 <a'\1>16 <a'\1>16 <a'\1>16 <f\3>16 <f'\1>16 <f'\1>16 <f'\1>16 <c'\2>16 <f'\1>16 <f'\1>16 <f'\1>16 | <b,\4>16 <g'\1>16 <g'\1>16 <g'\1>16 <f\3>16 <f'\1>16 <f'\1>16 <f'\1>16 <c\4>16 <e'\1>16 <e'\1>16 <e'\1>16 | <b,\4>16 <gis'\1>16 <gis'\1>16 <gis'\1>16 <e\3>16 <gis'\1>16 <gis'\1>16 <gis'\1>16 <a,\4>4 | <a,\4>16 <a'\1>16 <a'\1>16 <a'\1>16 <e\3>16 <g'\1>16 <g'\1>16 <g'\1>16 <cis'\2>16 <a'\1>16 <a'\1>16 <a'\1>16 | <d\3>16 <bes'\1>16 <bes'\1>16 <bes'\1>16 <f\3>16 <a'\1>16 <a'\1>16 <a'\1>16 <c'\2>16 <f'\1>16 <f'\1>16 <f'\1>16 | <e\3>16 <e'\1>16 <e'\1>16 <e'\1>16 <b,\4>16 <gis'\1>16 <gis'\1>16 <gis'\1>16 <gis\3>16 <e'\1>16 <e'\1>16 <e'\1>16 | <a,\4>16 <a'\1>16 <a'\1>16 <a'\1>16 <a,\4 e\3 c'\2 a'\1>2 | \bar "|."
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
