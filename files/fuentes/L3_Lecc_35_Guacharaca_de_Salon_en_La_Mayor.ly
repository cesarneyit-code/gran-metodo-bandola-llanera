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
      instrumentName = \markup { \bold \normalsize "35" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 84
        \key a \major
        \time 3/4
        << \new Voice { \voiceOne r8^\markup { \sans \bold \small "A" } a'8-4_\markup { \italic \bold "c↑>" } gis'8-3_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "c↑>" } | \voiceOne r8^\markup { \sans \bold \small "E7" } gis'8-3_\markup { \italic \bold "c↑>" } fis'8-1_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "a↑" } d'4-4_\markup { \italic \bold "m↑>" } | \oneVoice b,8-1\downbow^\markup { \sans \bold \small "E7" } cis8-3\upbow e8-1\downbow b8-1\upbow gis'4-3\downbow-> | \oneVoice a'4-4\downbow->^\markup { \sans \bold \small "A" } <a, e cis' a'>4\downbow^\markup { \tiny \bold "0°/90°" } a,4\downbow^\markup { \tiny \italic "ap." } | \break \oneVoice a,8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A → A7" } a'8-4_\markup { \italic \bold "c↑>" } cis'8-3_\markup { \italic \bold "m↑" } g'8-2_\markup { \italic \bold "a↑>" } cis'4-3_\markup { \italic \bold "m↑" } | \oneVoice <d a fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" }^\markup { \sans \bold \small "D → B7" } a'4-4_\markup { \italic \bold "c↑>" } <b, dis b fis'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \oneVoice \tuplet 3/2 { gis'8-3\downbow^\markup { \sans \bold \small "E7" } fis'8-1\upbow e'8\downbow } cis'4-3\downbow b4-1\downbow^\markup { \tiny \italic "ap." } | \oneVoice a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } <a, e cis' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|." } \new Voice { \voiceTwo a,2\downbow_\markup { \tiny \italic "ap." } e4-1\downbow | \voiceTwo b,2-1\downbow_\markup { \tiny \italic "ap." } e4-1\downbow | s2. | s2. | s2. | s2. | s2. | s2. | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <a'\1>8 <gis'\1>8 <fis'\1>8 <a'\1>4 | s8 <gis'\1>8 <fis'\1>8 <e'\1>8 <d'\2>4 | <b,\4>8 <cis\4>8 <e\3>8 <b\2>8 <gis'\1>4 | <a'\1>4 <a,\4 e\3 cis'\2 a'\1>4 <a,\4>4 | <a,\4>8 <a'\1>8 <cis'\2>8 <g'\1>8 <cis'\2>4 | <d\3 a\2 fis'\1>4 <a'\1>4 <b,\4 dis\3 b\2 fis'\1>4 | \tuplet 3/2 { <gis'\1>8 <fis'\1>8 <e'\1>8 } <cis'\2>4 <b\2>4 | <a,\4>4 <a,\4 e\3 cis'\2 a'\1>2 | \bar "|." } \new TabVoice { <a,\4>2 <e\3>4 | <b,\4>2 <e\3>4 | s2. | s2. | s2. | s2. | s2. | s2. | } >>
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
