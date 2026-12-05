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
      instrumentName = \markup { \bold \normalsize "G.7" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \major
        \time 2/4
        \tuplet 3/2 { a'16-1\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "1-2 y 2-3 en 1ª (Pos. V)" } bes'16-2 a'16)-1 } \tuplet 3/2 { bes'16-2\upbow(^\markup { \tiny \bold "Mord." } b'16-3 bes'16)-2 } \tuplet 3/2 { b'16-3\downbow(^\markup { \tiny \bold "Mord." } c''16-4 b'16)-3 } a'8-1\upbow | \tuplet 3/2 { a'16-1\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "1-3 y 2-4 en 1ª" } b'16-3 a'16)-1 } \tuplet 3/2 { bes'16-2\upbow(^\markup { \tiny \bold "Mord." } c''16-4 bes'16)-2 } a'4-1\downbow | \tuplet 3/2 { d'16-1\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "1-3 y 2-4 en 2ª" } e'16-3 d'16)-1 } \tuplet 3/2 { dis'16-2\upbow(^\markup { \tiny \bold "Mord." } f'16-4 dis'16)-2 } d'4-1\downbow^\markup { \tiny \italic "ap." } | \tuplet 3/2 { g16-1\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "1-3 y 2-4 en 3ª" } a16-3 g16)-1 } \tuplet 3/2 { gis16-2\upbow(^\markup { \tiny \bold "Mord." } bes16-4 gis16)-2 } g4-1\downbow^\markup { \tiny \italic "ap." } | \break \tuplet 3/2 { d16-1\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "1-3 y 2-4 en 4ª" } e16-3 d16)-1 } \tuplet 3/2 { dis16-2\upbow(^\markup { \tiny \bold "Mord." } f16-4 dis16)-2 } d4-1\downbow^\markup { \tiny \italic "ap." } | \tuplet 3/2 { d'16-1\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "1-4 extremo sin tensar" } f'16-4 d'16)-1 } \tuplet 3/2 { a'16-1\upbow(^\markup { \tiny \bold "Mord." } c''16-4 a'16)-1 } d'4-1\downbow^\markup { \tiny \italic "ap." } | \tuplet 3/2 { cis'16-1\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "A7 (Pos. IV)" } d'16-2 cis'16)-1 } a'8-3\upbow cis'4-1\downbow^\markup { \tiny \italic "ap." } | <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Relaja 15 s" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        \tuplet 3/2 { <a'\1>16( <bes'\1>16 <a'\1>16) } \tuplet 3/2 { <bes'\1>16( <b'\1>16 <bes'\1>16) } \tuplet 3/2 { <b'\1>16( <c''\1>16 <b'\1>16) } <a'\1>8 | \tuplet 3/2 { <a'\1>16( <b'\1>16 <a'\1>16) } \tuplet 3/2 { <bes'\1>16( <c''\1>16 <bes'\1>16) } <a'\1>4 | \tuplet 3/2 { <d'\2>16( <e'\2>16 <d'\2>16) } \tuplet 3/2 { <dis'\2>16( <f'\2>16 <dis'\2>16) } <d'\2>4 | \tuplet 3/2 { <g\3>16( <a\3>16 <g\3>16) } \tuplet 3/2 { <gis\3>16( <bes\3>16 <gis\3>16) } <g\3>4 | \tuplet 3/2 { <d\4>16( <e\4>16 <d\4>16) } \tuplet 3/2 { <dis\4>16( <f\4>16 <dis\4>16) } <d\4>4 | \tuplet 3/2 { <d'\2>16( <f'\2>16 <d'\2>16) } \tuplet 3/2 { <a'\1>16( <c''\1>16 <a'\1>16) } <d'\2>4 | \tuplet 3/2 { <cis'\2>16( <d'\2>16 <cis'\2>16) } <a'\1>8 <cis'\2>4 | <d\4 fis\3 d'\2 a'\1>2 | \bar "|."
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
