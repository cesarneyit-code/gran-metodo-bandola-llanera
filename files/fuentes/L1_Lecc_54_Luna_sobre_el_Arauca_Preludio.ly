\version "2.24.4"
#(set-global-staff-size 17.8)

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
      instrumentName = \markup { \bold \normalsize "54" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key d \minor
        \time 3/4
        << \new Voice { \voiceOne r4^\markup { \sans \bold \small "Dm (Canto grave)" } <a f'>4_\markup { \tiny \italic \bold "m+a↑" } a'4-4_\markup { \italic \bold "c↑" } | \voiceOne r4^\markup { \sans \bold \small "C" } <c' e'>4_\markup { \tiny \italic \bold "m+a↑" } g'4-4_\markup { \italic \bold "c↑" } | \voiceOne r4^\markup { \sans \bold \small "Bb" } <bes f'>4_\markup { \tiny \italic \bold "m+a↑" } e'4_\markup { \italic \bold "c↑" } | \voiceOne r4^\markup { \sans \bold \small "A7" } cis'4-4_\markup { \italic \bold "m↑" } e'4_\markup { \italic \bold "a↑" } | \oneVoice d4\downbow^\markup { \box \tiny \bold "Z4 (Eco)" }^\markup { \sans \bold \small "Dm (Z4 Eco)" } a8_\markup { \italic \bold "m↑" } f'8-1_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "c↑" } | \oneVoice bes,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } bes8-2\downbow(^\markup { \tiny \bold "H" } c'8)-4 g'4-4\downbow | \oneVoice a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-4\downbow bes8-1\upbow a4\downbow | \oneVoice d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (Campanas XII)" } <a'\harmonic>4-4^\markup { \tiny \italic \bold "Arm. XII" } <d'\harmonic>4-4^\markup { \tiny \italic \bold "Arm. XII" } | \bar "|." } \new Voice { \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo c2.-2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo bes,2.-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,2.\downbow^\markup { \tiny \italic "ap." } | s2. | s2. | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s4 <a\2 f'\1>4 <a'\1>4 | s4 <c'\2 e'\1>4 <g'\1>4 | s4 <bes\2 f'\1>4 <e'\1>4 | s4 <cis'\2>4 <e'\1>4 | <d\3>4 <a\2>8 <f'\1>8 <a'\1>4 | <bes,\4>4 <bes\2>8( <c'\2>8) <g'\1>4 | <a,\4>4 <cis'\2>8 <bes\2>8 <a\2>4 | <d\3>4 <a'\harmonic\2>4 <d'\harmonic\3>4 | \bar "|." } \new TabVoice { <d\3>2. | <c\4>2. | <bes,\4>2. | <a,\4>2. | s2. | s2. | s2. | s2. | } >>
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
