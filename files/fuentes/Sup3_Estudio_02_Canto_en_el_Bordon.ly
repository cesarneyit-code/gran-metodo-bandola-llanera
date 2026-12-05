\version "2.24.4"
#(set-global-staff-size 16.0)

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
      instrumentName = \markup { \bold \normalsize "Est. II" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \minor
        \time 3/4
        << \new Voice { \mark \markup { \box \bold \small "A" } \voiceOne r4^\markup { \sans \bold \small "Dm" } a8_\markup { \italic \bold "m↑" } f'8-1_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "c↑" } | \voiceOne r4^\markup { \sans \bold \small "C" } c'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } g'4-4_\markup { \italic \bold "c↑" } | \voiceOne r4^\markup { \sans \bold \small "Bb" } f8-3_\markup { \italic \bold "m↑" } c'8-4_\markup { \italic \bold "a↑" } bes4-2_\markup { \italic \bold "a↑" } | \voiceOne r4^\markup { \sans \bold \small "A7 (Andaluza)" } e'4_\markup { \italic \bold "c↑" } cis'4-4_\markup { \italic \bold "a↑" } | \break \mark \markup { \box \bold \small "B" } \voiceOne r4^\markup { \sans \bold \small "Gm/Bb" } bes8-2_\markup { \italic \bold "m↑" } g'8-3_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "c↑" } | \voiceOne r4^\markup { \sans \bold \small "Dm" } f'8-1_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "a↑" } d'4-4_\markup { \italic \bold "m↑" } | \voiceOne r8^\markup { \sans \bold \small "A7" } a8_\markup { \italic \bold "m↑" } cis'4-4_\markup { \italic \bold "a↑" } e'4_\markup { \italic \bold "c↑" } | \voiceOne f'2.-1_\markup { \italic \bold "c↑" }^\markup { \sans \bold \small "Dm" } | \bar "|." } \new Voice { \voiceTwo d2.\downbow_\markup { \tiny \italic "ap." } | \voiceTwo c2.-2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo bes,2.-1\downbow_\markup { \tiny \italic "ap." } | \voiceTwo a,2.\downbow_\markup { \tiny \italic "ap." } | \voiceTwo bes,2-1\downbow_\markup { \tiny \italic "ap." } d4\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d2.\downbow_\markup { \tiny \italic "ap." } | \voiceTwo a,2.\downbow_\markup { \tiny \italic "ap." } | \voiceTwo <d a>2._\markup { \halign #0.45 \tiny \italic \bold "P+m" } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s4 <a\2>8 <f'\1>8 <a'\1>4 | s4 <c'\2>8 <e'\1>8 <g'\1>4 | s4 <f\3>8 <c'\2>8 <bes\2>4 | s4 <e'\1>4 <cis'\2>4 | s4 <bes\2>8 <g'\1>8 <a'\1>4 | s4 <f'\1>8 <e'\1>8 <d'\2>4 | s8 <a\2>8 <cis'\2>4 <e'\1>4 | <f'\1>2. | \bar "|." } \new TabVoice { <d\3>2. | <c\4>2. | <bes,\4>2. | <a,\4>2. | <bes,\4>2 <d\3>4 | <d\3>2. | <a,\4>2. | <d\3 a\2>2. | } >>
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
