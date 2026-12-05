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
      instrumentName = \markup { \bold \normalsize "28" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 74
        \key d \minor
        \time 3/4
        << \new Voice { \voiceOne \tuplet 3/2 { f'16-1_\markup { \italic \bold "a↑" }(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "Dm (Pinza P+a↑ al iniciar Mord.)" } g'16-3 f'16)-1 } e'8_\markup { \italic \bold "a↑" } d'4-4_\markup { \italic \bold "m↑" } a4_\markup { \italic \bold "m↑" } | \voiceOne \tuplet 3/2 { g'16-2_\markup { \italic \bold "c↑" }(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "Gm" } a'16-4 g'16)-2 } f'8-1_\markup { \italic \bold "a↑" } c'4-3_\markup { \italic \bold "m↑" } bes4-2_\markup { \italic \bold "m↑" } | \voiceOne \tuplet 3/2 { bes16-1_\markup { \italic \bold "m↑" }(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "A7" } cis'16-4 bes16)-1 } a8_\markup { \italic \bold "m↑" } cis'4-4_\markup { \italic \bold "m↑" } e'4_\markup { \italic \bold "a↑" } | \voiceOne d'2-4_\markup { \italic \bold "m↑" }^\markup { \sans \bold \small "Dm" } f'4-1_\markup { \italic \bold "a↑" } | \break \voiceOne \tuplet 3/2 { g'16-1_\markup { \italic \bold "a↑" }(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "C (Pos. III)" } a'16-3 g'16)-1 } e'8_\markup { \italic \bold "a↑" } d'4-4_\markup { \italic \bold "m↑" } c'4-2_\markup { \italic \bold "m↑" } | \voiceOne \tuplet 3/2 { a'16-3_\markup { \italic \bold "c↑" }(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "F" } bes'16-4 a'16)-3 } f'8-1_\markup { \italic \bold "a↑" } c'4-3_\markup { \italic \bold "m↑" } a4_\markup { \italic \bold "m↑" } | \voiceOne f'4-2_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "Bb → A7" } \tuplet 3/2 { e'16_\markup { \italic \bold "a↑" }(^\markup { \tiny \bold "Mord." } f'16-1 e'16) } cis'8-4_\markup { \italic \bold "m↑" } e'4_\markup { \italic \bold "a↑" } | \voiceOne <a f'>2._\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "Dm" } | \bar "|." } \new Voice { \voiceTwo d2.\downbow | \voiceTwo d2\downbow bes,4-1\downbow_\markup { \tiny \italic "ap." } | \voiceTwo a,2.\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow a,4\downbow f4-3\downbow | \voiceTwo c2.-1\downbow_\markup { \tiny \italic "ap." } | \voiceTwo f2.-2\downbow | \voiceTwo bes,4-1\downbow_\markup { \tiny \italic "ap." } a,2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d2.\downbow | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { \tuplet 3/2 { <f'\1>16( <g'\1>16 <f'\1>16) } <e'\1>8 <d'\2>4 <a\2>4 | \tuplet 3/2 { <g'\1>16( <a'\1>16 <g'\1>16) } <f'\1>8 <c'\2>4 <bes\2>4 | \tuplet 3/2 { <bes\2>16( <cis'\2>16 <bes\2>16) } <a\2>8 <cis'\2>4 <e'\1>4 | <d'\2>2 <f'\1>4 | \tuplet 3/2 { <g'\1>16( <a'\1>16 <g'\1>16) } <e'\1>8 <d'\2>4 <c'\2>4 | \tuplet 3/2 { <a'\1>16( <bes'\1>16 <a'\1>16) } <f'\1>8 <c'\2>4 <a\2>4 | <f'\1>4 \tuplet 3/2 { <e'\1>16( <f'\1>16 <e'\1>16) } <cis'\2>8 <e'\1>4 | <a\2 f'\1>2. | \bar "|." } \new TabVoice { <d\3>2. | <d\3>2 <bes,\4>4 | <a,\4>2. | <d\3>4 <a,\4>4 <f\3>4 | <c\4>2. | <f\3>2. | <bes,\4>4 <a,\4>2 | <d\3>2. | } >>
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
