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
      instrumentName = \markup { \bold \normalsize "A.5" }
      shortInstrumentName = \markup { \bold \tiny "Bdla." }
    } <<
      \new Staff \with {
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \clef "treble_8"
        \tempo 4 = 72
        \key d \major
        \time 4/4
        <d fis d' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "D(Pos.IV) | G/D(CV) | A(Pos.IV) | Bm(CII)" } <d g d' b'>4 <cis a cis' a'>4 <b, fis d' fis'>4 | <b, e b g'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Em7(CII) | F#7(CII) | B7(Pos.I) | E7(Pos.II)" } <cis fis cis' fis'>4 <b, dis a fis'>4 <b, e b gis'>4 | \key d \minor <d a f' a'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Dm(CV) | Gm(CV) | C(Pos.III) | F(Pos.III)" } <d g d' bes'>4 <c g c' g'>4 <c f d' a'>4 | <d bes d' bes'>4_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Bb(CV) | Cm(CIII) | A7/C#(IV) | Dm(CV)" } <c g ees' g'>4 <cis g cis' a'>4 <d a f' a'>4 | \break <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Enlace Mayor: D → G/D → A7/C# → D" } <d g d' b'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <cis g cis' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } <d fis d' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <d a f' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" }^\markup { \sans \bold \small "Enlace Menor: Dm → Gm → A7 → Dm" } <d g d' bes'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | <cis g cis' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } <d a f' a'>2_\markup { \halign #0.65 \tiny \italic \bold "P-m-a-c" } | \bar "|."
      }
      \new TabStaff \with {
        stringTunings = #bandolaTuning
        tablatureFormat = #fret-number-tablature-format
        midiInstrument = "acoustic guitar (nylon)"
      } {
        \time 4/4
        <d\4 fis\3 d'\2 a'\1>4 <d\4 g\3 d'\2 b'\1>4 <cis\4 a\3 cis'\2 a'\1>4 <b,\4 fis\3 d'\2 fis'\1>4 | <b,\4 e\3 b\2 g'\1>4 <cis\4 fis\3 cis'\2 fis'\1>4 <b,\4 dis\3 a\2 fis'\1>4 <b,\4 e\3 b\2 gis'\1>4 | <d\4 a\3 f'\2 a'\1>4 <d\4 g\3 d'\2 bes'\1>4 <c\4 g\3 c'\2 g'\1>4 <c\4 f\3 d'\2 a'\1>4 | <d\4 bes\3 d'\2 bes'\1>4 <c\4 g\3 ees'\2 g'\1>4 <cis\4 g\3 cis'\2 a'\1>4 <d\4 a\3 f'\2 a'\1>4 | <d\4 fis\3 d'\2 a'\1>2 <d\4 g\3 d'\2 b'\1>2 | <cis\4 g\3 cis'\2 a'\1>2 <d\4 fis\3 d'\2 a'\1>2 | <d\4 a\3 f'\2 a'\1>2 <d\4 g\3 d'\2 bes'\1>2 | <cis\4 g\3 cis'\2 a'\1>2 <d\4 a\3 f'\2 a'\1>2 | \bar "|."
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
