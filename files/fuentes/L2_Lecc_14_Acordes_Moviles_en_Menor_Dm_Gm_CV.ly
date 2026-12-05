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
      instrumentName = \markup { \bold \normalsize "14" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 58
        \key d \minor
        \time 6/8
        d8-1\downbow^\markup { \sans \bold \small "Dm (CV: 5-7-8-5)" } a8-3_\markup { \italic \bold "m↑" } f'8-4_\markup { \italic \bold "a↑" } a'8-1_\markup { \italic \bold "c↑" } f'8-4_\markup { \italic \bold "a↑" } a8-3_\markup { \italic \bold "m↑" } | d8-1\downbow^\markup { \sans \bold \small "Gm (CV: 5-5-5-6)" } g8-1_\markup { \italic \bold "m↑" } d'8-1_\markup { \italic \bold "a↑" } bes'8-2_\markup { \italic \bold "c↑" } d'8-1_\markup { \italic \bold "a↑" } g8-1_\markup { \italic \bold "m↑" } | cis8-1\downbow^\markup { \sans \bold \small "A7 (Pos. IV: 4-5-4-5)" } g8-2_\markup { \italic \bold "m↑" } cis'8-1_\markup { \italic \bold "a↑" } a'8-3_\markup { \italic \bold "c↑" } cis'8-1_\markup { \italic \bold "a↑" } g8-2_\markup { \italic \bold "m↑" } | d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm → D7/F#" } f'8-4_\markup { \italic \bold "a↑" } a'8-1_\markup { \italic \bold "c↑" } fis8-1\downbow e'8-3_\markup { \italic \bold "m↑" } a'8-1_\markup { \italic \bold "a↑" } | \break d8-1\downbow^\markup { \sans \bold \small "Gm (CV)" } g8-1_\markup { \italic \bold "m↑" } d'8-1_\markup { \italic \bold "a↑" } bes'8-2_\markup { \italic \bold "c↑" } c''8-4_\markup { \italic \bold "c↑" } d'8-1_\markup { \italic \bold "a↑" } | f8-1\downbow^\markup { \sans \bold \small "Dm/F (Pos. III)" } c'8-1_\markup { \italic \bold "m↑" } a'8-3_\markup { \italic \bold "a↑" } c'8-1_\markup { \italic \bold "m↑" } f8-1\downbow c'8-1_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \sans \bold \small "A7" } e8-1_\markup { \italic \bold "m↑" } cis'8-3_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑" } cis'8-3_\markup { \italic \bold "a↑" } e8-1_\markup { \italic \bold "m↑" } | d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (CV)" } f'8-4_\markup { \italic \bold "a↑" } a'8-1_\markup { \italic \bold "c↑" } <d a f' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\4>8 <a\3>8 <f'\2>8 <a'\1>8 <f'\2>8 <a\3>8 | <d\4>8 <g\3>8 <d'\2>8 <bes'\1>8 <d'\2>8 <g\3>8 | <cis\4>8 <g\3>8 <cis'\2>8 <a'\1>8 <cis'\2>8 <g\3>8 | <d\4>8 <f'\2>8 <a'\1>8 <fis\3>8 <e'\2>8 <a'\1>8 | <d\4>8 <g\3>8 <d'\2>8 <bes'\1>8 <c''\1>8 <d'\2>8 | <f\3>8 <c'\2>8 <a'\1>8 <c'\2>8 <f\3>8 <c'\2>8 | <a,\4>8 <e\3>8 <cis'\2>8 <g'\1>8 <cis'\2>8 <e\3>8 | <d\4>8 <f'\2>8 <a'\1>8 <d\4 a\3 f'\2 a'\1>4. | \bar "|."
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
