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
      instrumentName = \markup { \bold \normalsize "7" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 64
        \key a \minor
        \time 6/8
        << \new Voice { \voiceOne r8^\markup { \sans \bold \small "Am" } c'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } r8 c'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "Dm" } c'8-3_\markup { \italic \bold "m↑" } f'8-1_\markup { \italic \bold "a↑" } r8 c'8-3_\markup { \italic \bold "m↑" } f'8-1_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "E7" } b8-2_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } r8 b8-2_\markup { \italic \bold "m↑" } gis'8-4_\markup { \italic \bold "c↑" } | \voiceOne r8^\markup { \sans \bold \small "Am" } c'8-2_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } a'4.-4_\markup { \italic \bold "c↑>" } | \break \voiceOne r8^\markup { \sans \bold \small "G → F" } a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "a↑" } r8 c'8-3_\markup { \italic \bold "m↑" } f'8-1_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "E7" } b8-2_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } r8 b8-2_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "Dm → E7" } c'8-3_\markup { \italic \bold "m↑" } f'8-1_\markup { \italic \bold "a↑" } r8 b8-2_\markup { \italic \bold "m↑" } gis'8-4_\markup { \italic \bold "c↑" } | \voiceOne c'8-2_\markup { \italic \bold "m↑" }^\markup { \sans \bold \small "Am" } e'8_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } <c' a'>4._\markup { \tiny \italic \bold "m+a↑" } | \bar "|." } \new Voice { \voiceTwo a,4.\downbow_\markup { \tiny \italic "ap." } c4.-2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d4.\downbow-> f4.-2\downbow-> | \voiceTwo e4.-1\downbow-> b,4.-1\downbow_\markup { \tiny \italic "ap." } | \voiceTwo a,4.\downbow_\markup { \tiny \italic "ap." } e4.-1\downbow-> | \voiceTwo g4.-4\downbow-> f4.-2\downbow-> | \voiceTwo b,4.-1\downbow_\markup { \tiny \italic "ap." } e4.-1\downbow-> | \voiceTwo d4.\downbow-> b,4.-1\downbow_\markup { \tiny \italic "ap." } | \voiceTwo a,4.\downbow_\markup { \tiny \italic "ap." } a,4.\downbow_\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        << \new TabVoice { s8 <c'\2>8 <e'\1>8 s8 <c'\2>8 <e'\1>8 | s8 <c'\2>8 <f'\1>8 s8 <c'\2>8 <f'\1>8 | s8 <b\2>8 <e'\1>8 s8 <b\2>8 <gis'\1>8 | s8 <c'\2>8 <e'\1>8 <a'\1>4. | s8 <a\2>8 <g'\1>8 s8 <c'\2>8 <f'\1>8 | s8 <b\2>8 <e'\1>8 s8 <b\2>8 <e'\1>8 | s8 <c'\2>8 <f'\1>8 s8 <b\2>8 <gis'\1>8 | <c'\2>8 <e'\1>8 <a'\1>8 <c'\2 a'\1>4. | \bar "|." } \new TabVoice { <a,\4>4. <c\4>4. | <d\3>4. <f\3>4. | <e\3>4. <b,\4>4. | <a,\4>4. <e\3>4. | <g\3>4. <f\3>4. | <b,\4>4. <e\3>4. | <d\3>4. <b,\4>4. | <a,\4>4. <a,\4>4. | } >>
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
