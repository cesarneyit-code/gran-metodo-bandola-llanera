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
      instrumentName = \markup { \bold \normalsize "Nº 6" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 66
        \key d \major
        \time 3/4
        << \new Voice { \mark \markup { \box \bold \small "A (Cascada 8va)" } \oneVoice d8\downbow^\markup { \sans \bold \small "D (Alterna real + Arm.8va)" } <d''\harmonic>8-4^\markup { \tiny \italic \bold "Arm.8va(m+a↑)" } fis'8-1_\markup { \italic \bold "c↑" } <fis'\harmonic>8-3_\markup { \tiny \italic "m+a↑" } <a'\harmonic>8^\markup { \tiny \italic \bold "Arm. XII" } a'8-4_\markup { \italic \bold "c↑" } | \oneVoice b,8-1\downbow^\markup { \sans \bold \small "Bm (CII)" } <fis'\harmonic>8-3_\markup { \tiny \italic "m+a↑" } fis'8-1_\markup { \italic \bold "c↑" } <d''\harmonic>8-4_\markup { \tiny \italic "m+a↑" } fis'8-1_\markup { \italic \bold "c↑" } <b'\harmonic>8-1_\markup { \tiny \italic "m+a↑" } | \oneVoice g8-4\downbow^\markup { \sans \bold \small "G" } <b'\harmonic>8-1_\markup { \tiny \italic "m+a↑" } g'8-2_\markup { \italic \bold "c↑" } <d'\harmonic>8^\markup { \tiny \italic \bold "Arm. XII" } g'8-2_\markup { \italic \bold "c↑" } <a'\harmonic>8^\markup { \tiny \italic \bold "Arm. XII" } | \oneVoice a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } <cis''\harmonic>4-3_\markup { \tiny \italic "m+a↑" } <e''\harmonic>4^\markup { \tiny \italic \bold "Arm. XII" } | \break \oneVoice fis8-1\downbow^\markup { \sans \bold \small "D/F#" } <d''\harmonic>8-2_\markup { \tiny \italic "m+a↑" } a'8-3_\markup { \italic \bold "c↑" } <e''\harmonic>8-4_\markup { \tiny \italic "m+a↑" } a'8-3_\markup { \italic \bold "c↑" } <d''\harmonic>8-2_\markup { \tiny \italic "m+a↑" } | \oneVoice e8-1\downbow^\markup { \sans \bold \small "Em7" } <b'\harmonic>8-1_\markup { \tiny \italic "m+a↑" } g'8-2_\markup { \italic \bold "c↑" } <d'\harmonic>8^\markup { \tiny \italic \bold "Arm. XII" } e'8_\markup { \italic \bold "c↑" } <a'\harmonic>8^\markup { \tiny \italic \bold "Arm. XII" } | \oneVoice a,8\downbow^\markup { \sans \bold \small "A7" } <e'\harmonic>8-1_\markup { \tiny \italic "m+a↑" } g'8-2_\markup { \italic \bold "c↑" } <cis''\harmonic>8-3_\markup { \tiny \italic "m+a↑" } e'8_\markup { \italic \bold "c↑" } b8-1_\markup { \italic \bold "m↑" } | \oneVoice d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d''\harmonic>4-4_\markup { \tiny \italic "m+a↑" } <a'\harmonic>4-3^\markup { \tiny \italic \bold "Arm. VII" } | \break \key d \minor \mark \markup { \box \bold \small "B (Nocturno)" } \voiceOne r4^\markup { \sans \bold \small "Dm" } <d''\harmonic>4-4_\markup { \tiny \italic "m+a↑" } f'4-1_\markup { \italic \bold "c↑" } | \voiceOne r4^\markup { \sans \bold \small "Gm/Bb" } <bes'\harmonic>4-2_\markup { \tiny \italic "m+a↑" } g'4-4_\markup { \italic \bold "c↑" } | \voiceOne r4^\markup { \sans \bold \small "C" } <c''\harmonic>4-3_\markup { \tiny \italic "m+a↑" } <e''\harmonic>4^\markup { \tiny \italic \bold "Arm. XII" } | \voiceOne r4^\markup { \sans \bold \small "F" } <f'\harmonic>4-3_\markup { \tiny \italic "m+a↑" } <a'\harmonic>4^\markup { \tiny \italic \bold "Arm. XII" } | \break \oneVoice bes,8-1\downbow^\markup { \sans \bold \small "Bb" } <d'\harmonic>8^\markup { \tiny \italic \bold "Arm. XII" } f'8-2_\markup { \italic \bold "c↑" } <bes'\harmonic>8-3_\markup { \tiny \italic "m+a↑" } e'8_\markup { \italic \bold "c↑" } bes8-3_\markup { \italic \bold "m↑" } | \oneVoice g8-4\downbow^\markup { \sans \bold \small "Gm6" } <bes'\harmonic>8-1_\markup { \tiny \italic "m+a↑" } g'8-3_\markup { \italic \bold "c↑" } <a'\harmonic>8^\markup { \tiny \italic \bold "Arm. XII" } e'8_\markup { \italic \bold "c↑" } e8-2\downbow | \oneVoice a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7" } <cis''\harmonic>4-4_\markup { \tiny \italic "m+a↑" } <e''\harmonic>4^\markup { \tiny \italic \bold "Arm. XII" } | \oneVoice d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Dm → D7" } fis4-3\downbow c'4-2_\markup { \italic \bold "m↑" } | \break \key d \major \mark \markup { \box \bold \small "A'" } \oneVoice d8-1\downbow^\markup { \sans \bold \small "G/D (CV)" } <g'\harmonic>8-1_\markup { \tiny \italic "m+a↑" } b'8-3_\markup { \italic \bold "c↑" } <d''\harmonic>8-1_\markup { \tiny \italic "m+a↑" } b'8-3_\markup { \italic \bold "c↑" } g8-1_\markup { \italic \bold "m↑" } | \oneVoice fis8-1\downbow^\markup { \sans \bold \small "D/F#" } <d''\harmonic>8-2_\markup { \tiny \italic "m+a↑" } a'8-3_\markup { \italic \bold "c↑" } <d''\harmonic>8-2_\markup { \tiny \italic "m+a↑" } b'8-4_\markup { \italic \bold "c↑" } a'8-3_\markup { \italic \bold "a↑" } | \oneVoice e8-1\downbow^\markup { \sans \bold \small "Em7 → A7" } <a'\harmonic>8^\markup { \tiny \italic \bold "Arm. XII" } g'8-2_\markup { \italic \bold "c↑" } a,8\downbow^\markup { \tiny \italic "ap." } <cis''\harmonic>8-3_\markup { \tiny \italic "m+a↑" } <e''\harmonic>8^\markup { \tiny \italic \bold "Arm. XII" } | \oneVoice d8\downbow^\markup { \sans \bold \small "D" } <d''\harmonic>8-4_\markup { \tiny \italic "m+a↑" } fis'8-1_\markup { \italic \bold "c↑" } <d' b'>4._\markup { \tiny \italic \bold "P+a↑" } | \break \mark \markup { \box \bold \small "Coda" } \oneVoice <b, d b g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "G → Gm" } <bes, d bes g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \oneVoice <a\harmonic>4-4^\markup { \tiny \italic \bold "Arm. XII" }^\markup { \sans \bold \small "D (Lluvia de campanas)" } <d'\harmonic>4-4 <a'\harmonic>4-4 | \oneVoice <e'\harmonic>4-3^\markup { \tiny \italic \bold "Arm. VII" }^\markup { \sans \bold \small "D (Traste VII)" } <a'\harmonic>4-3 <e''\harmonic>4-3 | \oneVoice <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D" } <e''\harmonic>4-4^\markup { \tiny \italic \bold "Arm. XII" } | \bar "|." } \new Voice { s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | \key d \minor \voiceTwo d2\downbow_\markup { \tiny \italic "ap." } f4-3\downbow_\markup { \tiny \italic "ap." } | \voiceTwo bes,2-1\downbow_\markup { \tiny \italic "ap." } d4\downbow_\markup { \tiny \italic "ap." } | \voiceTwo c2-2\downbow_\markup { \tiny \italic "ap." } e4-1\downbow_\markup { \tiny \italic "ap." } | \voiceTwo c2.-2\downbow_\markup { \tiny \italic "ap." } | s2. | s2. | s2. | s2. | \key d \major s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <d\3>8 <d'\harmonic\2>8^\markup { \tiny "[17]" } <fis'\1>8 <fis\harmonic\3>8^\markup { \tiny "[16]" } <a'\harmonic\2>8 <a'\1>8 | <b,\4>8 <fis\harmonic\3>8^\markup { \tiny "[16]" } <fis'\1>8 <d'\harmonic\2>8^\markup { \tiny "[17]" } <fis'\1>8 <b\harmonic\2>8^\markup { \tiny "[14]" } | <g\3>8 <b\harmonic\2>8^\markup { \tiny "[14]" } <g'\1>8 <d'\harmonic\3>8 <g'\1>8 <a'\harmonic\2>8 | <a,\4>4 <cis'\harmonic\2>4^\markup { \tiny "[16]" } <e''\harmonic\1>4 | <fis\3>8 <d'\harmonic\2>8^\markup { \tiny "[17]" } <a'\1>8 <e'\harmonic\2>8^\markup { \tiny "[19]" } <a'\1>8 <d'\harmonic\2>8^\markup { \tiny "[17]" } | <e\3>8 <b\harmonic\2>8^\markup { \tiny "[14]" } <g'\1>8 <d'\harmonic\3>8 <e'\1>8 <a'\harmonic\2>8 | <a,\4>8 <e\harmonic\3>8^\markup { \tiny "[14]" } <g'\1>8 <cis'\harmonic\2>8^\markup { \tiny "[16]" } <e'\1>8 <b\2>8 | <d\3>4 <d'\harmonic\2>4^\markup { \tiny "[17]" } <a\harmonic\3>4 | s4 <d'\harmonic\2>4^\markup { \tiny "[17]" } <f'\1>4 | s4 <bes\harmonic\2>4^\markup { \tiny "[13]" } <g'\1>4 | s4 <c'\harmonic\2>4^\markup { \tiny "[15]" } <e''\harmonic\1>4 | s4 <f\harmonic\3>4^\markup { \tiny "[15]" } <a'\harmonic\2>4 | <bes,\4>8 <d'\harmonic\3>8 <f'\1>8 <bes\harmonic\2>8^\markup { \tiny "[13]" } <e'\1>8 <bes\2>8 | <g\3>8 <bes\harmonic\2>8^\markup { \tiny "[13]" } <g'\1>8 <a'\harmonic\2>8 <e'\1>8 <e\3>8 | <a,\4>4 <cis'\harmonic\2>4^\markup { \tiny "[16]" } <e''\harmonic\1>4 | <d\3>4 <fis\3>4 <c'\2>4 | <d\4>8 <g\harmonic\3>8^\markup { \tiny "[17]" } <b'\1>8 <d'\harmonic\2>8^\markup { \tiny "[17]" } <b'\1>8 <g\3>8 | <fis\3>8 <d'\harmonic\2>8^\markup { \tiny "[17]" } <a'\1>8 <d'\harmonic\2>8^\markup { \tiny "[17]" } <b'\1>8 <a'\1>8 | <e\3>8 <a'\harmonic\2>8 <g'\1>8 <a,\4>8 <cis'\harmonic\2>8^\markup { \tiny "[16]" } <e''\harmonic\1>8 | <d\3>8 <d'\harmonic\2>8^\markup { \tiny "[17]" } <fis'\1>8 <d'\2 b'\1>4. | <b,\4 d\3 b\2 g'\1>4. <bes,\4 d\3 bes\2 g'\1>4. | <a\harmonic\4>4 <d'\harmonic\3>4 <a'\harmonic\2>4 | <e\harmonic\4>4 <a\harmonic\3>4 <e'\harmonic\2>4 | <d\4 fis\3 d'\2 a'\1>2 <e''\harmonic\1>4 | \bar "|." } \new TabVoice { s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | <d\3>2 <f\3>4 | <bes,\4>2 <d\3>4 | <c\4>2 <e\3>4 | <c\4>2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | s2. | } >>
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
