\version "2.24.4"
#(set-global-staff-size 15.6)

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
      instrumentName = \markup { \bold \normalsize "XII" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 84
        \key d \minor
        \time 6/8
        \mark \markup { \box \bold \small "Con fuoco" } d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm" } a'8-4_\markup { \italic \bold "a↑!" } c'8-2_\markup { \italic \bold "m↑" } d8\downbow^\markup { \tiny \italic "ap." } bes'8-4_\markup { \italic \bold "a↑!" } c'8-1_\markup { \italic \bold "m↑" } | g8-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Gm" } bes'8-4_\markup { \italic \bold "a↑!" } <g ees' bes'>8\upbow-.->^\markup { \tiny \bold "ch" } d''8-4\downbow-> bes'8-1\upbow ees'8-2\downbow^\markup { \tiny \italic "ap." } | a,8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "A7" } a'8-4_\markup { \italic \bold "a↑!" } e8-1\downbow_\markup { \tiny \italic "P.M." } g'8-2_\markup { \italic \bold "a↑!" } des'8-3_\markup { \italic \bold "m↑!" } e'8_\markup { \italic \bold "c↑" } | d'8-4\downbow^\markup { \sans \bold \small "Dm" } d8\downbow^\markup { \tiny \italic "ap." } <d c' f'>8\upbow-.->^\markup { \tiny \bold "ch" } d4.\downbow^\markup { \tiny \italic "ap." } | \break c8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C7 → F" } bes'8-4_\markup { \italic \bold "a↑!" } d'8-3_\markup { \italic \bold "m↑" } <c f d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <c' bes'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "Bb → A7 (Hemiola)" } <c' a'>4_\markup { \tiny \italic \bold "P+a↑" } <des' a'>4_\markup { \tiny \italic \bold "P+a↑" } | <d' a'>8\downbow^\markup { \sans \bold \small "Dm (Escobillao)" } <d' a'>8\upbow <d' a'>8\downbow-> <f' bes'>4_\markup { \tiny \italic \bold "P+a↑" } <d' a'>8_\markup { \tiny \italic \bold "P+a↑" } | <ees' bes'>8\downbow^\markup { \sans \bold \small "Gm → A7" } <ees' bes'>8\upbow <ees' bes'>8\downbow-> des''8-4\downbow-> a'8-1\upbow des'8^\markup { \tiny \bold "-1" }\downbow | \break d8\downbow^\markup { \sans \bold \small "Dm (Bordoneo)" } d8-4\upbow c8-2\downbow bes,8-1\upbow a,8\downbow d8\downbow^\markup { \tiny \italic "ap." } | d8-4\downbow^\markup { \sans \bold \small "Gm → A7" } g8-4\upbow f8-2\downbow a,8\downbow des8-3\upbow e8-1\downbow | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm → Gm → A7" } a'8-4_\markup { \italic \bold "a↑!" } g8-3\downbow^\markup { \tiny \italic "ap." } bes'8-4_\markup { \italic \bold "a↑!" } a,8\downbow^\markup { \tiny \italic "ap." } des'8-3_\markup { \italic \bold "m↑!" } | d''8-4\downbow->^\markup { \sans \bold \small "Dm → D (Corte!)" } e'8-1\upbow a8-1\downbow^\markup { \tiny \italic "ap." } <a e' d''>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <a'\1>8 <c'\2>8 <d\3>8 <bes'\1>8 <c'\2>8 | <g\3>8 <bes'\1>8 <g\3 ees'\2 bes'\1>8 <d''\1>8 <bes'\1>8 <ees'\2>8 | <a,\4>8 <a'\1>8 <e\3>8 <g'\1>8 <des'\2>8 <e'\1>8 | <d'\2>8 <d\3>8 <d\3 c'\2 f'\1>8 <d\3>4. | <c\4>8 <bes'\1>8 <d'\2>8 <c\4 f\3 d'\2 a'\1>4. | <c'\2 bes'\1>4 <c'\2 a'\1>4 <des'\2 a'\1>4 | <d'\2 a'\1>8 <d'\2 a'\1>8 <d'\2 a'\1>8 <f'\2 bes'\1>4 <d'\2 a'\1>8 | <ees'\2 bes'\1>8 <ees'\2 bes'\1>8 <ees'\2 bes'\1>8 <des''\1>8 <a'\1>8 <des'\2>8 | <d\3>8 <d\4>8 <c\4>8 <bes,\4>8 <a,\4>8 <d\3>8 | <d\4>8 <g\3>8 <f\3>8 <a,\4>8 <des\4>8 <e\3>8 | <d\3>8 <a'\1>8 <g\3>8 <bes'\1>8 <a,\4>8 <des'\2>8 | <d''\1>8 <e'\2>8 <a\3>8 <a\3 e'\2 d''\1>4. | \bar "|."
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
