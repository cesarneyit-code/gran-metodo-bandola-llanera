\version "2.24.4"
#(set-global-staff-size 15.4)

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
      instrumentName = \markup { \bold \normalsize "R.6" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 90
        \key a \minor
        \time 3/4
        \mark \markup { \box \bold \small "La Paloma" } a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am" } c'8-2\downbow a8\upbow a'4-4\downbow-> | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm → E7" } f'8-1\downbow e'8\upbow gis'4-4\downbow | a,8\downbow_\markup { \tiny \italic "P.M." }^\markup { \sans \bold \small "Am (P.M.)" } a'8-4_\markup { \italic \bold "c↑" } e8-1\downbow_\markup { \tiny \italic "P.M." } a'8-4_\markup { \italic \bold "c↑" } c'4-2\downbow^\markup { \tiny \italic "ap." } | b,4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7 → Am" } e4-1\downbow a,4\downbow^\markup { \tiny \italic "ap." } | \break g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G → F (Frigio)" } g'8-2\downbow f'8-1\upbow f4-3\downbow^\markup { \tiny \italic "ap." } | e4-2\downbow^\markup { \sans \bold \small "E7" } d8\downbow b8-2\upbow gis'4-4\downbow-> | \tuplet 3/2 { a'8-4\downbow^\markup { \sans \bold \small "Dm → E7" } g'8-2\upbow f'8-1\downbow } e'4\downbow c'4-2\downbow | a4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am → A7" } a,4\downbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | \break \key d \major \mark \markup { \box \bold \small "El Sapo" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D (Salto a Mayor)" } d4\downbow^\markup { \tiny \italic "ap." } <e' cis''>4_\markup { \tiny \italic \bold "P+a↑" } | <fis' d''>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G" } <e' cis''>4_\markup { \tiny \italic \bold "P+a↑" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } a'8-4\downbow g'8-2\upbow cis'4-3\downbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D → D7" } d4\downbow fis4-3\downbow | \break g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G (Segundeo)" } g'8-2_\markup { \italic \bold "c↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } d'4-4\downbow^\markup { \tiny \italic "ap." } | fis4-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D/F# → Em" } fis'4-1_\markup { \italic \bold "a↑" } e4-1\downbow^\markup { \tiny \italic "ap." } | \tuplet 3/2 { cis'8-3\downbow^\markup { \sans \bold \small "A7" } b8-1\upbow a8\downbow } cis4-3\downbow a,4\downbow^\markup { \tiny \italic "ap." } | <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D" } d4\downbow^\markup { \tiny \italic "ap." } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <a,\4>4 <c'\2>8 <a\2>8 <a'\1>4 | <d\3>4 <f'\1>8 <e'\1>8 <gis'\1>4 | <a,\4>8 <a'\1>8 <e\3>8 <a'\1>8 <c'\2>4 | <b,\4>4 <e\3>4 <a,\4>4 | <g\3>4 <g'\1>8 <f'\1>8 <f\3>4 | <e\3>4 <d\3>8 <b\2>8 <gis'\1>4 | \tuplet 3/2 { <a'\1>8 <g'\1>8 <f'\1>8 } <e'\1>4 <c'\2>4 | <a\2>4 <a,\4>4 <cis'\2>4 | <d'\2 b'\1>4 <d\3>4 <e'\2 cis''\1>4 | <fis'\2 d''\1>4 <e'\2 cis''\1>4 <d'\2 b'\1>4 | <a,\4>4 <a'\1>8 <g'\1>8 <cis'\2>4 | <d'\2>4 <d\3>4 <fis\3>4 | <g\3>8 <g'\1>8 <fis\3>8 <g'\1>8 <d'\2>4 | <fis\3>4 <fis'\1>4 <e\3>4 | \tuplet 3/2 { <cis'\2>8 <b\2>8 <a\2>8 } <cis\4>4 <a,\4>4 | <d\4 fis\3 d'\2 a'\1>2 <d\3>4 | \bar "|."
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
        \key a \minor
        \time 3/4
        <a c' e' a'>8\downbow <a c' e' a'>8\upbow <a c' e' a'>8-.->^\markup { \tiny \bold "ch" } <a c' e' a'>8\upbow <a c' e' a'>8\downbow <a c' e' a'>8-.->^\markup { \tiny \bold "ch" } | <b d' e' gis'>8\downbow <b d' e' gis'>8\upbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } | <a c' e' a'>8\downbow <a c' e' a'>8\upbow <a c' e' a'>8-.->^\markup { \tiny \bold "ch" } <a c' e' a'>8\upbow <a c' e' a'>8\downbow <a c' e' a'>8-.->^\markup { \tiny \bold "ch" } | <a c' e' a'>8\downbow <a c' e' a'>8\upbow <a c' e' a'>8-.->^\markup { \tiny \bold "ch" } <a c' e' a'>8\upbow <a c' e' a'>8\downbow <a c' e' a'>8-.->^\markup { \tiny \bold "ch" } | <a c' f' a'>8\downbow <a c' f' a'>8\upbow <a c' f' a'>8-.->^\markup { \tiny \bold "ch" } <a c' f' a'>8\upbow <a c' f' a'>8\downbow <a c' f' a'>8-.->^\markup { \tiny \bold "ch" } | <b d' e' gis'>8\downbow <b d' e' gis'>8\upbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } | <b d' e' gis'>8\downbow <b d' e' gis'>8\upbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | \key d \major  <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <b e' g' b'>8\downbow <b e' g' b'>8\upbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>2.\downbow |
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
        \key a \minor
        \time 3/4
        r4 e,4 a,,4-> | r4 d,4 e,4-> | r4 e,4 a,,4-> | r4 e,4 a,,4-> | r4 g,4 f,4-> | r4 e,4 gis,4-> | r4 d,4 e,4-> | r4 a,,4 cis,4-> | \key d \major  r4 a,4 d,4-> | r4 d,4 g,4-> | r4 e,4 a,,4-> | r4 d,4 fis,4-> | r4 d,4 g,4-> | r4 fis,4 e,4-> | r4 a,,4 cis,4-> | d,2.-> |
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
