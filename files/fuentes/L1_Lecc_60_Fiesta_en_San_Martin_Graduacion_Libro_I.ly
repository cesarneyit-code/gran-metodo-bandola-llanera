\version "2.24.4"
#(set-global-staff-size 15.5)

\paper {
  paper-width = 175\mm
  left-margin = 0\mm
  right-margin = 8\mm
  indent = 11\mm
  short-indent = 4\mm
  tagline = ##f
}

bandolaTuning = \stringTuning <a, d a e'>

\score {
  <<
    \new StaffGroup \with {
      instrumentName = \markup { \bold \normalsize "60" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 94
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "Preludio" } d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a fis'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } <b g'>4_\markup { \halign #0.45 \tiny \italic \bold "P+a" } | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm (½CII)" } <fis b fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } a'4-4\downbow-> | b4-1\downbow^\markup { \sans \bold \small "G" }\glissando d'4-1\downbow g'4-2\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-3\downbow(^\markup { \tiny \bold "P.O." } b8)-1 a4\downbow | \break \mark \markup { \box \bold \small "Pasaje" } r8^\markup { \column { \sans \bold \small "D" \vspace #0.15 \tiny \italic "(∏)" } } a8\upbow~ a8 d'8-4\upbow fis'4-1\downbow | b,4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "B7" } <dis a fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } dis4-1\downbow | e4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } g'8-3\downbow(^\markup { \tiny \bold "P.O." } e'8) b4-2\downbow | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } b,4-1\downbow cis4-3\downbow | \break \mark \markup { \box \bold \small "Jalao" } d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } fis'8-1_\markup { \italic \bold "a↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "a↑" } a,8\downbow^\markup { \tiny \italic "ap." } fis'8-1_\markup { \italic \bold "a↑" } | g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } g'8-2_\markup { \italic \bold "c↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-3_\markup { \italic \bold "a↑" } e8-1\downbow cis'8-3_\markup { \italic \bold "a↑" } cis8-4\downbow^\markup { \tiny \italic "ap." } cis'8-3_\markup { \italic \bold "a↑" } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <a, d a fis'>4\downbow^\markup { \tiny \bold "0°/90°" } <a, d a fis'>4\downbow-.->^\markup { \tiny \bold "ch" } | \break \mark \markup { \box \bold \small "Coda" } b,8-1\downbow^\markup { \sans \bold \small "G (Roll 4=4)" } d8_\markup { \italic \bold "m↑" } b8-2_\markup { \italic \bold "a↑" } g'8-3_\markup { \italic \bold "c↑" } b8-2_\markup { \italic \bold "a↑" } d8_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \sans \bold \small "D/A" } d8_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "c↑" } d'4-4\downbow^\markup { \tiny \italic "ap." } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (Repique)" } cis'16-3\downbow cis'16\upbow cis'8\downbow a'4-4\downbow-> | <a, d a fis'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D" } <d'\harmonic>4-4^\markup { \tiny \italic \bold "Arm. XII" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>4 <a\2 fis'\1>4 <b\2 g'\1>4 | <b,\4>4 <fis\3 b\2 fis'\1>4 <a'\1>4 | <b\2>4\glissando <d'\2>4 <g'\1>4 | <a,\4>4 <cis'\2>8( <b\2>8) <a\2>4 | s8 <a\2>8~ <a\2>8 <d'\2>8 <fis'\1>4 | <b,\4>4 <dis\3 a\2 fis'\1>4 <dis\3>4 | <e\3>4 <g'\1>8( <e'\1>8) <b\2>4 | <a,\4>4 <b,\4>4 <cis\4>4 | <d\3>8 <fis'\1>8 <fis\3>8 <fis'\1>8 <a,\4>8 <fis'\1>8 | <g\3>8 <g'\1>8 <fis\3>8 <g'\1>8 <e\3>8 <g'\1>8 | <a,\4>8 <cis'\2>8 <e\3>8 <cis'\2>8 <cis\4>8 <cis'\2>8 | <d\3>4 <a,\4 d\3 a\2 fis'\1>4 <a,\4 d\3 a\2 fis'\1>4 | <b,\4>8 <d\3>8 <b\2>8 <g'\1>8 <b\2>8 <d\3>8 | <a,\4>8 <d\3>8 <a\2>8 <fis'\1>8 <d'\2>4 | <a,\4>4 <cis'\2>16 <cis'\2>16 <cis'\2>8 <a'\1>4 | <a,\4 d\3 a\2 fis'\1>2 <d'\harmonic\3>4 | \bar "|."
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
        <a d' fis' a'>4\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow | <b d' fis' b'>4\downbow <b d' fis' b'>8\upbow <b d' fis' b'>8-.->^\markup { \tiny \bold "ch" } <b d' fis' b'>8\upbow <b d' fis' b'>8\downbow | <b d' g' b'>4\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <a cis' e' g'>4\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <a b dis' fis'>8\downbow <a b dis' fis'>8\upbow <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } <a b dis' fis'>8\upbow <a b dis' fis'>8\downbow <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } | <b e' g' b'>8\downbow <b e' g' b'>8\upbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } <b e' g' b'>8\upbow <b e' g' b'>8\downbow <b e' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>2.\downbow |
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
        r4 a,4 d,4-> | r4 fis,4 b,4-> | r4 d,4 g,4-> | r4 e,4 a,,4-> | r4 a,4 d,4-> | r4 fis,4 b,4-> | r4 b,4 e,4-> | r4 a,,4 cis,4-> | r4 a,4 d,4-> | r4 d,4 g,4-> | r4 e,4 a,,4-> | r4 a,4 d,4-> | r4 d,4 g,4-> | r4 a,,4 d,4-> | r4 a,,4 cis,4-> | d,2.-> |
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
