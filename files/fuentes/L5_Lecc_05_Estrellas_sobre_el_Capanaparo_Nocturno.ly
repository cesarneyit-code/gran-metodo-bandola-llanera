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
      instrumentName = \markup { \bold \normalsize "5" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 64
        \key d \minor
        \time 3/4
        << \new Voice { \voiceOne r4^\markup { \sans \bold \small "Dm" } <d''\harmonic>4-4^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } <f''\harmonic>4-1_\markup { \tiny \italic "m+a↑" } | \voiceOne r4^\markup { \sans \bold \small "C" } <g''\harmonic>4-2_\markup { \tiny \italic "m+a↑" } <e''\harmonic>4_\markup { \tiny \italic "m+a↑" } | \voiceOne r4^\markup { \sans \bold \small "Bb" } <d''\harmonic>4-4_\markup { \tiny \italic "m+a↑" } f'4-1_\markup { \italic \bold "a↑" } | \voiceOne r4^\markup { \sans \bold \small "A7" } <e''\harmonic>4^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" } cis'4-3_\markup { \italic \bold "m↑" } | \break \voiceOne r4^\markup { \sans \bold \small "Gm" } <g''\harmonic>4-1_\markup { \tiny \italic "m+a↑" } <bes''\harmonic>4-4_\markup { \tiny \italic "m+a↑" } | \voiceOne <a''\harmonic>4-4_\markup { \tiny \italic "m+a↑" }^\markup { \sans \bold \small "Dm" } f'8-1_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "a↑" } d'4-4_\markup { \italic \bold "m↑" } | \voiceOne bes4-2_\markup { \italic \bold "m↑" }^\markup { \sans \bold \small "Bb → A7" } <cis''\harmonic>4-3_\markup { \tiny \italic "m+a↑" } e'4_\markup { \italic \bold "a↑" } | \oneVoice <d'\harmonic>4^\markup { \tiny \italic \bold "Arm. XII" }^\markup { \sans \bold \small "Dm" } <d a f'>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|." } \new Voice { \voiceTwo d2\downbow d4-3\downbow_\markup { \tiny \italic "ap." } | \voiceTwo c2-1\downbow_\markup { \tiny \italic "ap." } e4-1\downbow | \voiceTwo bes,2-1\downbow_\markup { \tiny \italic "ap." } d4\downbow | \voiceTwo a,2.\downbow_\markup { \tiny \italic "ap." } | \voiceTwo g2-3\downbow d4-2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d2.\downbow | \voiceTwo bes,4-1\downbow_\markup { \tiny \italic "ap." } a,2\downbow_\markup { \tiny \italic "ap." } | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s4 <d'\harmonic\2>4^\markup { \tiny "[17]" } <f'\harmonic\1>4^\markup { \tiny "[13]" } | s4 <g'\harmonic\1>4^\markup { \tiny "[15]" } <e'\harmonic\1>4^\markup { \tiny "[12]" } | s4 <d'\harmonic\2>4^\markup { \tiny "[17]" } <f'\1>4 | s4 <e'\harmonic\1>4^\markup { \tiny "[12]" } <cis'\2>4 | s4 <g'\harmonic\1>4^\markup { \tiny "[15]" } <bes'\harmonic\1>4^\markup { \tiny "[18]" } | <a'\harmonic\1>4^\markup { \tiny "[17]" } <f'\1>8 <e'\1>8 <d'\2>4 | <bes\2>4 <cis'\harmonic\2>4^\markup { \tiny "[16]" } <e'\1>4 | <d'\harmonic\3>4 <d\3 a\2 f'\1>2 | \bar "|." } \new TabVoice { <d\3>2 <d\4>4 | <c\4>2 <e\3>4 | <bes,\4>2 <d\3>4 | <a,\4>2. | <g\3>2 <d\4>4 | <d\3>2. | <bes,\4>4 <a,\4>2 | s2. | } >>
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
