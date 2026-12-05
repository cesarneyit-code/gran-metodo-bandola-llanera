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
      instrumentName = \markup { \bold \normalsize "34" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 66
        \key c \minor
        \time 3/4
        << \new Voice { \voiceOne r8^\markup { \sans \bold \small "Cm" } c'8-3_\markup { \italic \bold "m↑" } g'4-3_\markup { \italic \bold "a↑>" } bes'4-4_\markup { \italic \bold "c↑>" } | \voiceOne f'4-1_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "Bb" } d'4-4_\markup { \italic \bold "m↑" } bes4-1_\markup { \italic \bold "m↑" } | \voiceOne r8^\markup { \sans \bold \small "Ab" } c'8-1_\markup { \italic \bold "m↑" } aes'4-2_\markup { \italic \bold "a↑>" } g'4-1_\markup { \italic \bold "a↑" } | \voiceOne g'4-3_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "G7" } b4-1_\markup { \italic \bold "m↑" } g'4-3_\markup { \italic \bold "a↑" } | \break \voiceOne r8^\markup { \sans \bold \small "Cm → C7" } g'8-2_\markup { \italic \bold "a↑" } bes'4-4_\markup { \italic \bold "c↑>" } g'4-2_\markup { \italic \bold "a↑" } | \voiceOne aes'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "Fm" } f'4-1_\markup { \italic \bold "a↑" } c'4-3_\markup { \italic \bold "m↑" } | \voiceOne aes'4-2_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "Ab → G7" } g'8-3_\markup { \italic \bold "a↑" } f'8-1_\markup { \italic \bold "a↑" } b4-1_\markup { \italic \bold "m↑>" } | \voiceOne c'4-3_\markup { \italic \bold "m↑>" }^\markup { \sans \bold \small "Cm" } <ees c' g'>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|." } \new Voice { \voiceTwo c2-2\downbow^\markup { \tiny \italic "ap." } g4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo bes,2-1\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo aes2-4\downbow^\markup { \tiny \italic "ap." } c4-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo b,2-1\downbow^\markup { \tiny \italic "ap." } f4-2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo c2-2\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo f2-2\downbow^\markup { \tiny \italic "ap." } c4-2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo aes4-4\downbow^\markup { \tiny \italic "ap." } b,2-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo c2.-2\downbow^\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <c'\2>8 <g'\1>4 <bes'\1>4 | <f'\1>4 <d'\2>4 <bes\2>4 | s8 <c'\2>8 <aes'\1>4 <g'\1>4 | <g'\1>4 <b\2>4 <g'\1>4 | s8 <g'\1>8 <bes'\1>4 <g'\1>4 | <aes'\1>4 <f'\1>4 <c'\2>4 | <aes'\1>4 <g'\1>8 <f'\1>8 <b\2>4 | <c'\2>4 <ees\3 c'\2 g'\1>2 | \bar "|." } \new TabVoice { <c\4>2 <g\3>4 | <bes,\4>2 <d\3>4 | <aes\3>2 <c\4>4 | <b,\4>2 <f\3>4 | <c\4>2 <e\3>4 | <f\3>2 <c\4>4 | <aes\3>4 <b,\4>2 | <c\4>2. | } >>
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
