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
      instrumentName = \markup { \bold \normalsize "Nº 7" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 66
        \key g \major
        \time 6/8
        << \new Voice { \mark \markup { \box \bold \small "A (3:2 Solista)" } \voiceOne r8^\markup { \sans \bold \small "G (Bajo 3/4 vs. Tiple 6/8)" } a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑>" } g'8-2_\markup { \italic \bold "c↑>" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "C/G" } c'8-2_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑>" } g'8-3_\markup { \italic \bold "c↑>" } c'8-2_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "Am7" } b8-1_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑>" } a'8-4_\markup { \italic \bold "c↑>" } b8-1_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "D7" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "c↑>" } a'8-4_\markup { \italic \bold "c↑>" } fis'8-1_\markup { \italic \bold "a↑" } c'8-2_\markup { \italic \bold "m↑" } | \break \voiceOne r8^\markup { \sans \bold \small "G → Bm7" } b8-1_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑>" } a'8-4_\markup { \italic \bold "c↑>" } g'8-2_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "Em7" } a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑>" } e'8_\markup { \italic \bold "c↑>" } b8-1_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "C → D7" } c'8-2_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "c↑>" } fis'8-1_\markup { \italic \bold "c↑>" } c'8-2_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "c↑" } | \oneVoice g8-3\downbow^\markup { \sans \bold \small "G" } a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑" } <b, d b g'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \break \mark \markup { \box \bold \small "B (Inversión + Crosspicking)" } \voiceOne b'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "Em (Bajo 6/8 vs. Canto 3/4)" } a'4-1_\markup { \italic \bold "a↑>" } g'4^\markup { \tiny \bold "-1" }_\markup { \italic \bold "a↑>" } | \voiceOne a'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "Am" } g'4-2_\markup { \italic \bold "a↑>" } fis'4-1_\markup { \italic \bold "a↑>" } | \voiceOne fis'4-2_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "B7" } g'4-3_\markup { \italic \bold "c↑>" } fis'4-2_\markup { \italic \bold "a↑>" } | \voiceOne e'4_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "Em" } b4-1_\markup { \italic \bold "m↑>" } g'4-2_\markup { \italic \bold "c↑>" } | \break \oneVoice c8-2\downbow^\markup { \sans \bold \small "C (Crosspicking ∏∏∨ | ∏∨∏)" } e8-1\downbow c'8-3\upbow e8-1\downbow e'8\upbow c'8-3\downbow | \oneVoice b,8-1\downbow^\markup { \sans \bold \small "G/B" } d8\downbow b8-2\upbow d8\downbow g'8-3\upbow b8-2\downbow | \oneVoice a,8\downbow^\markup { \sans \bold \small "Am7 → D7" } e8-1\downbow c'8-2\upbow d8\downbow c'8-2\upbow fis'8-1\downbow | \oneVoice g4-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G → D7" } b8-1_\markup { \italic \bold "m↑" } d4\downbow fis8-3\downbow | \break \mark \markup { \box \bold \small "A'" } \voiceOne r8^\markup { \sans \bold \small "G (Pos. V: 3 contra 2)" } d'8-1_\markup { \italic \bold "m↑" } b'8-3_\markup { \italic \bold "c↑>" } d''8-4_\markup { \italic \bold "c↑>" } e'8-2_\markup { \italic \bold "m↑" } b'8-3_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "C/G (CV)" } e'8-3_\markup { \italic \bold "m↑" } c''8-4_\markup { \italic \bold "c↑>" } b'8-3_\markup { \italic \bold "c↑>" } e'8-3_\markup { \italic \bold "m↑" } a'8-1_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "D7" } c'8-2_\markup { \italic \bold "m↑" } a'8-4_\markup { \italic \bold "c↑>" } fis'8-1_\markup { \italic \bold "c↑>" } c'8-2_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } | \oneVoice g8-3\downbow^\markup { \sans \bold \small "G" } b8-1\downbow g'8-2\upbow b'4-4_\markup { \italic \bold "c↑>" } g'8-1_\markup { \italic \bold "a↑" } | \break \mark \markup { \box \bold \small "Coda" } \oneVoice <c e c' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "C → Cm (Hemiola)" } <c dis c' g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } <b, d b g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \oneVoice d8\downbow^\markup { \sans \bold \small "G/D → D7" } b8-1\downbow g'8-2\upbow d8\downbow c'8-2\upbow fis'8-1\downbow | \voiceOne r8^\markup { \sans \bold \small "G (Campanas 3:2)" } a8_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "c↑>" } b'8-4_\markup { \italic \bold "c↑>" } e'8-1_\markup { \italic \bold "m↑" } d''8-4_\markup { \italic \bold "c↑>" } | \oneVoice <d g d' b'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "G" } <d'\harmonic>4.-4^\markup { \tiny \italic \bold "Arm. XII" } | \bar "|." } \new Voice { \voiceTwo d4-3\downbow_\markup { \tiny \italic "ap." } d4\downbow g4-3\downbow | \voiceTwo c4-1\downbow_\markup { \tiny \italic "ap." } e4-1\downbow g4-4\downbow | \voiceTwo a,4\downbow_\markup { \tiny \italic "ap." } e4-1\downbow g4-4\downbow | \voiceTwo d4\downbow fis4-3\downbow a,4\downbow_\markup { \tiny \italic "ap." } | \voiceTwo g4-3\downbow b,4-1\downbow_\markup { \tiny \italic "ap." } fis4-3\downbow | \voiceTwo e4-1\downbow d4\downbow b,4-1\downbow_\markup { \tiny \italic "ap." } | \voiceTwo c4-1\downbow_\markup { \tiny \italic "ap." } d4\downbow fis4-3\downbow | s2. | \voiceTwo e4.-3\downbow_\markup { \tiny \italic "ap." } g4.-2\downbow | \voiceTwo a,4.\downbow_\markup { \tiny \italic "ap." } e4.-1\downbow | \voiceTwo b,4.-1\downbow_\markup { \tiny \italic "ap." } dis4.-1\downbow | \voiceTwo e4.-1\downbow d4.\downbow | s2. | s2. | s2. | s2. | \voiceTwo d4-1\downbow_\markup { \tiny \italic "ap." } d4\downbow g4-1\downbow | \voiceTwo g4-1\downbow e4-2\downbow_\markup { \tiny \italic "ap." } g4-1\downbow | \voiceTwo d4\downbow fis4-3\downbow a,4\downbow_\markup { \tiny \italic "ap." } | s2. | s2. | s2. | \voiceTwo d4-3\downbow_\markup { \tiny \italic "ap." } d4\downbow d4\downbow | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        << \new TabVoice { s8 <a\2>8 <g'\1>8 <g'\1>8 <a\2>8 <fis'\1>8 | s8 <c'\2>8 <e'\1>8 <g'\1>8 <c'\2>8 <e'\1>8 | s8 <b\2>8 <e'\1>8 <a'\1>8 <b\2>8 <g'\1>8 | s8 <a\2>8 <fis'\1>8 <a'\1>8 <fis'\1>8 <c'\2>8 | s8 <b\2>8 <g'\1>8 <a'\1>8 <g'\1>8 <fis'\1>8 | s8 <a\2>8 <g'\1>8 <e'\1>8 <b\2>8 <e'\1>8 | s8 <c'\2>8 <e'\1>8 <fis'\1>8 <c'\2>8 <a'\1>8 | <g\3>8 <a\2>8 <g'\1>8 <b,\4 d\3 b\2 g'\1>4. | <b'\1>4 <a'\1>4 <g'\1>4 | <a'\1>4 <g'\1>4 <fis'\1>4 | <fis'\1>4 <g'\1>4 <fis'\1>4 | <e'\1>4 <b\2>4 <g'\1>4 | <c\4>8 <e\3>8 <c'\2>8 <e\3>8 <e'\1>8 <c'\2>8 | <b,\4>8 <d\3>8 <b\2>8 <d\3>8 <g'\1>8 <b\2>8 | <a,\4>8 <e\3>8 <c'\2>8 <d\3>8 <c'\2>8 <fis'\1>8 | <g\3>4 <b\2>8 <d\3>4 <fis\3>8 | s8 <d'\2>8 <b'\1>8 <d''\1>8 <e'\2>8 <b'\1>8 | s8 <e'\2>8 <c''\1>8 <b'\1>8 <e'\2>8 <a'\1>8 | s8 <c'\2>8 <a'\1>8 <fis'\1>8 <c'\2>8 <e'\1>8 | <g\3>8 <b\2>8 <g'\1>8 <b'\1>4 <g'\1>8 | <c\4 e\3 c'\2 g'\1>4 <c\4 dis\3 c'\2 g'\1>4 <b,\4 d\3 b\2 g'\1>4 | <d\3>8 <b\2>8 <g'\1>8 <d\3>8 <c'\2>8 <fis'\1>8 | s8 <a\2>8 <g'\1>8 <b'\1>8 <e'\2>8 <d''\1>8 | <d\4 g\3 d'\2 b'\1>4. <d'\harmonic\3>4. | \bar "|." } \new TabVoice { <d\4>4 <d\3>4 <g\3>4 | <c\4>4 <e\3>4 <g\3>4 | <a,\4>4 <e\3>4 <g\3>4 | <d\3>4 <fis\3>4 <a,\4>4 | <g\3>4 <b,\4>4 <fis\3>4 | <e\3>4 <d\3>4 <b,\4>4 | <c\4>4 <d\3>4 <fis\3>4 | s2. | <e\4>4. <g\3>4. | <a,\4>4. <e\3>4. | <b,\4>4. <dis\3>4. | <e\3>4. <d\3>4. | s2. | s2. | s2. | s2. | <d\4>4 <d\3>4 <g\3>4 | <g\3>4 <e\4>4 <g\3>4 | <d\3>4 <fis\3>4 <a,\4>4 | s2. | s2. | s2. | <d\4>4 <d\3>4 <d\3>4 | s2. | } >>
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
