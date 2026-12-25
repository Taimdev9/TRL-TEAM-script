-- Auto Piano — TRL Hub v4.0 embedded
local VIM = game:GetService("VirtualInputManager")
local Players = game:GetService("Players")

local hub = _G.TRLHub
if not hub or not hub.content then
    warn("[TRL Hub] Piano requires TRL Hub v4.0"); return
end

local RED = Color3.fromRGB(255, 20, 60)
local BG = Color3.fromRGB(8, 8, 10)
local CARD = Color3.fromRGB(15, 15, 18)
local WHITE = Color3.fromRGB(255, 255, 255)
local DIM = Color3.fromRGB(180, 180, 190)

local songs = {
    { name = "Golden Hour", data = [==[
[id][pf][sh][pj][sh][pf][id][pf][sh][pj][sh][pf]
[id][pf][sh][pj][sh][pf][id][pf][sh][pj][sh][pf]
[us][of][ah][oj][ah][of][us][of][ah][oj][ah][of]
[us][of][ah][oj][ah][of][Ys][of][ah][oj][ah][of]
[ys][id][pg][ih][pg][id][ys][id][pg][ih][pg][id]
[ys][id][pg][ih][pg][id][ys][id][pg][ih][pg][id]
[ta][us][od][uf][od][us][ta][us][od][uf][od][us]
[ta][us][od][uf][od][us][ta][us][od][uf][od][us]
[4qu][eu][tu][eu][tu][ey][4qx]etete
[4qu][eu][tu][eu][tu]e[4qu][eu][tu][eu][tu]e
[30u][wu][ru][wu][ru][wy][30x]wrwrw
[30u][wu][ru][wu][ru]w[@(u][wu][ru][wu][ru]w
[29u][qu][eu][qu][eu][qy][29z]qeqeq
[29u][qu][eu][qu][eu][qy][29z]qeqeq
[18u][0u][wu][0u][wu]0[18ua][0u][wu][0u][wu]0
[18us]0[wu]0[wu][0y][18td]0[wu]0[wo]0
[4qt]i[ep]tete[4q]e[tp]e[tia]e
[4qips]etete[4q]e[tip]e[tus]e
[30ua]w[rp]w[ruo]w[30uo]wrw[ru]w
[30ruoa]w[rp]w[ruo]w[@(Yroa]w[rp]w[Yro]w
[29yo][qyi]eqeq[29]qeqeq
[29]qeq[etp]q[29etyo]q[eyi]q[eyu]q
[W30ru] [30] [30] [30eup] [30] [30]
[70tus]3[70]3[70]3[WOryud]||
[4fjlx]fhjhf[0etd]fhjhf
[upsd]fhjhf[etud]fhjhf
[4psfj]||[480afk]||
[4hl]v[hl]v[W8hl]v[hl]v[W8hl]v[hl]v[29gz]c[gz]c[Wqtgz]c[gz]c[Wqtgz]c[gz]c
[1fklx]s[0wrd]f[0wrd]s[18a]s[0wrd]f[0wrd]s
[uoa]sdf[uoad]s[wrua]sdf[wrud]s
[1a]sdf[18d]s[0wrak]sdf[0wrd]s
[2sl]sdfds[3dz]sdfds
[4fjlx]fhjhf[0etd]fhjhf
[upsd]fhjhf[etud]fhjhf
[4psfj] 444[480afk]||
[4hl][8v][Whl]v[hl]v[4hl]v[W8hl]v[4hl]v[W9qtgz]c[gz]c[gz]c[gz]c[4gz]c[gz]c
[1fklx]sdf[18d]s[0wra]sdfds
[uoa]sdfds[wrua]sdfds
[1a]s[1d]f[18d]s[0wra]sdfds
[2P]sd[2469f]ds[3P]sd[3790f]ds
[46qu][qeu][etu][qeu][etu][qey][46qfx][qe][et][qe][et][qe]
[46qu][qeu][etu][qeu][etu][qe][46qu][qeu][etu][qeu][etu][qe]
[350u][0wu][wru][0wu][wru][0wy][350fx][0w][wr][0w][wr][0w]
[350u][0wu][wru][0wu][wru][0w][@(5u][(wu][wru][(wu][wru][(w]
[249u][9qu][qeu][9qu][qeu][9qy][249dz][9q][qe][9q][qe][9q]
[249u][9qu][qeu][9qu][qeu][9qy][249dz][9q][qe][9q][qe][9q]
[138u][80u][0wu][80u][0wu][80][138ua][80u][0wu][80u][0wu][80]
[138us][80][0wu][80][0wu][80y][138td][80][0wu][80][0wo][80]
[4t]i[8p]qeq848[qtp]e[qia]8
[4ips]8qeq848[qis]e[qud]8
[3ua]7[0p]w[0uo]7[3uo]70w[0ru]7
[3ruoa]7[0p]w[0uo]7[@rua]7[0p]w[0uo]7
[2yo][6yi]9q96269q96
269q[9etp]6[2etyo]6[9eyi]q[9eyu][6wtu]
158085158085
1580[8y]5[1t]5[8u]0[8o]5
[4t]i[8p]qeq848[qtp]e[qia]8
[4ips]8qeq848[qis]e[qud]8
[3ua]7[0p]w[0uo]7[3uo]70w[0ru]7
[3ruoa]7[0p]w[0uo]7[@rua]7[0p]w[0uo]7
[2yo][6yi]9q96269q96
269q[9etp]6[2etyo]6[9eyi]q[9eyu]6
[W3ru] [70] [70] [3eup] [70] [70]
[70tus]3[70]3[70]3[WOryud]||
[4fjlx]fhjhf[0etd]fhjhf
[psd]f[uph]j[psh]f[tud]f[eth]j[tuh]f
[4psfj] [80] [80] [6afk] [80] [80]
[4hl]v[4hl]v[8qhl]v[%hl]v[8qhl]v[%hl]v[29gz]c[qgz]c[Wgz]c[qgz]c[9gz]c[%gz]c
[1fklx]sdf[18d]s[0wra]sdfds
[oa]s[uod]f[od]s[rua]s[wrd]f[rud]s
[1a]sdf[18d]s[0wrak]sdfds
[2sl]s[29d]f[2d]s[3dz]s[30d]f[3d]s
[4fjlx]fhj[4qh]f[0etd]fhjhf
[psd]f[uph]j[psh]f[tud]f[eth]j[tuh]f
[4psfj] 444[480afk]||
[4hl][8v][Whl]v[hl]v[4hl]v[W8hl]v[4hl]v[W9qtgz]c[gz]c[Wqtgz]c[gz]c[Wtigz]c[gz]c
[15fklx]sdf[18d]s[0wra]sdfds
[oa]s[uod]f[od]s[rua]s[wrd]f[rud]s
[1a]s[1d]f[18d]s[0wra]sdfds
[2sl]sd[2469f]ds[3dz]sd[3790f]ds
[4f]jlx680et[qetu]|||
[4qpj]||[ak]||
[8hv]9qW| [gc]||
[18fx]| |
[80wr]| |
[18]||[ak]||
[E80wsl]||[dz]||
[4qf]jlx| |
[qetu]| |
[4qpj]||[ak]||
[8hv]9wW||[qgc]||
[18f]hlx| |
[80wr]| |
[18]| |
[80wE]| |
[qetf]x||sl||
[up]j| |
[0wrf]x||ak||
[yo]h| |
[(Ewd]z||PJ||
[yp]j||ig||
[qetd]z||PJ||
[up]j| |
[(8ws]l||oh||
[ts]l||DZ||
[Q9ed]z| I e y I
]==]},
    { name = "Verity Phonk", data = [==[
E Y o y-
P P Y o y-y----
E Y o y-
P P Y o y-y--
E Y o y-
P P Y o y-y----
E Y o y-
P P Y o y-y
]==]},
    { name = "Another Love", data = [==[
[9ey]-[pdg] [ey] o [osfh] [ey] [sgj]
[qti] g s [yiEP] d [dgPJ] [yi] [pdgj]
[9ey]-[pdg] [ey]-[pdh] y [upsf]
[60e]-[upsf] [et]-[sg] [et] [Pyd]
[9q^E]-[dgJ] [9qE] o [osfh] E [pdgj]
[9ey] g d [wyEP] d [dgJ] [Ey] [pdgj]
[9ey]-[pdg] [yi]-[pdh] [yi] [upsf]
[60e]-[upsf] [et]-[sg] [et] [yiP]
[q^E]-y [qE]-y q E
[^q] E y q E y q E
[^9q] i i i i-o p
[9qe] i-i [wEP] P-p
[9qe]-i i o-u
[680e]-u y u i-y
[^9q]-i i-o p
[9qei] i-i [wEP] P-p
[9qe]-i i o-u
[680e]-u y u i-
[^q] y-q E P q y
^-q E P q y
[^9q]-i [qi] i o q [yp]
[9qe] i i [5wi] [yP] [yP] w [ip]
9-y [9i] i [yo]-[tu]
6 e t [0u] [6tu] [eti]-[Ey]
^ q y [qi] [Ei] [uo] 8 [ip]
9 y [ep] [wp] [iP] [yP] w [ip]
9-y [ep] p [yip] [9q] [tuo]
6-[et] [0o] o [etp] 0 E
^-[Ei] q-[Ey] q E
[^q]-E q-[Ey] q E
[^Eqyi]-p p p P p-
[qeti]-p p P p-
[9eyi]-p P-s
[60etu]-p p P-p
[^Eqyi]-p p p P p-
[qeti]-p p P p-
[9eyi]-p P-s
[60etu]-p p P-p
[^Eqyi]-[ps] [ps] [ps] [Pd] [ps]-
[4q]-t [ips] [ps] [Pd] [yps]-
[9qyip]-y [9q] [ep] [iP] [9q] [ts]
[60e]-[eP] [tp] [uP] E-
[^Eqyp]-i-
[4qet]--
[29eyip]--
[6etuo]--
[29]-[29dg] p [29] [osfh] [29] [psgj]
[4q] g [4qs] P [^d?] [dgPJ] [^?] [pdgj]
[29]-[29dg] p [29pdg] [pdh] [29] [upsf]
6-[6usf] p [6usf] [isg] 6 [Pyd]
[^?]-[dg^J?] P [^o?] [osfh] [18] [pdgj]
[29] g [29d] [yiP] [^?] [dgPJ] [^?] [pdgj]
[29]-[29pd] p [29pdg] [pdh] [29] [upsf]
6-[6usf] p [6usf] [isg] 6 [yiP]
[^?]-[^y?] E [^?] [iP] [^?] y
[^E?]-[^y?]-[^E?] i [^?] [Ey]
[^?] E [^Eyi?] [Eyi] [^Eyi?] [ti] [18o] [eyp]
[29] [ei] [29] [yi] [5yoP] [yoP] 5 [eyp]
[29] e [29yi] [wo] [29wo]-[29yo] [tu]
6 [eu] [6eu] [ey] [6eu] [eti] 6 [Ey]
[^?] E [^Eyi?] [Eyi] [^Eyi?] [tuo] [18] [eyp]
[29] [ep] [29ep] [ep] [5yoP] [yoP] 5 [eyp]
[29] e [29yp] [yp] [29yp] [yp] [29] [tuo]
6 e [6eto] [eto] [6eto] [eto] 6 [Eyi]
[^?] E [^Eyi?] [Eyi] [^Eyi?] [tuo] [^?] [eyp]
[29] [ep] [29ep] [yoP] 5 [yoP] 5 [eyp]
[29] e [29ep] [ep] [29ep] [yp] [29] [tuo]
6 e [6eto] [eto] [6eto] [etp] 6 [Eyi]
[^?] E [^Eyi?] [Eyi] [^Eyi?] [tuo] [18] [eyp]
[29] [ep] [29ep] [ep] [5yoP]-[E5o] [yp]
[29] e [29y] [ep] [29ep] [yp] [29] [etuo]
6 e [6eo] [eo] [6eo] [etp] 6 [Eyi]
[^?]-[^Eyp?] [Eyp] [^Eyp?] [yEP] [^Eyp?]-
4 e [4t] [tip] [4tip] [tiP] [4tip]-
[29ey] e [29yi]-[29ep] [yiP] [29] [tus]
6 e [6tu] e [6tup] [tuP] 6 [Eyp]
[^?]-[^Eyp?] [Eyp] [^Eyp?] [yEP] [^Eyp?]-
4 e [4t] [tip] [4tip] [tiP] [4tip]-
[29ey] e [29yi]-[29ep] [yiP] [29] [tus]
6 e [6tu] e [6tup] [tuP] 6 [Eyp]
[^?]-[^yps?] [yps] [^yps?] [Pyd] [^yps?]-
4 e [4t] [ips] [4ips] [Pid] [4ips]-
[29ey] e [29yi]-[29ep] [yiP] [29] [tus]
6 e [6tu] [ep] [6tup] [tuP] 6 [Eyip]
[^?] E [^y?] E [^yi?] E [^y?] E
[4t]-[4ti] e [4ti] e [4ti] e
[29yip] e [29yip] e [29yip] e [29yip] e
[6tuo] e [6tuo] e [6tuo] e [6tuo] e
[^Eyi?]-[dg^J?] P [^?] [osfh] [18] [pdgj]
[29] [pdg] [29pd] [dhPJ] 5 [dhPJ] 5 [pdgj]
[29] p [29pdg]-[29p] [pdh] [29] [upsf]
6-[6upsf] p 6 [ipsg] 6 [dgJ]
[^?]-[dg^J?] P [^?] [osfh] [18] [pdgj]
[29] [pdg] [29pd] [dhPJ] 5 [dhPJ] 5 [pdgj]
[29] p [29pdg]-[29p] [pdh] [29] [upsf]
6-[6upsf] p 6 [ipsg] 6 [dgJ]
[^?] [Pyid] [^Pyid?] [Pyid] [^Pyid?] [uosd] [18] [yipd]
[29]-[29yipd] [yips] [P5yod] [Pyod] 5 [yipd]
[29]-[29yipd] [yipd] [29yip] [yipd] [29] [tups]
6-[6upsf] [upsf] [6upsf] [upsf] 6 [Pyid]
[^?]-[^Pyid?] [Pyid] [^Pyid?] [uosd] [18] [yipd]
[29] [yipd] [29yipd] [yips] [P5yod]-[P5yod] [yipd]
[29]-[29] [yipd] [29yipd] [yipd] [29] [tups]
6-6 [ups] [6upsf] [ipsg] 6 [Pyid]
[^?]-[^Eyp?] [Eyp] [^Eyp?] [yEP] [^Eyp?]-
4 e [4t] [tip] [4tip] [tiP] [4tip]-
[29ey] e [29yi]-[29ep] [yiP] [29] [tus]
6 e [6tu] [ep] [6tup] [tuP] 6 [Eyp]
[^?]-[^Eyp?] [Eyp] [^Eyp?] [yEP] [^Eyp?]-
4 e [4t] [tip] [4tip] [tiP] [4tip]-
[29ey] e [29yi]-[29ep] [yiP] [29] [tus]
6 e [6tu] [tps] [6tups] [tups] 6 [ypd]
[^?]-[^ypd?] [yps] [^ypd?] [yps] [^yps?]-
4 e [4t] [ypd] [4ypd] [yps] [4yps]-
[29ey] e [29yi]-[29ep] [yiP] [29] [tus]
6 e [6tu] [ep] [6tup] [tuP] 6 p
[^Eey?]-i-
[4qet]--
[29eyip]--
[6etuo]
]==]},
    { name = "Golden (hunter/x)", data = [==[
[tu80] [y5r] [wI9e] [uo0r] [tu80] 
[yowr] [ydQe] 7 [8tu] [w8] e r 
[r8] [w8] e r [r5y] 5 y 
5 5 Q w [e9wI] 9 y 
9 9 Q w [w0uo] 0 0 0 0 
[8tu] [w8] e r [r8] 
[w8] e r [r5yo] 5 y 
5 5 Q w [e9yd] 9 I 
9 9 I I [u0] u 0 I 
[u0] u [y0] u p [8t] 
p [80] p 8 y [y80] p 
[5y] p [57] p 5 y [57]
[p9e] p [69] p [p9] 
p [69] p [p0tu] a 
[0uo] [0us] y y 
[0ya] p [8e] p [80e] p 
[8e] y [y80e] [p5e] 
[p57e] [p5e] [y57e] 
[yp9] [yp] [69] [yp] [yp9]
[to] [69] [rI] [wo0] [wu] 
[70] 0 [70] u [u8] u o [so]
a y [y5] y o [fp] d [Ito9]
p [dto] s s [r0o] a y o u
[tu8] t u t u [otu] [stu] 
[tu] [tu] [atu] y [wy5]
w y w y [owy] [fwy] 
[wy] [wy] [dwy] I 
[yI9] y I y I [pyI] 
[dyI] [yI] [yI] [yI] 
[3uo] [3uo] [3uo] 
[3uo] [3uo] [3uo] a a f 
[f80u] [f80u] [f80] a 
[a80] d [d9Qy] [a9Qy] 
[d9w] d d [d9e] s s 
[swr] a [wr] [d9Q] d d 
[d9Q] s s [s0wu] [a0wu] 
[0Q] 0 [uf80] [uf80] 
[uh80] [uG] [uf80] 
[yd] [of9Q] [Id9Q] [Id9w] 
[Id] [Id] [Id9e] [us] 
[ys] [stwr] a r [wr] 
[rd9Q] [rd] [yd] [yd9Q]
[us] [us] [us0w]
[ua] [0w] [o0Q] p 0 I [ut0] [o80] 
[sw] [a8w] y [y9] [I9] [fe] [d9e]
[Iwe] [a5e] [je] [G5e] h [ur] [f0r]
[0y] [o0y] u [uw8] [ow] [sue8] 
[ar] [yIQ9] [IQ] [fIw9] [de] [or05] 
[a9] [jrw5] [Ge] h 
[oe0] w [oh] 0 r r 
[p80u] o o I I [I5ry] 
y r r [u9eI] t r r 
[r0yo] r r [p80u] o o 
I I I [I5ry] y r r u
[u9eI] u t t t t t [t0ro] 
r u [8u] [uo] [us] 
[8u] [ua] [y9w] [yI] 
[uf9w] [yd] [I5r] [Ip] 
[pj5r] [Gp] h [o0u] o [o0u] 
o u [8u] o [s8u] a [y7e] 
[I7e] [f7r] [d7e] [s8r] a
[8r] a [a8r] [8r] [d8r] 
[d8r] [up] [up] [up] [up] 
[hup] G f [uf80] [uf80] 
[f80] a [a80] f [yd9Q]
[ya9Q] [d9w] d d [d9e] 
s s [sr] [wr] a r [wr] 
[d9Q] d d [d9Q] s s [us0w]
[ua0w] [0Q] 0 [uf80] [uf80]
[uh80] [uG] [uf80] [yd] 
[of9Q] [Id9Q] [Id9w] [Id] [Id]
[Id9e] [us] [ys] [stwr] a r
[wr] [rd9Q] [rd] [yd]
[yd9Q] [us] [us] [us0w] 
[ua] [0w] [o0Q] p 0 I 
[uo0] [o80] [psw] [a8w] 
[yI9] [I9] [ofe] [pd9e] 
[uoe] [ya5e] [oje] [Gp5e] 
h [pr] [o0r] [0y] [0y] 
[uw8] [ow] [se8] [ar]
[yQ9] [IQ] [fw9] [de] 
[I05] [a9] [jw5] [Ge] h 
[e0] w [d0] d p [p80t] 
p p [p8] p p [p8] a 8 o
[p9ry] p p [p9] p p 9 9
[pw] [we] p p p w p p 
[p9] a 9 o [p0ru] p p 
[p0] p p 0 p [p0] o u 
[8u] [uo] [us] [8up] 
[ua] [y7e] [yI] [uf7e] 
[yd] [I5r] [Ia] [pj5r]
[Gp] h [o0u] o [o0u] 
[tu80] [y5r] [wI9e] 
[uo0r] [tu80] [yowr] [ydQe]
]==]},
    { name = "Halloween Theme", data = [==[
L G G L G G L G z G 
L G G L G G L G z G 
L G G L G G L G z G 
L G G L G G L G z G 
L G G L G G L G z G 
L G G L G G L G z G 
L G G L G G L G z G 
[$L] G G L G G L G z G 
[6L] G G L G G L G z G 
[^l] g g l g g l g L g 
l g g l g g l g L g 
[$L] G G L G G L G z G 
[6L] G G L G G L G z G 
[^l] g g l g g l g L g 
l g g l g g l g L g 
[3k] f f k f f k f l f 
[5k] f f k f f k f l f 
[%J] D D J D D J D k D 
J D D J D D J D k D 
[3k] f f k f f k f l f 
[5k] f f k f f k f l f 
[%J] D D J D D J D k D 
J D D J D D J D k D 
[7G] a a G a a G a h a 
[29G] a a G a a G a h a 
[03G] a a G a a G a h a 
[$GQ] a a G a a G a h a 
[7G] a a G a a G a h a 
[29G] a a G a a G a h a 
[03G] a a G a a G a h a 
[$GQ] a a G a a G a h a 
[7G] a a G a a G a h a 
L G G L G G L G z G 
L G G L G G L G z G 
L G G L G G L G z G 
L G G L G G L G z G 
[$L] G [$GQ] L G G L G z G 
[6L] G [6eG] L G G L G z G 
[^l] g [^Eg] l g g l g L g 
l g g l g g l g L g 
[$L] G [$GQ] L G G L G z G 
[6L] G [6eG] L G G L G z G 
[^l] g [^Eg] l g g l g L g 
l g g l g g l g L g 
[3k] f [03f] k f f k f l f 
[5k] f [5fw] k f f k f l f 
[%J] D [%DW] J D D J D k D 
J D D J D D J D k D 
[3k] f [03f] k f f k f l f 
[5k] f [5fw] k f f k f l f 
[%J] D [%DW] J D D J D k D 
J D D J D D J D k D 
[7G] a [7a] [7G] [7a] [7a] [7G] [7a] [7h] [7a] 
[2G] a [2a] 2 [2G] 2 [2a] 2 [2a] 2 [2G] 2 [2a] 2 [2h] 2 [2a] 2 
[3G] a [3a] 3 [3G] 3 [3a] 3 [3a] 3 [3G] 3 [3a] 3 [3h] 3 [3a] 3 
[$G] a [$a] $ [$G] $ [$a] $ [$a] $ [$G] $ [$a] $ [$h] $ [$a] $ 
[3k] f [3f] 3 [3k] 3 [3f] 3 [3f] 3 [3k] 3 [3f] 3 [3l] 3 [3f] 3 
[5k] f [5f] 5 [5k] 5 [5f] 5 [5f] 5 [5k] 5 [5f] 5 [5l] 5 [5f] 5 
[%J] D [%D] % [%J] % [%D] % [%D] % [%J] % [%D] % [%k] % [%D] % 
[%J] % [%D] % [%D] % [%J] % [%D] % [%D] % [%J] % [%D] % [%k] % [%D] % 
[7G] a [7a] [7G] [7a] [7a] [7G] [7a] [7h] [7a] 
[2G] a [2a] 2 [2G] 2 [2a] 2 [2a] 2 [2G] 2 [2a] 2 [2h] 2 [2a] 2 
[3G] a [3a] 3 [3G] 3 [3a] 3 [3a] 3 [3G] 3 [3a] 3 [3h] 3 [3a] 3 
[$G] a [$a] $ [$G] $ [$a] $ [$a] $ [$G] $ [$a] $ [$h] $ [$a] $ 
[7G] a [7a] [7G] [7a] [7a] [7G] [7a] [7h] [7a] 
L G G L G G L G z G 
L G G L G G L G z G 
L G G L G G L G z G 
L G G L G G L G z G 
L G G L G G L G z G 
L G G L G G L G z G 
L G G L G G L G z G 
L G G L G G L G z G 
L G G L G G L G z G 
L G G L G G L G z G 
[$L]
]==]},
    { name = "Raining Tacos", data = [==[
DPhDhDJhJhZJZJvZ
D-Y-Y-i o 
( [EY] ( Y ( Y ( [oY] 
[^i] [EY] [^y] [Ey] ^ E ^ E 
[8Y] t [8w] t 8 t 8 [tY] 
[5y] [tw] [5y] [wy] 5 w 5 [Ew] 
[%t] [tW] [%t] [WY] % W [%O] W 
[(o] Y [(o] [Y] ( Y ( Y 
% W [%O] W [%O] W [%o] [oW] 
^ [Ei]--Y-i o 
( [EY] ( Y ( Y ( Y 
[^i] [EY] [^y] [Ey] ^ E ^ E 
[8Y] t [8w] t 8 t 8 [tY] 
[5y] [tw] [5y] [wy] 5 w 5 w 
[%t] [EW] [%t] [WY] % W % W 
[(o] Y [(o] [Y] ( Y ( Y 
% W [%O] W [%O] W [%o] [oW] 
^ [Ei] ^ E [^Y] E [^i] E 
[8o] t [8o] t [8o] [Ot] [8o] [it] 
^ E [^o] E [^o] E [^o] [EO] 
% W % W % [oW] [%O] [oW] 
( Y ( Y [(Y] Y [(i] Y 
[8o] t [8o] t [8o] [Ot] [8o] [it] 
^ E [^o] [Eo] [^o] E [^o] [EO] 
% W % W % [oW] [%O] [PW] 
^ E ^ E ^ E ^ E 
( Y ( Y ( Y ( Y 
^ E ^ E ^ E ^ E 
8 t 8 t 8 t 8 t 
5 w 5 w 5 w 5 w 
% W % W % W % W 
( Y ( Y ( Y ( Y 
% W % W % W % W 
^----
Y-Y-i o 
( [EY] ( Y ( Y [(l] Y 
[^J] E ^ E [^y] E [^y] [EY] 
8 [tw] 8 t 8 t [8l] t 
[5J] w 5 w [5o] w [5o] [Ow] 
% [WY] % W % W [%l] W 
[(J] Y ( Y [(h] Y ( Y 
% W [%O] W [%O] W [%o] [oW] 
^ [Ei]--Y-i o 
( [EY] ( Y ( Y [(l] Y 
[^J] E ^ E [^y] E [^y] [EY] 
8 [tw] 8 t 8 t [8l] t 
[5J] w 5 w [5o] w [5o] [Ow] 
% [WY] % W % W [%l] W 
[(J] Y ( Y [(h] Y ( Y 
% W [%H] W [%H] W [%h] [hW] 
^ [Eg] ^ J-J-J 
J-h----
]==]},
    { name = "bad guy", data = [==[
5 5 ^ 5 5 5 5 [^P] [o5] [i4]
[o5] [o5] [^P] [o5] [o5] [o5] [o5] [^P] [o5] [i4]
8 8 ( 8 8 8 8 [D(] [s8] [^P]
9 9 [QG] [d9] [d9] 2 2 2 [E5] E
5 & [E5] [E5] [E5] [w5] ^ [w5] [t4] [oP5]
[oP] 5 ^ [oP5] [oP5] [oP5] [oP5] ^ [oP5] [sp4]
[yoP8] [yoP] 8 ( [yoP8] [yoP8] [yoP8] [yoP8] ( [yoP8]
[ypd^] [ypo9] [ypo] 9 Q [ypo9] [ypo9] [yo2] [yI] 2
2 [oP5] [oP] 5 ^ [oP5] [oP5] [oP5] [oP5] 6
[oP5] [sp4] [oP5] [oP] 5 ^ [oP5] [oP5] [oP5] [oP5]
^ [oP5] [sp4] [yoP8] [yoP] 8 ( [yoP8] [yoP8] [yoP8]
[yoP8] ( [yoP8] [ypd^] [ypo9] [ypo] 9 Q [ypo9] [ypo9
[yo2] [yI] 2 [P2] s P [s5] 9 [wo] 9
[s5] [P9] [ws] [P9] [s5] 9 [wo] 9 [s5] [P9]
[ws] [P9] [s5] 9 [wo] 9 [s5] [P9] [ws] [P9]
[s5] 9 [wo] P s [d8] w [td] w [s8]
[wP] [ts] [wP] [d8] w [td] w [s8] [wP] [ts]
[wP] [d9] e [yd] e [s9] [eP] [ys] [eP] [d9]
e [yd] s P [pe6] [wo5] w [o5] [d9] w
[o9] [S5] [d9] [wS] [P9] [o5] [d9] w [o9] [S5]
[d9] [wS] [P9] [o5] [d9] w [o9] [S5] [d9] [wS]
[P9] [o5] [d9] w [o9] [S5] [d9] [wS] [P9] [s8]
[wh] t [ws] [G8] [wh] [tG] [wD] [s8] [wh] t
[ws] [G8] [wh] [tG] [wD] [d9] [je] y [ed] [h9]
[ed] y [se] 9 e y e 2 2 P
P P P P P o [sp] [oP] [oP] [oP]
[oP] [oP] [oP] [oP] [sp] [yoP] [yoP] [yoP] [yoP] [yoP]
[yoP] [yoP] [ypd] [ypo] [ypo] [ypo] [ypo] [yo] [yI] [oP5]
[oP] 5 ^ [oP5] [oP5] [oP5] [oP5] ^ [oP5] [sp4]
[oP5] [oP] 5 ^ [oP5] [oP5] [oP5] [oP5] ^ {oP5] [sp4] [yoP8] [yoP] 8 ( [yoP8] [yoP8] [yoP8] [yoP8] ( [yoP8] [ypd^] [ypo9] [ypo] 9 Q [ypo9] [ypo9 [yo2] [yI] 2 [P2] s p [s5] 9 [wo] 9 [s5] [P9] [ws] [P9] [s5] 9 [wo] 9 [s5] [P9] [ws] [P9] [s5] 9 [wo] 9 [s5] [P9] [ws] [P9] [s5] 9 [wo] P s [d8] w [td] w [s8] [wP] [ts] [wP] [d8] w [td] w [s8] [wP] [ts] [wP] [d9] e [yd] e [s9] [eP] [ys] [eP] [d9] e [yd] s p [pe6] [wo5] w [o5] [d9] w [o9] [S5] [d9] [wS] [P9] [o5] [d9] w [o9] [S5] [d9] [wS}
[P9] [o5] [d9] w [o9] [S5] [d9] [wS] [P9] [o5]
[d9] w [o9] [S5] [d9] [wS] [P9] [s8] [wh] t
[ws] [G8] [wh] [tG] [wD] [s8] [wh] t [ws] [G8]
[wH] [tG] [wD] [d9] [je] y [ed] [h9] [ed] y
[se] 9 e y e 2 [w2] [o5] [d9] w
[o9] [S5] [d9] [wS] [P9] [o5] [d9] w [o9] [S5]
[d9] [wS] [P9] [o5] [s9] w [o9] [S5] [d9] [wS]
[P9] [o5] [d9] w [o9] [S5] [d9] [wS] [P9] [s8]
[wh] t [ws] [G8] w h [tG] [wD] [s8] [wh]
t [ws] [G8] [wh] [tG] [wD] [d9] [je] y [ed]
[h9] [ed] y [se] [s9] e y e 2 2
[w95] [w95] [w95] [w95] [w95] [w95] [w95] [w95] [ywo]
]==]},
    { name = "Mr Bean Theme", data = [==[
[6p]-[ep]-6[5s]-d[wf]-5
[$j]-[Qj]-[$h][4y]-[uf][qy]-[4d]
[3s]-[0p]-3[@s]-d[(f]-@
[2j]-3[4j] [5h]--d[5h]-d
[6p]-[ep]-6[5s]-d[wf]-5
[$j]-[4j]-[ho][3y]-[fu][0y]-d
[9s]-p[9s]-([0s]-p[0s]-
[6p]-[03][18]-[6]-[6][7]-[18]
[2d]-[2d]-9[1g]-[ho][1j]-8
[7z]-[^z]-[ls][6o]-[jp][6o]-[%h]
[5g]-d[5g]-%[6g]-d[eg]-
[2d]-[29]-[(@][3f]-[3][$]-[%]
[6j]-[ej]-6[3l]-[dz][wx]-5
[$b]-[4b]-[hv][3z]-[fx][3y]-[@z]
[2l]-j[3l]-[6j]-[6e]
]==]},
    { name = "GOLDEN BROWN X LOVE STORY", data = [==[
e - [psf] - [psf] - 0 - [uoa] -
[uoa] - q - [ips] - [ips] - w - [oad] -
[oad] - e - [psf] - [psf] - 0 - [uoa] -
[uoa] - q - [ips] - [ips] - w - [oad] -
[oad] - e - [psf] - [psf] - 0 - [uoa] -
[uoa] - q - [ips] - [ips] - w - [oad] -
[oad] - e - [psf] - [psf] - 0 - [uoa] -
[uoa] - q - [ips] - [ips] - w - [oad] -
[oad] - [ex] - [psf] - [psf] - [0z] - [uoa] -
[uoa] - [qj] - [ips] - [ips] - [wj] k [oadl] -
[oadk] - [ej] - [psf] - [psf] - [0h] - [uoa] f
[uoah] k [qj] - [ips] - [ips] - w - [oad] -
[oad] - [ex] - [psf] c [psfx] - [0z] - [uoa] x
[uoaz] l [qj] - [ips] - [ips] - [wj] k [oadl] -
[oadk] - [ej] - [psf] - [psf] - [0h] - [uoa] -
[uoa] - [qj] - [ips] - [ips] - [wk] - [oad] -
[oad] - [el] l [psfl] - [psfl] - [0z] - [uoa] -
[uoa] - [ql] k [ipsl] - [ipsk] - [wj] - [oad] -
[oad] - [el] l [psfl] - [psfl] - [0z] - [uoa] -
[uoa] - [ql] k [ipsl] - [ipsj] - [wl] - [oad] -
[oad] - [el] l [psfl] - [psfl] - [0z] - [uoa] -
[uoak] - q - [ipsl] k [ipsl] k [wj] j-k-j-[oadh] -
[oadh] j [ej] - [psf] - [psf] - 0 - [uoa] -
[uoa] - q - [ips] - [ips] - w - [oad] -
[oad],
[6fx] - [etu] - [etu] - [3dz] - [0wr] - [0wr] -
[4pj] - [qet] - [qet] - [5pj] [ak] [wrysl] - [wryak] -
[6pj] - [etu] - [etu] - [3oh] - [0wr] [uf] [0wroh] [ak]
[4pj] - [qet] - [qet] - 5 - [wrypj] - [wrypj] -
[6fx] - [etu] [gc] [etufx] [dz] [3sl] - [0wr] [dz] [0wrsl] [ak]
[4pj] - [qet] - [qet] - [5pj] [ak] [wrysl] - [wryak] [pj]
[6oh] - [etu] - [etu] - 3 - [0wr] - [0wruf] -
[4pj] - [qet] - [qet] - 5 - [wry] - [wry] -
[etusl] [etusl] [etusl] - [etusl] - [3dz] - [0wr] - [0wr] -
[qetsl] [qetak] [qetsl] - [qetak] - [5pj] - [wry] - [wry] -
[etusl] [etusl] [etusl] - [etusl] - [3dz] - [0wr] - [0wr] -
[qetsl] [qetak] [qetsl] - [qetpj] - [5sl] - t - r -
[6sl] [sl] [etusl] - [etusl] - [3dz] - [0wr] - [0wrak] -
4 - [qetsl] [ak] [qetsl] [ak] [5pj] - [wry] - [wryoh] -
[6pj] - [etu] - [etu] - 3 - [0wr] - [0wr] -
4 - [uf] - [oh] - [5ak] - [pj], [oh]
[6uf] - [0e] [tu] [0e] [tu] [3wr] - [7w] [ru] [7w] [ru]
[4qe] - [8uf] [et] [oh] 4 [5ak] - [9pj] [ry] - [oh]
6 - [0e] [tup] [0e] [tu] [3wro] - w [ua] s a
[4p] - [8uf] [et] [oh] 4 [5ak] - [9pj] [ry] [oh] -
[6uf] - 6 [0t] - u-o-[3d] - 3 [7w] s a
[4p] - 4 [8e] - 4 [5o] - 9 [wr] o p
[6p] - [0e] [tu] - [tu] [3ru] - y [7wy] - t
[4e] - 8 [ei] [uf] [oh] [5ak] - [pj], [oh]
[6uf] - [0e] [tu] [0e] [tu] [3wr] - [7w] [ru] [7w] [ru]
[4qe] - [8uf] [et] [oh] 4 [5ak] - [9pj] [ry] - [oh]
6 - [0e] [tup] [0e] [tu] [3wro] - w [ua] s a
[4p] - [8uf] [et] [oh] 4 [5ak] - [9pj] [ry] [oh] -
[6uf] - 6 [0t] - u-o-[3d] - 3 [7w] s a
[4p] - 4 [8e] - 4 [5o] - 9 [wr] o p
[6p] - [0e] [tu] - [tu] [3ru] - y [7wy] - t
[4e] - 8 e i e [1u] 5 y 8 t w
r 8 [6e] - 0 [tu] - [tu] [3w] - 7 [ru] -
[ru] [4e] - 8 [ti] - [ti] [1u] 5 y 8
t w r 8 [6e] - 0 [tu] - [tu] [3w] -
7 [ru] - [ru] [4e] - 8 [ti] - [ti] [1u] 5
y 8 t w r 8 [6e] - 0 [tu] - [tu]
[3w] - 7 [yo] - [yo] [5r] - 9 [yo] - [yo]
[4i] 8 u q y 8 t 8 [2e] - 6 [yi] -
p [1uo] - [tu] 5 [wt] - [2e] - 6 [yi] -
p [1uo] - [tu] 5 [wt] - [2e] - d 6
p 2 [1o] 5 0 w r t [2yi] - [uo] [ip]
6 [uo] 1 5 0 w r t [2e] - d 6
p o 1 5 0 w u - [2y] - u i
6 u 1 5 0 w 0 8 [2y] - u 6
i u 1 5 0 w 0 8 [2y] - u 6
i u 1 5 0 w 0 8 [2yd] - [uf] 6
[ig] [uf] 1 5 0 w 0 8 [2yd] - [ts] 6
[ep] - [1wo] - 5 - 8 - p - [jlx],
u - [fhk], i - [gjl],
t - [sfh], p - [jlx],
u - [fhk], i - [gjl],
t - [sfh], p - [jlx],
u - [fhk], i - [gjl],
t - [sfh], p - [jlx],
u - [fhk], y, p
d - G... [px], f
l - [uz] - a, [ij] - s s,
[oj] k [dl] d k - [pj] - f f
l - [uh] - a [af] h k [ij] - s s
j - [oj] - d d k - [px] - f f
l - [uz] - a [ax] [hz] l [ij] - s s
j - [oj] k [dl] d k - l-k-[pj] - f f
l - [uh] - a a h - [ij] - s s
j - [hk], [6sl] [sl] [etusl] - [etusl] -
[3dz] - [0wr] - [0wrak] - 4 - [qetsl] [ak] [qetsl] [ak]
[5pj] - [wry] [oh] [wry] - [6uf] - [etusl] [sl] [etusl] [sl]
[3dz] - [0wr] - [0wrak] - 4 - [qets] f [qetsl] [ak]
[5pj] - [wry] - [wryak] - [6sl] - [etusl] [sl] [etusl] [sl]
[3dz] - [0wr] - [0wrak] - 4 - [qetsl] [ak] [qetsl] [ak]
[5sj] - [wry] k-j-[wryah] - [6sj] - [etu] - [etu] -
3 - [0wru] - [0wru] - 4 - [qeti] - [qeti] -
5 - [wryo] - [wryo] - [6etup] - [etusl] [sl] [etusl] [sl]
[3dz] - [0wr] - [0wrak] - 4 - [qetsl] [ak] [qetsl] [ak]
[5sj] - [wry] k-j-[wryah] - [6sj] - [etusl] [sl] [etusl] [sl]
[3dz] - [0wr] - [0wrak] - 4 - [qets] f [qetsl] [ak]
[5sj] - [wry] - [wrydk] - [6sfl] [sfl] [etusfl] [sfl] [etusfl] [dhz]
[3dhz] - [0wr] - [0wradhk] - 4 - [qetsl] [ak] [qetsl] [ak]
[5sj] - [wry] [dk] [wryah] [sj] [6sj] - [etu] - 0 -
[3fl] - [wru] - 0 - [4gz] - [etidgz] - [8dgz] -
[5kzn] - [jb], [hv] [6flx] - [0e] [tu] [0e] [tu]
[3wr] - [7w] [ru] [7w] [ru] [4qe] - [8fx] [et] [hv] 4
[5kn] - [9jb] [ry] - [hv] [6jlb] - [0e] [tup] [0e] [tu]
[3ro] - w [ua] s a [4tp] - [8fx] [et] [hv] 4
[5kn] - [9jb] [ry] [hv] - [6flx] - 0 [tu] 0 6
[3dkz] 7 w [ru] w 7 [4pgj] 8 e [ti] s j
[5ah] 9 r [yo] h j [6sj] 0 t u t 0
3 7 w r o f [4pg] 8 [euf] 8 [4oh] 8
[5ak] 9 [rpj] - o [oh] [6usf] - [0e] [tu] [0e] [tu]
[3wr] - [7w] [ru] [7w] [ru] [4qe] - [8uf] [et] [oh] 4
[5ak] - [9pj] [ry] - [oh] 6 - [0e] [tup] [0e] [tu]
[3ro] - w [ua] s d [4ips] - [8uf] [et] [oh] 4
[5ak] - [9pj] [ry] [oh] - [6usf] - 0 [etig] [0uf] 6
[3yad] - 7 [0wuf] [7yd] [3ts] [4ip] - 8 [qe] 8 4
[5ro] - 9 w o p [6p] - 0 - t -
[3w] - 7 - u - r - 9 t r 9....
]==]},
    { name = "Love Story", data = [==[
6 - [etu] - [etu] -
3 - [0wr] - [0wr] -
4 - [qet] - [qet] -
5 - [wry] - [wry] -
6 - [etu] - [etu] -
3 - [0wr] - [0wr] -
4 - [qet] - [qet] -
5 - [wry] - [wry] -
[6fx] - [etu] - [etu] -
[3dz] - [0wr] - [0wr] -
[4pj] - [qet] - [qet] -
[5pj] [ak] [wrysl] - [wryak] -
[6pj] - [etu] - [etu] -
[3oh] - [0wr] [uf] [0wroh] [ak]
[4pj] - [qet] - [qet] -
5 - [wry] - [wry] -
[6fx] - [etu] - [etu] -
[3dz] - [0wr] - [0wr] -
[4pj] - [qet] - [qet] -
[5pj] [ak] [wrysl] - [wryak] -
[6pj] - [etu] - [etu] -
[3oh] - [0wr] - [0wr] -
[4pj] - [qet] - [qet] -
[5ak] - [wry] - [wry] -
[6sl] [sl] [etusl] - [etusl] -
[3dz] - [0wr] - [0wr] -
[4sl] [ak] [qetsl] - [qetak] -
[5pj] - [wry] - [wry] -
[6sl] [sl] [etusl] - [etusl] -
[3dz] - [0wr] - [0wr] -
[4sl] [sl] [qetsl] - [qetpj] -
[5sl] - [wry] - [wry] -
[6sl] [sl] [etusl] - [etusl] -
[3dz] - [0wr] - [0wrak] -
4 - [qetsl] [ak] [qetsl] [ak]
[5pj] - [wry] - [wryoh] -
[6pj] - [etu] - [etu] -
3 - [0wr] - [0wr] -
4 - [qet] - [qet] -
5 - [wry] - [wry] -
[6fx] - [etup] a [etus] p
[3dz] - [0wro] p [0wra] s
[4pj] - [qet] - [qet] -
[5pj] [ak] [wrysl] - [wryak] -
[6pj] - [etuf] j [etul] x
[3oh] - [0wr] f [0wrh] k
[4pj] - [qet] - [qet] -
5 - [wrypj] - [wrypj] -
[6fx] - [etu] c [etux] z
[3sl] - [0wr] z [0wrl] k
[4pj] - [qet] - [qet] -
[5pj] [ak] [wrysl] - [wryak] [pj]
[6oh] - [etu] - [etu] -
3 - [0wr] - [0wruf] -
[4pj] - [qetu] o [qetp] s
[5ak], [wrysl], [wrydz],
[6sl] [sl] [etusl] - [etusl] -
[3dz] - [0wr] - [0wr] -
[4sl] [ak] [qetsl] - [qetak] -
[5pj] - [wry] - [wry] -
[6sl] [sl] [etusl] - [etusl] -
[3dz] - [0wr] - [0wr] -
[4sl] [sl] [qetsl] - [qetpj] -
[5sl] - [wry] - [wryak] -
[6sl] - [etusl] [sl] [etusl] -
[3dz] - [0wr] - [0wruiopak] -
4 - [qetsl] [ak] [qetsl] [ak]
[5p] - [wry] - [wryoh] -
[6pj] - [etu] - [etu] -
3 - [0wr] - [0wr] -
4 - [qetuf] - [qetoh] -
[5ak] - [wrypj] - [wry] [oh]
[6euf] - [etu] - [etu] -
[83] - [0wr] - [0wr] -
[94] - [qetfx] - [qethv] -
[5qkn] - [wryjb] - [wry] [hv]
[6ebx] - [etu] - [etu] -
[83] - [0wr] - [0wr] -
[94] - [qetuf] - [qetoh] -
[5qak] - [wrypj] - [wry] [oh]
[6efx] - [etu] - [etu] -
[3dz] - [0wr] - [0wr] -
[4pj] - [qet] - [qet] [pj]
[5pj] - [wryoh] - [wry] [oh]
[6pj] - [etu] - [etu] -
3 - [0wr] - [0wr] -
4 - [qet] - [qet] -
5 - [wry] - [wry] -
[6s]-[0f]-j-x...
[3u]-[7p]-[wd]...
[4r]-[8u]-[ep]...
[59wp] a s - a -
[6t]-[0u]-p-f...
[3u]-[7p]-[wd], u o a
[4r]-[8u]-[ep]...
[48e] - [pfj] [48e] [pfj] -
[6efx] - [etu] - [etu] -
[3dz] - [0wr] - [0wr] -
[4pj] - [qet] - [qet] -
[5pj] [ak] [wrysl] - [wryak] -
[6pj] - [etufx] - [etupj] -
[3ak] - [0wrfx] - [0wrak] -
[4sl] - [qetfx] - [qetsl] -
[5dz] - [wrysl] [dz] [wrysl] [ak]
[6epj] - [etufx] - [etupj] -
[83ak] - [0wrfx] - [0wrak] -
[94sl] - [qetfx] - [qetsl] -
[5qdz] - [wrysl] [dz] [wrysl] [ak]
[pj]
]==]},
}

local currentSong = 1

local function parseSong(data)
    local evts = {}
    local i, n = 1, #data
    while i <= n do
        local c = data:sub(i, i)
        if c == "[" then
            local j = data:find("]", i)
            if not j then break end
            local chord = data:sub(i+1, j-1)
            local chars = {}
            for k = 1, #chord do
                local ch = chord:sub(k, k)
                if ch ~= " " and ch ~= "\n" and ch ~= "\r" then
                    table.insert(chars, ch)
                end
            end
            if #chars > 0 then
                table.insert(evts, {chars = chars, delay = 0.14})
            end
            i = j + 1
        elseif c == "]" or c == "\n" or c == "\r" then
            i = i + 1
        elseif c == " " then
            if #evts > 0 then evts[#evts].delay = evts[#evts].delay + 0.04 end
            i = i + 1
        elseif c == "-" then
            if #evts > 0 then evts[#evts].delay = evts[#evts].delay + 0.08 end
            i = i + 1
        elseif c == "|" then
            table.insert(evts, {chars = {}, delay = 0.35})
            i = i + 1
        else
            table.insert(evts, {chars = {c}, delay = 0.14})
            i = i + 1
        end
    end
    return evts
end

local events = parseSong(songs[currentSong].data)

local keyMap = {
    a = Enum.KeyCode.A, b = Enum.KeyCode.B, c = Enum.KeyCode.C,
    d = Enum.KeyCode.D, e = Enum.KeyCode.E, f = Enum.KeyCode.F,
    g = Enum.KeyCode.G, h = Enum.KeyCode.H, i = Enum.KeyCode.I,
    j = Enum.KeyCode.J, k = Enum.KeyCode.K, l = Enum.KeyCode.L,
    m = Enum.KeyCode.M, n = Enum.KeyCode.N, o = Enum.KeyCode.O,
    p = Enum.KeyCode.P, q = Enum.KeyCode.Q, r = Enum.KeyCode.R,
    s = Enum.KeyCode.S, t = Enum.KeyCode.T, u = Enum.KeyCode.U,
    v = Enum.KeyCode.V, w = Enum.KeyCode.W, x = Enum.KeyCode.X,
    y = Enum.KeyCode.Y, z = Enum.KeyCode.Z,
    ["0"] = Enum.KeyCode.Zero, ["1"] = Enum.KeyCode.One,
    ["2"] = Enum.KeyCode.Two, ["3"] = Enum.KeyCode.Three,
    ["4"] = Enum.KeyCode.Four, ["5"] = Enum.KeyCode.Five,
    ["6"] = Enum.KeyCode.Six, ["7"] = Enum.KeyCode.Seven,
    ["8"] = Enum.KeyCode.Eight, ["9"] = Enum.KeyCode.Nine,
}

local shiftMap = {
    ["%"] = Enum.KeyCode.Five, ["@"] = Enum.KeyCode.Two,
    ["$"] = Enum.KeyCode.Four, ["("] = Enum.KeyCode.Nine,
    [")"] = Enum.KeyCode.Zero, ["#"] = Enum.KeyCode.Three,
    ["^"] = Enum.KeyCode.Six, ["&"] = Enum.KeyCode.Seven,
    ["*"] = Enum.KeyCode.Eight, ["!"] = Enum.KeyCode.One,
}

local function resolveChar(ch)
    if shiftMap[ch] then return shiftMap[ch], true end
    local lower = ch:lower()
    local kc = keyMap[lower]
    if not kc then return nil, false end
    return kc, false
end

local playing = false
local paused = false
local speed = 1.0

local function playChord(chars)
    local shiftHeld = false
    for _, ch in ipairs(chars) do
        local kc, needsShift = resolveChar(ch)
        if kc then
            if needsShift ~= shiftHeld then
                shiftHeld = needsShift
                VIM:SendKeyEvent(shiftHeld, Enum.KeyCode.LeftShift, false, game)
            end
            VIM:SendKeyEvent(true, kc, false, game)
        end
    end
    task.wait(0.04)
    for i = #chars, 1, -1 do
        local ch = chars[i]
        local kc, needsShift = resolveChar(ch)
        if kc then
            if needsShift ~= shiftHeld then
                shiftHeld = needsShift
                VIM:SendKeyEvent(shiftHeld, Enum.KeyCode.LeftShift, false, game)
            end
            VIM:SendKeyEvent(false, kc, false, game)
        end
    end
    if shiftHeld then
        VIM:SendKeyEvent(false, Enum.KeyCode.LeftShift, false, game)
    end
end

local function play()
    playing = true
    local idx = 1
    while playing and idx <= #events do
        if hub.kill then break end
        while paused and playing do task.wait(0.1) end
        if not playing then break end
        if hub.kill then break end
        local ev = events[idx]
        if not ev then break end
        task.wait(ev.delay / speed)
        if not playing then break end
        if hub.kill then break end
        if #ev.chars > 0 then playChord(ev.chars) end
        idx = idx + 1
    end
    playing = false
    paused = false
end

-- GUI
local frame = Instance.new("Frame")
frame.Size = UDim2.new(1, 0, 1, 0)
frame.BackgroundColor3 = BG
frame.BorderSizePixel = 0
frame.Parent = hub.content

local function mkBtn(pos, size, txt, color)
    local b = Instance.new("TextButton")
    b.Position = pos
    b.Size = size
    b.BackgroundColor3 = color or CARD
    b.Text = txt
    b.TextColor3 = WHITE
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.Active = true
    b.BorderSizePixel = 0
    b.Parent = frame
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 8); c.Parent = b
    local s = Instance.new("UIStroke"); s.Color = RED; s.Thickness = 1.2; s.Transparency = 0.4; s.Parent = b
    return b
end

local songBtn = mkBtn(UDim2.new(0, 4, 0, 4), UDim2.new(1, -8, 0, 28), songs[currentSong].name .. " ▼")

local dropdown = Instance.new("ScrollingFrame")
dropdown.Size = UDim2.new(1, -8, 0, 150)
dropdown.Position = UDim2.new(0, 4, 0, 34)
dropdown.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
dropdown.BorderSizePixel = 0
dropdown.Visible = false
dropdown.ZIndex = 20
dropdown.ScrollBarThickness = 4
dropdown.ScrollBarImageColor3 = RED
dropdown.CanvasSize = UDim2.new(0, 0, 0, #songs * 24 + 10)
dropdown.Parent = frame
local ddc = Instance.new("UICorner"); ddc.CornerRadius = UDim.new(0, 8); ddc.Parent = dropdown
local dds = Instance.new("UIStroke"); dds.Color = RED; dds.Thickness = 1; dds.Transparency = 0.3; dds.Parent = dropdown

local songButtons = {}
local function refreshSongButtons()
    for j, btn in ipairs(songButtons) do
        btn.BackgroundColor3 = (j == currentSong) and RED or CARD
    end
end

for i, song in ipairs(songs) do
    local opt = Instance.new("TextButton")
    opt.Size = UDim2.new(1, -8, 0, 22)
    opt.Position = UDim2.new(0, 4, 0, 4 + (i-1)*24)
    opt.BackgroundColor3 = CARD
    opt.Text = "  " .. song.name
    opt.TextColor3 = WHITE
    opt.Font = Enum.Font.Gotham
    opt.TextSize = 11
    opt.TextXAlignment = Enum.TextXAlignment.Left
    opt.Active = true
    opt.BorderSizePixel = 0
    opt.ZIndex = 21
    opt.Parent = dropdown
    local oc = Instance.new("UICorner"); oc.CornerRadius = UDim.new(0, 4); oc.Parent = opt
    songButtons[i] = opt

    opt.Activated:Connect(function()
        if playing then playing = false; paused = false end
        currentSong = i
        events = parseSong(songs[i].data)
        songBtn.Text = songs[i].name .. " ▼"
        dropdown.Visible = false
        refreshSongButtons()
        statusLabel.Text = songs[i].name .. " (" .. #events .. " notes)"
        pauseBtn.Text = "Pause"
    end)
end
refreshSongButtons()

songBtn.Activated:Connect(function() dropdown.Visible = not dropdown.Visible end)

local playBtn = mkBtn(UDim2.new(0, 4, 0, 38), UDim2.new(0.24, -6, 0, 38), "Play")
local stopBtn = mkBtn(UDim2.new(0.24, 2, 0, 38), UDim2.new(0.24, -6, 0, 38), "Stop", RED)
local pauseBtn = mkBtn(UDim2.new(0.48, 0, 0, 38), UDim2.new(0.30, -6, 0, 38), "Pause")
local speedBtn = mkBtn(UDim2.new(0.78, 0, 0, 38), UDim2.new(0.22, -4, 0, 38), "1.0x")

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -8, 0, 18)
statusLabel.Position = UDim2.new(0, 4, 0, 80)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Ready (" .. #events .. " notes)"
statusLabel.TextColor3 = DIM
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 10
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = frame

local divider = Instance.new("Frame")
divider.Size = UDim2.new(1, -8, 0, 2)
divider.Position = UDim2.new(0, 4, 0, 102)
divider.BackgroundColor3 = RED
divider.BorderSizePixel = 0
divider.Parent = frame

local walkLabel = Instance.new("TextLabel")
walkLabel.Size = UDim2.new(1, -8, 0, 16)
walkLabel.Position = UDim2.new(0, 4, 0, 108)
walkLabel.BackgroundTransparency = 1
walkLabel.Text = "Quick Actions · Walk Speed: 16"
walkLabel.TextColor3 = WHITE
walkLabel.Font = Enum.Font.GothamBold
walkLabel.TextSize = 11
walkLabel.TextXAlignment = Enum.TextXAlignment.Left
walkLabel.Parent = frame

local jumpBtn = mkBtn(UDim2.new(0, 4, 0, 130), UDim2.new(0.30, -4, 0, 34), "JUMP")
local slowerBtn = mkBtn(UDim2.new(0.30, 2, 0, 130), UDim2.new(0.20, -6, 0, 34), "-")
local fasterBtn = mkBtn(UDim2.new(0.50, 0, 0, 130), UDim2.new(0.20, -6, 0, 34), "+")
local resetBtn = mkBtn(UDim2.new(0.70, 0, 0, 130), UDim2.new(0.30, -4, 0, 34), "Reset")

playBtn.Activated:Connect(function()
    if playing then return end
    statusLabel.Text = "Playing: " .. songs[currentSong].name
    task.spawn(play)
end)

stopBtn.Activated:Connect(function()
    playing = false; paused = false
    statusLabel.Text = "Stopped"
    pauseBtn.Text = "Pause"
    pauseBtn.BackgroundColor3 = CARD
end)

pauseBtn.Activated:Connect(function()
    if not playing then return end
    paused = not paused
    if paused then
        pauseBtn.Text = "Resume"
        pauseBtn.BackgroundColor3 = RED
        statusLabel.Text = "Paused"
    else
        pauseBtn.Text = "Pause"
        pauseBtn.BackgroundColor3 = CARD
        statusLabel.Text = "Playing: " .. songs[currentSong].name
    end
end)

local speeds = {1.0, 0.75, 0.5, 0.25, 1.25, 1.5, 2.0}
local speedIdx = 1
speedBtn.Activated:Connect(function()
    speedIdx = speedIdx % #speeds + 1
    speed = speeds[speedIdx]
    speedBtn.Text = tostring(speed) .. "x"
end)

jumpBtn.Activated:Connect(function()
    local c = Players.LocalPlayer.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
end)

local walkSpeed = 16
local function applyWalkSpeed()
    local c = Players.LocalPlayer.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    if h then h.WalkSpeed = walkSpeed end
    walkLabel.Text = "Quick Actions · Walk Speed: " .. walkSpeed
end

slowerBtn.Activated:Connect(function()
    walkSpeed = math.max(walkSpeed - 8, 8)
    applyWalkSpeed()
end)
fasterBtn.Activated:Connect(function()
    walkSpeed = math.min(walkSpeed + 8, 200)
    applyWalkSpeed()
end)
resetBtn.Activated:Connect(function()
    walkSpeed = 16
    applyWalkSpeed()
end)

hub.cleanups[#hub.cleanups + 1] = function()
    playing = false
    paused = false
end

print("Piano loaded")