\version "2.24.4"
#(set-global-staff-size 15.8)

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
      instrumentName = \markup { \bold \normalsize "Est. VIII" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 100
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "A" } r8^\markup { \tiny \italic "(∏)" }^\markup { \sans \bold \small "D (Pos. V-VII)" } <d' b'>8_\markup { \halign #0.45 \tiny \italic \bold "P+a" }~ <d' b'>8 <e' cis''>8_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <fis' d''>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <d g d' b'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "G/D (CV)" } a'8-1\downbow g'8^\markup { \tiny \bold "-1" }\upbow fis'4-1\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } \tuplet 3/2 { g'16-2\downbow(^\markup { \tiny \bold "Mord." } a'16-4 g'16)-2 } e'8\upbow cis'4-3\downbow | d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis d' a'>4\downbow^\markup { \tiny \bold "0°/90°" } <d fis d' a'>4\downbow-.->^\markup { \tiny \bold "ch" } | \break \mark \markup { \box \bold \small "B" } b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm (CII)" } fis'8-1_\markup { \italic \bold "a↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } a'8-4_\markup { \italic \bold "c↑" } d'4-4\downbow^\markup { \tiny \italic "ap." } | g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } g'8-2_\markup { \italic \bold "c↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } | \tuplet 3/2 { cis'8-3\downbow^\markup { \sans \bold \small "A7" } b8-1\upbow a8\downbow } cis4-3\downbow a,4\downbow^\markup { \tiny \italic "ap." } | <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D" } <e''\harmonic>4-4 | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        s8 <d'\2 b'\1>8~ <d'\2 b'\1>8 <e'\2 cis''\1>8 <fis'\2 d''\1>4 | <d\4 g\3 d'\2 b'\1>4 <a'\1>8 <g'\1>8 <fis'\1>4 | <a,\4>4 \tuplet 3/2 { <g'\1>16( <a'\1>16 <g'\1>16) } <e'\1>8 <cis'\2>4 | <d'\2>4 <d\4 fis\3 d'\2 a'\1>4 <d\4 fis\3 d'\2 a'\1>4 | <b,\4>8 <fis'\1>8 <fis\3>8 <a'\1>8 <d'\2>4 | <g\3>8 <g'\1>8 <fis\3>8 <g'\1>8 <e\3>8 <g'\1>8 | \tuplet 3/2 { <cis'\2>8 <b\2>8 <a\2>8 } <cis\4>4 <a,\4>4 | <d\4 fis\3 d'\2 a'\1>2 <e''\harmonic\1>4 | \bar "|."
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
        <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <b d' fis' b'>8\downbow <b d' fis' b'>8\upbow <b d' fis' b'>8-.->^\markup { \tiny \bold "ch" } <b d' fis' b'>8\upbow <b d' fis' b'>8\downbow <b d' fis' b'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>2.\downbow |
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
        r4 a,4 d,4-> | r4 d,4 g,4-> | r4 e,4 a,,4-> | r4 a,4 d,4-> | r4 fis,4 b,4-> | r4 d,4 g,4-> | r4 a,,4 cis,4-> | d,2.-> |
        \bar "|."
      } >>
  >>
  \layout {
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
  }
}
