\version "2.24.4"
#(set-global-staff-size 15.6)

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
      instrumentName = \markup { \bold \normalsize "25" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 74
        \key e \minor
        \time 3/4
        << \new Voice { \mark \markup { \box \bold \small "A (Menor)" } \voiceOne r8^\markup { \sans \bold \small "Em" } b8-2_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } g'8-3_\markup { \italic \bold "c↑" } b'4-4_\markup { \italic \bold "c↑>" } | \voiceOne a'8-2_\markup { \italic \bold "c↑" }(^\markup { \tiny \bold "Mord." }^\markup { \sans \bold \small "Am" } b'16-4 a'16)-2 g'4-1_\markup { \italic \bold "a↑" } e'4_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "B7" } bes8-2_\markup { \italic \bold "m↑" } b8-3_\markup { \italic \bold "m↑" } fis'8-4_\markup { \italic \bold "a↑" } g'4-4_\markup { \italic \bold "c↑>" } | \voiceOne fis'8-1_\markup { \italic \bold "a↑" }(^\markup { \tiny \bold "P.O." }^\markup { \sans \bold \small "Em" } e'8) b4-2_\markup { \italic \bold "m↑" } e'4_\markup { \italic \bold "a↑" } | \break \voiceOne gis'4-3\turn^\markup { \sans \bold \small "E7 → Am" } a'4-4_\markup { \italic \bold "c↑>" } g'4-2_\markup { \italic \bold "a↑" } | \voiceOne fis'4-1_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "D7 → G" } a'8-4_\markup { \italic \bold "c↑>" } g'8-2_\markup { \italic \bold "a↑" } b'4-4_\markup { \italic \bold "c↑>" } | \voiceOne fis'4-1\trill^\markup { \sans \bold \small "F#7 → B7" } a4_\markup { \italic \bold "m↑" } fis'4-2_\markup { \italic \bold "a↑>" } | \key e \major \mark \markup { \box \bold \small "Picardía" } \voiceOne gis'4-3_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "E (Luz Mayor)" } <b gis'>2_\markup { \tiny \italic \bold "m+a↑" } | \bar "|." } \new Voice { \voiceTwo e2-1\downbow g4-2\downbow | \voiceTwo a,2.\downbow_\markup { \tiny \italic "ap." } | \voiceTwo b,2-1\downbow_\markup { \tiny \italic "ap." } dis4-1\downbow | \voiceTwo e2-1\downbow b,4-1\downbow_\markup { \tiny \italic "ap." } | \voiceTwo e4-1\downbow a,2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow g2-3\downbow | \voiceTwo fis4-3\downbow b,2-1\downbow_\markup { \tiny \italic "ap." } | \key e \major \voiceTwo b,4-1\downbow_\markup { \tiny \italic "ap." } e2-1\downbow | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <b\2>8 <e'\1>8 <g'\1>8 <b'\1>4 | <a'\1>8( <b'\1>16 <a'\1>16) <g'\1>4 <e'\1>4 | s8 <bes\2>8 <b\2>8 <fis'\1>8 <g'\1>4 | <fis'\1>8( <e'\1>8) <b\2>4 <e'\1>4 | <gis'\1>4 <a'\1>4 <g'\1>4 | <fis'\1>4 <a'\1>8 <g'\1>8 <b'\1>4 | <fis'\1>4 <a\2>4 <fis'\1>4 | <gis'\1>4 <b\2 gis'\1>2 | \bar "|." } \new TabVoice { <e\3>2 <g\3>4 | <a,\4>2. | <b,\4>2 <dis\3>4 | <e\3>2 <b,\4>4 | <e\3>4 <a,\4>2 | <d\3>4 <g\3>2 | <fis\3>4 <b,\4>2 | <b,\4>4 <e\3>2 | } >>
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
