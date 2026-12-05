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
      instrumentName = \markup { \bold \normalsize "40" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 70
        \key g \major
        \time 6/8
        << \new Voice { \mark \markup { \box \bold \small "I. Llamado de Gavilán" } \oneVoice <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G" } <d' b'>8_\markup { \tiny \italic \bold "P+a↑" } <e' c''>4_\markup { \tiny \italic \bold "P+a↑" } <d' b'>8_\markup { \tiny \italic \bold "P+a↑" } | \oneVoice <e' c''>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "C" } b'8-3_\markup { \italic \bold "a↑" } a'8-1\downbow g'8^\markup { \tiny \bold "-1" }\upbow e'8\downbow | \oneVoice d8\downbow^\markup { \sans \bold \small "D7" } c'8-2_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "c↑>" } a'8-4\downbow(^\markup { \tiny \bold "P.O." } fis'8)-1 c'8-2_\markup { \italic \bold "m↑" } | \oneVoice g8-4\downbow^\markup { \sans \bold \small "G" } a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑>" } b'4.-4_\markup { \italic \bold "c↑>" } | \break \mark \markup { \box \bold \small "II. Contrapunto" } \voiceOne r8^\markup { \sans \bold \small "G" } g'8-2_\markup { \italic \bold "a↑" } b'8-4_\markup { \italic \bold "c↑>" } g'4-2_\markup { \italic \bold "a↑" } a8_\markup { \italic \bold "m↑" } | \voiceOne r8^\markup { \sans \bold \small "C → A7" } e'8_\markup { \italic \bold "a↑" } g'8-3_\markup { \italic \bold "c↑>" } a'4-4_\markup { \italic \bold "c↑>" } cis'8-3_\markup { \italic \bold "m↑" } | \oneVoice fis'8-1\downbow(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "D7" } g'16-2 fis'16)-1 e'8\upbow c'8-2\downbow a8\upbow fis8-3\downbow | \oneVoice g4-4\downbow^\markup { \sans \bold \small "G" } a8_\markup { \italic \bold "m↑" } <b, d b g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break \mark \markup { \box \bold \small "III. Rolls y Hemiola" } \oneVoice b,8-1\downbow^\markup { \sans \bold \small "G → G7" } d8_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "a↑" } f'8-1_\markup { \italic \bold "c↑>" } b8-2_\markup { \italic \bold "a↑" } f8-3_\markup { \italic \bold "m↑" } | \oneVoice c8-2\downbow^\markup { \sans \bold \small "C" } e8-1_\markup { \italic \bold "m↑" } c'8-3_\markup { \italic \bold "a↑" } g'8-4_\markup { \italic \bold "c↑>" } e'8_\markup { \italic \bold "a↑" } c'8-3_\markup { \italic \bold "m↑" } | \oneVoice <c' a'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "Am7 → D7 (Hemiola)" } <c' fis'>4_\markup { \tiny \italic \bold "P+a↑" } <a fis'>4_\markup { \tiny \italic \bold "P+a↑" } | \oneVoice g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G → E7" } g'8-2_\markup { \italic \bold "c↑" } b,8-1\downbow^\markup { \tiny \italic "ap." } b8-1_\markup { \italic \bold "m↑" } gis'8-3_\markup { \italic \bold "c↑>" } | \break \mark \markup { \box \bold \small "IV. Bordoneo y Cierre" } \oneVoice a,8\downbow^\markup { \sans \bold \small "Am → D7" } b,8-1\upbow c8-2\downbow d8\downbow e8-1\upbow fis8-3\downbow | \oneVoice g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G → C" } g'8-2_\markup { \italic \bold "c↑>" } a8_\markup { \italic \bold "m↑" } c8-2\downbow^\markup { \tiny \italic "ap." } g'8-3_\markup { \italic \bold "c↑>" } e'8_\markup { \italic \bold "a↑" } | \oneVoice d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/D → D7" } b'8-4_\markup { \italic \bold "c↑>" } a'8-2_\markup { \italic \bold "a↑" } g'8-2\downbow fis'8-1\upbow c'8-2\downbow | \oneVoice g'8-2\downbow->^\markup { \sans \bold \small "G (Corte)" } a8\upbow g8-4\downbow <b, d b g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|." } \new Voice { s2. | s2. | s2. | s2. | \voiceTwo g4.-3\downbow b,4.-1\downbow_\markup { \tiny \italic "ap." } | \voiceTwo c4.-2\downbow_\markup { \tiny \italic "ap." } a,4.\downbow_\markup { \tiny \italic "ap." } | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        << \new TabVoice { <d'\2 b'\1>4 <d'\2 b'\1>8 <e'\2 c''\1>4 <d'\2 b'\1>8 | <e'\2 c''\1>4 <b'\1>8 <a'\1>8 <g'\1>8 <e'\1>8 | <d\3>8 <c'\2>8 <fis'\1>8 <a'\1>8( <fis'\1>8) <c'\2>8 | <g\3>8 <a\2>8 <g'\1>8 <b'\1>4. | s8 <g'\1>8 <b'\1>8 <g'\1>4 <a\2>8 | s8 <e'\1>8 <g'\1>8 <a'\1>4 <cis'\2>8 | <fis'\1>8( <g'\1>16 <fis'\1>16) <e'\1>8 <c'\2>8 <a\2>8 <fis\3>8 | <g\3>4 <a\2>8 <b,\4 d\3 b\2 g'\1>4. | <b,\4>8 <d\3>8 <a\2>8 <f'\1>8 <b\2>8 <f\3>8 | <c\4>8 <e\3>8 <c'\2>8 <g'\1>8 <e'\1>8 <c'\2>8 | <c'\2 a'\1>4 <c'\2 fis'\1>4 <a\2 fis'\1>4 | <g\3>4 <g'\1>8 <b,\4>8 <b\2>8 <gis'\1>8 | <a,\4>8 <b,\4>8 <c\4>8 <d\3>8 <e\3>8 <fis\3>8 | <g\3>8 <g'\1>8 <a\2>8 <c\4>8 <g'\1>8 <e'\1>8 | <d\3>8 <b'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 <c'\2>8 | <g'\1>8 <a\2>8 <g\3>8 <b,\4 d\3 b\2 g'\1>4. | \bar "|." } \new TabVoice { s2. | s2. | s2. | s2. | <g\3>4. <b,\4>4. | <c\4>4. <a,\4>4. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | } >>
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
        \key g \major
        \time 6/8
        <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <c' e' g' c''>8-.->^\markup { \tiny \bold "ch" } <c' e' g' c''>8\upbow <c' e' g' c''>8\downbow <c' e' g' c''>8-.->^\markup { \tiny \bold "ch" } <c' e' g' c''>8\upbow <c' e' g' c''>8\downbow | <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <c' e' g' c''>8-.->^\markup { \tiny \bold "ch" } <c' e' g' c''>8\upbow <c' e' g' c''>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow | <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow | <c' e' g' c''>8-.->^\markup { \tiny \bold "ch" } <c' e' g' c''>8\upbow <c' e' g' c''>8\downbow <c' e' g' c''>8-.->^\markup { \tiny \bold "ch" } <c' e' g' c''>8\upbow <c' e' g' c''>8\downbow | <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow | <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow | <b d' g' b'>8-.->^\markup { \tiny \bold "ch" } <b d' g' b'>8\upbow <b d' g' b'>8\downbow <c' e' g' c''>8-.->^\markup { \tiny \bold "ch" } <c' e' g' c''>8\upbow <c' e' g' c''>8\downbow | <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow <a c' d' fis'>8-.->^\markup { \tiny \bold "ch" } <a c' d' fis'>8\upbow <a c' d' fis'>8\downbow | <b d' g' b'>2.\downbow |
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
        \key g \major
        \time 6/8
        g,2-> d,4-> | c,2-> g,4-> | d,2-> a,4-> | g,2-> d,4-> | g,2-> b,4-> | c,2-> a,,4-> | d,2-> fis,4-> | g,2-> d,4-> | g,2-> f,4-> | c,2-> e,4-> | a,,2-> d,4-> | g,2-> e,4-> | a,,2-> d,4-> | g,2-> c,4-> | d,2-> fis,4-> | g,2.-> |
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
