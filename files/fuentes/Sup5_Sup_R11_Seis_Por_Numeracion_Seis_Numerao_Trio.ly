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
      instrumentName = \markup { \bold \normalsize "R.11" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "I. Exposición I-I7-IV" } <d fis d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D" } cis''4-4_\markup { \italic \bold "c↑>" } a'4-1_\markup { \italic \bold "a↑" } | <fis c' a'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "D7/F# (I7)" } c''4-4_\markup { \italic \bold "c↑>" } a'4-1_\markup { \italic \bold "a↑" } | <d g d' b'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "G → G#dim7" } <gis d' b'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D/A → B7" } d'8-4_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "c↑>" } <b, dis b fis'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | \break b,8-1\downbow^\markup { \sans \bold \small "E7 (II7)" } e8-1_\markup { \italic \bold "m↑" } gis'8-3_\markup { \italic \bold "a↑!" } b'4-4_\markup { \italic \bold "c↑>" } gis'8-1_\markup { \italic \bold "a↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-1_\markup { \italic \bold "m↑" } a'8-2_\markup { \italic \bold "a↑" } cis''8-4\downbow-> b'8-2\upbow a'8-1\downbow | <e' g'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G → A7" } a'4-4_\markup { \italic \bold "c↑>" } <cis' e'>4_\markup { \tiny \italic \bold "P+a↑" } | d'4-4\downbow^\markup { \sans \bold \small "D" } d4\downbow^\markup { \tiny \italic "ap." } <d fis d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break \mark \markup { \box \bold \small "II. Segundeo y Baixaria" } d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } fis'8-1_\markup { \italic \bold "a↑!" } a8_\markup { \italic \bold "m↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } a'4-4_\markup { \italic \bold "c↑>" } | fis8-3\downbow^\markup { \sans \bold \small "D7" } fis'8-1_\markup { \italic \bold "a↑!" } <fis c' fis'>8\upbow-.->^\markup { \tiny \bold "ch" } a'4-4_\markup { \italic \bold "c↑>" } c'8-2_\markup { \italic \bold "m↑" } | g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } g'8-2_\markup { \italic \bold "a↑!" } a8_\markup { \italic \bold "m↑" } b'4-4_\markup { \italic \bold "c↑>" } g'8-1_\markup { \italic \bold "a↑" } | <g e' bes'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "Gm6 → A7" } <g cis' a'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \break d8\downbow^\markup { \sans \bold \small "D → B7" } fis8-3\upbow d8-4\downbow b,4.-1\downbow^\markup { \tiny \italic "ap." } | b,8-1\downbow^\markup { \sans \bold \small "E7" } cis8-3\upbow e8-1\downbow b8-1\upbow gis'4-3\downbow-> | \tuplet 3/2 { a'8-4\downbow^\markup { \sans \bold \small "A7" } g'8-2\upbow fis'8-1\downbow } e'4\downbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | d''4-4\downbow->^\markup { \sans \bold \small "D (Corte)" } <a e' d''>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4 fis\3 d'\2 a'\1>4 <cis''\1>4 <a'\1>4 | <fis\3 c'\2 a'\1>4 <c''\1>4 <a'\1>4 | <d\4 g\3 d'\2 b'\1>4. <gis\3 d'\2 b'\1>4. | <a,\4>8 <d'\2>8 <a'\1>8 <b,\4 dis\3 b\2 fis'\1>4. | <b,\4>8 <e\3>8 <gis'\1>8 <b'\1>4 <gis'\1>8 | <a,\4>8 <cis'\2>8 <a'\1>8 <cis''\1>8 <b'\1>8 <a'\1>8 | <e'\2 g'\1>4 <a'\1>4 <cis'\2 e'\1>4 | <d'\2>4 <d\3>4 <d\4 fis\3 d'\2 a'\1>4 | <d\3>8 <fis'\1>8 <a\2>8 <fis\3>8 <a'\1>4 | <fis\3>8 <fis'\1>8 <fis\3 c'\2 fis'\1>8 <a'\1>4 <c'\2>8 | <g\3>8 <g'\1>8 <a\2>8 <b'\1>4 <g'\1>8 | <g\3 e'\2 bes'\1>4. <g\3 cis'\2 a'\1>4. | <d\3>8 <fis\3>8 <d\4>8 <b,\4>4. | <b,\4>8 <cis\4>8 <e\3>8 <b\2>8 <gis'\1>4 | \tuplet 3/2 { <a'\1>8 <g'\1>8 <fis'\1>8 } <e'\1>4 <cis'\2>4 | <d''\1>4 <a\3 e'\2 d''\1>2 | \bar "|."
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
        <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a b dis' fis'>8\upbow <a b dis' fis'>8\downbow <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } | <b d' e' gis'>8\downbow <b d' e' gis'>8\upbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <bes d' g'>8\downbow <bes d' g'>8\upbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a b dis' fis'>8\upbow <a b dis' fis'>8\downbow <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } | <b d' e' gis'>8\downbow <b d' e' gis'>8\upbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>2.\downbow |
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
        r4 a,4 d,4-> | r4 d,4 fis,4-> | r4 g,4 gis,4-> | r4 a,4 b,4-> | r4 b,4 e,4-> | r4 e,4 a,,4-> | r4 g,4 a,,4-> | r4 a,4 d,4-> | r4 a,4 d,4-> | r4 d,4 fis,4-> | r4 d,4 g,4-> | r4 g,4 a,,4-> | r4 d,4 b,4-> | r4 b,4 e,4-> | r4 e,4 a,,4-> | d,2.-> |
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
