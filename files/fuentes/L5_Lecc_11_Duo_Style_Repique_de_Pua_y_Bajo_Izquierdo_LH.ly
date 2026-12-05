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
      instrumentName = \markup { \bold \normalsize "11" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 64
        \key d \major
        \time 2/4
        << \new Voice { \voiceOne fis'16-1_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "D" } fis'16-1\upbow fis'16-1\downbow fis'16-1\upbow a'16-4\downbow a'16-4\upbow a'16-4\downbow a'16-4\upbow | \voiceOne g'16-1\downbow^\markup { \sans \bold \small "G" } g'16-1\upbow g'16-1\downbow g'16-1\upbow b'16-4\downbow b'16-4\upbow b'16-4\downbow b'16-4\upbow | \voiceOne e'16_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "A7" } e'16\upbow e'16\downbow e'16\upbow g'16-2\downbow g'16-2\upbow g'16-2\downbow g'16-2\upbow | \voiceOne fis'8-1_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "D" } d'8-4_\markup { \italic \bold "m↑" } d'4-4\downbow^\markup { \tiny \italic "ap." } | \break \voiceOne fis'16-1\downbow^\markup { \sans \bold \small "Bm" } fis'16-1\upbow fis'16-1\downbow fis'16-1\upbow a'16-4\downbow a'16-4\upbow a'16-4\downbow a'16-4\upbow | \voiceOne g'16-2\downbow^\markup { \sans \bold \small "Em" } g'16-2\upbow g'16-2\downbow g'16-2\upbow e'16\downbow e'16\upbow e'16\downbow e'16\upbow | \voiceOne g'16-2_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "A7" } g'16-2\upbow fis'16-1\downbow fis'16-1\upbow e'16\downbow e'16\upbow cis'8-4_\markup { \italic \bold "m↑" } | \voiceOne d'4-4_\markup { \italic \bold "m↑>" }^\markup { \sans \bold \small "D" } <a fis'>4_\markup { \tiny \italic \bold "m+a↑" } | \bar "|." } \new Voice { \voiceTwo d4\downbow fis4-3_\markup { \tiny \bold "H izq." } | \voiceTwo g4-3_\markup { \tiny \bold "H izq." } g4-2_\markup { \tiny \bold "H izq." } | \voiceTwo a,4\downbow_\markup { \tiny \italic "ap." } cis4-3_\markup { \tiny \bold "H izq." } | \voiceTwo d4\downbow d4-2_\markup { \tiny \bold "H izq." } | \voiceTwo b,4-2_\markup { \tiny \bold "H izq." } fis4-3_\markup { \tiny \bold "H izq." } | \voiceTwo e4-1_\markup { \tiny \bold "H izq." } b,4-1_\markup { \tiny \bold "H izq." } | \voiceTwo a,4\downbow_\markup { \tiny \italic "ap." } cis4-3_\markup { \tiny \bold "H izq." } | \voiceTwo d2\downbow | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        << \new TabVoice { <fis'\1>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 <a'\1>16 <a'\1>16 <a'\1>16 <a'\1>16 | <g'\1>16 <g'\1>16 <g'\1>16 <g'\1>16 <b'\1>16 <b'\1>16 <b'\1>16 <b'\1>16 | <e'\1>16 <e'\1>16 <e'\1>16 <e'\1>16 <g'\1>16 <g'\1>16 <g'\1>16 <g'\1>16 | <fis'\1>8 <d'\2>8 <d'\2>4 | <fis'\1>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 <a'\1>16 <a'\1>16 <a'\1>16 <a'\1>16 | <g'\1>16 <g'\1>16 <g'\1>16 <g'\1>16 <e'\1>16 <e'\1>16 <e'\1>16 <e'\1>16 | <g'\1>16 <g'\1>16 <fis'\1>16 <fis'\1>16 <e'\1>16 <e'\1>16 <cis'\2>8 | <d'\2>4 <a\2 fis'\1>4 | \bar "|." } \new TabVoice { <d\3>4 <fis\3>4 | <g\3>4 <g\3>4 | <a,\4>4 <cis\4>4 | <d\3>4 <d\4>4 | <b,\4>4 <fis\3>4 | <e\3>4 <b,\4>4 | <a,\4>4 <cis\4>4 | <d\3>2 | } >>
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
