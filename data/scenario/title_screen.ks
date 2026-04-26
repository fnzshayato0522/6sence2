[_tb_system_call storage=system/_title_screen.ks]


;==============================
; タイトル画面
;==============================


[hidemenubutton]

[tb_clear_images]

[tb_keyconfig  flag="0"  ]
[playbgm  volume="10"  time="1000"  loop="true"  storage="キスシーンMusMus-BGM-105a.mp3"  ]

;標準のメッセージレイヤを非表示


[tb_hide_message_window  ]

;タイトル表示


[bg  time="1000"  method="crossfade"  storage="背景/taitoru.jpg"  ]
*title

[glink  color="black"  text="はじめから"  x="240"  y="500"  size="20"  target="*start"  width=""  height=""  _clickable_img=""  ]
[glink  color="black"  text="つづきから"  x="240"  y="560"  size="20"  target="*load"  width=""  height=""  _clickable_img=""  ]
[s  ]

;-------ボタンが押されたときの処理


*start

[stopbgm  time="1000"  ]
[playse  volume="10"  time="1000"  buf="0"  storage="btn15.mp3"  ]
[showmenubutton]

[cm  ]
[tb_keyconfig  flag="1"  ]
[stopbgm  time="1000"  ]
[jump  storage="scene1.ks"  target=""  ]
[s  ]

;--------ロードが押された時の処理


*load

[playse  volume="10"  time="1000"  buf="0"  storage="btn15.mp3"  ]
[cm  ]
[showload]

[jump  target="*title"  storage=""  ]
[stopbgm  time="1000"  ]
[s  ]
