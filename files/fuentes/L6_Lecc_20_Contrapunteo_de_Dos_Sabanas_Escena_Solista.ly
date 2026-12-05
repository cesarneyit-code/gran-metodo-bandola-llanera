\version "2.24.4"
#(set-global-staff-size 15.4)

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
      instrumentName = \markup { \bold \normalsize "20" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4. = 80
        \key d \major
        \time 6/8
        \mark \markup { \box \bold \small "I. Llamado" } d8\downbow^\markup { \sans \bold \small "D" } d''4-4_\markup { \italic \bold "c↑>" } cis''8-3\downbow b'8-1\upbow d''8-4\downbow-> | b'8-3\downbow^\markup { \sans \bold \small "G → A7" } a'8-1\upbow g'8^\markup { \tiny \bold "-1" }\downbow e'8\upbow cis'4-3\downbow^\markup { \tiny \italic "ap." } | \mark \markup { \box \bold \small "II. Segundeo" } d8\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "D → D7" } fis'8-1_\markup { \italic \bold "a↑!" } a8_\markup { \italic \bold "m↑" } fis8-3\downbow^\markup { \tiny \italic "ap." } a'8-4_\markup { \italic \bold "a↑!" } c'8-2_\markup { \italic \bold "m↑" } | g8-4\downbow^\markup { \tiny \italic "ap." }^\markup { \sans \bold \small "G → A7" } g'8-2_\markup { \italic \bold "a↑!" } a8_\markup { \italic \bold "m↑" } a,8\downbow^\markup { \tiny \italic "ap." } cis'8-3_\markup { \italic \bold "m↑!" } e'8_\markup { \italic \bold "c↑" } | \break \mark \markup { \box \bold \small "III. Bordoneo" } d8\downbow^\markup { \sans \bold \small "D → Bm" } fis8-3\upbow d8-4\downbow b,4.-1\downbow^\markup { \tiny \italic "ap." } | e8-1\downbow^\markup { \sans \bold \small "Em → A7" } g8-4\upbow a,8\downbow cis8-3\upbow a,4\downbow^\markup { \tiny \italic "ap." } | \mark \markup { \box \bold \small "IV. Hemiola y Corte" } <d' b'>4_\markup { \tiny \italic \bold "P+a↑" }^\markup { \sans \bold \small "D → G → A7" } <e' cis''>4_\markup { \tiny \italic \bold "P+a↑" } <cis' a'>4_\markup { \tiny \italic \bold "P+a↑" } | d''8-4\downbow->^\markup { \sans \bold \small "D" } fis'8-3\upbow a8-1\downbow <a fis' d''>4._\markup { \halign #0.55 \tiny \italic \bold "P+m+a" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 6/8
        <d\3>8 <d''\1>4 <cis''\1>8 <b'\1>8 <d''\1>8 | <b'\1>8 <a'\1>8 <g'\1>8 <e'\1>8 <cis'\2>4 | <d\3>8 <fis'\1>8 <a\2>8 <fis\3>8 <a'\1>8 <c'\2>8 | <g\3>8 <g'\1>8 <a\2>8 <a,\4>8 <cis'\2>8 <e'\1>8 | <d\3>8 <fis\3>8 <d\4>8 <b,\4>4. | <e\3>8 <g\3>8 <a,\4>8 <cis\4>8 <a,\4>4 | <d'\2 b'\1>4 <e'\2 cis''\1>4 <cis'\2 a'\1>4 | <d''\1>8 <fis'\2>8 <a\3>8 <a\3 fis'\2 d''\1>4. | \bar "|."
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
