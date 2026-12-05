\version "2.24.4"
#(set-global-staff-size 16.0)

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
      instrumentName = \markup { \bold \normalsize "59" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 60
        \key d \major
        \time 6/8
        \mark \markup { \box \bold \small "A" } d8\downbow->^\markup { \sans \bold \small "D (Alternado + H)" } e8-1\upbow(^\markup { \tiny \bold "H" } fis8)-3 a8\downbow-> b8-1\upbow(^\markup { \tiny \bold "H" } d'8)-4 | g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G (Jalao)" } g'8-2_\markup { \italic \bold "c↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } g'8-2_\markup { \italic \bold "c↑" } | a,8\downbow^\markup { \sans \bold \small "A7 (Roll 4=4)" } e8-1_\markup { \italic \bold "m↑" } cis'8-3_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑" } cis'8-3_\markup { \italic \bold "a↑" } e8-1_\markup { \italic \bold "m↑" } | d8\downbow^\markup { \sans \bold \small "D" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } d'4.-4\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "B" } b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm (½CII + P.O.)" } b8-1_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4\downbow(^\markup { \tiny \bold "P.O." } fis'8)-1 b8-1\downbow | e8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } b8-2_\markup { \italic \bold "m↑" } g'8-3_\markup { \italic \bold "a↑" } fis'8-1\downbow(^\markup { \tiny \bold "P.O." } e'8) b8-2\downbow | a,8\downbow^\markup { \box \tiny \bold "Z4 (Eco)" }^\markup { \sans \bold \small "A7 (Z4 Eco)" } cis'8-3_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } a,8\downbow^\markup { \tiny \italic "ap." } b8-1_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } | a,8\downbow^\markup { \box \tiny \bold "Z2" }^\markup { \sans \bold \small "A7" } e8-1_\markup { \italic \bold "m↑" } cis'8-3_\markup { \italic \bold "a↑" } a,4.\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "C" } <a fis'>4._\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "D (Sextas)" } <b g'>4._\markup { \halign #0.45 \tiny \italic \bold "P+a" } | <cis' a'>4._\markup { \halign #0.45 \tiny \italic \bold "P+a" }^\markup { \sans \bold \small "G → E7" } <e b gis'>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } a'8-4_\markup { \italic \bold "c↑" } cis'8-3_\markup { \italic \bold "a↑" } e8-1_\markup { \italic \bold "m↑" } cis'8-3_\markup { \italic \bold "a↑" } g'8-2_\markup { \italic \bold "c↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } fis'8-1_\markup { \italic \bold "c↑" } a8_\markup { \italic \bold "a↑" } d'4.-4\downbow^\markup { \tiny \italic "ap." } | \break \mark \markup { \box \bold \small "Coda" } b,8-1\downbow^\markup { \sans \bold \small "G/B (Barrido)" } d8\downbow b8-2\upbow d8\downbow b8-2\downbow g'8-3\upbow | a,8\downbow^\markup { \sans \bold \small "D/A" } d8_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "c↑" } a8_\markup { \italic \bold "a↑" } d8_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7 (Repique)" } cis'16-3\downbow cis'16\upbow cis'8\downbow e'8\downbow cis'8-3\upbow a8\downbow | d8\downbow^\markup { \sans \bold \small "D (Plaqué 4=4)" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } <a, d a fis'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <e\3>8( <fis\3>8) <a\2>8 <b\2>8( <d'\2>8) | <g\3>8 <g'\1>8 <fis\3>8 <g'\1>8 <e\3>8 <g'\1>8 | <a,\4>8 <e\3>8 <cis'\2>8 <g'\1>8 <cis'\2>8 <e\3>8 | <d\3>8 <a\2>8 <fis'\1>8 <d'\2>4. | <b,\4>8 <b\2>8 <fis'\1>8 <a'\1>8( <fis'\1>8) <b\2>8 | <e\3>8 <b\2>8 <g'\1>8 <fis'\1>8( <e'\1>8) <b\2>8 | <a,\4>8 <cis'\2>8 <e'\1>8 <a,\4>8 <b\2>8 <e'\1>8 | <a,\4>8 <e\3>8 <cis'\2>8 <a,\4>4. | <a\2 fis'\1>4. <b\2 g'\1>4. | <cis'\2 a'\1>4. <e\3 b\2 gis'\1>4. | <a,\4>8 <a'\1>8 <cis'\2>8 <e\3>8 <cis'\2>8 <g'\1>8 | <d\3>8 <fis'\1>8 <a\2>8 <d'\2>4. | <b,\4>8 <d\3>8 <b\2>8 <d\3>8 <b\2>8 <g'\1>8 | <a,\4>8 <d\3>8 <a\2>8 <fis'\1>8 <a\2>8 <d\3>8 | <a,\4>8 <cis'\2>16 <cis'\2>16 <cis'\2>8 <e'\1>8 <cis'\2>8 <a\2>8 | <d\3>8 <a\2>8 <fis'\1>8 <a,\4 d\3 a\2 fis'\1>4. | \bar "|."
      }
    >>
    
  >>
  \layout {
    \context {
      \TabStaff
      \revert TimeSignature.stencil
    }
  }
}
