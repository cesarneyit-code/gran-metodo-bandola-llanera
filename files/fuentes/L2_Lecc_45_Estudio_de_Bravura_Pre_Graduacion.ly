\version "2.24.4"
#(set-global-staff-size 15.6)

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
      instrumentName = \markup { \bold \normalsize "45" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 68
        \key d \minor
        \time 6/8
        \mark \markup { \box \bold \small "A" } d8-1\downbow^\markup { \sans \bold \small "Dm (Sweep CV)" } a8-3\downbow f'8-4\downbow d''8-4\upbow c''8-2\downbow(^\markup { \tiny \bold "P.O." } a'8)-1 | d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm (Jalao CV)" } bes'8-2_\markup { \italic \bold "c↑" } g8-1\downbow^\markup { \tiny \italic "ap." } bes'8-2_\markup { \italic \bold "c↑" } bes8-4\downbow^\markup { \tiny \italic "ap." } bes'8-2_\markup { \italic \bold "c↑" } | cis''8-4\downbow->^\markup { \sans \bold \small "A7 (Escala veloz)" } bes'8-2\upbow a'8-1\downbow f'8-4\downbow-> d'8-1\upbow cis'8^\markup { \tiny \bold "-1" }\downbow | \tuplet 3/2 { d'16-2\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "Dm" } f'16-4 d'16)-2 } a8-3\upbow d8-1\downbow <d a f' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break d8-1\downbow^\markup { \sans \bold \small "Dm → D7/F#" } a8-3_\markup { \italic \bold "m↑" } f'8-4_\markup { \italic \bold "a↑" } fis8-1\downbow e'8-3_\markup { \italic \bold "m↑" } c''8-4_\markup { \italic \bold "c↑" } | d8-1\downbow^\markup { \sans \bold \small "Gm (Sweep)" } g8-1\downbow d'8-1\downbow bes'8-2\upbow d''8-4\downbow-> bes'8-1\upbow | c8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C → F" } c'8-1_\markup { \italic \bold "m↑" } a'8-3_\markup { \italic \bold "c↑" } f8-1\downbow d'8-3_\markup { \italic \bold "m↑" } a'8-3_\markup { \italic \bold "a↑" } | cis8-1\downbow^\markup { \sans \bold \small "A7" } g8-2\downbow cis'8-1\downbow a'4.-3\downbow-> | \break \mark \markup { \box \bold \small "B" } d8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Dm (P.M. + Cristal)" } f'8-1_\markup { \italic \bold "a↑" } f8-3\downbow_\markup { \tiny \italic "P.M." } f'8-1_\markup { \italic \bold "a↑" } e8-2\downbow_\markup { \tiny \italic "P.M." } f'8-1_\markup { \italic \bold "a↑" } | bes,8-1\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Bb" } f'8-1_\markup { \italic \bold "a↑" } d8\downbow_\markup { \tiny \italic "P.M." } g'8-3_\markup { \italic \bold "c↑" } c'8-2\downbow_\markup { \tiny \italic "P.M." } a'8-4_\markup { \italic \bold "c↑" } | \tuplet 3/2 { g'16-1\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "Gm (Pos. III)" } a'16-3 g'16)-1 } bes'8-4\upbow g'8-1\downbow d'8-3\upbow c'8-1\downbow g8-3\upbow | e8-1\downbow->^\markup { \sans \bold \small "A7" } g8-4\upbow cis'8-3\downbow g'8-2\upbow e'4\downbow | \break d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (Jalao CV)" } a'8-1_\markup { \italic \bold "c↑" } a8^\markup { \tiny \bold "-1" }\downbow^\markup { \tiny \italic "ap." } c''8-2_\markup { \italic \bold "c↑" } f'8-3\downbow d''8-4_\markup { \italic \bold "c↑" } | c''8-2\downbow->^\markup { \sans \bold \small "Gm → A7" } bes'8-1\upbow a'8^\markup { \tiny \bold "-1" }\downbow g'8-2\upbow f'8-1\downbow e'8\upbow | cis'8-4\downbow->^\markup { \sans \bold \small "A7 (Baixaria)" } bes8-1\upbow a8\downbow e8-2\upbow cis8-4\downbow a,8\upbow | d4.\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } <d a f' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\4>8 <a\3>8 <f'\2>8 <d''\1>8 <c''\1>8( <a'\1>8) | <d\4>8 <bes'\1>8 <g\3>8 <bes'\1>8 <bes\3>8 <bes'\1>8 | <cis''\1>8 <bes'\1>8 <a'\1>8 <f'\2>8 <d'\2>8 <cis'\2>8 | \tuplet 3/2 { <d'\2>16( <f'\2>16 <d'\2>16) } <a\3>8 <d\4>8 <d\4 a\3 f'\2 a'\1>4. | <d\4>8 <a\3>8 <f'\2>8 <fis\3>8 <e'\2>8 <c''\1>8 | <d\4>8 <g\3>8 <d'\2>8 <bes'\1>8 <d''\1>8 <bes'\1>8 | <c\4>8 <c'\2>8 <a'\1>8 <f\3>8 <d'\2>8 <a'\1>8 | <cis\4>8 <g\3>8 <cis'\2>8 <a'\1>4. | <d\3>8 <f'\1>8 <f\3>8 <f'\1>8 <e\3>8 <f'\1>8 | <bes,\4>8 <f'\1>8 <d\3>8 <g'\1>8 <c'\2>8 <a'\1>8 | \tuplet 3/2 { <g'\1>16( <a'\1>16 <g'\1>16) } <bes'\1>8 <g'\1>8 <d'\2>8 <c'\2>8 <g\3>8 | <e\3>8 <g\3>8 <cis'\2>8 <g'\1>8 <e'\1>4 | <d\4>8 <a'\1>8 <a\3>8 <c''\1>8 <f'\2>8 <d''\1>8 | <c''\1>8 <bes'\1>8 <a'\1>8 <g'\1>8 <f'\1>8 <e'\1>8 | <cis'\2>8 <bes\2>8 <a\2>8 <e\3>8 <cis\4>8 <a,\4>8 | <d\3>4. <d\4 a\3 f'\2 a'\1>4. | \bar "|."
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
