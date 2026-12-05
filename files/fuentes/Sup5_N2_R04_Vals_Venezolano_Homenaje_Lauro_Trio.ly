\version "2.24.4"
#(set-global-staff-size 15.2)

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
      instrumentName = \markup { \bold \normalsize "R.4" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 86
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "A" } d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Pos. V-VII)" } a'8-1\downbow b'8-3\upbow cis''4-4\downbow-> | b'4-4\downbow^\markup { \sans \bold \small "Bm (CII)" } a'8-2\downbow(^\markup { \tiny \bold "P.O." } fis'8)-1 d'4-4\downbow | e4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } \tuplet 3/2 { g'16-2\downbow(^\markup { \tiny \bold "Mord." } a'16-4 g'16)-2 } fis'8-1\upbow e'4\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-3\downbow b8-1\upbow a4\downbow | \break d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D → F#7" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" } <cis fis cis' fis'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm" } fis'8-1\downbow a'8-4\upbow b'4-4\downbow-> | e4-2\downbow^\markup { \sans \bold \small "E7" } d8\downbow b8-2\upbow gis'4-4\downbow-> | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } a'4-4\downbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "B" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D/F# → G" }\glissando <e' cis''>4_\markup { \tiny \italic \bold "P+a↑" } <fis' d''>4_\markup { \tiny \italic \bold "P+a↑" } | <d g d' b'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "G/D (CV)" } cis''8-3\downbow b'8-1\upbow a'4^\markup { \tiny \bold "-1" }\downbow | fis4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D/F#" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" } <cis' a'>4_\markup { \tiny \italic \bold "P+a↑" } | b,4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "B7 → Em" } dis8-1\downbow a8\upbow g'4-2\downbow | \break <b, e b gis'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "E7 → A7" } a'4-4\downbow <cis g cis' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D → G" } <b g'>4_\markup { \tiny \italic \bold "P+a↑" }\glissando <d' b'>4_\markup { \tiny \italic \bold "P+a↑" } | \tuplet 3/2 { b'8-3\downbow^\markup { \sans \bold \small "G → A7" } a'8-1\upbow g'8^\markup { \tiny \bold "-2" }\downbow } fis'4-1\downbow cis'4-3\downbow | <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D" } <e''\harmonic>4-3^\markup { \tiny \italic \bold "Arm. VII" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <a'\1>8 <b'\1>8 <cis''\1>4 | <b'\1>4 <a'\1>8( <fis'\1>8) <d'\2>4 | <e\3>4 \tuplet 3/2 { <g'\1>16( <a'\1>16 <g'\1>16) } <fis'\1>8 <e'\1>4 | <a,\4>4 <cis'\2>8 <b\2>8 <a\2>4 | <d\3>4 <d'\2 b'\1>4 <cis\4 fis\3 cis'\2 fis'\1>4 | <b,\4>4 <fis'\1>8 <a'\1>8 <b'\1>4 | <e\3>4 <d\3>8 <b\2>8 <gis'\1>4 | <a,\4>4 <a'\1>4 <cis'\2>4 | <d'\2 b'\1>4\glissando <e'\2 cis''\1>4 <fis'\2 d''\1>4 | <d\4 g\3 d'\2 b'\1>4 <cis''\1>8 <b'\1>8 <a'\1>4 | <fis\3>4 <d'\2 b'\1>4 <cis'\2 a'\1>4 | <b,\4>4 <dis\3>8 <a\2>8 <g'\1>4 | <b,\4 e\3 b\2 gis'\1>4 <a'\1>4 <cis\4 g\3 cis'\2 a'\1>4 | <d'\2>4 <b\2 g'\1>4\glissando <d'\2 b'\1>4 | \tuplet 3/2 { <b'\1>8 <a'\1>8 <g'\1>8 } <fis'\1>4 <cis'\2>4 | <d\4 fis\3 d'\2 a'\1>2 <e'\harmonic\2>4 | \bar "|."
      }
    >>
    \new StaffGroup << 
      \new Staff \with {
        instrumentName = \markup { \small "Cuatro" }
        shortInstrumentName = \markup { \tiny "Ctro." }
        midiInstrument = "acoustic guitar (nylon)"
        fontSize = #-2.5
        \override StaffSymbol.staff-space = #(magstep -2.5)
      } {
        \clef "treble"
        \key d \major
        \time 3/4
        <a d' fis' a'>4\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <b d' fis' b'>4\downbow <b d' fis' b'>8\upbow <b d' fis' b'>8-.->^\markup { \tiny \bold "ch" } <b d' fis' b'>8\upbow <b d' fis' b'>8\downbow | <b e' g' b'>4\downbow <b e' g' b'>8\upbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow | <a cis' e' g'>4\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <b d' fis' b'>4\downbow <b d' fis' b'>8\upbow <b d' fis' b'>8-.->^\markup { \tiny \bold "ch" } <b d' fis' b'>8\upbow <b d' fis' b'>8\downbow | <b d' fis' b'>4\downbow <b d' fis' b'>8\upbow <b d' fis' b'>8-.->^\markup { \tiny \bold "ch" } <b d' fis' b'>8\upbow <b d' fis' b'>8\downbow | <b d' e' gis'>4\downbow <b d' e' gis'>8\upbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow | <a cis' e' g'>4\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <b e' g' b'>8\downbow <b e' g' b'>8\upbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>2.\downbow |
        \bar "|."
      }
      \new Staff \with {
        instrumentName = \markup { \small "Bajo" }
        shortInstrumentName = \markup { \tiny "Bajo" }
        midiInstrument = "acoustic bass"
        fontSize = #-2.5
        \override StaffSymbol.staff-space = #(magstep -2.5)
      } {
        \clef "bass"
        \key d \major
        \time 3/4
        r4 a,4 d,4-> | r4 fis,4 b,4-> | r4 b,4 e,4-> | r4 e,4 a,,4-> | r4 d,4 fis,4-> | r4 b,4 fis,4-> | r4 e,4 gis,4-> | r4 a,4 a,,4-> | r4 d,4 g,4-> | r4 g,4 d,4-> | r4 fis,4 d,4-> | r4 b,4 e,4-> | r4 e,4 a,,4-> | r4 d,4 g,4-> | r4 a,,4 cis,4-> | d,2.-> |
        \bar "|."
      } >>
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
