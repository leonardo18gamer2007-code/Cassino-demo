(()=>{'use strict';
const symbols=['🐯','🍀','💎','🔔','⭐','🧧'];
const weights=[1,2,2,3,3,4];
const $=id=>document.getElementById(id);
let credits=1000,bet=10,busy=false,sound=true;
const fmt=n=>n.toLocaleString('pt-BR');
function draw(){ $('credits').textContent=fmt(credits);$('bet').textContent=fmt(bet); }
function pick(){let total=weights.reduce((a,b)=>a+b,0),n=Math.random()*total;for(let i=0;i<symbols.length;i++){n-=weights[i];if(n<0)return symbols[i]}return symbols[0]}
function payout(a){if(a.every(x=>x===a[0])){if(a[0]==='🐯')return bet*10;if(a[0]==='💎')return bet*8;if(a[0]==='🍀')return bet*5;return bet*3}if(a[0]===a[1]||a[1]===a[2]||a[0]===a[2])return bet;return 0}
function tone(win){if(!sound)return;try{const C=window.AudioContext||window.webkitAudioContext;if(!C)return;const c=new C(),o=c.createOscillator(),g=c.createGain();o.connect(g);g.connect(c.destination);o.frequency.value=win?660:220;g.gain.value=.035;o.start();o.stop(c.currentTime+.12);o.onended=()=>c.close()}catch{}}
$('spin').addEventListener('click',()=>{if(busy)return;if(credits<bet){$('result').textContent='Créditos insuficientes. Reinicie a demonstração.';return}busy=true;credits-=bet;draw();$('spin').disabled=true;$('result').textContent='Girando...';const reels=[...document.querySelectorAll('.reel')];reels.forEach(r=>r.classList.add('spinning'));const result=[pick(),pick(),pick()];setTimeout(()=>{reels.forEach((r,i)=>{r.textContent=result[i];r.classList.remove('spinning')});const win=payout(result);if(win){credits+=win;$('result').textContent='✨ Você ganhou '+fmt(win)+' créditos fictícios!';}else $('result').textContent='Não foi dessa vez. Tente novamente!';tone(win>0);draw();busy=false;$('spin').disabled=false},950)});
$('betDown').addEventListener('click',()=>{if(!busy){bet=Math.max(10,bet-10);draw()}});
$('betUp').addEventListener('click',()=>{if(!busy){bet=Math.min(100,bet+10);draw()}});
$('reset').addEventListener('click',()=>{if(!busy){credits=1000;bet=10;$('result').textContent='Créditos fictícios restaurados!';draw()}});
$('soundToggle').addEventListener('click',()=>{sound=!sound;$('soundToggle').textContent=sound?'♫':'♪';$('soundToggle').style.opacity=sound?'1':'.5'});
draw();
})();