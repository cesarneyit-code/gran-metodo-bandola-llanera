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
      instrumentName = \markup { \bold \normalsize "G.11" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 78
        \key d \major
        \time 3/4
        d8-2\downbow^\markup { \sans \bold \small "D (Pos. IV-V)" } fis8-1\downbow d'8-3\downbow a'8-4\upbow d'8-3\upbow fis8-1\upbow | d8-1\downbow^\markup { \sans \bold \small "G/D (CV)" } g8-1\downbow d'8-1\downbow b'8-3\upbow d'8-1\upbow g8-1\upbow | cis8-1\downbow^\markup { \sans \bold \small "A7 (Pos. IV)" } g8-2\downbow cis'8-1\downbow a'8-3\upbow cis'8-1\upbow g8-2\upbow | d8-2\downbow^\markup { \sans \bold \small "D" } fis8-1\downbow d'8-3\downbow a'4.-4\downbow-> | \break b,8-1\downbow^\markup { \sans \bold \small "Bm (CII)" } fis8-3\downbow d'8-4\downbow fis'8-1\upbow d'8-4\upbow fis8-3\upbow | b,8-1\downbow^\markup { \sans \bold \small "Em7 (CII)" } e8-1\downbow b8-1\downbow g'8-2\upbow b8-1\upbow e8-1\upbow | d8-1\downbow^\markup { \sans \bold \small "G → A7" } g8-1\downbow d'8-1\downbow b'8-3\upbow a,4\downbow^\markup { \tiny \italic "ap." } | d8-2\downbow^\markup { \sans \bold \small "D" } fis8-1\downbow d'8-3\downbow <d fis d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4>8 <fis\3>8 <d'\2>8 <a'\1>8 <d'\2>8 <fis\3>8 | <d\4>8 <g\3>8 <d'\2>8 <b'\1>8 <d'\2>8 <g\3>8 | <cis\4>8 <g\3>8 <cis'\2>8 <a'\1>8 <cis'\2>8 <g\3>8 | <d\4>8 <fis\3>8 <d'\2>8 <a'\1>4. | <b,\4>8 <fis\3>8 <d'\2>8 <fis'\1>8 <d'\2>8 <fis\3>8 | <b,\4>8 <e\3>8 <b\2>8 <g'\1>8 <b\2>8 <e\3>8 | <d\4>8 <g\3>8 <d'\2>8 <b'\1>8 <a,\4>4 | <d\4>8 <fis\3>8 <d'\2>8 <d\4 fis\3 d'\2 a'\1>4. | \bar "|."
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
