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
      instrumentName = \markup { \bold \normalsize "Nº 10" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 82
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "A (Sextas 3ª+1ª y Décimas 4ª+1ª)" } d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Pinza P+c↑ sin rozar 2ª)" } <fis fis'>4_\markup { \tiny \italic \bold "P+c↑" }\glissando <a a'>4_\markup { \tiny \italic \bold "P+c↑" } <fis fis'>8_\markup { \tiny \italic \bold "P+c↑" } | <b, g'>4_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "G/B (Décimas 4ª+1ª)" } <cis a'>4_\markup { \tiny \italic \bold "P+c↑" }\glissando <d b'>4_\markup { \tiny \italic \bold "P+c↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } <g g'>4_\markup { \tiny \italic \bold "P+c↑" } <fis fis'>4_\markup { \tiny \italic \bold "P+c↑" } <e e'>8_\markup { \tiny \italic \bold "P+c↑" } | <fis fis'>4_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "D" } <d' a'>4_\markup { \tiny \italic \bold "P+a↑" } d4\downbow^\markup { \tiny \italic "ap." } | \break b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm (Sextas expresivas)" } <fis fis'>4_\markup { \tiny \italic \bold "P+c↑" }\glissando <b b'>4_\markup { \tiny \italic \bold "P+c↑" } <a a'>8_\markup { \tiny \italic \bold "P+c↑" } | e8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } <g g'>4_\markup { \tiny \italic \bold "P+c↑" } <e e'>4_\markup { \tiny \italic \bold "P+c↑" } <d b>8_\markup { \tiny \italic \bold "P+m↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } <e e'>4_\markup { \tiny \italic \bold "P+c↑" }\glissando <g g'>4_\markup { \tiny \italic \bold "P+c↑" } <a a'>8_\markup { \tiny \italic \bold "P+c↑" } | <b b'>4._\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "D" } <d fis d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break \mark \markup { \box \bold \small "B (Terceras y Ligados)" } b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm" } <b fis'>8_\markup { \tiny \italic \bold "P+a↑" } <cis' g'>8_\markup { \tiny \italic \bold "P+a↑" } <d' a'>4_\markup { \tiny \italic \bold "P+a↑" } <cis' g'>8_\markup { \tiny \italic \bold "P+a↑" } | cis8-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "F#7" } <cis' fis'>8_\markup { \tiny \italic \bold "P+a↑" } <d' g'>8_\markup { \tiny \italic \bold "P+a↑" } <cis' fis'>4_\markup { \tiny \italic \bold "P+a↑" } bes'8-4_\markup { \italic \bold "c↑>" } | g8-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } b'8-4_\markup { \italic \bold "a↑" }(^\markup { \tiny \bold "P.O." } g'8)-1 <d' g'>4_\markup { \tiny \italic \bold "P+a↑" } <b e'>8_\markup { \tiny \italic \bold "P+a↑" } | fis8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D/F#" } a'8-4_\markup { \italic \bold "a↑" }(^\markup { \tiny \bold "P.O." } fis'8)-1 <fis fis'>4_\markup { \tiny \italic \bold "P+c↑" } a8_\markup { \italic \bold "m↑" } | \break <b, g'>4_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "Em7" }\glissando <d b'>4_\markup { \tiny \italic \bold "P+c↑" } <g g'>4_\markup { \tiny \italic \bold "P+c↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm/D" } <fis fis'>4_\markup { \tiny \italic \bold "P+c↑" } <d' a'>4_\markup { \tiny \italic \bold "P+a↑" } <b fis'>8_\markup { \tiny \italic \bold "P+a↑" } | <cis b>4_\markup { \tiny \italic \bold "P+m↑" }^\markup { \sans \bold \small "C#m7b5 → F#7" } <fis fis'>4_\markup { \tiny \italic \bold "P+c↑" } <cis fis cis' bes'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <b, fis d' fis'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Bm → A7" } <a, e cis' g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break \mark \markup { \box \bold \small "A'" } d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Ascenso en Sextas)" } <a a'>4_\markup { \tiny \italic \bold "P+c↑" }\glissando <b b'>4_\markup { \tiny \italic \bold "P+c↑" }\glissando <cis' cis''>8_\markup { \tiny \italic \bold "P+c↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/D (Cumbre en Traste X-XII)" } <d' d''>4_\markup { \tiny \italic \bold "P+c↑" } <cis' cis''>4_\markup { \tiny \italic \bold "P+c↑" } <b b'>8_\markup { \tiny \italic \bold "P+c↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } <a a'>4_\markup { \tiny \italic \bold "P+c↑" } <g g'>4_\markup { \tiny \italic \bold "P+c↑" } <fis fis'>8_\markup { \tiny \italic \bold "P+c↑" } | <fis fis'>4_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "D" }\glissando <a a'>4_\markup { \tiny \italic \bold "P+c↑" } d4\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "Coda" } <b, g'>4_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "G → Gm (Portamento lírico)" }\glissando <d b'>8_\markup { \tiny \italic \bold "P+c↑" } <bes, g'>4_\markup { \tiny \italic \bold "P+c↑" } bes8-1_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D/A" } <fis fis'>4_\markup { \tiny \italic \bold "P+c↑" } <a a'>4_\markup { \tiny \italic \bold "P+c↑" } <b b'>8_\markup { \tiny \italic \bold "P+c↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } <cis' g'>4_\markup { \tiny \italic \bold "P+a↑" } <d' a'>4_\markup { \tiny \italic \bold "P+a↑" } <e' cis''>8_\markup { \tiny \italic \bold "P+a↑" } | <d' d''>4._\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "D" } <d fis d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\3>8 <fis\3 fis'\1>4\glissando <a\3 a'\1>4 <fis\3 fis'\1>8 | <b,\4 g'\1>4 <cis\4 a'\1>4\glissando <d\4 b'\1>4 | <a,\4>8 <g\3 g'\1>4 <fis\3 fis'\1>4 <e\3 e'\1>8 | <fis\3 fis'\1>4 <d'\2 a'\1>4 <d\3>4 | <b,\4>8 <fis\3 fis'\1>4\glissando <b\3 b'\1>4 <a\3 a'\1>8 | <e\3>8 <g\3 g'\1>4 <e\3 e'\1>4 <d\4 b\2>8 | <a,\4>8 <e\3 e'\1>4\glissando <g\3 g'\1>4 <a\3 a'\1>8 | <b\3 b'\1>4. <d\4 fis\3 d'\2 a'\1>4. | <b,\4>8 <b\2 fis'\1>8 <cis'\2 g'\1>8 <d'\2 a'\1>4 <cis'\2 g'\1>8 | <cis\4>8 <cis'\2 fis'\1>8 <d'\2 g'\1>8 <cis'\2 fis'\1>4 <bes'\1>8 | <g\3>8 <b'\1>8( <g'\1>8) <d'\2 g'\1>4 <b\2 e'\1>8 | <fis\3>8 <a'\1>8( <fis'\1>8) <fis\3 fis'\1>4 <a\2>8 | <b,\4 g'\1>4\glissando <d\4 b'\1>4 <g\3 g'\1>4 | <d\3>8 <fis\3 fis'\1>4 <d'\2 a'\1>4 <b\2 fis'\1>8 | <cis\4 b\2>4 <fis\3 fis'\1>4 <cis\4 fis\3 cis'\2 bes'\1>4 | <b,\4 fis\3 d'\2 fis'\1>4. <a,\4 e\3 cis'\2 g'\1>4. | <d\3>8 <a\3 a'\1>4\glissando <b\3 b'\1>4\glissando <cis'\3 cis''\1>8 | <d\3>8 <d'\3 d''\1>4 <cis'\3 cis''\1>4 <b\3 b'\1>8 | <a,\4>8 <a\3 a'\1>4 <g\3 g'\1>4 <fis\3 fis'\1>8 | <fis\3 fis'\1>4\glissando <a\3 a'\1>4 <d\3>4 | <b,\4 g'\1>4\glissando <d\4 b'\1>8 <bes,\4 g'\1>4 <bes\2>8 | <a,\4>8 <fis\3 fis'\1>4 <a\3 a'\1>4 <b\3 b'\1>8 | <a,\4>8 <cis'\2 g'\1>4 <d'\2 a'\1>4 <e'\2 cis''\1>8 | <d'\3 d''\1>4. <d\4 fis\3 d'\2 a'\1>4. | \bar "|."
      }
    >>
    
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
