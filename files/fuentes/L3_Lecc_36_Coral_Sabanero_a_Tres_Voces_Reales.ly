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
        << \new Voice { \voiceOne <a fis'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D → G" } <b g'>4_\markup { \tiny \italic \bold "P+a↑" } <d' a'>4_\markup { \tiny \italic \bold "P+a↑" } | \voiceOne <cis' g'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "A7 → D" } <cis' e'>4_\markup { \tiny \italic \bold "P+a↑" } <d' fis'>4_\markup { \tiny \italic \bold "P+a↑" } | \voiceOne <b fis'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "Bm → Em" } <b a'>4_\markup { \tiny \italic \bold "P+a↑" } <a g'>4_\markup { \tiny \italic \bold "P+a↑" } | \voiceOne <b fis'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "A7" } <cis' e'>2_\markup { \tiny \italic \bold "P+a↑" } | \break \voiceOne <d' a'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D → D7" } <c' fis'>2_\markup { \tiny \italic \bold "P+a↑" } | \voiceOne <a g'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "G → E7" } <b gis'>2_\markup { \tiny \italic \bold "P+a↑" } | \voiceOne <a fis'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D/A → A7" } <cis' g'>4_\markup { \tiny \italic \bold "P+a↑" } <cis' e'>4_\markup { \tiny \italic \bold "P+a↑" } | \voiceOne <d' fis'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D" } <a fis'>2_\markup { \tiny \italic \bold "P+a↑" } | \bar "|." } \new Voice { \voiceTwo d4\downbow^\markup { \tiny \italic "ap." } g4-4\downbow^\markup { \tiny \italic "ap." } fis4-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,4\downbow^\markup { \tiny \italic "ap." } cis4-3\downbow^\markup { \tiny \italic "ap." } d4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo b,2-1\downbow^\markup { \tiny \italic "ap." } e4-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,4\downbow^\markup { \tiny \italic "ap." } a,2\downbow^\markup { \tiny \italic "ap." } | \voiceTwo fis4-2\downbow^\markup { \tiny \italic "ap." } fis2-3\downbow^\markup { \tiny \italic "ap." } | \voiceTwo g4-4\downbow^\markup { \tiny \italic "ap." } b,2-1\downbow^\markup { \tiny \italic "ap." } | \voiceTwo a,2\downbow^\markup { \tiny \italic "ap." } a,4\downbow^\markup { \tiny \italic "ap." } | \voiceTwo d4\downbow^\markup { \tiny \italic "ap." } d2\downbow^\markup { \tiny \italic "ap." } | } >>
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        << \new TabVoice { <a\2 fis'\1>4 <b\2 g'\1>4 <d'\2 a'\1>4 | <cis'\2 g'\1>4 <cis'\2 e'\1>4 <d'\2 fis'\1>4 | <b\2 fis'\1>4 <b\2 a'\1>4 <a\2 g'\1>4 | <b\2 fis'\1>4 <cis'\2 e'\1>2 | <d'\2 a'\1>4 <c'\2 fis'\1>2 | <a\2 g'\1>4 <b\2 gis'\1>2 | <a\2 fis'\1>4 <cis'\2 g'\1>4 <cis'\2 e'\1>4 | <d'\2 fis'\1>4 <a\2 fis'\1>2 | \bar "|." } \new TabVoice { <d\3>4 <g\3>4 <fis\3>4 | <a,\4>4 <cis\4>4 <d\3>4 | <b,\4>2 <e\3>4 | <a,\4>4 <a,\4>2 | <fis\3>4 <fis\3>2 | <g\3>4 <b,\4>2 | <a,\4>2 <a,\4>4 | <d\3>4 <d\3>2 | } >>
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
