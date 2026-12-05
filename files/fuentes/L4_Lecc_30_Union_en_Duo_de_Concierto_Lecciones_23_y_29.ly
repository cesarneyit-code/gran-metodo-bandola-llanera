\version "2.24.4"
#(set-global-staff-size 15.0)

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
      instrumentName = \markup { \bold \normalsize "30 (I)" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key d \major
        \time 3/4
        a'8-1\downbow^\markup { \tiny \bold "USX↗" }^\markup { \sans \bold \small "D (Pos. V-X)" } b'8^\markup { \tiny \bold "-1" }\upbow cis''8-2\downbow d''8-4\upbow^\markup { \tiny \bold "USX↗" } fis'4-3\downbow | b'8-1\downbow^\markup { \sans \bold \small "G" } d''8-4\upbow^\markup { \tiny \bold "USX↗" } fis'8-3\downbow g'8-4\upbow b'4-1\downbow-> | cis''8-3\downbow^\markup { \sans \bold \small "A7" } b'8-1\upbow a'8^\markup { \tiny \bold "-1" }\downbow g'8^\markup { \tiny \bold "-1" }\upbow^\markup { \tiny \bold "USX↗" } cis'4-2\downbow^\markup { \tiny \italic "ap." } | d'8-3\downbow^\markup { \sans \bold \small "D" } fis'8-1_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "c↑>" } fis'4-1_\markup { \italic \bold "a↑" } | \break fis8-3\downbow^\markup { \sans \bold \small "D7 (I7)" } c'8-2\downbow fis'8-1\downbow a'8^\markup { \tiny \bold "-1" }\upbow c''4-4\downbow-> | b'8-3\downbow^\markup { \sans \bold \small "G" } a'8-1\upbow g'8^\markup { \tiny \bold "-1" }\downbow fis'8^\markup { \tiny \bold "-1" }\upbow d'4-4\downbow^\markup { \tiny \italic "ap." } | gis'8-3\downbow^\markup { \sans \bold \small "E7 (II7)" } b'8-4\upbow^\markup { \tiny \bold "USX↗" } d'8-2\downbow^\markup { \tiny \bold "DSX↘" } gis'8-1\upbow fis'4^\markup { \tiny \bold "-1" }\downbow | \tuplet 3/2 { a'8-4\downbow^\markup { \sans \bold \small "A7" } g'8-2\upbow fis'8-1\downbow } e'4\downbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | \break <fis' d''>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D (Escuadra X)" } <e' cis''>4_\markup { \tiny \italic \bold "P+a↑" } <fis' d''>4_\markup { \tiny \italic \bold "P+a↑" } | <g' d''>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G → Em" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" } <b g'>4_\markup { \tiny \italic \bold "P+a↑" } | cis''8-4\downbow^\markup { \sans \bold \small "A7" } b'8-2\upbow a'8-1\downbow g'8^\markup { \tiny \bold "-1" }\upbow cis'4-2\downbow | d''4-4\downbow->^\markup { \sans \bold \small "D" } <fis' d''>2_\markup { \tiny \italic \bold "P+a↑" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <a'\1>8 <b'\1>8 <cis''\1>8 <d''\1>8 <fis'\2>4 | <b'\1>8 <d''\1>8 <fis'\2>8 <g'\2>8 <b'\1>4 | <cis''\1>8 <b'\1>8 <a'\1>8 <g'\1>8 <cis'\2>4 | <d'\2>8 <fis'\1>8 <a'\1>4 <fis'\1>4 | <fis\3>8 <c'\2>8 <fis'\1>8 <a'\1>8 <c''\1>4 | <b'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 <d'\2>4 | <gis'\1>8 <b'\1>8 <d'\2>8 <gis'\1>8 <fis'\1>4 | \tuplet 3/2 { <a'\1>8 <g'\1>8 <fis'\1>8 } <e'\1>4 <cis'\2>4 | <fis'\2 d''\1>4 <e'\2 cis''\1>4 <fis'\2 d''\1>4 | <g'\2 d''\1>4 <d'\2 b'\1>4 <b\2 g'\1>4 | <cis''\1>8 <b'\1>8 <a'\1>8 <g'\1>8 <cis'\2>4 | <d''\1>4 <fis'\2 d''\1>2 | \bar "|."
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
        d8\downbow_\markup { \tiny \italic "P.M." } fis8-3\upbow d8-4\downbow_\markup { \tiny \italic "P.M." } d8\upbow fis4-3\downbow^\markup { \tiny \italic "ap." } | g8-4\downbow_\markup { \tiny \italic "P.M." } e8-1\upbow d8-4\downbow_\markup { \tiny \italic "P.M." } d8\upbow g4-4\downbow^\markup { \tiny \italic "ap." } | a,8\downbow_\markup { \tiny \italic "P.M." } cis8-3\upbow e8-1\downbow_\markup { \tiny \italic "P.M." } g8-4\upbow a,4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." } d4-4\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } | d8\downbow_\markup { \tiny \italic "P.M." } c8-2\upbow fis4-3\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } | b,8-1\downbow d8-4\upbow e8-1\downbow g8-4\upbow d4\downbow^\markup { \tiny \italic "ap." } | b,4-1\downbow^\markup { \tiny \italic "ap." } d8\downbow e8-1\upbow e4-4\downbow^\markup { \tiny \italic "ap." } | a,8\downbow b,8-1\upbow cis4-3\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } d4-4\downbow^\markup { \tiny \italic "ap." } | g4-4\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } | a,8\downbow cis8-3\upbow e8-1\downbow g8-4\upbow a,4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." } <d fis>2_\markup { \tiny \italic \bold "P+m↑" } |
        \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        fontSize = #-1.5
        \override StaffSymbol.staff-space = #(magstep -1.5)
      } {
        \time 3/4
        <d\3>8 <fis\3>8 <d\4>8 <d\3>8 <fis\3>4 | <g\3>8 <e\3>8 <d\4>8 <d\3>8 <g\3>4 | <a,\4>8 <cis\4>8 <e\3>8 <g\3>8 <a,\4>4 | <d\3>4 <d\4>4 <fis\3>4 | <d\3>8 <c\4>8 <fis\3>4 <d\3>4 | <b,\4>8 <d\4>8 <e\3>8 <g\3>8 <d\3>4 | <b,\4>4 <d\3>8 <e\3>8 <e\4>4 | <a,\4>8 <b,\4>8 <cis\4>4 <a,\4>4 | <d\3>4 <fis\3>4 <d\4>4 | <g\3>4 <fis\3>4 <e\3>4 | <a,\4>8 <cis\4>8 <e\3>8 <g\3>8 <a,\4>4 | <d\3>4 <d\4 fis\3>2 |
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
