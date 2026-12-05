\version "2.24.4"
#(set-global-staff-size 15.8)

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
      instrumentName = \markup { \bold \normalsize "15" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 74
        \key a \minor
        \time 3/4
        << \new Voice { \voiceOne r8^\markup { \sans \bold \small "Am" } e'8_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "c↑>" } g'4-3_\markup { \italic \bold "a↑" } | \voiceOne f'4-1_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "Dm" } <a''\harmonic>4-4^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } f'4-1_\markup { \italic \bold "a↑" } | \voiceOne g'4-3_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "G7 → C" } f'8-1_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "a↑" } <c' e'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <b gis'>2_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "E7" } e'4_\markup { \italic \bold "a↑" } | \break \voiceOne a'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "Am → A7" } g'4-2_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "c↑>" } | \voiceOne bes'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "Dm → B7/D#" } a'4-3_\markup { \italic \bold "a↑" } <cis' fis'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne e'4_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "Am/E → E7" } gis'4-3\trill e'4_\markup { \italic \bold "a↑" } | \oneVoice a'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "Am" } <a, e c' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|." } \new Voice { \voiceTwo a,4\downbow_\markup { \tiny \italic "ap." } b,4-1\downbow_\markup { \tiny \italic "ap." } c4-2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d2\downbow_\markup { \tiny \italic "ap." } f4-2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo b,4-1\downbow_\markup { \tiny \italic "ap." } f4-2\downbow_\markup { \tiny \italic "ap." } c4-2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo b,8-1\downbow cis8-3\upbow e4-1\downbow_\markup { \tiny \italic "ap." } a,4\downbow_\markup { \tiny \italic "ap." } | \voiceTwo a,4\downbow_\markup { \tiny \italic "ap." } e4-1\downbow_\markup { \tiny \italic "ap." } cis'4-3\downbow | \voiceTwo f2-1\downbow_\markup { \tiny \italic "ap." } dis4-1\downbow | \voiceTwo e4-1\downbow_\markup { \tiny \italic "ap." } b,2-1\downbow_\markup { \tiny \italic "ap." } | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <e'\1>8 <a'\1>4 <g'\1>4 | <f'\1>4 <a'\harmonic\1>4^\markup { \tiny "[17]" } <f'\1>4 | <g'\1>4 <f'\1>8 <e'\1>8 <c'\2 e'\1>4 | <b\2 gis'\1>2 <e'\1>4 | <a'\1>4 <g'\1>4 <a'\1>4 | <bes'\1>4 <a'\1>4 <cis'\2 fis'\1>4 | <e'\1>4 <gis'\1>4 <e'\1>4 | <a'\1>4 <a,\4 e\3 c'\2 a'\1>2 | \bar "|." } \new TabVoice { <a,\4>4 <b,\4>4 <c\4>4 | <d\3>2 <f\3>4 | <b,\4>4 <f\3>4 <c\4>4 | <b,\4>8 <cis\4>8 <e\3>4 <a,\4>4 | <a,\4>4 <e\3>4 <cis'\2>4 | <f\3>2 <dis\3>4 | <e\3>4 <b,\4>2 | s2. | } >>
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
