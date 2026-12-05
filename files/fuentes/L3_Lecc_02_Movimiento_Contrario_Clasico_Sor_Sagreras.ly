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
      instrumentName = \markup { \bold \normalsize "2" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 74
        \key d \major
        \time 3/4
        << \new Voice { \voiceOne a'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "D" } g'8-2_\markup { \italic \bold "a↑" } fis'8-1_\markup { \italic \bold "a↑" } a'4-4_\markup { \italic \bold "c↑" } | \voiceOne g'4-2_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "G/B → A7" } e'4_\markup { \italic \bold "a↑" } g'4-2_\markup { \italic \bold "c↑>" } | \voiceOne fis'4-1_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "D → D7/C → G/B" } fis'8-1_\markup { \italic \bold "a↑" } a'8-4_\markup { \italic \bold "c↑" } g'4-2_\markup { \italic \bold "a↑>" } | \voiceOne e'4_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "A7" } fis'8-2_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "m↑" } cis'4-3_\markup { \italic \bold "m↑>" } | \break \voiceOne a'4-4_\markup { \italic \bold "c↑>" }^\markup { \sans \bold \small "D → D7/C" } g'8-2_\markup { \italic \bold "a↑" } e'8_\markup { \italic \bold "a↑" } fis'4-1_\markup { \italic \bold "a↑" } | \voiceOne g'4-2_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "G/B → Em" } b'4-4_\markup { \italic \bold "c↑>" } g'4-2_\markup { \italic \bold "a↑" } | \voiceOne fis'8-1_\markup { \italic \bold "a↑" }^\markup { \sans \bold \small "A7" } e'8_\markup { \italic \bold "a↑" } d'4-4_\markup { \italic \bold "m↑" } g'4-3_\markup { \italic \bold "c↑>" } | \voiceOne fis'4-1_\markup { \italic \bold "a↑>" }^\markup { \sans \bold \small "D" } <d' fis'>2_\markup { \tiny \italic \bold "m+a↑" } | \bar "|." } \new Voice { \voiceTwo d4\downbow e4-1\downbow fis4-3\downbow | \voiceTwo b,4-1\downbow_\markup { \tiny \italic "ap." } cis4-3\downbow_\markup { \tiny \italic "ap." } a,4\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow c4-2\downbow_\markup { \tiny \italic "ap." } b,4-1\downbow_\markup { \tiny \italic "ap." } | \voiceTwo cis4-3\downbow_\markup { \tiny \italic "ap." } d4\downbow a,4\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow e4-1\downbow c4-2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo b,4-1\downbow_\markup { \tiny \italic "ap." } g4-2\downbow e4-1\downbow | \voiceTwo a,4\downbow_\markup { \tiny \italic "ap." } b,4-1\downbow_\markup { \tiny \italic "ap." } cis4-2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow d2\downbow | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <a'\1>4 <g'\1>8 <fis'\1>8 <a'\1>4 | <g'\1>4 <e'\1>4 <g'\1>4 | <fis'\1>4 <fis'\1>8 <a'\1>8 <g'\1>4 | <e'\1>4 <fis'\1>8 <e'\1>8 <cis'\2>4 | <a'\1>4 <g'\1>8 <e'\1>8 <fis'\1>4 | <g'\1>4 <b'\1>4 <g'\1>4 | <fis'\1>8 <e'\1>8 <d'\2>4 <g'\1>4 | <fis'\1>4 <d'\2 fis'\1>2 | \bar "|." } \new TabVoice { <d\3>4 <e\3>4 <fis\3>4 | <b,\4>4 <cis\4>4 <a,\4>4 | <d\3>4 <c\4>4 <b,\4>4 | <cis\4>4 <d\3>4 <a,\4>4 | <d\3>4 <e\3>4 <c\4>4 | <b,\4>4 <g\3>4 <e\3>4 | <a,\4>4 <b,\4>4 <cis\4>4 | <d\3>4 <d\3>2 | } >>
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
