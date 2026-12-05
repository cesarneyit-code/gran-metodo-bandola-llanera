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
      instrumentName = \markup { \bold \normalsize "16" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 60
        \key d \minor
        \time 6/8
        d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (Canta P en 3ª/2ª + eco 1ª)" } e'8_\markup { \italic \bold "c↑" } f8-3\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "c↑" } a8\downbow e'8_\markup { \italic \bold "c↑" } | c8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C" } e'8_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "c↑" } c'8-3\downbow e'8_\markup { \italic \bold "c↑" } | bes,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb" } f'8-1_\markup { \italic \bold "c↑" } d8\downbow^\markup { \tiny \italic "ap." } f'8-1_\markup { \italic \bold "c↑" } bes8-2\downbow f'8-1_\markup { \italic \bold "c↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } e'8_\markup { \italic \bold "c↑" } e8-2\downbow^\markup { \tiny \italic "ap." } e'8_\markup { \italic \bold "c↑" } cis'8-4\downbow e'8_\markup { \italic \bold "c↑" } | \break bes,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } g'8-4_\markup { \italic \bold "c↑" } d8\downbow^\markup { \tiny \italic "ap." } g'8-4_\markup { \italic \bold "c↑" } c'8-3\downbow g'8-4_\markup { \italic \bold "c↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } f'8-1_\markup { \italic \bold "c↑" } a8\downbow f'8-1_\markup { \italic \bold "c↑" } f8-3\downbow^\markup { \tiny \italic "ap." } f'8-1_\markup { \italic \bold "c↑" } | bes,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bb → A7" } f'8-1_\markup { \italic \bold "c↑" } f8-3\downbow^\markup { \tiny \italic "ap." } f'8-1_\markup { \italic \bold "c↑" } a,8\downbow^\markup { \tiny \italic "ap." } cis'8-4_\markup { \italic \bold "a↑" } | d8\downbow^\markup { \sans \bold \small "Dm" } a8_\markup { \italic \bold "m↑" } f'8-1_\markup { \italic \bold "a↑" } <a, d a f'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <e'\1>8 <f\3>8 <e'\1>8 <a\2>8 <e'\1>8 | <c\4>8 <e'\1>8 <e\3>8 <e'\1>8 <c'\2>8 <e'\1>8 | <bes,\4>8 <f'\1>8 <d\3>8 <f'\1>8 <bes\2>8 <f'\1>8 | <a,\4>8 <e'\1>8 <e\3>8 <e'\1>8 <cis'\2>8 <e'\1>8 | <bes,\4>8 <g'\1>8 <d\3>8 <g'\1>8 <c'\2>8 <g'\1>8 | <d\3>8 <f'\1>8 <a\2>8 <f'\1>8 <f\3>8 <f'\1>8 | <bes,\4>8 <f'\1>8 <f\3>8 <f'\1>8 <a,\4>8 <cis'\2>8 | <d\3>8 <a\2>8 <f'\1>8 <a,\4 d\3 a\2 f'\1>4. | \bar "|."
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
