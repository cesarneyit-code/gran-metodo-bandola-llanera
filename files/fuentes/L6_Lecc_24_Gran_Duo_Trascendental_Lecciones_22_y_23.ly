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
      instrumentName = \markup { \bold \normalsize "24 (I)" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key d \minor
        \time 3/4
        d''4-4\downbow^\markup { \box \tiny \bold "Z1" }^\markup { \sans \bold \small "Dm (Llamado Pos. X)" } d''8-4\downbow(^\markup { \tiny \bold "P.O." } c''8)-2 bes'8^\markup { \tiny \bold "-1" }\downbow a'8-1\upbow | bes'8-2\downbow(^\markup { \tiny \bold "H" }^\markup { \sans \bold \small "Gm" } d''8)-4 bes'8-2\upbow g'8^\markup { \tiny \bold "-1" }\downbow ees'4-4\downbow^\markup { \tiny \italic "ap." } | a'8-4\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "A7 (Zaghrouda)" } bes'16-4 a'16)-3 g'8-2\upbow e'8\downbow des'4-3\downbow^\markup { \tiny \italic "ap." } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } d'8-4_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "a↑!" } d''4.-4_\markup { \italic \bold "c↑>" } | \break ges8-1\downbow^\markup { \tiny \italic "press" }^\markup { \sans \bold \small "D7 (I7 → IVm)" } c'8^\markup { \tiny \bold "-1" }\downbow a'8-3_\markup { \italic \bold "c↑>" } c''8-4\downbow-> a'4-1\upbow | bes'8-2\downbow(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "Gm" } g'8)-1 ees'8-4\downbow g'8-1\upbow d''4-4_\markup { \italic \bold "c↑>" } | c''8-4\downbow^\markup { \sans \bold \small "C7 → F" } bes'8-2\upbow a'8-1\downbow c''8-4\upbow e''4-4\downbow-> | d''8-3\downbow^\markup { \sans \bold \small "Bb → A7" } bes'8-1\upbow a'8^\markup { \tiny \bold "-1" }\downbow g'8^\markup { \tiny \bold "-1" }\upbow des''4-4\downbow-> | \break d'8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm (Campanella)" } e'8_\markup { \italic \bold "c↑" } f'8-4\downbow^\markup { \tiny \italic "ap." } a'8-1_\markup { \italic \bold "c↑>" } bes'4-2_\markup { \italic \bold "a↑>" } | <ees' bes'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "Gm → Bb" } <d' a'>4_\markup { \tiny \italic \bold "P+a↑" } <c' g'>4_\markup { \tiny \italic \bold "P+a↑" } | \tuplet 3/2 { a'8-4\downbow^\markup { \sans \bold \small "A7" } g'8-2\upbow f'8-1\downbow } e'4\downbow des'4-3\downbow^\markup { \tiny \italic "ap." } | d''4-4\downbow->^\markup { \sans \bold \small "Dm → D" } <a e' d''>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d''\1>4 <d''\1>8( <c''\1>8) <bes'\1>8 <a'\1>8 | <bes'\1>8( <d''\1>8) <bes'\1>8 <g'\1>8 <ees'\2>4 | <a'\1>8( <bes'\1>16 <a'\1>16) <g'\1>8 <e'\1>8 <des'\2>4 | <d\3>8 <d'\2>8 <a'\1>8 <d''\1>4. | <ges\3>8 <c'\2>8 <a'\1>8 <c''\1>8 <a'\1>4 | <bes'\1>8( <g'\1>8) <ees'\2>8 <g'\1>8 <d''\1>4 | <c''\1>8 <bes'\1>8 <a'\1>8 <c''\1>8 <e''\1>4 | <d''\1>8 <bes'\1>8 <a'\1>8 <g'\1>8 <des''\1>4 | <d'\2>8 <e'\1>8 <f'\2>8 <a'\1>8 <bes'\1>4 | <ees'\2 bes'\1>4 <d'\2 a'\1>4 <c'\2 g'\1>4 | \tuplet 3/2 { <a'\1>8 <g'\1>8 <f'\1>8 } <e'\1>4 <des'\2>4 | <d''\1>4 <a\3 e'\2 d''\1>2 | \bar "|."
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
        \key d \minor
        \time 3/4
        d8\downbow d8-4\downbow c8-2\upbow bes,8-1\downbow a,4\downbow^\markup { \tiny \italic "ap." } | d8-4\downbow g8-4\upbow f8-2\downbow e8-1\upbow g4-4\downbow^\markup { \tiny \italic "ap." } | a,8\downbow bes,8-1\upbow des8-4\downbow e8-1\upbow g4-4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." } <d c'>8\upbow-.->^\markup { \tiny \bold "ch" } d4.-4\downbow^\markup { \tiny \italic "ap." } | d8\downbow d8-4\upbow ges4-3\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } | g8-4\downbow_\markup { \tiny \italic "P.M." } f8-2\upbow d8-4\downbow_\markup { \tiny \italic "P.M." } bes,8-1\upbow d4-4\downbow^\markup { \tiny \italic "ap." } | c8-2\downbow e8-1\upbow f4-2\downbow^\markup { \tiny \italic "ap." } c4-2\downbow^\markup { \tiny \italic "ap." } | bes,4-1\downbow^\markup { \tiny \italic "ap." } a,8\downbow des8-3\upbow a,4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." } d4-4\downbow^\markup { \tiny \italic "ap." } f4-2\downbow^\markup { \tiny \italic "ap." } | g4-4\downbow^\markup { \tiny \italic "ap." } c4-2\downbow^\markup { \tiny \italic "ap." } bes,4-1\downbow^\markup { \tiny \italic "ap." } | a,8\downbow b,8-1\upbow des8-3\downbow e8-1\upbow a,4\downbow^\markup { \tiny \italic "ap." } | d4\downbow^\markup { \tiny \italic "ap." } <d ges d'>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } |
        \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        fontSize = #-1.5
        \override StaffSymbol.staff-space = #(magstep -1.5)
      } {
        \time 3/4
        <d\3>8 <d\4>8 <c\4>8 <bes,\4>8 <a,\4>4 | <d\4>8 <g\3>8 <f\3>8 <e\3>8 <g\3>4 | <a,\4>8 <bes,\4>8 <des\4>8 <e\3>8 <g\3>4 | <d\3>4 <d\3 c'\2>8 <d\4>4. | <d\3>8 <d\4>8 <ges\3>4 <d\3>4 | <g\3>8 <f\3>8 <d\4>8 <bes,\4>8 <d\4>4 | <c\4>8 <e\3>8 <f\3>4 <c\4>4 | <bes,\4>4 <a,\4>8 <des\4>8 <a,\4>4 | <d\3>4 <d\4>4 <f\3>4 | <g\3>4 <c\4>4 <bes,\4>4 | <a,\4>8 <b,\4>8 <des\4>8 <e\3>8 <a,\4>4 | <d\3>4 <d\4 ges\3 d'\2>2 |
        \bar "|."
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
