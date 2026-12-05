\version "2.24.4"
#(set-global-staff-size 16.4)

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
      instrumentName = \markup { \bold \normalsize "36 (I)" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key d \major
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } fis'4-1\downbow a'4-4\downbow | b'4.-4\downbow->^\markup { \sans \bold \small "Bm (CII)" } a'8-1\upbow fis'4^\markup { \tiny \bold "-1" }\downbow | g'4-2\downbow^\markup { \sans \bold \small "G" } a'8-4\downbow(^\markup { \tiny \bold "P.O." } g'8)-2 d'4-4\downbow | cis'2-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } a4\downbow | \break d'4-1\downbow^\markup { \circle \tiny \bold "2" }^\markup { \sans \bold \small "D/F#" } a'4-1\downbow cis''4-4\downbow-> | b'4-3\downbow^\markup { \sans \bold \small "G (Pos. V)" } a'8-1\downbow g'8^\markup { \tiny \bold "-2" }\upbow fis'4-1\downbow | e'4\downbow^\markup { \sans \bold \small "A7" } cis'8-3\downbow b8-1\upbow a4\downbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a fis'>2_\markup { \tiny \italic \bold "P+a↑" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <fis'\1>4 <a'\1>4 | <b'\1>4. <a'\1>8 <fis'\1>4 | <g'\1>4 <a'\1>8( <g'\1>8) <d'\2>4 | <cis'\2>2 <a\2>4 | <d'\2>4 <a'\1>4 <cis''\1>4 | <b'\1>4 <a'\1>8 <g'\1>8 <fis'\1>4 | <e'\1>4 <cis'\2>8 <b\2>8 <a\2>4 | <d'\2>4 <a\2 fis'\1>2 | \bar "|."
      }
    >>
    
    \new StaffGroup \with {
      instrumentName = \markup { \bold \small "Bdla. II" }
      shortInstrumentName = \markup { \tiny "B.II" }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
        fontSize = #-1.5
        \override StaffSymbol.staff-space = #(magstep -1.5)
      } {
        \clef "treble_8"
        \key d \major
        \time 3/4
        d4-4\downbow^\markup { \tiny \italic "ap." } fis8-3\downbow a8\upbow fis4-3\downbow | b,4-1\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow b4-1\downbow | g4-4\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow b,4-1\downbow | a,4\downbow b,8-1\downbow cis8-3\upbow e4-1\downbow | fis4-1\downbow^\markup { \tiny \italic "ap." } d4\downbow d4-2\downbow | b,4-1\downbow^\markup { \tiny \italic "ap." } d4\downbow g4-4\downbow | a,4\downbow^\markup { \tiny \italic "ap." } e4-1\downbow cis4-3\downbow | d4\downbow^\markup { \tiny \italic "ap." } <d fis>2_\markup { \tiny \italic \bold "P+m↑" } |
        \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        fontSize = #-1.5
        \override StaffSymbol.staff-space = #(magstep -1.5)
      } {
        \time 3/4
        <d\4>4 <fis\3>8 <a\2>8 <fis\3>4 | <b,\4>4 <fis\3>4 <b\2>4 | <g\3>4 <fis\3>4 <b,\4>4 | <a,\4>4 <b,\4>8 <cis\4>8 <e\3>4 | <fis\3>4 <d\3>4 <d\4>4 | <b,\4>4 <d\3>4 <g\3>4 | <a,\4>4 <e\3>4 <cis\4>4 | <d\3>4 <d\4 fis\3>2 |
        \bar "|."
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
