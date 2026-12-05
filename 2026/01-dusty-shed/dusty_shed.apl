#!/usr/local/bin/apl -s


input ← ⎕FIO[49] 'input'

ids ← ⍎¨input
uniq ← ∪ids
most_common ← {+/ids=⍵}¨uniq
×/3↑uniq[⍒most_common]
×/3↑uniq[⍋most_common]

)OFF
