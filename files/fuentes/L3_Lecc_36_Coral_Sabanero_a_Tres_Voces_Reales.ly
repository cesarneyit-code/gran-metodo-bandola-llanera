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
      instrumentName = \markup { \bold \normalsize "36" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 64
        \key d \major
        \time 3/4
        << \new Voice { \voiceOne <a fis'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "D → G" } <b g'>4_\markup { \tiny \italic \bold "m+a↑" } <d' a'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <cis' g'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "A7 → D" } <cis' e'>4_\markup { \tiny \italic \bold "m+a↑" } <a fis'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <b fis'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "Bm → Em" } <b a'>4_\markup { \tiny \italic \bold "m+a↑" } <b g'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <d' g'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "A7" } <cis' e'>2_\markup { \tiny \italic \bold "m+a↑" } | \break \voiceOne <d' a'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "D → D7" } <c' fis'>2_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <b g'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "G → E7" } <b gis'>2_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <a fis'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "D/A → A7" } <cis' g'>4_\markup { \tiny \italic \bold "m+a↑" } <cis' e'>4_\markup { \tiny \italic \bold "m+a↑" } | \voiceOne <a fis'>4_\markup { \tiny \italic \bold "m+a↑" }^\markup { \sans \bold \small "D" } <d' fis'>2_\markup { \tiny \italic \bold "m+a↑" } | \bar "|." } \new Voice { \voiceTwo d4\downbow g4-4\downbow fis4-2\downbow | \voiceTwo a,4\downbow_\markup { \tiny \italic "ap." } cis4-2\downbow_\markup { \tiny \italic "ap." } d4\downbow | \voiceTwo b,2-1\downbow_\markup { \tiny \italic "ap." } e4-1\downbow | \voiceTwo a,4\downbow_\markup { \tiny \italic "ap." } a,2\downbow_\markup { \tiny \italic "ap." } | \voiceTwo fis4-2\downbow fis2-3\downbow | \voiceTwo g4-4\downbow b,2-1\downbow_\markup { \tiny \italic "ap." } | \voiceTwo a,2\downbow_\markup { \tiny \italic "ap." } a,4\downbow_\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow d2\downbow | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <a\2 fis'\1>4 <b\2 g'\1>4 <d'\2 a'\1>4 | <cis'\2 g'\1>4 <cis'\2 e'\1>4 <a\2 fis'\1>4 | <b\2 fis'\1>4 <b\2 a'\1>4 <b\2 g'\1>4 | <d'\2 g'\1>4 <cis'\2 e'\1>2 | <d'\2 a'\1>4 <c'\2 fis'\1>2 | <b\2 g'\1>4 <b\2 gis'\1>2 | <a\2 fis'\1>4 <cis'\2 g'\1>4 <cis'\2 e'\1>4 | <a\2 fis'\1>4 <d'\2 fis'\1>2 | \bar "|." } \new TabVoice { <d\3>4 <g\3>4 <fis\3>4 | <a,\4>4 <cis\4>4 <d\3>4 | <b,\4>2 <e\3>4 | <a,\4>4 <a,\4>2 | <fis\3>4 <fis\3>2 | <g\3>4 <b,\4>2 | <a,\4>2 <a,\4>4 | <d\3>4 <d\3>2 | } >>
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
