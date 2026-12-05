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
      instrumentName = \markup { \bold \normalsize "R.9" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key a \major
        \time 3/4
        << \new Voice { \mark \markup { \box \bold \small "I. Tema Coplero" } \oneVoice r8^\markup { \sans \bold \small "A" } a'8-4\downbow gis'8-3\upbow fis'8-1\downbow a'4-4\downbow-> | \oneVoice r8^\markup { \sans \bold \small "E7" } gis'8-3\downbow fis'8-1\upbow e'8\downbow d'4-4\downbow^\markup { \tiny \italic "ap." } | \oneVoice b,8-1\downbow^\markup { \sans \bold \small "E7" } cis8-3\upbow e8-1\downbow b8-1\upbow gis'4-3\downbow-> | \oneVoice a'4-4\downbow->^\markup { \sans \bold \small "A" } <a, e cis' a'>4\downbow^\markup { \tiny \bold "0°/90°" } a,4\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "II. Segundeo en La" } \oneVoice a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } a'8-4_\markup { \italic \bold "a↑!" } cis'8-3_\markup { \italic \bold "m↑" } e8-1\downbow^\markup { \tiny \italic "ap." } cis''4-4_\markup { \italic \bold "c↑>" } | \oneVoice b,8-1\downbow^\markup { \sans \bold \small "E7" } gis'8-3_\markup { \italic \bold "a↑!" } <e b gis'>8\upbow-.->^\markup { \tiny \bold "ch" } b'8-4\downbow-> gis'4-1\upbow | \oneVoice <d a fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "D → E7" } a'4-4_\markup { \italic \bold "c↑>" } <b, e b gis'>4_\markup { \tiny \italic \bold "P-m-a-c [T]" } | \oneVoice cis'4-3\downbow^\markup { \sans \bold \small "A" } a,4\downbow^\markup { \tiny \italic "ap." } <a, e cis' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break \mark \markup { \box \bold \small "III. Contrapunto" } \voiceOne r8^\markup { \sans \bold \small "A → A7" } e'8_\markup { \italic \bold "a↑" } g'4-2_\markup { \italic \bold "a↑>" } a'4-4_\markup { \italic \bold "c↑>" } | \voiceOne b'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "D → B7" } a'4-3_\markup { \italic \bold "a↑" } fis'4-2_\markup { \italic \bold "a↑>" } | \oneVoice b,8-1\downbow^\markup { \sans \bold \small "E7 (Bordoneo)" } cis8-3\upbow e8-4\downbow gis8-3\upbow e4-1\downbow^\markup { \tiny \italic "ap." } | \oneVoice a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } <a'\harmonic>2^\markup { \tiny \italic \bold "Arm. XII" } | \break \mark \markup { \box \bold \small "IV. Pos. IX y Cierre" } \oneVoice <e' cis''>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "A" } <fis' d''>4_\markup { \tiny \italic \bold "P+a↑" } <e' cis''>4_\markup { \tiny \italic \bold "P+a↑" } | \oneVoice d''8-2\downbow^\markup { \sans \bold \small "D → E7" } cis''8-1\upbow b'8^\markup { \tiny \bold "-1" }\downbow gis'8^\markup { \tiny \bold "-1" }\upbow b'4-4\downbow-> | \oneVoice \tuplet 3/2 { gis'8-3\downbow^\markup { \sans \bold \small "E7" } fis'8-1\upbow e'8\downbow } cis'4-3\downbow b4-1\downbow | \oneVoice a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A (Corte)" } <a, e cis' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|." } \new Voice { s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | \voiceTwo a,2\downbow_\markup { \tiny \italic "ap." } g4-3\downbow_\markup { \tiny \italic "ap." } | \voiceTwo fis4-1\downbow_\markup { \tiny \italic "ap." } d4\downbow_\markup { \tiny \italic "ap." } b,4-1\downbow_\markup { \tiny \italic "ap." } | s2. | s2. | s2. | s2. | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <a'\1>8 <gis'\1>8 <fis'\1>8 <a'\1>4 | s8 <gis'\1>8 <fis'\1>8 <e'\1>8 <d'\2>4 | <b,\4>8 <cis\4>8 <e\3>8 <b\2>8 <gis'\1>4 | <a'\1>4 <a,\4 e\3 cis'\2 a'\1>4 <a,\4>4 | <a,\4>8 <a'\1>8 <cis'\2>8 <e\3>8 <cis''\1>4 | <b,\4>8 <gis'\1>8 <e\3 b\2 gis'\1>8 <b'\1>8 <gis'\1>4 | <d\3 a\2 fis'\1>4 <a'\1>4 <b,\4 e\3 b\2 gis'\1>4 | <cis'\2>4 <a,\4>4 <a,\4 e\3 cis'\2 a'\1>4 | s8 <e'\1>8 <g'\1>4 <a'\1>4 | <b'\1>4 <a'\1>4 <fis'\1>4 | <b,\4>8 <cis\4>8 <e\4>8 <gis\3>8 <e\3>4 | <a,\4>4 <a'\harmonic\2>2 | <e'\2 cis''\1>4 <fis'\2 d''\1>4 <e'\2 cis''\1>4 | <d''\1>8 <cis''\1>8 <b'\1>8 <gis'\1>8 <b'\1>4 | \tuplet 3/2 { <gis'\1>8 <fis'\1>8 <e'\1>8 } <cis'\2>4 <b\2>4 | <a,\4>4 <a,\4 e\3 cis'\2 a'\1>2 | \bar "|." } \new TabVoice { s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | <a,\4>2 <g\3>4 | <fis\3>4 <d\3>4 <b,\4>4 | s2. | s2. | s2. | s2. | s2. | s2. | } >>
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
        \key a \major
        \time 3/4
        <a cis' e' a'>8\downbow <a cis' e' a'>8\upbow <a cis' e' a'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' a'>8\upbow <a cis' e' a'>8\downbow <a cis' e' a'>8-.->^\markup { \tiny \bold "ch" } | <b d' e' gis'>8\downbow <b d' e' gis'>8\upbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } | <b d' e' gis'>8\downbow <b d' e' gis'>8\upbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' a'>8\downbow <a cis' e' a'>8\upbow <a cis' e' a'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' a'>8\upbow <a cis' e' a'>8\downbow <a cis' e' a'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' a'>8\downbow <a cis' e' a'>8\upbow <a cis' e' a'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' a'>8\upbow <a cis' e' a'>8\downbow <a cis' e' a'>8-.->^\markup { \tiny \bold "ch" } | <b d' e' gis'>8\downbow <b d' e' gis'>8\upbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' a'>8\downbow <a cis' e' a'>8\upbow <a cis' e' a'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' a'>8\upbow <a cis' e' a'>8\downbow <a cis' e' a'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' g'>8\downbow <a cis' e' g'>8\upbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' g'>8\upbow <a cis' e' g'>8\downbow <a cis' e' g'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <a b dis' fis'>8\upbow <a b dis' fis'>8\downbow <a b dis' fis'>8-.->^\markup { \tiny \bold "ch" } | <b d' e' gis'>8\downbow <b d' e' gis'>8\upbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' a'>8\downbow <a cis' e' a'>8\upbow <a cis' e' a'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' a'>8\upbow <a cis' e' a'>8\downbow <a cis' e' a'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' a'>8\downbow <a cis' e' a'>8\upbow <a cis' e' a'>8-.->^\markup { \tiny \bold "ch" } <a cis' e' a'>8\upbow <a cis' e' a'>8\downbow <a cis' e' a'>8-.->^\markup { \tiny \bold "ch" } | <a d' fis' a'>8\downbow <a d' fis' a'>8\upbow <a d' fis' a'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } | <b d' e' gis'>8\downbow <b d' e' gis'>8\upbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } <b d' e' gis'>8\upbow <b d' e' gis'>8\downbow <b d' e' gis'>8-.->^\markup { \tiny \bold "ch" } | <a cis' e' a'>2.\downbow |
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
        \key a \major
        \time 3/4
        r4 e,4 a,,4-> | r4 b,4 e,4-> | r4 b,4 e,4-> | r4 e,4 a,,4-> | r4 e,4 a,,4-> | r4 b,4 e,4-> | r4 d,4 e,4-> | r4 e,4 a,,4-> | r4 a,,4 cis,4-> | r4 d,4 b,4-> | r4 b,4 e,4-> | r4 e,4 a,,4-> | r4 e,4 a,,4-> | r4 d,4 e,4-> | r4 b,4 e,4-> | a,,2.-> |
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
