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
      instrumentName = \markup { \bold \normalsize "24" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key a \major
        \time 3/4
        a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } <b gis'>4_\markup { \tiny \italic \bold "P+a↑" }\glissando <cis' a'>4_\markup { \tiny \italic \bold "P+a↑" } | <d' b'>8_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D → A" }\glissando <e' cis''>8_\markup { \tiny \italic \bold "P+a↑" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" } <cis' a'>4_\markup { \tiny \italic \bold "P+a↑" } | b,4-1\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "E7" } <b gis'>4_\markup { \tiny \italic \bold "P+a↑" } <a fis'>4_\markup { \tiny \italic \bold "P+a↑" } | <e e'>4_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "A" }\glissando <gis gis'>2_\markup { \tiny \italic \bold "P+c↑" } | \break <fis fis'>4_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "F#m → Bm" } b,8-1\downbow fis8-3\upbow <d fis'>4_\markup { \tiny \italic \bold "P+c↑" } | <e gis'>4_\markup { \tiny \italic \bold "P+c↑" }^\markup { \sans \bold \small "E7" } fis'8-1\downbow(^\markup { \tiny \bold "P.O." } e'8) d'4-4\downbow^\markup { \tiny \italic "ap." } | <cis' a'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "A → D → E7" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" } <b gis'>4_\markup { \tiny \italic \bold "P+a↑" } | a,4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "A" } <a, e cis' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 3/4
        <a,\4>4 <b\2 gis'\1>4\glissando <cis'\2 a'\1>4 | <d'\2 b'\1>8\glissando <e'\2 cis''\1>8 <d'\2 b'\1>4 <cis'\2 a'\1>4 | <b,\4>4 <b\2 gis'\1>4 <a\2 fis'\1>4 | <e\3 e'\1>4\glissando <gis\3 gis'\1>2 | <fis\3 fis'\1>4 <b,\4>8 <fis\3>8 <d\3 fis'\1>4 | <e\3 gis'\1>4 <fis'\1>8( <e'\1>8) <d'\2>4 | <cis'\2 a'\1>4 <d'\2 b'\1>4 <b\2 gis'\1>4 | <a,\4>4 <a,\4 e\3 cis'\2 a'\1>2 | \bar "|."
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
