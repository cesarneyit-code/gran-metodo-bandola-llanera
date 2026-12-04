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
      instrumentName = \markup { \bold \normalsize "Nº 2" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 104
        \key d \major
        \time 3/4
        \mark \markup { \box \bold \small "A" } g8-1\downbow^\markup { \circle \tiny \bold "3" }^\markup { \sans \bold \small "D (Cada grado en distinta cuerda)" } a8_\markup { \italic \bold "m↑" } b8-4\downbow^\markup { \circle \tiny \bold "3" } e'8_\markup { \italic \bold "c↑" } e'8-2\downbow^\markup { \circle \tiny \bold "2" } fis'8-1_\markup { \italic \bold "a↑" } | a8-2\downbow^\markup { \circle \tiny \bold "3" }^\markup { \sans \bold \small "Dmaj7" } a8_\markup { \italic \bold "m↑" } fis'8-4\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "c↑" } e'8-2\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "a↑" } | d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/D" } g8-1_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "a↑" } fis'8-4\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "c↑" } g'8-1_\markup { \italic \bold "a↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } a8-3_\markup { \italic \bold "m↑" } cis'8-1\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "c↑" } e'8-4\downbow^\markup { \circle \tiny \bold "2" } a8_\markup { \italic \bold "m↑" } | \break d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Vuelo agudo)" } fis'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } g'8-4\downbow^\markup { \circle \tiny \bold "2" } fis'8^\markup { \tiny \bold "-1" }_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑" } | b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm" } e'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } fis'8-4\downbow^\markup { \circle \tiny \bold "2" } fis'8-1_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "c↑" } | g8-1\downbow^\markup { \circle \tiny \bold "3" }^\markup { \sans \bold \small "Em7 → A7" } a8_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } a,8\downbow^\markup { \tiny \italic "ap." } cis'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } | a8-3\downbow^\markup { \circle \tiny \bold "3" }^\markup { \sans \bold \small "D" } a8_\markup { \italic \bold "m↑" } d'4-1\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } | \break \key g \major \mark \markup { \box \bold \small "B" } d8-1\downbow^\markup { \sans \bold \small "G (Cascada continua)" } d8_\markup { \italic \bold "m↑" } g8-1\downbow a8_\markup { \italic \bold "a↑" } e'8-3\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "c↑" } | c8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C" } d'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } c'8-1\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "a↑" } g8-3\downbow | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Am7" } g8-3_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "a↑" } e'8-4\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "c↑" } c'8-1_\markup { \italic \bold "m↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D7" } d'8-3_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "c↑" } c'8-2\downbow^\markup { \circle \tiny \bold "2" } a8_\markup { \italic \bold "m↑" } fis8-3\downbow | \break e8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em" } a8_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } e'8-3\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "a↑" } g'8-1_\markup { \italic \bold "c↑" } | b,8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm7" } d8_\markup { \italic \bold "m↑" } b8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } | c8-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "C → D7" } c'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } d8\downbow^\markup { \tiny \italic "ap." } c'8-2_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } | g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G → A7" } a,4\downbow^\markup { \tiny \italic "ap." } cis'4-3\downbow | \break \key d \major \mark \markup { \box \bold \small "A'" } g8-1\downbow^\markup { \circle \tiny \bold "3" }^\markup { \sans \bold \small "D" } a8_\markup { \italic \bold "m↑" } b8-4\downbow^\markup { \circle \tiny \bold "3" } e'8_\markup { \italic \bold "c↑" } e'8-2\downbow^\markup { \circle \tiny \bold "2" } fis'8-1_\markup { \italic \bold "a↑" } | d8-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/D" } fis'8-4_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } e'8-2\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "a↑" } d'8-1_\markup { \italic \bold "m↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } a8-3_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "a↑" } cis'8-1\downbow e'8_\markup { \italic \bold "c↑" } a'8-4_\markup { \italic \bold "a↑" } | e'8-1\downbow^\markup { \circle \tiny \bold "2" }^\markup { \sans \bold \small "D" } e'8_\markup { \italic \bold "a↑" } cis''8-3\downbow d''8-4\upbow fis'8-3\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "c↑" } | \break \mark \markup { \box \bold \small "Coda" } g8-1\downbow^\markup { \circle \tiny \bold "3" }^\markup { \sans \bold \small "G → Em" } a8_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } e8-1\downbow^\markup { \tiny \italic "ap." } a8_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑" } | a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } fis8-3_\markup { \italic \bold "m↑" } a8_\markup { \italic \bold "a↑" } cis'8-3\downbow e'8_\markup { \italic \bold "c↑" } g'8-2_\markup { \italic \bold "a↑" } | d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Campanas)" } e'8-3\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "a↑" } fis'8-4\downbow^\markup { \circle \tiny \bold "2" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑" } | <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D" } <a'\harmonic>4-4^\markup { \tiny \italic \bold "Arm. XII" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <g\3>8 <a\2>8 <b\3>8 <e'\1>8 <e'\2>8 <fis'\1>8 | <a\3>8 <a\2>8 <fis'\2>8 <e'\1>8 <e'\2>8 <e'\1>8 | <d\4>8 <g\3>8 <a\2>8 <fis'\2>8 <e'\1>8 <g'\1>8 | <a,\4>8 <a\3>8 <cis'\2>8 <e'\1>8 <e'\2>8 <a\2>8 | <d\3>8 <fis'\2>8 <e'\1>8 <g'\2>8 <fis'\1>8 <a'\1>8 | <b,\4>8 <e'\2>8 <e'\1>8 <fis'\2>8 <fis'\1>8 <e'\1>8 | <g\3>8 <a\2>8 <e'\1>8 <a,\4>8 <cis'\2>8 <e'\1>8 | <a\3>8 <a\2>8 <d'\2>4 <d\3>4 | <d\4>8 <d\3>8 <g\3>8 <a\2>8 <e'\2>8 <e'\1>8 | <c\4>8 <d'\2>8 <e'\1>8 <c'\2>8 <e'\1>8 <g\3>8 | <a,\4>8 <g\3>8 <a\2>8 <e'\2>8 <e'\1>8 <c'\2>8 | <d\3>8 <d'\2>8 <fis'\1>8 <c'\2>8 <a\2>8 <fis\3>8 | <e\3>8 <a\2>8 <e'\1>8 <e'\2>8 <e'\1>8 <g'\1>8 | <b,\4>8 <d\3>8 <b\2>8 <a'\1>8 <a\2>8 <fis'\1>8 | <c\4>8 <c'\2>8 <e'\1>8 <d\3>8 <c'\2>8 <fis'\1>8 | <g\3>4 <a,\4>4 <cis'\2>4 | <g\3>8 <a\2>8 <b\3>8 <e'\1>8 <e'\2>8 <fis'\1>8 | <d\4>8 <fis'\2>8 <e'\1>8 <e'\2>8 <e'\1>8 <d'\2>8 | <a,\4>8 <a\3>8 <a\2>8 <cis'\2>8 <e'\1>8 <a'\1>8 | <e'\2>8 <e'\1>8 <cis''\1>8 <d''\1>8 <fis'\2>8 <e'\1>8 | <g\3>8 <a\2>8 <e'\1>8 <e\3>8 <a\2>8 <e'\1>8 | <a,\4>8 <fis\3>8 <a\2>8 <cis'\2>8 <e'\1>8 <g'\1>8 | <d\3>8 <e'\2>8 <e'\1>8 <fis'\2>8 <fis'\1>8 <a'\1>8 | <d\4 fis\3 d'\2 a'\1>2 <a'\harmonic\2>4 | \bar "|."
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
