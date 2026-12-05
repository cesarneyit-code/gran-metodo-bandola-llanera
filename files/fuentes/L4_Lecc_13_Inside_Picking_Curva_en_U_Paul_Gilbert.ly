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
      instrumentName = \markup { \bold \normalsize "13" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \major
        \time 2/4
        a16\downbow^\markup { \sans \bold \small "D" } fis16-3\upbow b16-1\downbow fis16-3\upbow d'16-4\downbow fis16-3\upbow b16-1\downbow fis16-3\upbow | a16\downbow^\markup { \sans \bold \small "G" } g16-4\upbow b16-1\downbow g16-4\upbow g'16-2\downbow d'16-4\upbow fis'16-1\downbow d'16-4\upbow | e'16\downbow^\markup { \sans \bold \small "A7" } cis'16-3\upbow g'16-2\downbow cis'16-3\upbow a'16-4\downbow cis'16-3\upbow g'16-2\downbow cis'16-3\upbow | fis'8-1\downbow^\markup { \sans \bold \small "D" } d'8-4\upbow d4\downbow^\markup { \tiny \italic "ap." } | \break fis16-3\downbow^\markup { \sans \bold \small "Bm" } b,16-1\upbow d16\downbow b,16-1\upbow b16-1\downbow fis16-3\upbow d'16-4\downbow fis16-3\upbow | a16\downbow^\markup { \sans \bold \small "Em" } e16-1\upbow e'16\downbow b16-1\upbow g'16-2\downbow b16-1\upbow a8\downbow | e16-1\downbow^\markup { \sans \bold \small "A7" } a,16\upbow cis'16-3\downbow g16-4\upbow g'16-2\downbow cis'16-3\upbow e'8\downbow | fis'8-1\downbow->^\markup { \sans \bold \small "D" } d'8-4\upbow <d a fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 2/4
        <a\2>16 <fis\3>16 <b\2>16 <fis\3>16 <d'\2>16 <fis\3>16 <b\2>16 <fis\3>16 | <a\2>16 <g\3>16 <b\2>16 <g\3>16 <g'\1>16 <d'\2>16 <fis'\1>16 <d'\2>16 | <e'\1>16 <cis'\2>16 <g'\1>16 <cis'\2>16 <a'\1>16 <cis'\2>16 <g'\1>16 <cis'\2>16 | <fis'\1>8 <d'\2>8 <d\3>4 | <fis\3>16 <b,\4>16 <d\3>16 <b,\4>16 <b\2>16 <fis\3>16 <d'\2>16 <fis\3>16 | <a\2>16 <e\3>16 <e'\1>16 <b\2>16 <g'\1>16 <b\2>16 <a\2>8 | <e\3>16 <a,\4>16 <cis'\2>16 <g\3>16 <g'\1>16 <cis'\2>16 <e'\1>8 | <fis'\1>8 <d'\2>8 <d\3 a\2 fis'\1>4 | \bar "|."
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
