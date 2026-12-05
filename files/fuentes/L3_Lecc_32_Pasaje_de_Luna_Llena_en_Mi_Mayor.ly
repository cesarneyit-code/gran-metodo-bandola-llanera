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
      instrumentName = \markup { \bold \normalsize "32" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 74
        \key e \major
        \time 3/4
        << \new Voice { \voiceOne r8^\markup { \sans \bold \small "E" } b8-1_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } gis'8-3_\markup { \italic \bold "c↑>" } e'4_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "C#m" } cis'8-3_\markup { \italic \bold "m↑" } e'8_\markup { \italic \bold "a↑" } gis'8-3_\markup { \italic \bold "c↑>" } e'4_\markup { \italic \bold "a↑" } | \voiceOne r8^\markup { \sans \bold \small "F#m7" } a8_\markup { \italic \bold "m↑" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑>" } fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne e'4_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "B7" } dis'4-4_\markup { \italic \bold "m↑>" } b4-1_\markup { \italic \bold "m↑" } | \break \voiceOne r8^\markup { \sans \bold \small "E → E7" } e'8_\markup { \italic \bold "a↑" } gis'4-3_\markup { \italic \bold "c↑>" } e'4_\markup { \italic \bold "a↑" } | \voiceOne a'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "A → Am6" } gis'4-3_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "c↑>" } | \voiceOne gis'8-3\downbow^\markup { \sans \bold \small "E/B → B7" } e'8\upbow b4-1_\markup { \italic \bold "m↑" } fis'4-2_\markup { \italic \bold "a↑>" } | \voiceOne e'4_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "E (Arm. XII)" } <e''\harmonic>2^\markup { \tiny \italic \bold "Arm. XII" } | \bar "|." } \new Voice { \voiceTwo e2-1\downbow^\markup { \tiny \italic "ap." } b,4-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo cis2-3\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo fis2-3\downbow^\markup { \tiny \italic "ap." } cis4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo b,2-1\downbow^\markup { \tiny \italic "ap." } fis4-2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo e2-1\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,2\downbow^\markup { \tiny \italic "ap." } c'4-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo b,2-1\downbow^\markup { \tiny \italic "ap." } dis4-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo e4-1\downbow^\markup { \tiny \italic "ap." } e2-3\downbow^\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { s8 <b\2>8 <e'\1>8 <gis'\1>8 <e'\1>4 | s8 <cis'\2>8 <e'\1>8 <gis'\1>8 <e'\1>4 | s8 <a\2>8 <fis'\1>8 <a'\1>8 <fis'\1>4 | <e'\1>4 <dis'\2>4 <b\2>4 | s8 <e'\1>8 <gis'\1>4 <e'\1>4 | <a'\1>4 <gis'\1>4 <a'\1>4 | <gis'\1>8 <e'\1>8 <b\2>4 <fis'\1>4 | <e'\1>4 <e''\harmonic\1>2 | \bar "|." } \new TabVoice { <e\3>2 <b,\4>4 | <cis\4>2 <e\3>4 | <fis\3>2 <cis\4>4 | <b,\4>2 <fis\3>4 | <e\3>2 <d\3>4 | <a,\4>2 <c'\2>4 | <b,\4>2 <dis\3>4 | <e\3>4 <e\4>2 | } >>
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
