\version "2.24.4"
#(set-global-staff-size 16.0)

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
      instrumentName = \markup { \bold \normalsize "13" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 80
        \key d \major
        \time 6/8
        << \new Voice { \oneVoice r8^\markup { \sans \bold \small "D (Coplero 1ª)" } a'8-1_\markup { \italic \bold "c↑>" } cis''8-4\downbow b'8-2\upbow a'4-1\downbow-> | \oneVoice d8-4\downbow^\markup { \sans \bold \small "G → A7 (Bordón 4ª)" } g8-4\upbow fis8-3\downbow cis8-3\upbow a,4\downbow^\markup { \tiny \italic "ap." } | \oneVoice r8^\markup { \sans \bold \small "D (Coplero)" } d''8-4_\markup { \italic \bold "c↑>" } cis''8-3\downbow b'8-1\upbow fis'4-3\downbow^\markup { \tiny \italic "ap." } | \oneVoice a,8\downbow^\markup { \sans \bold \small "A7 → D (Bordón)" } b,8-1\upbow cis8-3\downbow d4.\downbow^\markup { \tiny \italic "ap." } | \break \voiceOne r8^\markup { \sans \bold \small "Bm (Juntos!)" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } fis'4-1_\markup { \italic \bold "a↑" } b8-1_\markup { \italic \bold "m↑" } | \voiceOne r8^\markup { \sans \bold \small "Em → A7" } g'8-2_\markup { \italic \bold "c↑>" } e'8_\markup { \italic \bold "a↑" } cis'4-3_\markup { \italic \bold "m↑>" } e'8_\markup { \italic \bold "a↑" } | \oneVoice fis'8-1\downbow^\markup { \sans \bold \small "D → G → A7" } a'8-4\upbow g'8-2\downbow a,8\downbow cis8-3\upbow e8-1\downbow | \oneVoice d8\downbow^\markup { \sans \bold \small "D" } d'8-4_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } <d fis d' a'>4._\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|." } \new Voice { s2. | s2. | s2. | s2. | \voiceTwo b,4.-1\downbow_\markup { \tiny \italic "ap." } fis4.-3\downbow_\markup { \tiny \italic "ap." } | \voiceTwo e4.-1\downbow_\markup { \tiny \italic "ap." } a,4.\downbow_\markup { \tiny \italic "ap." } | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        << \new TabVoice { s8 <a'\1>8 <cis''\1>8 <b'\1>8 <a'\1>4 | <d\4>8 <g\3>8 <fis\3>8 <cis\4>8 <a,\4>4 | s8 <d''\1>8 <cis''\1>8 <b'\1>8 <fis'\2>4 | <a,\4>8 <b,\4>8 <cis\4>8 <d\3>4. | s8 <fis'\1>8 <a'\1>8 <fis'\1>4 <b\2>8 | s8 <g'\1>8 <e'\1>8 <cis'\2>4 <e'\1>8 | <fis'\1>8 <a'\1>8 <g'\1>8 <a,\4>8 <cis\4>8 <e\3>8 | <d\3>8 <d'\2>8 <fis'\1>8 <d\4 fis\3 d'\2 a'\1>4. | \bar "|." } \new TabVoice { s2. | s2. | s2. | s2. | <b,\4>4. <fis\3>4. | <e\3>4. <a,\4>4. | s2. | s2. | } >>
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
