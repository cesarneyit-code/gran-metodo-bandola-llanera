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
      instrumentName = \markup { \bold \normalsize "4" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 74
        \key a \minor
        \time 3/4
        << \new Voice { \voiceOne r8^\markup { \sans \bold \small "Am" } c'8-2_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } g'4-3_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "Dm" } c'8-2_\markup { \italic \bold "m↑" } f'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } f'4-1_\markup { \italic \bold "a↑" } | \voiceOne g'4-3_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "G7 → C" } f'8-1_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "a↑" } c'4-3_\markup { \italic \bold "m↑>" } | \voiceOne r8^\markup { \sans \bold \small "E7" } b8-1_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } gis'8-3_\markup { \italic \bold "c↑>" } e'4_\markup { \italic \bold "a↑" } | \break \voiceOne a'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "Am → A7" } g'4-2_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "c↑>" } | \voiceOne bes'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "Dm → F" } a'4-3_\markup { \italic \bold "c↑" } f'4-1_\markup { \italic \bold "a↑" } | \voiceOne e'4_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "Am/E → E7" } c'8-2_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } gis'4-4_\markup { \italic \bold "c↑>" } | \voiceOne a'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "Am" } <c' a'>2_\markup { \tiny \italic \bold "m+a↑" } | \bar "|." } \new Voice { \voiceTwo a,2\downbow_\markup { \tiny \italic "ap." } c4-2\downbow-> | \voiceTwo d2\downbow_\markup { \tiny \italic "ap." } f4-2\downbow-> | \voiceTwo b,4-1\downbow_\markup { \tiny \italic "ap." } f4-2\downbow_\markup { \tiny \italic "ap." } c4-2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo b,2-1\downbow_\markup { \tiny \italic "ap." } a,4\downbow-> | \voiceTwo a,4\downbow_\markup { \tiny \italic "ap." } cis4-3\downbow_\markup { \tiny \italic "ap." } e4-1\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow_\markup { \tiny \italic "ap." } f4-2\downbow_\markup { \tiny \italic "ap." } c4-2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo e2-1\downbow b,4-1\downbow_\markup { \tiny \italic "ap." } | \voiceTwo a,2.\downbow_\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <c'\2>8 <e'\1>8 <a'\1>8 <g'\1>4 | s8 <c'\2>8 <f'\1>8 <a'\1>8 <f'\1>4 | <g'\1>4 <f'\1>8 <e'\1>8 <c'\2>4 | s8 <b\2>8 <e'\1>8 <gis'\1>8 <e'\1>4 | <a'\1>4 <g'\1>4 <a'\1>4 | <bes'\1>4 <a'\1>4 <f'\1>4 | <e'\1>4 <c'\2>8 <e'\1>8 <gis'\1>4 | <a'\1>4 <c'\2 a'\1>2 | \bar "|." } \new TabVoice { <a,\4>2 <c\4>4 | <d\3>2 <f\3>4 | <b,\4>4 <f\3>4 <c\4>4 | <b,\4>2 <a,\4>4 | <a,\4>4 <cis\4>4 <e\3>4 | <d\3>4 <f\3>4 <c\4>4 | <e\3>2 <b,\4>4 | <a,\4>2. | } >>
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
