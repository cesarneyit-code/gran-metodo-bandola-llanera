\version "2.24.4"
#(set-global-staff-size 15.8)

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
      instrumentName = \markup { \bold \normalsize "52" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 74
        \key d \minor
        \time 3/4
        << \new Voice { \voiceOne r4^\markup { \sans \bold \small "Dm (Canta el bajo)" } <a f'>4_\markup { \tiny \italic \bold "m+a↑" } <a f'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne r4^\markup { \sans \bold \small "Gm/Bb" } <bes g'>4_\markup { \tiny \italic \bold "a+c↑" } <bes g'>4_\markup { \tiny \italic \bold "a+c↑" } | \voiceOne r4^\markup { \sans \bold \small "A7" } <cis' e'>4_\markup { \tiny \italic \bold "m+a↑" } <cis' e'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne r4^\markup { \sans \bold \small "Dm" } <a f'>2_\markup { \tiny \italic \bold "m+a↑" } | \break \voiceOne r4^\markup { \sans \bold \small "C" } <c' e'>4_\markup { \tiny \italic \bold "m+a↑" } <c' e'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne r4^\markup { \sans \bold \small "F (Relativo)" } <a f'>4_\markup { \tiny \italic \bold "m+a↑" } <a f'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne r4^\markup { \sans \bold \small "Bb → A7" } <bes g'>4_\markup { \tiny \italic \bold "a+c↑" } <cis' e'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <a f'>2._\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "Dm" } | \bar "|." } \new Voice { \voiceTwo d2\downbow^\markup { \tiny \italic "ap." } f4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo bes,2-1\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,2\downbow^\markup { \tiny \italic "ap." } cis4-4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d2\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo c2-2\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo f2-3\downbow^\markup { \tiny \italic "ap." } c4-2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo bes,4-1\downbow^\markup { \tiny \italic "ap." } a,2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s4 <a\2 f'\1>4 <a\2 f'\1>4 | s4 <bes\2 g'\1>4 <bes\2 g'\1>4 | s4 <cis'\2 e'\1>4 <cis'\2 e'\1>4 | s4 <a\2 f'\1>2 | s4 <c'\2 e'\1>4 <c'\2 e'\1>4 | s4 <a\2 f'\1>4 <a\2 f'\1>4 | s4 <bes\2 g'\1>4 <cis'\2 e'\1>4 | <a\2 f'\1>2. | \bar "|." } \new TabVoice { <d\3>2 <f\3>4 | <bes,\4>2 <d\3>4 | <a,\4>2 <cis\4>4 | <d\3>2 <a,\4>4 | <c\4>2 <e\3>4 | <f\3>2 <c\4>4 | <bes,\4>4 <a,\4>2 | <d\3>2. | } >>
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
