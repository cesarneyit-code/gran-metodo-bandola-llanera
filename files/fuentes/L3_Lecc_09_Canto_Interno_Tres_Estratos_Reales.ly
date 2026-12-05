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
      instrumentName = \markup { \bold \normalsize "9" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 64
        \key e \minor
        \time 6/8
        << \new Voice { \voiceOne r8^\markup { \sans \bold \small "Em" } b8-1_\markup { \italic \bold "m↑>" } e'8_\markup { \italic \bold "c↑" } d'4-4_\markup { \italic \bold "m↑>" } e'8_\markup { \italic \bold "c↑" } | \voiceOne r8^\markup { \sans \bold \small "Am" } c'8-2_\markup { \italic \bold "m↑>" } e'8_\markup { \italic \bold "c↑" } b4-1_\markup { \italic \bold "m↑>" } e'8_\markup { \italic \bold "c↑" } | \voiceOne r8^\markup { \sans \bold \small "B7" } b8-2_\markup { \italic \bold "m↑>" } fis'8-3_\markup { \italic \bold "c↑" } bes4-1_\markup { \italic \bold "m↑>" } fis'8-3_\markup { \italic \bold "c↑" } | \voiceOne r8^\markup { \sans \bold \small "Em" } b8-1_\markup { \italic \bold "m↑>" } e'8_\markup { \italic \bold "c↑" } b4.-1_\markup { \italic \bold "m↑>" } | \break \voiceOne r8^\markup { \sans \bold \small "G → D7" } d'8-4_\markup { \italic \bold "m↑>" } g'8-2_\markup { \italic \bold "c↑" } c'4-2_\markup { \italic \bold "m↑>" } fis'8-1_\markup { \italic \bold "c↑" } | \voiceOne r8^\markup { \sans \bold \small "C → B7" } c'8-2_\markup { \italic \bold "m↑>" } e'8_\markup { \italic \bold "c↑" } b4-2_\markup { \italic \bold "m↑>" } fis'8-3_\markup { \italic \bold "c↑" } | \voiceOne r8^\markup { \sans \bold \small "Am → B7" } c'8-2_\markup { \italic \bold "m↑>" } e'8_\markup { \italic \bold "c↑" } dis'4-4_\markup { \italic \bold "m↑>" } fis'8-1_\markup { \italic \bold "c↑" } | \voiceOne b4-1_\markup { \italic \bold "m↑>" }^\markup { \sans \bold \small "Em" } e'8_\markup { \italic \bold "c↑" } <b g'>4._\markup { \tiny \italic \bold "P+a↑" } | \bar "|." } \new Voice { \voiceTwo e4.-1\downbow^\markup { \tiny \italic "ap." } e4.-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,4.\downbow^\markup { \tiny \italic "ap." } a,4.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo b,4.-2\downbow^\markup { \tiny \italic "ap." } dis4.-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo e4.-1\downbow^\markup { \tiny \italic "ap." } b,4.-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo g4.-4\downbow^\markup { \tiny \italic "ap." } d4.\downbow^\markup { \tiny \italic "ap." } | \voiceTwo c4.-2\downbow^\markup { \tiny \italic "ap." } b,4.-2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,4.\downbow^\markup { \tiny \italic "ap." } fis4.-2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo e4.-1\downbow^\markup { \tiny \italic "ap." } e4.-1\downbow^\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        << \new TabVoice { s8 <b\2>8 <e'\1>8 <d'\2>4 <e'\1>8 | s8 <c'\2>8 <e'\1>8 <b\2>4 <e'\1>8 | s8 <b\2>8 <fis'\1>8 <bes\2>4 <fis'\1>8 | s8 <b\2>8 <e'\1>8 <b\2>4. | s8 <d'\2>8 <g'\1>8 <c'\2>4 <fis'\1>8 | s8 <c'\2>8 <e'\1>8 <b\2>4 <fis'\1>8 | s8 <c'\2>8 <e'\1>8 <dis'\2>4 <fis'\1>8 | <b\2>4 <e'\1>8 <b\2 g'\1>4. | \bar "|." } \new TabVoice { <e\3>4. <e\3>4. | <a,\4>4. <a,\4>4. | <b,\4>4. <dis\3>4. | <e\3>4. <b,\4>4. | <g\3>4. <d\3>4. | <c\4>4. <b,\4>4. | <a,\4>4. <fis\3>4. | <e\3>4. <e\3>4. | } >>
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
