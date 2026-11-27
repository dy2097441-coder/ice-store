ICEBERG-APP 3
# Snake for Iceberg - needs update 5 (0.11.5) or newer
title Snake
size 302 376

var score 0
var best 0
var state 0
var d 1
var nd 1
var hd 0
var tl 0
var len 3
var oi 0
var ni 0
var hx 0
var hy 0
var nx 0
var ny 0
var f 0
var eat 0
var spd 140

array board 400
array body 400
palette 0 226 232 240
palette 1 46 150 70
palette 2 214 60 50
palette 3 18 96 38

start newgame
every tick spd

key up steer:0
key w steer:0
key right steer:1
key d steer:1
key down steer:2
key s steer:2
key left steer:3
key a steer:3
key space action
key enter action
key r restart

text 12 8 Score: {score}
text 112 8 Best: {best}
text 204 8 Length: {len}
grid 10 30 14 20 20 board

when state != 1
rect 36 138 228 62 30 40 60
when state == 0
ctext 42 148 255 255 255 Arrow keys or WASD to steer
when state == 0
ctext 70 172 255 220 120 Press Space to start
when state == 2
ctext 126 160 255 255 255 Paused
when state == 3
ctext 114 148 255 120 110 GAME OVER
when state == 3
ctext 78 172 255 255 255 Space to try again
when state == 4
ctext 66 160 120 255 140 You filled the board!

button 10 318 88 26 restart New game
button 106 318 88 26 action Start/Pause
text 204 323 Esc = close

on newgame
fill board 0
set body[0] 208
set body[1] 209
set body[2] 210
set board[208] 1
set board[209] 1
set board[210] 3
set hd 2
set tl 0
set len 3
set score 0
set d 1
set nd 1
set spd 140
set state 0
call food
end

on restart
call newgame
end

on food
random f 400
while board[f] != 0
set f (f + 1) % 400
endwhile
set board[f] 2
end

on steer
if state == 0
set state 1
endif
if state == 1
if (arg + 2) % 4 != d
set nd arg
endif
endif
end

on action
if state == 1
set state 2
else
if state == 2
set state 1
else
if state != 0
call newgame
endif
set state 1
endif
endif
end

on tick
if state == 1
call move
endif
end

on move
set d nd
set oi body[hd]
set nx oi % 20
set ny oi / 20
if d == 0
set ny ny - 1
endif
if d == 1
set nx nx + 1
endif
if d == 2
set ny ny + 1
endif
if d == 3
set nx nx - 1
endif
if nx < 0 || nx > 19 || ny < 0 || ny > 19
set state 3
else
call advance
endif
end

on advance
set ni ny * 20 + nx
set oi body[hd]
set board[oi] 1
set eat board[ni] == 2
if eat == 0
set board[body[tl]] 0
set tl (tl + 1) % 400
endif
if board[ni] == 1
set state 3
else
set hd (hd + 1) % 400
set body[hd] ni
set board[ni] 3
if eat == 1
set len len + 1
set score score + 1
if score > best
set best score
endif
if spd > 60
set spd spd - 4
endif
if len >= 398
set state 4
else
call food
endif
endif
endif
end
