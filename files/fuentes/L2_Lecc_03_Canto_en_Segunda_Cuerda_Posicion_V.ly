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
      instrumentName = \markup { \bold \normalsize "3" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 3/4
        << \new Voice { \voiceOne r4^\markup { \sans \bold \small "D (Canta en ② Pos. V)" } d'4-1\downbow^\markup { \circle \tiny \bold "2" } e'4-3\downbow | \voiceOne fis'2-4\downbow^\markup { \tiny \italic "ap." \circle \tiny \bold "2" }^\markup { \sans \bold \small "D/F#" } e'4-2\downbow | \voiceOne g'4-4\downbow^\markup { \tiny \italic "ap." \circle \tiny \bold "2" }^\markup { \sans \bold \small "G (Pos. V)" } fis'8-3\downbow e'8-1\upbow d'4^\markup { \tiny \bold "-1" }\downbow | \voiceOne cis'4-3\downbow^\markup { \sans \bold \small "A7 → D" } d'2-4\downbow^\markup { \tiny \italic "ap." \circle \tiny \bold "2" } | \bar "|." } \new Voice { \voiceTwo d2.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo fis2.-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo g2.-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,4\downbow^\markup { \tiny \italic "ap." } d2\downbow^\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s4 <d'\2>4 <e'\2>4 | <fis'\2>2 <e'\2>4 | <g'\2>4 <fis'\2>8 <e'\2>8 <d'\2>4 | <cis'\2>4 <d'\2>2 | \bar "|." } \new TabVoice { <d\3>2. | <fis\3>2. | <g\3>2. | <a,\4>4 <d\3>2 | } >>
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
