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
      instrumentName = \markup { \bold \normalsize "30" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 80
        \key d \major
        \time 3/4
        << \new Voice { \mark \markup { \box \bold \small "I. Quirpa Mayor" } \oneVoice <d fis d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D" } <d''\harmonic>4-4^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } <a''\harmonic>4-4_\markup { \tiny \italic "m+a↑" } | \oneVoice fis8-3\downbow^\markup { \sans \bold \small "D7 (I7 → IV)" } c'8-2_\markup { \italic \bold "m↑" } <fis c' fis'>8\upbow-.->^\markup { \tiny \bold "ch" } a'8-4\downbow-> c''4-4_\markup { \italic \bold "c↑>" } | \oneVoice g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } b'8-4_\markup { \italic \bold "a↑!" } d'8-1_\markup { \italic \bold "m↑" } d''4-4_\markup { \italic \bold "c↑>" } b'8-2_\markup { \italic \bold "a↑" } | \oneVoice <b, e b gis'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" }^\markup { \sans \bold \small "E7 (II7)" } b'8-4\downbow gis'8-2\upbow fis'4-1\downbow | \break \oneVoice a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } cis'8-3_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "a↑!" } g'8-2\downbow fis'8-1\upbow e'8\downbow | \oneVoice d'8-4\downbow^\markup { \sans \bold \small "D → G" } e'8_\markup { \italic \bold "c↑" } e'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" } | \oneVoice \tuplet 3/2 { a'8-4\downbow^\markup { \sans \bold \small "A7" } g'8-2\upbow fis'8-1\downbow } e'4\downbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | \oneVoice d'4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break \key d \minor \mark \markup { \box \bold \small "II. Giro Menor y Duo Style" } \voiceOne a'8-4_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "Dm" } a'8-4\upbow a'8-4\downbow a'8-4\upbow bes'8-4\downbow a'8-3\upbow | \oneVoice fis8-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7 → Gm" } a'8-4_\markup { \italic \bold "a↑!" } c'8-2_\markup { \italic \bold "m↑" } <d g d' bes'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \oneVoice c8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C7 → F" } bes'8-4_\markup { \italic \bold "a↑!" } d'8-3_\markup { \italic \bold "m↑" } <c f c' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \oneVoice bes,8-1\downbow^\markup { \sans \bold \small "Bb → A7" } bes8-1_\markup { \italic \bold "m↑" } <d bes f'>8\upbow-.->^\markup { \tiny \bold "ch" } a,8\downbow^\markup { \tiny \italic "ap." } cis'4-3_\markup { \italic \bold "m↑!" } | \break \key d \major \mark \markup { \box \bold \small "III. Triunfo Mayor" } \oneVoice d8\downbow^\markup { \sans \bold \small "D (Campanella)" } d'8-4_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } e'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } a'8-1_\markup { \italic \bold "c↑>" } | \oneVoice <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G → E7" } <cis' a'>4_\markup { \tiny \italic \bold "P+a↑" } <b gis'>4_\markup { \tiny \italic \bold "P+a↑" } | \oneVoice cis''8-4\downbow^\markup { \sans \bold \small "A7" } b'8-2\upbow a'8-1\downbow g'8^\markup { \tiny \bold "-1" }\upbow fis'8-1\downbow e'8\upbow | \oneVoice <d''\harmonic>4-4^\markup { \tiny \italic \bold "Arm.Pelliz.(P)" }^\markup { \sans \bold \small "D (Corte)" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|." } \new Voice { s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | \key d \minor \voiceTwo d4\downbow d4-2_\markup { \tiny \bold "H izq." } d4-2_\markup { \tiny \bold "H izq." } | s2. | s2. | s2. | \key d \major s2. | s2. | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <d\4 fis\3 d'\2 a'\1>4 <d'\harmonic\2>4^\markup { \tiny "[17]" } <a'\harmonic\1>4^\markup { \tiny "[17]" } | <fis\3>8 <c'\2>8 <fis\3 c'\2 fis'\1>8 <a'\1>8 <c''\1>4 | <g\3>8 <b'\1>8 <d'\2>8 <d''\1>4 <b'\1>8 | <b,\4 e\3 b\2 gis'\1>4 <b'\1>8 <gis'\1>8 <fis'\1>4 | <a,\4>8 <cis'\2>8 <a'\1>8 <g'\1>8 <fis'\1>8 <e'\1>8 | <d'\2>8 <e'\1>8 <e'\2>8 <e'\1>8 <d'\2 b'\1>4 | \tuplet 3/2 { <a'\1>8 <g'\1>8 <fis'\1>8 } <e'\1>4 <cis'\2>4 | <d'\2>4 <d\4 fis\3 d'\2 a'\1>2 | <a'\1>8 <a'\1>8 <a'\1>8 <a'\1>8 <bes'\1>8 <a'\1>8 | <fis\3>8 <a'\1>8 <c'\2>8 <d\4 g\3 d'\2 bes'\1>4. | <c\4>8 <bes'\1>8 <d'\2>8 <c\4 f\3 c'\2 a'\1>4. | <bes,\4>8 <bes\2>8 <d\3 bes\2 f'\1>8 <a,\4>8 <cis'\2>4 | <d\3>8 <d'\2>8 <e'\1>8 <e'\2>8 <e'\1>8 <a'\1>8 | <d'\2 b'\1>4 <cis'\2 a'\1>4 <b\2 gis'\1>4 | <cis''\1>8 <b'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 <e'\1>8 | <d'\harmonic\2>4^\markup { \tiny "[17]" } <d\4 fis\3 d'\2 a'\1>2 | \bar "|." } \new TabVoice { s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | <d\3>4 <d\4>4 <d\4>4 | s2. | s2. | s2. | s2. | s2. | s2. | s2. | } >>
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
        <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <b d' e' gis'>8\downbow <b d' e' gis'>8\upbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | \key d \minor  <a d' f' a'>8\downbow <a d' f' a'>8\upbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } <a d' f' a'>8\upbow <a d' f' a'>8\downbow <a d' f' a'>8-.->^\markup { \tiny \bold "ch" } | <a c' d' fis'>8\downbow <a c' d' fis'>8\upbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <bes d' g'>8\upbow <bes d' g'>8\downbow <bes d' g'>8-.->^\markup { \tiny \bold "ch" } | <bes c' e' g'>8\downbow <bes c' e' g'>8\upbow <bes c' e' g'>8-.->^\markup { \tiny \bold "ch" } <a c' f' a'>8\upbow <a c' f' a'>8\downbow <a c' f' a'>8-.->^\markup { \tiny \bold "ch" } | <bes d' f' bes'>8\downbow <bes d' f' bes'>8\upbow <bes d' f' bes'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | \key d \major  <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a d' fis' a'>8\upbow <a d' fis' a'>8\downbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } | <b d' g' b'>8\downbow <b d' g' b'>8\upbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>2.\downbow |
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
        r4 a,4 d,4-> | r4 d,4 fis,4-> | r4 d,4 g,4-> | r4 b,4 e,4-> | r4 e,4 a,,4-> | r4 d,4 g,4-> | r4 e,4 a,,4-> | r4 a,4 d,4-> | \key d \minor  r4 a,4 d,4-> | r4 fis,4 g,4-> | r4 c,4 f,4-> | r4 bes,,4 a,,4-> | \key d \major  r4 a,4 d,4-> | r4 g,4 e,4-> | r4 e,4 a,,4-> | d,2.-> |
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
