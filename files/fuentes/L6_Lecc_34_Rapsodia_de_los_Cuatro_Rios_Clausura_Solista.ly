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
      instrumentName = \markup { \bold \normalsize "34" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "I. Arauca (Coral + Arm.)" } <d fis d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D" } <d''\harmonic>4-4^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } <a''\harmonic>4-4_\markup { \tiny \italic "m+a↑" } | <b, fis b a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Bm7 → E7" } <b, e b gis'>4._\markup { \tiny \italic \bold "P-m-a-c [T]" } | a,8\downbow^\markup { \sans \bold \small "A7 → D" } e8-1_\markup { \italic \bold "m↑" } cis'8-3_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } d'4-4\downbow^\markup { \tiny \italic "ap." } | \mark \markup { \box \bold \small "II. Apure (Trémolo)" } fis16-3\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7" } a'16-4_\markup { \italic \bold "c↑" } a'16-4_\markup { \italic \bold "a↑" } a'16-4_\markup { \italic \bold "m↑" } d16\downbow^\markup { \tiny \italic "ap." } fis'16-1_\markup { \italic \bold "c↑" } fis'16-1_\markup { \italic \bold "a↑" } fis'16-1_\markup { \italic \bold "m↑" } c'4-2\downbow^\markup { \tiny \italic "ap." } | \break g16-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G" } b'16-3_\markup { \italic \bold "c↑" } b'16-3_\markup { \italic \bold "a↑" } b'16-3_\markup { \italic \bold "m↑" } g'16-3\downbow d''16-4_\markup { \italic \bold "c↑" } d''16-4_\markup { \italic \bold "a↑" } d''16-4_\markup { \italic \bold "m↑" } b'4-1_\markup { \italic \bold "a↑>" } | <g e' bes'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "Gm6 → A7" } <g cis' a'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \mark \markup { \box \bold \small "III. Meta (Campanella)" } d8\downbow^\markup { \sans \bold \small "D" } d'8-4_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } e'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } cis''8-4_\markup { \italic \bold "c↑>" } | <fis' d''>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G → E7" } <e' cis''>4_\markup { \tiny \italic \bold "P+a↑" } <b gis'>4_\markup { \tiny \italic \bold "P+a↑" } | \break \mark \markup { \box \bold \small "IV. Orinoco (Bravura)" } e''8-4\downbow->^\markup { \sans \bold \small "A7" } cis''8-1\upbow g'8-2\downbow b'8^\markup { \tiny \bold "-1" }\upbow a'8^\markup { \tiny \bold "-1" }\downbow g'8-2\upbow | fis'8-1\downbow^\markup { \sans \bold \small "D → B7" } <d' fis'>8\upbow-.->^\markup { \tiny \bold "ch" } b,8-2\downbow dis8-1_\markup { \italic \bold "m↑" } fis'4-3_\markup { \italic \bold "a↑!" } | b,8-1\downbow^\markup { \sans \bold \small "Em7 → A7" } e8-1\downbow a8\upbow \tuplet 3/2 { a'8-4\downbow g'8-2\upbow e'8\downbow } cis'8-3\downbow^\markup { \tiny \italic "ap." } | d''4-4\downbow->^\markup { \sans \bold \small "D" } <a fis' d''>2_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <d\4 fis\3 d'\2 a'\1>4 <d'\harmonic\2>4^\markup { \tiny "[17]" } <a'\harmonic\1>4^\markup { \tiny "[17]" } | <b,\4 fis\3 b\2 a'\1>4. <b,\4 e\3 b\2 gis'\1>4. | <a,\4>8 <e\3>8 <cis'\2>8 <a'\1>8 <d'\2>4 | <fis\3>16 <a'\1>16 <a'\1>16 <a'\1>16 <d\3>16 <fis'\1>16 <fis'\1>16 <fis'\1>16 <c'\2>4 | <g\3>16 <b'\1>16 <b'\1>16 <b'\1>16 <g'\2>16 <d''\1>16 <d''\1>16 <d''\1>16 <b'\1>4 | <g\3 e'\2 bes'\1>4. <g\3 cis'\2 a'\1>4. | <d\3>8 <d'\2>8 <e'\1>8 <e'\2>8 <e'\1>8 <cis''\1>8 | <fis'\2 d''\1>4 <e'\2 cis''\1>4 <b\2 gis'\1>4 | <e''\1>8 <cis''\1>8 <g'\2>8 <b'\1>8 <a'\1>8 <g'\1>8 | <fis'\1>8 <d'\2 fis'\1>8 <b,\4>8 <dis\3>8 <fis'\1>4 | <b,\4>8 <e\3>8 <a\2>8 \tuplet 3/2 { <a'\1>8 <g'\1>8 <e'\1>8 } <cis'\2>8 | <d''\1>4 <a\3 fis'\2 d''\1>2 | \bar "|."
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
