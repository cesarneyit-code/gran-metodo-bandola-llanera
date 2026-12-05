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
      instrumentName = \markup { \bold \normalsize "19 (I)" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key d \major
        \time 3/4
        d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } d'4-1\downbow a'4-1\downbow | b'4-3\downbow^\markup { \sans \bold \small "G" } a'8-1\downbow g'8^\markup { \tiny \bold "-2" }\upbow fis'4-1\downbow | e'4\downbow^\markup { \sans \bold \small "A7" } cis'8-3\downbow b8-1\upbow a4\downbow | d'2.-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Contracanto II)" } | \break b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm (CII)" } fis'4-1\downbow a'4-4\downbow | g'4-2\downbow^\markup { \sans \bold \small "Em" } fis'8-1\downbow(^\markup { \tiny \bold "P.O." } e'8) b4-1\downbow | cis'8-3\downbow^\markup { \sans \bold \small "A7" } b8-1\upbow a4\downbow e'4_\markup { \italic \bold "a↑" } | <d' fis'>2._\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "D" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <d'\2>4 <a'\1>4 | <b'\1>4 <a'\1>8 <g'\1>8 <fis'\1>4 | <e'\1>4 <cis'\2>8 <b\2>8 <a\2>4 | <d'\2>2. | <b,\4>4 <fis'\1>4 <a'\1>4 | <g'\1>4 <fis'\1>8( <e'\1>8) <b\2>4 | <cis'\2>8 <b\2>8 <a\2>4 <e'\1>4 | <d'\2 fis'\1>2. | \bar "|."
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
        d4-4\downbow^\markup { \tiny \italic "ap." } <fis a>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } <fis a>4_\markup { \halign #0.45 \tiny \italic \bold "P+m" } | b,4-1\downbow^\markup { \tiny \italic "ap." } d4\downbow g4-4\downbow | a,4\downbow^\markup { \tiny \italic "ap." } b,4-1\downbow cis4-3\downbow | d4\downbow^\markup { \tiny \italic "ap." } e8-1\downbow fis8-3\upbow a4\downbow | r4 b4-1\downbow d'4-4\downbow | e4-1\downbow^\markup { \tiny \italic "ap." } <b e'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } g4-4\downbow | a,4\downbow^\markup { \tiny \italic "ap." } e4-1\downbow cis4-3\downbow | <d fis>2._\markup { \halign #0.45 \tiny \italic \bold "P+m" } |
        \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        fontSize = #-1.5
        \override StaffSymbol.staff-space = #(magstep -1.5)
      } {
        \time 3/4
        <d\4>4 <fis\3 a\2>4 <fis\3 a\2>4 | <b,\4>4 <d\3>4 <g\3>4 | <a,\4>4 <b,\4>4 <cis\4>4 | <d\3>4 <e\3>8 <fis\3>8 <a\2>4 | s4 <b\2>4 <d'\2>4 | <e\3>4 <b\2 e'\1>4 <g\3>4 | <a,\4>4 <e\3>4 <cis\4>4 | <d\4 fis\3>2. |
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
