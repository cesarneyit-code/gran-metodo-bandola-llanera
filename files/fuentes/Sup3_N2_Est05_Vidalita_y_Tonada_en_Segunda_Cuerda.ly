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
      instrumentName = \markup { \bold \normalsize "Est. V" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \minor
        \time 3/4
        << \new Voice { \voiceOne r4^\markup { \sans \bold \small "Dm (Canta ②)" } d'4-1\downbow^\markup { \circle \tiny \bold "2" }\glissando f'4-4\downbow | \voiceOne g'4.-4_\markup { \italic \bold "m↑>" }^\markup { \sans \bold \small "Gm/D" } f'8-2_\markup { \italic \bold "a↑" } e'4-1_\markup { \italic \bold "m↑" } | \voiceOne r4^\markup { \sans \bold \small "Bb" } d'4-3_\markup { \italic \bold "m↑" \circle \tiny \bold "2" } c'4-2_\markup { \italic \bold "m↑" } | \voiceOne cis'2.-4_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "A7" } | \break \voiceOne r4^\markup { \sans \bold \small "Dm (Eco Z4)" } <d' a'>4_\markup { \tiny \italic \bold "m+a↑" } <f' bes'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne a'4-4_\markup { \italic \bold "c↑" }^\markup { \sans \bold \small "C → F" } g'8-3_\markup { \italic \bold "a↑" }(^\markup { \tiny \bold "P.O." } f'8)-1 d'4-4_\markup { \italic \bold "m↑" } | \voiceOne cis'8-4_\markup { \italic \bold "m↑" }^\markup { \sans \bold \small "A7" } bes8-1_\markup { \italic \bold "a↑" } a4_\markup { \italic \bold "m↑" } e'4_\markup { \italic \bold "a↑" } | \voiceOne <a'\harmonic>2-4^\markup { \tiny \italic \bold "Arm. XII" }^\markup { \sans \bold \small "Dm (Arm. XII)" } <e''\harmonic>4-4 | \bar "|." } \new Voice { \voiceTwo d2.\downbow | \voiceTwo d2.\downbow | \voiceTwo bes,4-1\downbow_\markup { \tiny \italic "ap." } f2-1\downbow | \voiceTwo a,4\downbow_\markup { \tiny \italic "ap." } cis4-3\downbow e4-1\downbow | \voiceTwo d2.-1\downbow^\markup { \box \tiny \bold "Z4 (Eco)" } | \voiceTwo c2-2\downbow_\markup { \tiny \italic "ap." } f4-2\downbow | \voiceTwo a,2.\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d2.\downbow | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s4 <d'\2>4\glissando <f'\2>4 | <g'\2>4. <f'\2>8 <e'\2>4 | s4 <d'\2>4 <c'\2>4 | <cis'\2>2. | s4 <d'\2 a'\1>4 <f'\2 bes'\1>4 | <a'\1>4 <g'\1>8( <f'\1>8) <d'\2>4 | <cis'\2>8 <bes\2>8 <a\2>4 <e'\1>4 | <a'\harmonic\2>2 <e''\harmonic\1>4 | \bar "|." } \new TabVoice { <d\3>2. | <d\3>2. | <bes,\4>4 <f\3>2 | <a,\4>4 <cis\4>4 <e\3>4 | <d\4>2. | <c\4>2 <f\3>4 | <a,\4>2. | <d\3>2. | } >>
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
