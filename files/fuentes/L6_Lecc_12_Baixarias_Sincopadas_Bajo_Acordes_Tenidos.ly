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
      instrumentName = \markup { \bold \normalsize "12" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key g \major
        \time 3/4
        << \new Voice { \voiceOne <a g'>2._\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "G" } | \voiceOne <b gis'>4._\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "E7 → Am" } <c' a'>4._\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <c' fis'>2._\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "D7" } | \voiceOne <a g'>2_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "G" } b'4-4_\markup { \italic \bold "c↑>" } | \break \voiceOne <b f'>4._\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "G7 → C" } <c' e'>4._\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <cis' g'>4._\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "A7 → D7" } <c' fis'>4._\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <a g'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "G → Em → D7" } <a e'>4_\markup { \tiny \italic \bold "m+a↑" } <c' fis'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <b g'>2._\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "G" } | \bar "|." } \new Voice { \voiceTwo b,8-1\downbow c8-2\upbow d8-4\downbow d8\upbow g4-4\downbow | \voiceTwo b,4-1\downbow_\markup { \tiny \italic "ap." } e8-1\downbow a,4.\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d8\downbow e8-1\upbow f8-2\downbow fis4.-3\downbow | \voiceTwo g2-4\downbow g4-1\downbow | \voiceTwo b,4-1\downbow_\markup { \tiny \italic "ap." } f8-2\downbow c4.-2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo a,4\downbow_\markup { \tiny \italic "ap." } cis8-3\downbow d4.\downbow | \voiceTwo b,4-1\downbow_\markup { \tiny \italic "ap." } e4-1\downbow d4\downbow | \voiceTwo b,2.\downbow_\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <a\2 g'\1>2. | <b\2 gis'\1>4. <c'\2 a'\1>4. | <c'\2 fis'\1>2. | <a\2 g'\1>2 <b'\1>4 | <b\2 f'\1>4. <c'\2 e'\1>4. | <cis'\2 g'\1>4. <c'\2 fis'\1>4. | <a\2 g'\1>4 <a\2 e'\1>4 <c'\2 fis'\1>4 | <b\2 g'\1>2. | \bar "|." } \new TabVoice { <b,\4>8 <c\4>8 <d\4>8 <d\3>8 <g\3>4 | <b,\4>4 <e\3>8 <a,\4>4. | <d\3>8 <e\3>8 <f\3>8 <fis\3>4. | <g\3>2 <g\3>4 | <b,\4>4 <f\3>8 <c\4>4. | <a,\4>4 <cis\4>8 <d\3>4. | <b,\4>4 <e\3>4 <d\3>4 | <b,\4>2. | } >>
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
