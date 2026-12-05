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
      instrumentName = \markup { \bold \normalsize "4" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 76
        \key e \minor
        \time 3/4
        e'8-1\downbow^\markup { \circle \tiny \bold "2" }^\markup { \sans \bold \small "Em (Campanella)" } e'8_\markup { \italic \bold "c↑" } fis'8-3\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "c↑" } g'8-4\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "c↑" } | a'8-4\downbow^\markup { \circle \tiny \bold "2" }^\markup { \sans \bold \small "Am" } e'8_\markup { \italic \bold "c↑" } g'8-2\downbow^\markup { \circle \tiny \bold "2" } e'8_\markup { \italic \bold "c↑" } e'4-1\downbow^\markup { \tiny \italic "ap." } | <b b'>4_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "B7" } <bes bes'>4_\markup { \tiny \italic \bold "P+c↑" } <b b'>4_\markup { \tiny \italic \bold "P+c↑" } | <g g'>8_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "Em" } <fis fis'>8_\markup { \tiny \italic \bold "P+c↑" } <e e'>2_\markup { \tiny \italic \bold "P+c↑" } | \break <g g'>4_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "G → D7" }\glissando <b b'>4_\markup { \tiny \italic \bold "P+c↑" } <a a'>4_\markup { \tiny \italic \bold "P+c↑" } | <g g'>4_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "C → B7" } <fis fis'>4_\markup { \tiny \italic \bold "P+c↑" } b,4-1\downbow^\markup { \tiny \italic "ap." } | c'8-2\downbow^\markup { \circle \tiny \bold "2" }^\markup { \sans \bold \small "Am → B7" } e'8_\markup { \italic \bold "c↑" } dis'8-4\downbow^\markup { \circle \tiny \bold "2" } fis'8-1_\markup { \italic \bold "c↑" } b'4-4_\markup { \italic \bold "c↑>" } | <e''\harmonic>4^\markup { \tiny \italic \bold "Arm. XII" }^\markup { \sans \bold \small "Em" } <b, e a e'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <e'\2>8 <e'\1>8 <fis'\2>8 <e'\1>8 <g'\2>8 <e'\1>8 | <a'\2>8 <e'\1>8 <g'\2>8 <e'\1>8 <e'\2>4 | <b\3 b'\1>4 <bes\3 bes'\1>4 <b\3 b'\1>4 | <g\3 g'\1>8 <fis\3 fis'\1>8 <e\3 e'\1>2 | <g\3 g'\1>4\glissando <b\3 b'\1>4 <a\3 a'\1>4 | <g\3 g'\1>4 <fis\3 fis'\1>4 <b,\4>4 | <c'\2>8 <e'\1>8 <dis'\2>8 <fis'\1>8 <b'\1>4 | <e''\harmonic\1>4 <b,\4 e\3 a\2 e'\1>2 | \bar "|."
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
