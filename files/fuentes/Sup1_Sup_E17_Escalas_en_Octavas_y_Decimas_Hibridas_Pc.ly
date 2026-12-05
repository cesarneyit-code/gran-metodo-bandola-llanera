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
      instrumentName = \markup { \bold \normalsize "E.17" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key g \major
        \time 3/4
        \mark \markup { \box \bold \small "Octavas (3ª+1ª)" } <e e'>4_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "G" } <fis fis'>4_\markup { \tiny \italic \bold "P+c↑" } <g g'>4_\markup { \tiny \italic \bold "P+c↑" } | <a a'>4_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "C → D7" } <b b'>4_\markup { \tiny \italic \bold "P+c↑" } <c' c''>4_\markup { \tiny \italic \bold "P+c↑" } | <b b'>4_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "G → D7" } <a a'>4_\markup { \tiny \italic \bold "P+c↑" } <fis fis'>4_\markup { \tiny \italic \bold "P+c↑" } | <g g'>2_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "G" } b,4\downbow^\markup { \tiny \italic "ap." }_\markup { \tiny \bold "[T]" } | \break \mark \markup { \box \bold \small "Décimas (4ª/3ª+1ª)" } <b, g'>4_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "G → Am" } <c a'>4_\markup { \tiny \italic \bold "P+c↑" } <d fis'>4_\markup { \tiny \italic \bold "P+c↑" } | <e g'>4_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "G → C" } <fis a'>4_\markup { \tiny \italic \bold "P+c↑" } <g b'>4_\markup { \tiny \italic \bold "P+c↑" } | <c e'>4_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "Am → D7" } <e g'>4_\markup { \tiny \italic \bold "P+c↑" } <d fis'>4_\markup { \tiny \italic \bold "P+c↑" } | <b, g'>4_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "G" } <b, d b g'>2_\markup { \tiny \italic \bold "P-m-a-c [T]" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <e\3 e'\1>4 <fis\3 fis'\1>4 <g\3 g'\1>4 | <a\3 a'\1>4 <b\3 b'\1>4 <c'\3 c''\1>4 | <b\3 b'\1>4 <a\3 a'\1>4 <fis\3 fis'\1>4 | <g\3 g'\1>2 <b,\4>4 | <b,\4 g'\1>4 <c\4 a'\1>4 <d\3 fis'\1>4 | <e\3 g'\1>4 <fis\3 a'\1>4 <g\3 b'\1>4 | <c\4 e'\1>4 <e\3 g'\1>4 <d\3 fis'\1>4 | <b,\4 g'\1>4 <b,\4 d\3 b\2 g'\1>2 | \bar "|."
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
