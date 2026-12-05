\version "2.24.4"
#(set-global-staff-size 17.6)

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
        \tempo 4 = 76
        \key d \major
        \time 3/4
        b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Bm (CII completa)" } <b, fis d' fis'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } <fis d' fis'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | d4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/D (CV completa)" } <d g d' b'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } <g d' b'>4_\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "Em7 (CII)" } <b, e b g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } fis'4-1_\markup { \italic \bold "c↑" } | cis4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7/C# (Pos. IV)" } <cis g cis' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } r4 | \break d4-2\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D (Pos. IV-V)" } <d fis d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } b'4-4_\markup { \italic \bold "c↑" } | d4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G/D (CV)" } <d g d' b'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } a'4-1_\markup { \italic \bold "c↑" } | cis4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A7/C# (Pos. IV)" } <cis g cis' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } g'4-1_\markup { \italic \bold "c↑" } | d4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <b,\4>4 <b,\4 fis\3 d'\2 fis'\1>4 <fis\3 d'\2 fis'\1>4 | <d\4>4 <d\4 g\3 d'\2 b'\1>4 <g\3 d'\2 b'\1>4 | <b,\4>4 <b,\4 e\3 b\2 g'\1>4 <fis'\1>4 | <cis\4>4 <cis\4 g\3 cis'\2 a'\1>4 s4 | <d\4>4 <d\4 fis\3 d'\2 a'\1>4 <b'\1>4 | <d\4>4 <d\4 g\3 d'\2 b'\1>4 <a'\1>4 | <cis\4>4 <cis\4 g\3 cis'\2 a'\1>4 <g'\1>4 | <d\3>4 <d\4 fis\3 d'\2 a'\1>2 | \bar "|."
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
