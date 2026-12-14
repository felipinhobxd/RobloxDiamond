-- Execute no modo de edicao apos importar o GLB no Workspace.
local manifest=game:GetService("HttpService"):JSONDecode([====[{"palette":{"Ink":[32,41,52],"Slate":[49,65,77],"Steel":[136,159,167],"Ivory":[230,228,208],"Copper":[200,119,66],"Petrol":[27,108,113],"Teal":[79,162,150],"Amber":[237,169,72],"Brick":[170,67,54],"Mint":[130,241,198],"Cyan":[70,210,238],"Violet":[152,100,224],"Rose":[234,105,166],"Indigo":[64,64,130],"Screen":[19,38,45],"Rubber":[29,32,35],"Oak":[166,101,60],"Walnut":[101,64,49],"Linen":[222,213,178],"Ochre":[176,119,58],"Olive":[72,108,71],"Leaf":[90,145,93],"LeafLight":[141,173,101],"Glass":[131,193,211],"Crystal":[108,213,244],"CrystalLight":[191,246,255],"CrystalDark":[47,139,185],"Stone":[101,84,73],"StoneWarm":[126,104,84],"StoneDark":[74,67,65],"Accent":[53,156,143],"LightCyan":[86,240,242],"LightViolet":[192,120,255],"LightAmber":[255,206,113],"LightWhite":[243,247,233],"Paper":[234,214,170]},"assets":{"M01":{"name":"Polidora rotativa","pack":"01_Casa","parts":[{"mesh":"M01_Body_Copper","center":[4.59,5.1225,0.39],"size":[11.3,6.995,2.14],"color":"Copper","group":"Body","triangles":336},{"mesh":"M01_Body_Ink","center":[3.095,4.39,0.0],"size":[11.09,8.72,3.55],"color":"Ink","group":"Body","triangles":432},{"mesh":"M01_Body_LightCyan","center":[-0.0424,2.305,1.4768],"size":[1.1024,0.3575,0.05],"color":"LightCyan","group":"Body","triangles":180},{"mesh":"M01_Body_Petrol","center":[0.0,3.75,0.0],"size":[4.77,6.7,3.45],"color":"Petrol","group":"Body","triangles":244},{"mesh":"M01_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M01_Body_Screen","center":[0.0,2.25,1.4624],"size":[1.7384,0.9375,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M01_Body_Steel","center":[0.67314,4.46216,0.5461],"size":[5.09429,7.93431,1.9322],"color":"Steel","group":"Body","triangles":328}]},"M02":{"name":"Amortecedor elétrico","pack":"01_Casa","parts":[{"mesh":"M02_Body_Copper","center":[-4.59,5.1225,0.39],"size":[11.3,6.995,2.14],"color":"Copper","group":"Body","triangles":336},{"mesh":"M02_Body_Ink","center":[-3.095,4.39,0.0],"size":[11.09,8.72,3.55],"color":"Ink","group":"Body","triangles":432},{"mesh":"M02_Body_LightCyan","center":[-0.0424,2.305,1.4768],"size":[1.1024,0.3575,0.05],"color":"LightCyan","group":"Body","triangles":180},{"mesh":"M02_Body_Petrol","center":[0.0,3.75,0.0],"size":[4.77,6.7,3.45],"color":"Petrol","group":"Body","triangles":244},{"mesh":"M02_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M02_Body_Screen","center":[0.0,2.25,1.4624],"size":[1.7384,0.9375,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M02_Body_Steel","center":[-0.67314,4.46216,0.5461],"size":[5.09429,7.93431,1.9322],"color":"Steel","group":"Body","triangles":328}]},"M03":{"name":"Escova automática","pack":"01_Casa","parts":[{"mesh":"M03_Body_Copper","center":[0.0,7.2125,5.66],"size":[5.68,13.025,12.17],"color":"Copper","group":"Body","triangles":360},{"mesh":"M03_Body_Ink","center":[0.0,6.7025,5.0],"size":[5.02,13.345,14.0],"color":"Ink","group":"Body","triangles":120},{"mesh":"M03_Body_LightCyan","center":[0.0,7.4404,5.1],"size":[5.24,11.2392,13.4],"color":"LightCyan","group":"Body","triangles":300},{"mesh":"M03_Body_Petrol","center":[0.0,6.88,5.0],"size":[5.51,12.96,14.3],"color":"Petrol","group":"Body","triangles":360},{"mesh":"M03_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M03_Body_Screen","center":[-1.15,1.9,1.1118],"size":[1.0004,0.6,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M03_Body_Slate","center":[0.0,6.75,0.0],"size":[4.58,12.8,0.63],"color":"Slate","group":"Body","triangles":120},{"mesh":"M03_Body_Steel","center":[0.0,1.07798,1.16858],"size":[3.748,1.16595,0.19636],"color":"Steel","group":"Body","triangles":80}]},"M04":{"name":"Ventilador de resfriamento","pack":"01_Casa","parts":[{"mesh":"M04_Body_Copper","center":[0.0,5.0,0.34],"size":[4.28,4.28,0.54],"color":"Copper","group":"Body","triangles":604},{"mesh":"M04_Body_Ink","center":[0.0,3.45,0.0],"size":[4.9,6.84,3.55],"color":"Ink","group":"Body","triangles":520},{"mesh":"M04_Body_LightCyan","center":[-0.156,1.44762,0.9898],"size":[0.416,0.13794,0.05],"color":"LightCyan","group":"Body","triangles":120},{"mesh":"M04_Body_Petrol","center":[0.0,2.06031,0.0],"size":[4.77,3.32062,3.45],"color":"Petrol","group":"Body","triangles":368},{"mesh":"M04_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M04_Body_Screen","center":[0.0,1.41,0.9814],"size":[1.066,0.4275,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M04_Body_Slate","center":[0.0,2.42,0.0],"size":[1.38,4.07,1.54],"color":"Slate","group":"Body","triangles":60},{"mesh":"M04_Body_Steel","center":[0.0,3.6561,0.81338],"size":[3.748,6.3222,0.90676],"color":"Steel","group":"Body","triangles":592},{"mesh":"M04_Fan_Ivory","center":[0.0,5.0,0.32],"size":[3.31741,3.31741,0.115],"color":"Ivory","group":"Fan","triangles":480}]},"M05":{"name":"Sistema de lubrificação","pack":"01_Casa","parts":[{"mesh":"M05_Body_Copper","center":[-0.05,3.51,0.0],"size":[3.34,4.22,2.16],"color":"Copper","group":"Body","triangles":1500},{"mesh":"M05_Body_Ink","center":[0.0,0.8075,0.0],"size":[4.9,1.555,3.55],"color":"Ink","group":"Body","triangles":120},{"mesh":"M05_Body_LightCyan","center":[1.046,1.27686,1.2912],"size":[0.384,0.17182,0.05],"color":"LightCyan","group":"Body","triangles":120},{"mesh":"M05_Body_Petrol","center":[0.0,2.61,0.0],"size":[4.77,4.42,3.45],"color":"Petrol","group":"Body","triangles":256},{"mesh":"M05_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M05_Body_Screen","center":[1.19,1.23,1.2816],"size":[0.984,0.5325,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M05_Body_Slate","center":[1.18,1.04,0.35],"size":[1.55,0.9,1.63],"color":"Slate","group":"Body","triangles":60},{"mesh":"M05_Body_Steel","center":[0.0,1.7935,0.9399],"size":[3.748,2.597,0.7798],"color":"Steel","group":"Body","triangles":204}]},"M06":{"name":"Ar condicionado","pack":"01_Casa","parts":[{"mesh":"M06_Body_Ink","center":[0.0,3.5375,0.0],"size":[4.9,7.015,3.55],"color":"Ink","group":"Body","triangles":600},{"mesh":"M06_Body_LightCyan","center":[1.94,5.96,0.76],"size":[0.62,0.1,0.08],"color":"LightCyan","group":"Body","triangles":60},{"mesh":"M06_Body_Petrol","center":[0.0,3.5225,0.0],"size":[6.0,6.245,3.45],"color":"Petrol","group":"Body","triangles":120},{"mesh":"M06_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M06_Body_Slate","center":[0.0,4.95,0.59],"size":[5.46,2.85,0.16],"color":"Slate","group":"Body","triangles":60},{"mesh":"M06_Body_Steel","center":[0.0,0.54,1.1715],"size":[3.748,0.09,0.19053],"color":"Steel","group":"Body","triangles":40}]},"M07":{"name":"Lançador de ar comprimido","pack":"02_Garagem","parts":[{"mesh":"M07_Body_Amber","center":[0.0,2.77,0.0],"size":[4.77,4.74,3.45],"color":"Amber","group":"Body","triangles":120},{"mesh":"M07_Body_Brick","center":[-0.84,2.545,-0.0],"size":[1.52,3.53,1.52],"color":"Brick","group":"Body","triangles":156},{"mesh":"M07_Body_Copper","center":[-0.07,2.875,-0.0],"size":[3.34,4.19,1.52],"color":"Copper","group":"Body","triangles":632},{"mesh":"M07_Body_Ink","center":[0.0,2.50325,0.0],"size":[4.9,4.9465,3.55],"color":"Ink","group":"Body","triangles":452},{"mesh":"M07_Body_LightCyan","center":[0.6208,3.18224,1.0597],"size":[0.2912,0.15488,0.05],"color":"LightCyan","group":"Body","triangles":120},{"mesh":"M07_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M07_Body_Screen","center":[0.73,3.14,1.0471],"size":[0.7462,0.48,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M07_Body_Steel","center":[0.0,2.1025,0.18338],"size":[3.748,3.215,2.16676],"color":"Steel","group":"Body","triangles":2128}]},"M08":{"name":"Polidora de tambor","pack":"02_Garagem","parts":[{"mesh":"M08_Body_Amber","center":[0.0,2.805,0.0],"size":[4.77,4.81,3.45],"color":"Amber","group":"Body","triangles":280},{"mesh":"M08_Body_Copper","center":[0.0,3.3,1.76],"size":[3.3,3.3,0.24],"color":"Copper","group":"Body","triangles":512},{"mesh":"M08_Body_Ink","center":[0.0,2.35,0.0225],"size":[4.9,4.64,3.595],"color":"Ink","group":"Body","triangles":248},{"mesh":"M08_Body_LightCyan","center":[-1.674,1.3495,1.7226],"size":[0.384,0.1815,0.05],"color":"LightCyan","group":"Body","triangles":120},{"mesh":"M08_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M08_Body_Screen","center":[-1.53,1.3,1.7118],"size":[0.984,0.5625,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M08_Body_Slate","center":[-0.04614,1.915,0.70877],"size":[4.16772,2.91473,2.00246],"color":"Slate","group":"Body","triangles":308},{"mesh":"M08_Body_Steel","center":[-0.1115,0.78748,1.41832],"size":[3.971,0.58495,0.68416],"color":"Steel","group":"Body","triangles":80}]},"M09":{"name":"Turbo compressor","pack":"02_Garagem","parts":[{"mesh":"M09_Body_Amber","center":[0.0,2.77,0.0],"size":[4.77,4.74,3.45],"color":"Amber","group":"Body","triangles":120},{"mesh":"M09_Body_Brick","center":[0.0,2.545,-0.0],"size":[1.52,3.53,1.52],"color":"Brick","group":"Body","triangles":156},{"mesh":"M09_Body_Copper","center":[-1.295,3.445,-0.47],"size":[0.89,3.05,0.28],"color":"Copper","group":"Body","triangles":476},{"mesh":"M09_Body_Ink","center":[0.0,2.50325,0.0],"size":[4.9,4.9465,3.55],"color":"Ink","group":"Body","triangles":376},{"mesh":"M09_Body_LightCyan","center":[0.6208,3.18224,1.0597],"size":[0.2912,0.15488,0.05],"color":"LightCyan","group":"Body","triangles":120},{"mesh":"M09_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M09_Body_Screen","center":[0.73,3.14,1.0471],"size":[0.7462,0.48,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M09_Body_Steel","center":[0.0,2.1025,0.18338],"size":[3.748,3.215,2.16676],"color":"Steel","group":"Body","triangles":1104}]},"M10":{"name":"Motor V8 de polimento","pack":"02_Garagem","parts":[{"mesh":"M10_Body_Amber","center":[0.0,1.725,0.0],"size":[4.77,2.65,3.45],"color":"Amber","group":"Body","triangles":572},{"mesh":"M10_Body_Brick","center":[0.0,2.28,0.0],"size":[3.08,2.93,2.78],"color":"Brick","group":"Body","triangles":60},{"mesh":"M10_Body_Copper","center":[0.0,4.5,0.0],"size":[1.51,0.39,2.54],"color":"Copper","group":"Body","triangles":60},{"mesh":"M10_Body_Ink","center":[0.0,1.65325,0.0],"size":[4.9,3.2465,3.55],"color":"Ink","group":"Body","triangles":240},{"mesh":"M10_Body_LightCyan","center":[-1.674,1.3495,1.7226],"size":[0.384,0.1815,0.05],"color":"LightCyan","group":"Body","triangles":120},{"mesh":"M10_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M10_Body_Screen","center":[-1.53,1.3,1.7118],"size":[0.984,0.5625,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M10_Body_Slate","center":[-1.53,1.3,1.62],"size":[1.2,0.75,0.18],"color":"Slate","group":"Body","triangles":60},{"mesh":"M10_Body_Steel","center":[-0.10014,2.56665,0.25272],"size":[3.99371,4.1433,3.01537],"color":"Steel","group":"Body","triangles":1072}]},"M11":{"name":"Polidor de arcos","pack":"02_Garagem","parts":[{"mesh":"M11_Body_Amber","center":[0.0,2.04,0.0],"size":[4.77,3.28,3.45],"color":"Amber","group":"Body","triangles":120},{"mesh":"M11_Body_Copper","center":[0.0,6.07193,0.35577],"size":[3.0264,4.88254,0.44845],"color":"Copper","group":"Body","triangles":760},{"mesh":"M11_Body_Ink","center":[0.0,0.3507,0.0],"size":[4.9,0.6414,3.55],"color":"Ink","group":"Body","triangles":284},{"mesh":"M11_Body_LightCyan","center":[0.0,5.11945,0.9488],"size":[2.2136,5.97471,1.0176],"color":"LightCyan","group":"Body","triangles":692},{"mesh":"M11_Body_Rubber","center":[0.0,0.48,0.0],"size":[4.05,0.96,2.84],"color":"Rubber","group":"Body","triangles":992},{"mesh":"M11_Body_Screen","center":[0.0,4.78013,0.8859],"size":[2.0254,5.89775,1.1718],"color":"Screen","group":"Body","triangles":216},{"mesh":"M11_Body_Slate","center":[0.0,5.15159,0.435],"size":[3.72517,6.91319,1.97],"color":"Slate","group":"Body","triangles":512},{"mesh":"M11_Body_Steel","center":[0.0,1.13093,0.12075],"size":[4.23,1.51965,2.6993],"color":"Steel","group":"Body","triangles":560}]},"M12":{"name":"Parede de ferramentas","pack":"02_Garagem","parts":[{"mesh":"M12_Body_Amber","center":[0.0,3.5225,0.0],"size":[6.0,6.245,3.45],"color":"Amber","group":"Body","triangles":180},{"mesh":"M12_Body_Copper","center":[-1.69,4.86,0.79],"size":[0.38394,1.1476,0.17],"color":"Copper","group":"Body","triangles":60},{"mesh":"M12_Body_Ink","center":[0.0,2.89405,0.0],"size":[4.9,5.7281,3.55],"color":"Ink","group":"Body","triangles":860},{"mesh":"M12_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M12_Body_Slate","center":[0.0,4.95,0.59],"size":[5.46,2.85,0.16],"color":"Slate","group":"Body","triangles":60},{"mesh":"M12_Body_Steel","center":[-0.025,3.04,0.98338],"size":[3.81,5.09,0.56676],"color":"Steel","group":"Body","triangles":340},{"mesh":"M12_Body_Teal","center":[0.53,4.86,0.79],"size":[0.24913,1.15407,0.17],"color":"Teal","group":"Body","triangles":60}]},"M13":{"name":"Torre de lixamento","pack":"03_Oficina","parts":[{"mesh":"M13_Body_Ink","center":[0.0,4.02925,0.0],"size":[4.9,7.9985,3.55],"color":"Ink","group":"Body","triangles":660},{"mesh":"M13_Body_LightCyan","center":[-1.674,1.3495,1.7226],"size":[0.384,0.1815,0.05],"color":"LightCyan","group":"Body","triangles":120},{"mesh":"M13_Body_Ochre","center":[0.0,5.0,1.12],"size":[1.85,7.82,0.27],"color":"Ochre","group":"Body","triangles":60},{"mesh":"M13_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M13_Body_Screen","center":[-1.53,1.3,1.7118],"size":[0.984,0.5625,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M13_Body_Slate","center":[-0.4275,5.0,0.325],"size":[3.405,9.0,2.77],"color":"Slate","group":"Body","triangles":120},{"mesh":"M13_Body_Steel","center":[-0.1115,0.78748,1.41832],"size":[3.971,0.58495,0.68416],"color":"Steel","group":"Body","triangles":80},{"mesh":"M13_Body_Teal","center":[0.0,5.0125,0.0],"size":[4.77,9.225,3.45],"color":"Teal","group":"Body","triangles":120}]},"M14":{"name":"Máquina de polimento CNC","pack":"03_Oficina","parts":[{"mesh":"M14_Body_Copper","center":[1.02,4.77,2.4339],"size":[0.14,1.38,0.14],"color":"Copper","group":"Body","triangles":124},{"mesh":"M14_Body_Glass","center":[-0.56,4.71,2.2743],"size":[3.39,3.1,0.09],"color":"Glass","group":"Body","triangles":60},{"mesh":"M14_Body_Ink","center":[0.1275,2.6025,0.2922],"size":[5.155,5.145,4.1344],"color":"Ink","group":"Body","triangles":120},{"mesh":"M14_Body_LightCyan","center":[2.0862,4.55028,2.3769],"size":[0.6188,0.39182,0.05],"color":"LightCyan","group":"Body","triangles":180},{"mesh":"M14_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M14_Body_Screen","center":[2.11,4.49,2.3619],"size":[0.9758,1.0275,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M14_Body_Slate","center":[-0.55,4.71,2.0349],"size":[3.85,3.58,0.23],"color":"Slate","group":"Body","triangles":60},{"mesh":"M14_Body_Steel","center":[0.39945,2.26468,1.74407],"size":[4.5469,3.53935,1.33566],"color":"Steel","group":"Body","triangles":80},{"mesh":"M14_Body_Teal","center":[0.0,4.1585,0.0],"size":[6.05,7.517,3.99],"color":"Teal","group":"Body","triangles":120}]},"M15":{"name":"Braço robótico","pack":"03_Oficina","parts":[{"mesh":"M15_Body_Copper","center":[-0.335,3.355,0.02],"size":[1.50276,2.92371,0.94607],"color":"Copper","group":"Body","triangles":124},{"mesh":"M15_Body_Ink","center":[0.26,2.64,0.0],"size":[5.42,5.22,3.55],"color":"Ink","group":"Body","triangles":240},{"mesh":"M15_Body_LightCyan","center":[-0.0422,1.15332,1.5326],"size":[1.0972,0.15158,0.05],"color":"LightCyan","group":"Body","triangles":180},{"mesh":"M15_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M15_Body_Screen","center":[0.0,1.13,1.5218],"size":[1.7302,0.3975,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M15_Body_Slate","center":[0.2875,4.115,0.035],"size":[3.035,5.58,1.38],"color":"Slate","group":"Body","triangles":672},{"mesh":"M15_Body_Steel","center":[0.0,3.5925,0.8902],"size":[3.748,6.195,1.3604],"color":"Steel","group":"Body","triangles":452},{"mesh":"M15_Body_Teal","center":[0.27099,3.54127,0.0],"size":[5.31197,6.28254,3.6],"color":"Teal","group":"Body","triangles":464}]},"M16":{"name":"Unidade de filtragem de ar","pack":"03_Oficina","parts":[{"mesh":"M16_Body_Ink","center":[0.0,3.5375,0.0],"size":[4.9,7.015,3.55],"color":"Ink","group":"Body","triangles":600},{"mesh":"M16_Body_LightCyan","center":[1.94,5.96,0.76],"size":[0.62,0.1,0.08],"color":"LightCyan","group":"Body","triangles":60},{"mesh":"M16_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M16_Body_Slate","center":[0.0,4.95,0.59],"size":[5.46,2.85,0.16],"color":"Slate","group":"Body","triangles":60},{"mesh":"M16_Body_Steel","center":[0.0,0.54,1.1715],"size":[3.748,0.09,0.19053],"color":"Steel","group":"Body","triangles":40},{"mesh":"M16_Body_Teal","center":[0.0,3.5225,0.0],"size":[6.0,6.245,3.45],"color":"Teal","group":"Body","triangles":120}]},"M17":{"name":"Estação de afiação","pack":"03_Oficina","parts":[{"mesh":"M17_Body_Amber","center":[-0.58,4.86,0.79],"size":[0.24913,1.15407,0.17],"color":"Amber","group":"Body","triangles":60},{"mesh":"M17_Body_Copper","center":[-0.63598,4.6119,0.91],"size":[2.49197,1.6438,0.44],"color":"Copper","group":"Body","triangles":572},{"mesh":"M17_Body_Ink","center":[0.0,2.89405,0.0],"size":[4.9,5.7281,3.55],"color":"Ink","group":"Body","triangles":1100},{"mesh":"M17_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M17_Body_Slate","center":[0.0,4.95,0.59],"size":[5.46,2.85,0.16],"color":"Slate","group":"Body","triangles":60},{"mesh":"M17_Body_Steel","center":[-0.025,3.04,0.98338],"size":[3.81,5.09,0.56676],"color":"Steel","group":"Body","triangles":852},{"mesh":"M17_Body_Teal","center":[0.0,3.5225,0.0],"size":[6.0,6.245,3.45],"color":"Teal","group":"Body","triangles":180}]},"M18":{"name":"Coletor de poeira do ciclone","pack":"03_Oficina","parts":[{"mesh":"M18_Body_Copper","center":[-0.275,5.11,0.0],"size":[3.79,7.42,3.06],"color":"Copper","group":"Body","triangles":1500},{"mesh":"M18_Body_Ink","center":[0.0,0.8075,0.0],"size":[4.9,1.555,3.55],"color":"Ink","group":"Body","triangles":120},{"mesh":"M18_Body_LightCyan","center":[1.046,1.27686,1.2912],"size":[0.384,0.17182,0.05],"color":"LightCyan","group":"Body","triangles":120},{"mesh":"M18_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M18_Body_Screen","center":[1.19,1.23,1.2816],"size":[0.984,0.5325,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M18_Body_Slate","center":[1.18,1.04,0.35],"size":[1.55,0.9,1.63],"color":"Slate","group":"Body","triangles":60},{"mesh":"M18_Body_Steel","center":[0.0,2.8815,1.035],"size":[3.748,4.773,0.97],"color":"Steel","group":"Body","triangles":204},{"mesh":"M18_Body_Teal","center":[0.0,4.21,0.0],"size":[4.77,7.62,3.45],"color":"Teal","group":"Body","triangles":256}]},"M19":{"name":"Polidor de laser","pack":"04_Laboratorio","parts":[{"mesh":"M19_Body_Copper","center":[0.0,5.80385,0.3558],"size":[2.5448,4.3371,0.44841],"color":"Copper","group":"Body","triangles":760},{"mesh":"M19_Body_Ink","center":[0.0,0.23,0.0],"size":[4.9,0.4,3.55],"color":"Ink","group":"Body","triangles":60},{"mesh":"M19_Body_Ivory","center":[0.0,2.04,0.0],"size":[4.77,3.28,3.45],"color":"Ivory","group":"Body","triangles":120},{"mesh":"M19_Body_LightCyan","center":[0.0,4.87984,0.9238],"size":[1.8552,5.49551,1.0676],"color":"LightCyan","group":"Body","triangles":816},{"mesh":"M19_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M19_Body_Screen","center":[0.0,4.56712,0.8859],"size":[2.0254,5.47175,1.1718],"color":"Screen","group":"Body","triangles":216},{"mesh":"M19_Body_Slate","center":[0.0,4.86261,0.435],"size":[3.17691,6.33523,1.97],"color":"Slate","group":"Body","triangles":512},{"mesh":"M19_Body_Steel","center":[0.0,1.19288,1.27332],"size":[3.748,1.39575,0.39416],"color":"Steel","group":"Body","triangles":80}]},"M20":{"name":"Gerador de plasma","pack":"04_Laboratorio","parts":[{"mesh":"M20_Body_Copper","center":[0.0,3.23,0.0],"size":[2.41304,4.54,2.70975],"color":"Copper","group":"Body","triangles":1520},{"mesh":"M20_Body_Glass","center":[0.0,3.25,0.0],"size":[2.8712,4.78,2.8712],"color":"Glass","group":"Body","triangles":108},{"mesh":"M20_Body_Ink","center":[0.0,0.905,0.0],"size":[4.9,1.75,3.55],"color":"Ink","group":"Body","triangles":120},{"mesh":"M20_Body_Ivory","center":[0.0,2.675,0.0],"size":[4.77,4.55,3.45],"color":"Ivory","group":"Body","triangles":668},{"mesh":"M20_Body_LightViolet","center":[0.0,3.25,0.0341],"size":[3.1044,4.94,3.1726],"color":"LightViolet","group":"Body","triangles":1456},{"mesh":"M20_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M20_Body_Screen","center":[0.0,1.42,1.5822],"size":[1.9024,0.54,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M20_Body_Slate","center":[0.0,3.26,0.0],"size":[3.3448,5.54,3.3448],"color":"Slate","group":"Body","triangles":312},{"mesh":"M20_Body_Steel","center":[0.0,0.85318,1.35392],"size":[3.748,0.71635,0.55536],"color":"Steel","group":"Body","triangles":80}]},"M21":{"name":"Ressonador sônico","pack":"04_Laboratorio","parts":[{"mesh":"M21_Body_Copper","center":[0.0,5.40979,0.35527],"size":[3.422,3.60241,0.44945],"color":"Copper","group":"Body","triangles":760},{"mesh":"M21_Body_Ink","center":[0.0,0.23,0.0],"size":[4.9,0.4,3.55],"color":"Ink","group":"Body","triangles":60},{"mesh":"M21_Body_Ivory","center":[0.0,2.04,0.0],"size":[4.77,3.28,3.45],"color":"Ivory","group":"Body","triangles":120},{"mesh":"M21_Body_LightAmber","center":[0.0,4.05,0.46],"size":[2.82,0.46,0.42],"color":"LightAmber","group":"Body","triangles":248},{"mesh":"M21_Body_LightCyan","center":[0.0,4.44304,0.9488],"size":[2.508,4.62191,1.0176],"color":"LightCyan","group":"Body","triangles":692},{"mesh":"M21_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M21_Body_Screen","center":[0.0,4.08187,0.8859],"size":[2.0254,4.50125,1.1718],"color":"Screen","group":"Body","triangles":216},{"mesh":"M21_Body_Slate","center":[0.0,4.51576,0.435],"size":[4.15336,5.64151,1.97],"color":"Slate","group":"Body","triangles":512},{"mesh":"M21_Body_Steel","center":[0.0,1.19288,1.27332],"size":[3.748,1.39575,0.39416],"color":"Steel","group":"Body","triangles":80}]},"M22":{"name":"Painel de calibração","pack":"04_Laboratorio","parts":[{"mesh":"M22_Body_Copper","center":[1.52,5.2,0.805],"size":[0.32,1.42,0.25],"color":"Copper","group":"Body","triangles":372},{"mesh":"M22_Body_Ink","center":[0.0,3.0525,0.0],"size":[4.9,6.045,3.55],"color":"Ink","group":"Body","triangles":120},{"mesh":"M22_Body_Ivory","center":[0.0,3.5225,0.0],"size":[6.0,6.245,3.45],"color":"Ivory","group":"Body","triangles":120},{"mesh":"M22_Body_LightCyan","center":[-0.3724,5.3155,0.9039],"size":[2.3184,0.5775,0.05],"color":"LightCyan","group":"Body","triangles":240},{"mesh":"M22_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M22_Body_Screen","center":[-0.63,5.2,0.8877],"size":[2.6404,1.3125,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M22_Body_Slate","center":[0.0,4.95,0.59],"size":[5.46,2.85,0.16],"color":"Slate","group":"Body","triangles":60},{"mesh":"M22_Body_Steel","center":[-0.0756,2.54748,1.05743],"size":[3.8992,4.10495,0.41866],"color":"Steel","group":"Body","triangles":80}]},"M23":{"name":"Reator de fusão","pack":"04_Laboratorio","parts":[{"mesh":"M23_Body_Copper","center":[0.0,4.42,0.0],"size":[2.97872,6.92,3.39478],"color":"Copper","group":"Body","triangles":1520},{"mesh":"M23_Body_Glass","center":[0.0,4.44,0.0],"size":[3.6472,7.16,3.6472],"color":"Glass","group":"Body","triangles":108},{"mesh":"M23_Body_Ink","center":[0.0,0.905,0.0],"size":[4.9,1.75,3.55],"color":"Ink","group":"Body","triangles":120},{"mesh":"M23_Body_Ivory","center":[0.0,3.865,0.0],"size":[4.77,6.93,3.45],"color":"Ivory","group":"Body","triangles":668},{"mesh":"M23_Body_LightAmber","center":[0.0,4.44,0.0],"size":[3.9164,7.32,3.9164],"color":"LightAmber","group":"Body","triangles":1456},{"mesh":"M23_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M23_Body_Screen","center":[0.0,1.42,1.5822],"size":[1.9024,0.54,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M23_Body_Slate","center":[0.0,4.45,0.0],"size":[4.2488,7.92,4.2488],"color":"Slate","group":"Body","triangles":312},{"mesh":"M23_Body_Steel","center":[0.0,0.85318,1.35392],"size":[3.748,0.71635,0.55536],"color":"Steel","group":"Body","triangles":80}]},"M24":{"name":"Fábrica de nanorrobôs","pack":"04_Laboratorio","parts":[{"mesh":"M24_Body_Glass","center":[0.0,4.45,0.0],"size":[2.76,2.29,2.76],"color":"Glass","group":"Body","triangles":224},{"mesh":"M24_Body_Ink","center":[0.0,1.175,0.1011],"size":[4.9,2.29,3.7522],"color":"Ink","group":"Body","triangles":120},{"mesh":"M24_Body_Ivory","center":[0.0,1.93,0.0],"size":[5.44,3.06,3.45],"color":"Ivory","group":"Body","triangles":120},{"mesh":"M24_Body_LightCyan","center":[0.0,3.22057,0.30485],"size":[2.82,2.7835,3.4297],"color":"LightCyan","group":"Body","triangles":1112},{"mesh":"M24_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M24_Body_Screen","center":[0.0,1.91,1.9797],"size":[1.927,0.615,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M24_Body_Slate","center":[0.0,3.54,0.0],"size":[3.26,0.48,3.26],"color":"Slate","group":"Body","triangles":76},{"mesh":"M24_Body_Steel","center":[0.0,1.07918,1.55297],"size":[3.748,1.16835,0.95346],"color":"Steel","group":"Body","triangles":80}]},"M25":{"name":"Supercomputador","pack":"04_Laboratorio","parts":[{"mesh":"M25_Body_Ink","center":[0.0,4.62982,0.0],"size":[4.9,9.19964,3.55],"color":"Ink","group":"Body","triangles":1200},{"mesh":"M25_Body_Ivory","center":[0.0,4.6109,0.0],"size":[5.16,8.4218,3.45],"color":"Ivory","group":"Body","triangles":120},{"mesh":"M25_Body_LightCyan","center":[0.5381,5.30009,1.21745],"size":[2.8738,7.45219,1.0835],"color":"LightCyan","group":"Body","triangles":1260},{"mesh":"M25_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M25_Body_Screen","center":[0.0,8.90464,0.6821],"size":[2.6322,0.4875,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M25_Body_Slate","center":[0.0,4.68,1.3624],"size":[4.66,7.53808,0.16],"color":"Slate","group":"Body","triangles":120},{"mesh":"M25_Body_Steel","center":[0.0,4.60879,0.95503],"size":[3.748,8.22759,0.62346],"color":"Steel","group":"Body","triangles":80}]},"M26":{"name":"Polidor de buracos negros","pack":"05_Porao","parts":[{"mesh":"M26_Body_Copper","center":[0.0,5.26,0.0],"size":[4.45495,3.31682,3.43633],"color":"Copper","group":"Body","triangles":512},{"mesh":"M26_Body_Indigo","center":[0.0,1.5775,0.0],"size":[4.77,2.355,3.45],"color":"Indigo","group":"Body","triangles":120},{"mesh":"M26_Body_Ink","center":[0.0,0.985,0.0],"size":[4.9,1.91,3.55],"color":"Ink","group":"Body","triangles":120},{"mesh":"M26_Body_LightAmber","center":[0.0,5.26,0.0],"size":[2.46614,2.61261,1.20419],"color":"LightAmber","group":"Body","triangles":512},{"mesh":"M26_Body_LightViolet","center":[0.0,3.9998,0.16025],"size":[3.42328,5.03008,2.92589],"color":"LightViolet","group":"Body","triangles":692},{"mesh":"M26_Body_Rubber","center":[0.0,3.2275,0.0],"size":[4.05,6.455,2.822],"color":"Rubber","group":"Body","triangles":592},{"mesh":"M26_Body_Screen","center":[0.0,1.56,1.5826],"size":[1.9106,0.57,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M26_Body_Slate","center":[0.0,3.855,0.0],"size":[4.56435,3.54276,0.65685],"color":"Slate","group":"Body","triangles":248},{"mesh":"M26_Body_Steel","center":[0.0,0.91558,1.35452],"size":[3.748,0.84115,0.55656],"color":"Steel","group":"Body","triangles":80}]},"M27":{"name":"Alterador de realidade","pack":"05_Porao","parts":[{"mesh":"M27_Body_Copper","center":[0.0,4.52,0.0],"size":[4.308,3.95894,1.77012],"color":"Copper","group":"Body","triangles":512},{"mesh":"M27_Body_Indigo","center":[0.0,0.46,0.0],"size":[4.77,0.12,3.45],"color":"Indigo","group":"Body","triangles":60},{"mesh":"M27_Body_Ink","center":[0.0,0.82,0.0],"size":[4.9,1.58,3.55],"color":"Ink","group":"Body","triangles":120},{"mesh":"M27_Body_LightCyan","center":[0.0,4.52,0.0],"size":[2.9797,4.49286,4.37996],"color":"LightCyan","group":"Body","triangles":512},{"mesh":"M27_Body_LightViolet","center":[0.23608,3.54,-0.3148],"size":[3.71314,4.89038,3.64058],"color":"LightViolet","group":"Body","triangles":552},{"mesh":"M27_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M27_Body_Screen","center":[0.0,1.25,1.4118],"size":[1.8532,0.54,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M27_Body_Slate","center":[0.22637,3.59,-0.30217],"size":[3.93093,6.1345,3.8619],"color":"Slate","group":"Body","triangles":372},{"mesh":"M27_Body_Steel","center":[0.0,0.76818,1.26832],"size":[3.748,0.54635,0.38416],"color":"Steel","group":"Body","triangles":80},{"mesh":"M27_Body_Violet","center":[0.0,4.52,0.0],"size":[2.84464,4.21513,4.08144],"color":"Violet","group":"Body","triangles":512}]},"M28":{"name":"Erosor cronológico","pack":"05_Porao","parts":[{"mesh":"M28_Body_Copper","center":[0.0,5.5575,0.1725],"size":[5.06,9.305,2.725],"color":"Copper","group":"Body","triangles":752},{"mesh":"M28_Body_Indigo","center":[0.0,0.46,0.0],"size":[4.77,0.12,3.45],"color":"Indigo","group":"Body","triangles":60},{"mesh":"M28_Body_Ink","center":[0.0,4.4975,0.0],"size":[4.9,8.935,3.55],"color":"Ink","group":"Body","triangles":780},{"mesh":"M28_Body_Ivory","center":[0.0,7.4,1.02],"size":[3.6,3.6,0.6],"color":"Ivory","group":"Body","triangles":220},{"mesh":"M28_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M28_Body_Screen","center":[0.0,2.82,0.72],"size":[3.16,3.66,0.09],"color":"Screen","group":"Body","triangles":60},{"mesh":"M28_Body_Slate","center":[0.26,7.51,1.48],"size":[0.65321,0.3042,0.073],"color":"Slate","group":"Body","triangles":60},{"mesh":"M28_Body_Steel","center":[0.0,0.54,1.1715],"size":[3.748,0.09,0.19053],"color":"Steel","group":"Body","triangles":40},{"mesh":"M28_Body_Walnut","center":[0.0,5.33,-0.28],"size":[5.26,9.3,1.86],"color":"Walnut","group":"Body","triangles":60}]},"M29":{"name":"Estabilizador gravitacional","pack":"05_Porao","parts":[{"mesh":"M29_Body_Glass","center":[0.0,4.91,-0.0],"size":[3.1428,7.92,3.1428],"color":"Glass","group":"Body","triangles":92},{"mesh":"M29_Body_Indigo","center":[0.0,4.325,0.0],"size":[4.77,7.85,3.45],"color":"Indigo","group":"Body","triangles":668},{"mesh":"M29_Body_Ink","center":[0.0,0.905,0.0],"size":[4.9,1.75,3.55],"color":"Ink","group":"Body","triangles":120},{"mesh":"M29_Body_LightCyan","center":[0.0,4.9,0.0],"size":[4.0382,8.24,4.0382],"color":"LightCyan","group":"Body","triangles":1594},{"mesh":"M29_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M29_Body_Screen","center":[0.0,1.42,1.5822],"size":[1.9024,0.54,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M29_Body_Slate","center":[0.0,4.91,0.0],"size":[4.3844,8.84,4.3844],"color":"Slate","group":"Body","triangles":312},{"mesh":"M29_Body_Steel","center":[0.0,4.6475,0.04991],"size":[3.748,8.305,3.16339],"color":"Steel","group":"Body","triangles":576}]},"M30":{"name":"Forja de energia","pack":"05_Porao","parts":[{"mesh":"M30_Body_Copper","center":[0.0,5.4,0.0],"size":[2.9312,8.88,2.9312],"color":"Copper","group":"Body","triangles":2544},{"mesh":"M30_Body_Indigo","center":[0.0,4.845,0.0],"size":[4.77,8.89,3.45],"color":"Indigo","group":"Body","triangles":668},{"mesh":"M30_Body_Ink","center":[0.0,0.905,0.0],"size":[4.9,1.75,3.55],"color":"Ink","group":"Body","triangles":120},{"mesh":"M30_Body_LightAmber","center":[0.0,5.42,0.0],"size":[3.3683,9.28,3.3683],"color":"LightAmber","group":"Body","triangles":2864},{"mesh":"M30_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M30_Body_Screen","center":[0.0,1.42,1.5822],"size":[1.9024,0.54,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M30_Body_Slate","center":[0.0,5.43,0.0],"size":[3.6386,9.88,3.6386],"color":"Slate","group":"Body","triangles":312},{"mesh":"M30_Body_Steel","center":[0.0,0.85318,1.35392],"size":[3.748,0.71635,0.55536],"color":"Steel","group":"Body","triangles":80}]},"M31":{"name":"Bateria de antimatéria","pack":"05_Porao","parts":[{"mesh":"M31_Body_Copper","center":[0.0,4.155,0.0],"size":[3.956,5.246,2.636],"color":"Copper","group":"Body","triangles":4096},{"mesh":"M31_Body_Indigo","center":[0.0,4.0125,0.0],"size":[4.77,7.225,3.45],"color":"Indigo","group":"Body","triangles":120},{"mesh":"M31_Body_Ink","center":[0.0,3.515,0.0],"size":[4.9,6.97,3.55],"color":"Ink","group":"Body","triangles":744},{"mesh":"M31_Body_LightViolet","center":[0.0,3.48981,0.08905],"size":[3.956,4.78039,2.8141],"color":"LightViolet","group":"Body","triangles":4516},{"mesh":"M31_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M31_Body_Screen","center":[0.0,1.16,1.4573],"size":[1.8368,0.4575,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M31_Body_Steel","center":[0.0,0.74408,1.29157],"size":[3.748,0.49815,0.43066],"color":"Steel","group":"Body","triangles":80}]},"M32":{"name":"Amplificador do infinito","pack":"05_Porao","parts":[{"mesh":"M32_Body_Copper","center":[0.0,4.75,0.17],"size":[10.38,4.74,0.22],"color":"Copper","group":"Body","triangles":1280},{"mesh":"M32_Body_Glass","center":[0.0,4.75,0.0],"size":[9.3,3.66,0.08],"color":"Glass","group":"Body","triangles":504},{"mesh":"M32_Body_Indigo","center":[0.0,3.865,0.0],"size":[10.8,6.93,3.45],"color":"Indigo","group":"Body","triangles":1340},{"mesh":"M32_Body_Ink","center":[0.0,0.815,0.0],"size":[4.9,1.57,3.55],"color":"Ink","group":"Body","triangles":120},{"mesh":"M32_Body_LightCyan","center":[-2.82,4.75,0.26],"size":[3.99,3.99,0.17],"color":"LightCyan","group":"Body","triangles":640},{"mesh":"M32_Body_LightViolet","center":[2.0729,3.97483,0.82055],"size":[5.4842,5.54034,1.2911],"color":"LightViolet","group":"Body","triangles":820},{"mesh":"M32_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.05,0.18,2.822],"color":"Rubber","group":"Body","triangles":240},{"mesh":"M32_Body_Screen","center":[0.0,1.27,1.4273],"size":[1.9598,0.495,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"M32_Body_Slate","center":[0.0,4.75,0.2],"size":[10.93,5.29,0.48],"color":"Slate","group":"Body","triangles":960},{"mesh":"M32_Body_Steel","center":[0.0,1.985,0.60412],"size":[6.11852,3.1142,1.74556],"color":"Steel","group":"Body","triangles":328}]},"C00":{"name":"Brilho-Mática","pack":"06_BrilhoMatica","parts":[{"mesh":"C00_Body_Copper","center":[0.0,5.3775,0.2215],"size":[6.68,9.955,3.903],"color":"Copper","group":"Body","triangles":1380},{"mesh":"C00_Body_Ink","center":[0.0,5.14,0.0],"size":[6.27,10.22,3.56],"color":"Ink","group":"Body","triangles":180},{"mesh":"C00_Body_LightAmber","center":[0.0,4.53,1.94],"size":[5.18,5.96,0.054],"color":"LightAmber","group":"Body","triangles":120},{"mesh":"C00_Body_LightCyan","center":[-0.41,6.648,1.986],"size":[2.09,0.816,0.032],"color":"LightCyan","group":"Body","triangles":240},{"mesh":"C00_Body_Petrol","center":[0.0,4.49,-0.14],"size":[5.85,8.27,3.35],"color":"Petrol","group":"Body","triangles":60},{"mesh":"C00_Body_Rubber","center":[0.0,0.09,0.0],"size":[4.82,0.18,2.8284],"color":"Rubber","group":"Body","triangles":240},{"mesh":"C00_Body_Screen","center":[0.0,6.55,1.92],"size":[4.5,2.64,0.11],"color":"Screen","group":"Body","triangles":60},{"mesh":"C00_Body_Slate","center":[-0.0125,2.87,1.8875],"size":[4.425,3.3,0.345],"color":"Slate","group":"Body","triangles":120},{"mesh":"C00_Body_Steel","center":[0.0,4.19104,1.82977],"size":[5.278,7.39208,1.50046],"color":"Steel","group":"Body","triangles":180}]},"R01":{"name":"Prensa de fichas","pack":"06_BrilhoMatica","parts":[{"mesh":"R01_Body_Copper","center":[0.0,3.125,0.0],"size":[3.77,5.45,3.15],"color":"Copper","group":"Body","triangles":180},{"mesh":"R01_Body_Ink","center":[0.0,0.23,0.0],"size":[3.9,0.4,3.25],"color":"Ink","group":"Body","triangles":60},{"mesh":"R01_Body_LightAmber","center":[0.0,1.425,0.23],"size":[1.94,0.11,0.54],"color":"LightAmber","group":"Body","triangles":372},{"mesh":"R01_Body_Rubber","center":[0.0,0.09,0.0],"size":[3.35,0.18,2.63],"color":"Rubber","group":"Body","triangles":240},{"mesh":"R01_Body_Slate","center":[0.0,3.01,0.0],"size":[3.12,5.11,0.52],"color":"Slate","group":"Body","triangles":120},{"mesh":"R01_Body_Steel","center":[0.0,2.9625,0.47388],"size":[3.028,4.935,1.38776],"color":"Steel","group":"Body","triangles":164}]},"R02":{"name":"Refinaria","pack":"06_BrilhoMatica","parts":[{"mesh":"R02_Body_Copper","center":[0.0,2.875,0.0],"size":[3.77,4.95,3.15],"color":"Copper","group":"Body","triangles":1084},{"mesh":"R02_Body_Glass","center":[0.0,3.39,0.0],"size":[2.58,3.28,2.58],"color":"Glass","group":"Body","triangles":92},{"mesh":"R02_Body_Ink","center":[0.0,0.23,0.0],"size":[3.9,0.4,3.25],"color":"Ink","group":"Body","triangles":60},{"mesh":"R02_Body_LightAmber","center":[0.0,3.385,0.0],"size":[0.68,3.19,0.68],"color":"LightAmber","group":"Body","triangles":124},{"mesh":"R02_Body_Rubber","center":[0.0,0.09,0.0],"size":[3.35,0.18,2.63],"color":"Rubber","group":"Body","triangles":240},{"mesh":"R02_Body_Slate","center":[0.0,3.39,0.0],"size":[3.08,4.08,3.08],"color":"Slate","group":"Body","triangles":152},{"mesh":"R02_Body_Steel","center":[0.0,2.8225,0.70888],"size":[3.028,4.655,0.91776],"color":"Steel","group":"Body","triangles":288}]},"R03":{"name":"Motor a vapor","pack":"06_BrilhoMatica","parts":[{"mesh":"R03_Body_Brick","center":[-0.0,2.6,-0.00665],"size":[2.46,2.37335,2.36671],"color":"Brick","group":"Body","triangles":164},{"mesh":"R03_Body_Copper","center":[0.0,2.83,0.0],"size":[3.77,4.86,3.15],"color":"Copper","group":"Body","triangles":1560},{"mesh":"R03_Body_Ink","center":[0.0,1.4525,0.0],"size":[3.9,2.845,3.25],"color":"Ink","group":"Body","triangles":120},{"mesh":"R03_Body_LightAmber","center":[-0.1548,2.60158,1.294],"size":[0.3328,0.15246,0.05],"color":"LightAmber","group":"Body","triangles":120},{"mesh":"R03_Body_Rubber","center":[0.0,0.09,0.0],"size":[3.35,0.18,2.63],"color":"Rubber","group":"Body","triangles":240},{"mesh":"R03_Body_Screen","center":[-0.03,2.56,1.282],"size":[0.8528,0.4725,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"R03_Body_Steel","center":[0.0,1.44028,1.15412],"size":[3.028,1.89055,0.35376],"color":"Steel","group":"Body","triangles":80}]},"R04":{"name":"Cofre de rendimento","pack":"06_BrilhoMatica","parts":[{"mesh":"R04_Body_Copper","center":[0.0,2.155,0.1425],"size":[3.77,3.51,3.435],"color":"Copper","group":"Body","triangles":696},{"mesh":"R04_Body_Indigo","center":[0.0,2.58,0.0],"size":[3.38,4.15,2.81],"color":"Indigo","group":"Body","triangles":60},{"mesh":"R04_Body_Ink","center":[0.0,0.23,0.0],"size":[3.9,0.4,3.25],"color":"Ink","group":"Body","triangles":60},{"mesh":"R04_Body_Rubber","center":[0.0,0.09,0.0],"size":[3.35,0.18,2.63],"color":"Rubber","group":"Body","triangles":240},{"mesh":"R04_Body_Slate","center":[0.0,2.75,1.47],"size":[2.89,3.57,0.26],"color":"Slate","group":"Body","triangles":60},{"mesh":"R04_Body_Steel","center":[0.0,1.92198,1.40258],"size":[3.028,2.85395,0.85069],"color":"Steel","group":"Body","triangles":412}]},"S01":{"name":"Acelerador","pack":"06_BrilhoMatica","parts":[{"mesh":"S01_Body_Copper","center":[0.0,5.045,0.0],"size":[0.52,1.03,0.52],"color":"Copper","group":"Body","triangles":124},{"mesh":"S01_Body_Ink","center":[0.0,0.23,0.0],"size":[3.9,0.4,3.25],"color":"Ink","group":"Body","triangles":60},{"mesh":"S01_Body_LightCyan","center":[0.164,4.41459,0.43365],"size":[1.476,2.16282,1.7793],"color":"LightCyan","group":"Body","triangles":752},{"mesh":"S01_Body_Petrol","center":[0.0,2.5675,0.0],"size":[3.77,4.335,3.15],"color":"Petrol","group":"Body","triangles":120},{"mesh":"S01_Body_Rubber","center":[0.0,0.09,0.0],"size":[3.35,0.18,2.63],"color":"Rubber","group":"Body","triangles":240},{"mesh":"S01_Body_Screen","center":[0.0,3.45,1.2869],"size":[1.681,0.885,0.1],"color":"Screen","group":"Body","triangles":60},{"mesh":"S01_Body_Slate","center":[0.0,3.45,1.19],"size":[2.05,1.18,0.19],"color":"Slate","group":"Body","triangles":60},{"mesh":"S01_Body_Steel","center":[0.0,1.78078,1.15647],"size":[3.028,2.57155,0.35846],"color":"Steel","group":"Body","triangles":80}]},"S02":{"name":"Soprador turbo","pack":"06_BrilhoMatica","parts":[{"mesh":"S02_Body_Copper","center":[0.0,2.36599,0.16398],"size":[2.70831,3.85321,1.11204],"color":"Copper","group":"Body","triangles":340},{"mesh":"S02_Body_Ink","center":[0.0,2.775,0.0],"size":[3.9,5.49,3.25],"color":"Ink","group":"Body","triangles":520},{"mesh":"S02_Body_Petrol","center":[0.0,3.065,0.0],"size":[3.77,5.43,3.15],"color":"Petrol","group":"Body","triangles":632},{"mesh":"S02_Body_Rubber","center":[0.0,0.09,0.0],"size":[3.35,0.18,2.63],"color":"Rubber","group":"Body","triangles":240},{"mesh":"S02_Body_Steel","center":[0.0,2.9878,0.81888],"size":[3.1612,4.9856,0.69776],"color":"Steel","group":"Body","triangles":552},{"mesh":"S02_Fan_Ivory","center":[0.0,3.9,0.43],"size":[2.8117,2.8117,0.115],"color":"Ivory","group":"Fan","triangles":480}]},"S03":{"name":"Bobina de faíscas","pack":"06_BrilhoMatica","parts":[{"mesh":"S03_Body_Copper","center":[0.0,3.2,0.0],"size":[1.47,3.21,1.47],"color":"Copper","group":"Body","triangles":4608},{"mesh":"S03_Body_Ink","center":[0.0,0.23,0.0],"size":[3.9,0.4,3.25],"color":"Ink","group":"Body","triangles":60},{"mesh":"S03_Body_LightCyan","center":[0.0,5.85,0.0],"size":[1.536,0.156,1.536],"color":"LightCyan","group":"Body","triangles":512},{"mesh":"S03_Body_Petrol","center":[0.0,3.13,0.0],"size":[3.77,5.46,3.15],"color":"Petrol","group":"Body","triangles":176},{"mesh":"S03_Body_Rubber","center":[0.0,0.09,0.0],"size":[3.35,0.18,2.63],"color":"Rubber","group":"Body","triangles":240},{"mesh":"S03_Body_Slate","center":[0.0,3.395,0.0],"size":[0.76,4.79,0.76],"color":"Slate","group":"Body","triangles":124},{"mesh":"S03_Body_Steel","center":[0.0,0.54,1.0725],"size":[3.028,0.09,0.19053],"color":"Steel","group":"Body","triangles":40}]},"S04":{"name":"Motor crono","pack":"06_BrilhoMatica","parts":[{"mesh":"S04_Body_Copper","center":[0.0,6.35,1.15425],"size":[2.52,2.52,0.2285],"color":"Copper","group":"Body","triangles":572},{"mesh":"S04_Body_Ink","center":[0.0,2.8,0.0],"size":[3.9,5.54,3.25],"color":"Ink","group":"Body","triangles":120},{"mesh":"S04_Body_Ivory","center":[0.0,6.35,0.92],"size":[2.56,2.56,0.34],"color":"Ivory","group":"Body","triangles":188},{"mesh":"S04_Body_Petrol","center":[0.0,4.295,0.0],"size":[3.77,7.79,3.15],"color":"Petrol","group":"Body","triangles":572},{"mesh":"S04_Body_Rubber","center":[0.0,0.09,0.0],"size":[3.35,0.18,2.63],"color":"Rubber","group":"Body","triangles":240},{"mesh":"S04_Body_Slate","center":[0.0,6.35,1.21425],"size":[2.1,2.1,0.1085],"color":"Slate","group":"Body","triangles":780},{"mesh":"S04_Body_Steel","center":[0.0,0.54,1.0725],"size":[3.028,0.09,0.19053],"color":"Steel","group":"Body","triangles":40},{"mesh":"S04_Body_Walnut","center":[0.0,4.25,-0.13],"size":[3.25,7.48,1.65],"color":"Walnut","group":"Body","triangles":60}]},"T01":{"name":"Pano de microfibra","pack":"07_Ferramentas","parts":[{"mesh":"T01_Body_Accent","center":[0.01667,0.11507,0.005],"size":[1.55527,0.19974,0.99],"color":"Accent","group":"Body","triangles":1408},{"mesh":"T01_Body_Linen","center":[-0.0,0.0565,0.0],"size":[1.81,0.289,1.18],"color":"Linen","group":"Body","triangles":520},{"mesh":"T01_Body_Paper","center":[-0.0,0.0565,0.0],"size":[1.74,0.207,1.18],"color":"Paper","group":"Body","triangles":260}]},"T02":{"name":"Esponja de polimento básica","pack":"07_Ferramentas","parts":[{"mesh":"T02_Body_Accent","center":[0.0,0.24,0.0],"size":[1.63,0.19,1.13],"color":"Accent","group":"Body","triangles":60},{"mesh":"T02_Body_Ochre","center":[0.0,-0.07,0.0],"size":[1.65,0.63,1.15],"color":"Ochre","group":"Body","triangles":60},{"mesh":"T02_Body_Olive","center":[-0.02214,0.375,0.04387],"size":[1.09983,0.029,0.83793],"color":"Olive","group":"Body","triangles":966},{"mesh":"T02_Body_Teal","center":[0.0,0.34,0.0],"size":[1.47,0.06,0.98],"color":"Teal","group":"Body","triangles":60},{"mesh":"T02_Body_Walnut","center":[-0.0102,-0.07965,0.556],"size":[1.27683,0.47546,0.03802],"color":"Walnut","group":"Body","triangles":1428}]},"T03":{"name":"Almofada de polimento mecânico","pack":"07_Ferramentas","parts":[{"mesh":"T03_Body_Accent","center":[0.0,0.06,0.13],"size":[0.82,0.80754,0.34],"color":"Accent","group":"Body","triangles":140},{"mesh":"T03_Body_Copper","center":[0.0,0.06,0.24],"size":[0.87,0.87,0.11],"color":"Copper","group":"Body","triangles":512},{"mesh":"T03_Body_Ink","center":[0.0,0.06,-0.09],"size":[1.2144,1.20204,0.26],"color":"Ink","group":"Body","triangles":172},{"mesh":"T03_Body_Rubber","center":[0.0,-0.23,0.38],"size":[0.65,0.58221,0.7455],"color":"Rubber","group":"Body","triangles":60},{"mesh":"T03_Rotor_Accent","center":[0.0,0.06,-0.36],"size":[1.6488,1.6488,0.14],"color":"Accent","group":"Rotor","triangles":512},{"mesh":"T03_Rotor_Slate","center":[0.0,0.06,-0.285],"size":[1.84,1.84,0.31],"color":"Slate","group":"Rotor","triangles":220},{"mesh":"T03_Rotor_Steel","center":[0.0,0.06,-0.43],"size":[1.6972,1.67583,0.053],"color":"Steel","group":"Rotor","triangles":1080}],"spin":[0,0.06,-0.22]},"T04":{"name":"Polidora rotativa profissional","pack":"07_Ferramentas","parts":[{"mesh":"T04_Body_Accent","center":[0.0,-0.4075,0.16],"size":[0.81,2.135,1.22],"color":"Accent","group":"Body","triangles":120},{"mesh":"T04_Body_Copper","center":[0.0,-0.39,0.02],"size":[0.35,0.28572,0.16306],"color":"Copper","group":"Body","triangles":60},{"mesh":"T04_Body_Ink","center":[0.0,-0.19041,0.07172],"size":[1.2936,2.50125,1.22345],"color":"Ink","group":"Body","triangles":232},{"mesh":"T04_Body_Slate","center":[0.0,0.3,0.374],"size":[0.845,0.20063,0.51454],"color":"Slate","group":"Body","triangles":600},{"mesh":"T04_Rotor_Ivory","center":[0.0,0.42,-0.68],"size":[1.7472,1.7472,0.14],"color":"Ivory","group":"Rotor","triangles":512},{"mesh":"T04_Rotor_Linen","center":[0.0,0.42,-0.605],"size":[1.96,1.96,0.31],"color":"Linen","group":"Rotor","triangles":220},{"mesh":"T04_Rotor_Paper","center":[0.0,0.42,-0.75],"size":[1.7968,1.77392,0.053],"color":"Paper","group":"Rotor","triangles":1080}],"spin":[0,0.42,-0.54]},"T05":{"name":"Ferramenta de precisão avançada","pack":"07_Ferramentas","parts":[{"mesh":"T05_Body_Accent","center":[0.0,-0.55,0.01],"size":[0.57,1.0806,0.53758],"color":"Accent","group":"Body","triangles":60},{"mesh":"T05_Body_Copper","center":[0.0,-0.18,0.0],"size":[0.676,1.696,0.676],"color":"Copper","group":"Body","triangles":1280},{"mesh":"T05_Body_Ink","center":[0.0,-0.2,0.0],"size":[0.52,1.74,0.52],"color":"Ink","group":"Body","triangles":124},{"mesh":"T05_Body_Ivory","center":[0.0,1.10869,-0.05],"size":[1.39077,1.46959,0.21176],"color":"Ivory","group":"Body","triangles":496},{"mesh":"T05_Body_LightCyan","center":[0.0,0.21023,0.12233],"size":[0.72566,0.96546,0.43234],"color":"LightCyan","group":"Body","triangles":488},{"mesh":"T05_Body_Screen","center":[0.0,-0.18,0.26],"size":[0.36,0.41,0.11],"color":"Screen","group":"Body","triangles":60},{"mesh":"T05_Rotor_Accent","center":[0.0,1.28,-0.33],"size":[1.206,1.206,0.166],"color":"Accent","group":"Rotor","triangles":512},{"mesh":"T05_Rotor_Crystal","center":[0.00437,1.28,-0.39],"size":[0.79071,0.82,0.43631],"color":"Crystal","group":"Rotor","triangles":180},{"mesh":"T05_Rotor_Slate","center":[0.0,1.28,-0.1],"size":[1.14,1.14,0.4],"color":"Slate","group":"Rotor","triangles":156}],"spin":[0,1.28,0]},"T06":{"name":"Polidor de pulso","pack":"07_Ferramentas","parts":[{"mesh":"T06_Body_Accent","center":[0.0,-0.345,0.29],"size":[1.08,1.99,0.81],"color":"Accent","group":"Body","triangles":180},{"mesh":"T06_Body_Ink","center":[0.0,0.86,-0.325],"size":[1.64,1.64,0.75],"color":"Ink","group":"Body","triangles":116},{"mesh":"T06_Body_LightViolet","center":[0.0,0.39975,0.3975],"size":[1.163,0.4075,0.725],"color":"LightViolet","group":"Body","triangles":420},{"mesh":"T06_Body_Rubber","center":[0.0,-0.58,0.19],"size":[0.55,1.45638,0.78526],"color":"Rubber","group":"Body","triangles":60},{"mesh":"T06_Body_Screen","center":[0.0,0.23,0.7],"size":[0.56,0.32,0.076],"color":"Screen","group":"Body","triangles":60},{"mesh":"T06_Body_Slate","center":[0.0,0.38,0.16],"size":[0.94,0.91,1.02],"color":"Slate","group":"Body","triangles":60},{"mesh":"T06_Rotor_Copper","center":[0.06866,0.86,-0.63],"size":[1.51269,1.59053,0.22],"color":"Copper","group":"Rotor","triangles":300},{"mesh":"T06_Rotor_CrystalDark","center":[0.0,0.86,-0.546],"size":[0.82,0.82,0.49],"color":"CrystalDark","group":"Rotor","triangles":224},{"mesh":"T06_Rotor_LightViolet","center":[0.0,0.86,-0.69],"size":[1.22,1.22,0.14],"color":"LightViolet","group":"Rotor","triangles":512}],"spin":[0,0.86,-0.37]},"P01":{"name":"Bancada de lapidação","pack":"08_Cenario","parts":[{"mesh":"P01_Body_Copper","center":[0.0,3.63,0.0],"size":[21.18,0.12,11.98],"color":"Copper","group":"Body","triangles":304},{"mesh":"P01_Body_Ink","center":[0.0,1.6575,0.89],"size":[24.0,3.245,13.35],"color":"Ink","group":"Body","triangles":300},{"mesh":"P01_Body_Oak","center":[0.0,2.93,0.0],"size":[24.8,1.02,14.73],"color":"Oak","group":"Body","triangles":60},{"mesh":"P01_Body_Petrol","center":[0.0,3.56,0.0],"size":[22.4,0.12,12.32],"color":"Petrol","group":"Body","triangles":60},{"mesh":"P01_Body_Steel","center":[0.0,1.44,0.0],"size":[19.52,0.27713,11.55],"color":"Steel","group":"Body","triangles":80},{"mesh":"P01_Body_Walnut","center":[0.0,1.74,0.0],"size":[24.49,3.56,14.48],"color":"Walnut","group":"Body","triangles":420}]},"P02":{"name":"Furgão do Museu","pack":"08_Cenario","parts":[{"mesh":"P02_Body_Brick","center":[0.0,2.93,6.63],"size":[6.55,0.39,0.19],"color":"Brick","group":"Body","triangles":120},{"mesh":"P02_Body_Copper","center":[0.0,4.0,2.25],"size":[7.879,0.09,8.08],"color":"Copper","group":"Body","triangles":120},{"mesh":"P02_Body_Glass","center":[0.0,5.68,-5.48975],"size":[7.75,1.37478,3.5295],"color":"Glass","group":"Body","triangles":180},{"mesh":"P02_Body_Ink","center":[0.0,2.7401,-0.54],"size":[9.03,3.5498,14.98],"color":"Ink","group":"Body","triangles":704},{"mesh":"P02_Body_Ivory","center":[0.0,6.05,2.28],"size":[7.69,6.88,8.69],"color":"Ivory","group":"Body","triangles":60},{"mesh":"P02_Body_LightWhite","center":[0.0,4.16,-8.0],"size":[6.53,0.52,0.07],"color":"LightWhite","group":"Body","triangles":120},{"mesh":"P02_Body_Petrol","center":[0.0,6.025,-0.635],"size":[7.853,7.32,14.41],"color":"Petrol","group":"Body","triangles":300},{"mesh":"P02_Body_Rubber","center":[0.0,1.35,-0.37],"size":[8.59,2.96,12.54],"color":"Rubber","group":"Body","triangles":752},{"mesh":"P02_Body_Slate","center":[0.0,5.5,-6.49],"size":[8.46,0.69,0.23],"color":"Slate","group":"Body","triangles":120},{"mesh":"P02_Body_Steel","center":[0.0,2.6401,-0.6675],"size":[8.87,4.0898,15.145],"color":"Steel","group":"Body","triangles":720}]},"P03":{"name":"Pedestal de exposição","pack":"08_Cenario","parts":[{"mesh":"P03_Body_Copper","center":[0.0,3.0725,0.0],"size":[8.46,0.575,8.36],"color":"Copper","group":"Body","triangles":684},{"mesh":"P03_Body_Ink","center":[0.0,0.3,0.0],"size":[8.32,0.54,8.24],"color":"Ink","group":"Body","triangles":60},{"mesh":"P03_Body_Ivory","center":[0.0,3.08,0.0],"size":[8.06,0.21,8.03],"color":"Ivory","group":"Body","triangles":60},{"mesh":"P03_Body_Petrol","center":[0.0,1.65,0.0],"size":[7.78,2.36,7.72],"color":"Petrol","group":"Body","triangles":60}]},"P04":{"name":"Balcão modular do laboratório","pack":"08_Cenario","parts":[{"mesh":"P04_Body_Ink","center":[0.0,2.02,2.0],"size":[14.41,1.26744,0.134],"color":"Ink","group":"Body","triangles":608},{"mesh":"P04_Body_Ivory","center":[0.0,1.87,0.0],"size":[17.04,2.98,3.66],"color":"Ivory","group":"Body","triangles":240},{"mesh":"P04_Body_LightCyan","center":[0.0,3.65,2.02],"size":[17.42,0.083,0.07],"color":"LightCyan","group":"Body","triangles":60},{"mesh":"P04_Body_Slate","center":[0.0,1.8975,0.0],"size":[18.08,3.755,4.05],"color":"Slate","group":"Body","triangles":120},{"mesh":"P04_Body_Steel","center":[0.0,1.9,1.86],"size":[16.68,2.1,0.1],"color":"Steel","group":"Body","triangles":480}]},"P05":{"name":"Estante técnica da oficina","pack":"08_Cenario","parts":[{"mesh":"P05_Body_Brick","center":[2.54,3.68,0.0],"size":[1.91,5.93,1.61],"color":"Brick","group":"Body","triangles":180},{"mesh":"P05_Body_Ochre","center":[-0.45,3.68,0.0],"size":[1.91,5.93,1.61],"color":"Ochre","group":"Body","triangles":180},{"mesh":"P05_Body_Petrol","center":[-2.89,3.68,0.0],"size":[1.91,5.93,1.61],"color":"Petrol","group":"Body","triangles":180},{"mesh":"P05_Body_Slate","center":[0.0,4.14,0.0],"size":[9.71,8.18,2.81],"color":"Slate","group":"Body","triangles":780},{"mesh":"P05_Body_Steel","center":[-0.175,3.85,0.84],"size":[6.06,5.19,0.09],"color":"Steel","group":"Body","triangles":540},{"mesh":"P05_Body_Walnut","center":[0.0,4.34,0.0],"size":[9.68,7.76,2.74],"color":"Walnut","group":"Body","triangles":240}]},"P06":{"name":"Vaso facetado","pack":"08_Cenario","parts":[{"mesh":"P06_Body_Brick","center":[0.0,0.83,0.0],"size":[1.97,1.66,1.97],"color":"Brick","group":"Body","triangles":116},{"mesh":"P06_Body_Leaf","center":[-0.31,2.23,0.1],"size":[1.3505,1.21,1.37903],"color":"Leaf","group":"Body","triangles":64},{"mesh":"P06_Body_LeafLight","center":[0.02,2.92,-0.11],"size":[1.3505,1.21,1.37903],"color":"LeafLight","group":"Body","triangles":64},{"mesh":"P06_Body_Olive","center":[0.34,2.42,0.13],"size":[1.3505,1.21,1.37903],"color":"Olive","group":"Body","triangles":64},{"mesh":"P06_Body_Paper","center":[0.0,1.61,0.0],"size":[2.04,0.26,2.04],"color":"Paper","group":"Body","triangles":68},{"mesh":"P06_Body_StoneDark","center":[0.0,1.74,0.0],"size":[1.12,0.08,1.02],"color":"StoneDark","group":"Body","triangles":60}]},"P07":{"name":"Arquivo refrigerado do porão","pack":"08_Cenario","parts":[{"mesh":"P07_Body_Indigo","center":[0.0,5.005,1.56],"size":[2.83,8.08,0.14],"color":"Indigo","group":"Body","triangles":600},{"mesh":"P07_Body_Ink","center":[0.0,4.86,0.185],"size":[3.8,9.3,3.05],"color":"Ink","group":"Body","triangles":1860},{"mesh":"P07_Body_LightViolet","center":[-0.98,5.005,1.64],"size":[0.36,7.56,0.05],"color":"LightViolet","group":"Body","triangles":600},{"mesh":"P07_Body_Slate","center":[0.0,5.03,1.4],"size":[3.38,8.72,0.22],"color":"Slate","group":"Body","triangles":60}]},"P08":{"name":"Diamante facetado do museu","pack":"08_Cenario","parts":[{"mesh":"P08_Body_Crystal","center":[0.0,-0.23415,0.0],"size":[4.46,3.3673,4.46],"color":"Crystal","group":"Body","triangles":176},{"mesh":"P08_Body_CrystalDark","center":[0.0,-0.23415,0.0],"size":[4.46,3.3673,4.46],"color":"CrystalDark","group":"Body","triangles":204},{"mesh":"P08_Body_CrystalLight","center":[0.0,-0.23415,0.0],"size":[4.46,3.3673,4.46],"color":"CrystalLight","group":"Body","triangles":188}]},"P09":{"name":"Minério bruto de estudo","pack":"08_Cenario","parts":[{"mesh":"P09_Body_Stone","center":[-0.11442,-0.17268,0.04705],"size":[8.36495,7.43446,7.98035],"color":"Stone","group":"Body","triangles":240},{"mesh":"P09_Body_StoneDark","center":[-0.11442,-0.10649,0.04705],"size":[8.36495,7.56684,7.98035],"color":"StoneDark","group":"Body","triangles":280},{"mesh":"P09_Body_StoneWarm","center":[-0.11442,-0.10649,0.04705],"size":[8.36495,7.56684,7.98035],"color":"StoneWarm","group":"Body","triangles":264}]},"P10":{"name":"Luminária industrial","pack":"08_Cenario","parts":[{"mesh":"P10_Body_Copper","center":[0.0,0.11,0.0],"size":[10.12,0.6,0.94],"color":"Copper","group":"Body","triangles":120},{"mesh":"P10_Body_LightWhite","center":[0.0,-0.235,0.0],"size":[9.87,0.09,0.47],"color":"LightWhite","group":"Body","triangles":60},{"mesh":"P10_Body_Slate","center":[0.0,0.0,0.0],"size":[10.5,0.44,0.78],"color":"Slate","group":"Body","triangles":60}]}},"units":"studs","front":"+Z"}]====])
local sources={
 ArtLibrary={Service="ReplicatedStorage",Source=[====[local Art={}
local storage=script.Parent
local V=Vector3.new
local CF=CFrame.new

local function template(key)
 local library=storage:FindFirstChild("ArtTemplates")
 return library and library:FindFirstChild(key)
end

local function copy(key,parent,origin,scale,accent)
 local source=template(key)
 if not source then return end
 local model=source:Clone()
 model:SetAttribute("BlenderArt",true)
 if scale then model:ScaleTo(scale) end
 if accent then
  for _,part in model:GetDescendants() do
   if part:IsA("MeshPart") and part:GetAttribute("ArtColor")=="Accent" then part.Color=accent end
  end
 end
 model:PivotTo(origin)
 model.Parent=parent
 return model
end

local function hide(part)
 part.Transparency=1
 part:SetAttribute("OriginalTransparency",1)
 part.CastShadow=false
end

function Art.Tool(tier,accent,parent,origin)
 local model=copy(string.format("T%02d",tier),parent,origin or CFrame.identity,nil,accent)
 if not model then return end
 model.Name="ToolModel"..tier
 local mount=Instance.new("Part")
 mount.Name="Mount"
 mount.Size=V(.05,.05,.05)
 mount.CFrame=origin or CFrame.identity
 mount.Anchored=true mount.Transparency=1 mount.CanCollide=false mount.CanQuery=false mount.CanTouch=false mount.CastShadow=false
 mount.Parent=model
 model.PrimaryPart=mount
 for _,part in model:GetDescendants() do
  if part:IsA("MeshPart") then
   part.CastShadow=false
   if part:GetAttribute("ArtGroup")=="Rotor" then part:SetAttribute("SpinPad",true) end
  end
 end
 return model
end

local function keepMachinePart(model,part)
 if part:GetAttribute("Fan") or part:GetAttribute("Pendulum") or part:GetAttribute("Spin") or part:GetAttribute("RailSlide") then return true end
 if part:FindFirstChildOfClass("ProximityPrompt") or part:FindFirstChildOfClass("SurfaceGui") then return true end
 if model.Name=="ConverterAssembly" then
  return part.Name:match("Pipe") or part.Name:match("^Gauge") or part.Name=="InputLight" or part.Name=="OutputSlot"
 end
 return part.Name=="FeedPipe"
end

local function installMachine(model,key)
 if not model or model:FindFirstChild("BlenderModel") then return end
 local origin=model:GetAttribute("HomeCFrame")
 if not origin then return end
 local original=model:GetChildren()
 local skin=copy(key,model,origin)
 if not skin then return end
 skin.Name="BlenderModel"
 local fanHeight=if key=="M04" then 5 elseif key=="S02" then 3.9 else nil
 local animatedFan=false
 if fanHeight then
  local hub=origin*CF(0,fanHeight,if key=="M04" then .32 else .43)
  for _,part in skin:GetChildren() do
   if part:IsA("MeshPart") and part:GetAttribute("ArtGroup")=="Fan" then
    part:SetAttribute("Fan",true)
    part:SetAttribute("HubOrigin",hub)
    part:SetAttribute("HubOffset",hub:ToObjectSpace(part.CFrame))
    animatedFan=true
   end
  end
 end
 for _,part in original do
  if not part:IsA("BasePart") then continue end
  if animatedFan and part:GetAttribute("Fan") then
   part:SetAttribute("Fan",nil)
   hide(part)
  elseif not keepMachinePart(model,part) then
   hide(part)
  end
 end
 -- Let the server apply the new finishes on its next ownership sync.
 model:SetAttribute("Owned",nil)
end

local function hideNamed(parent,names)
 for _,child in parent:GetChildren() do
  if child:IsA("BasePart") and names[child.Name] then hide(child) end
 end
end

local function prop(key,container,position,scale,name)
 if container:FindFirstChild(name) then return true end
 local propModel=copy(key,container,CF(position),scale)
 if not propModel then return false end
 propModel.Name=name
 return true
end

function Art.Plot(plot,origin)
 for i=1,32 do installMachine(plot:FindFirstChild("Machine"..i),string.format("M%02d",i)) end
 installMachine(plot:FindFirstChild("ConverterAssembly"),"C00")
 for i=1,4 do
  installMachine(plot:FindFirstChild("RateUpgrade"..i),string.format("R%02d",i))
  installMachine(plot:FindFirstChild("SpeedUpgrade"..i),string.format("S%02d",i))
 end
 local config=require(storage.Config)
 for i=2,#config.Tools do
  local stand=plot:FindFirstChild("ToolStand"..i)
  local current=stand and stand:FindFirstChild("ToolModel"..i)
  if current and not current:GetAttribute("BlenderArt") then
   local new=Art.Tool(i,config.Tools[i].Color,stand,current:GetPivot())
   if new then current:Destroy() end
  end
 end
 if prop("P01",plot,origin,nil,"BancadaBlender") then
  hideNamed(plot,{Workbench=true,WorkbenchMat=true,TableLeg=true})
  local gantry=plot:FindFirstChild("Gantry")
  if gantry and not gantry:FindFirstChild("LuzDeLapidacao") then
   local mount=Instance.new("Attachment")
   mount.Name="LuzDeLapidacao" mount.Position=V(0,-1.0,0) mount.Parent=gantry
   local light=Instance.new("PointLight")
   light.Range=24 light.Brightness=.75 light.Color=Color3.fromRGB(255,229,193) light.Parent=mount
  end
 end
 local diamond=plot:FindFirstChild("Diamond")
 if diamond and not plot:FindFirstChild("LapidacaoBlender") then
  local finished=copy("P08",plot,diamond:GetPivot(),1.93)
  if finished then
   finished.Name="LapidacaoBlender"
   for _,part in finished:GetChildren() do if part:IsA("MeshPart") then part.Transparency=1 end end
  end
 end
 if prop("P05",plot,origin+V(-47,0,27),nil,"EstanteBlender") then
  hideNamed(plot,{StorageShelf=true,CardboardBox=true})
 end
 local truck=plot:FindFirstChild("MuseumTruck")
 if truck and prop("P02",truck,origin+V(-21,0,52),nil,"FurgaoBlender") then
  for _,part in truck:GetChildren() do
   if part:IsA("BasePart") then
    hide(part)
    if part.Name=="Cargo" then part.Color=Color3.fromRGB(229,226,204) end
   end
  end
 end

 local hasBenches=true
 for i,x in {-24,0,24} do
  hasBenches=prop("P04",plot,origin+V(x,0,-92.5),nil,"BalcaoBlender"..i) and hasBenches
 end
 if hasBenches then hideNamed(plot,{LabCabinet=true,LabCounter=true}) end
 prop("P09",plot,origin+V(-28.2,4.47,-91.25),.25,"MinerioDeAmostra")
 local hasPlants=true
 for i,x in {-12,12} do
  hasPlants=prop("P06",plot,origin+V(x,0,32),1.18,"VasoBlender"..i) and hasPlants
 end
 if hasPlants then hideNamed(plot,{PlantPot=true,Topiary=true}) end
 local hasRacks=true
 for i,x in {-30,30} do
  hasRacks=prop("P07",plot,origin+V(x,-24.25,-117),1.05,"ArquivoBlender"..i) and hasRacks
 end
 if hasRacks then hideNamed(plot,{ServerRack=true,ServerLight=true}) end

 local originals=plot:GetChildren()
 if not plot:GetAttribute("BlenderLamps") and template("P10") then
  for _,part in originals do
   if part:IsA("BasePart") and part.Name=="CeilingLight" then
    copy("P10",plot,part.CFrame,.95).Name="LuminariaBlender"
    hide(part)
   end
  end
  plot:SetAttribute("BlenderLamps",true)
 end
end

function Art.Museum(museum)
 local hiddenEdges=false
 for i=1,4 do
  local pedestal=museum:FindFirstChild("Pedestal"..i)
  if pedestal and prop("P03",museum,pedestal.Position-V(0,pedestal.Size.Y/2,0),nil,"ExpositorBlender"..i) then
   hide(pedestal)
   hiddenEdges=true
  end
 end
 if hiddenEdges then hideNamed(museum,{GoldEdge=true}) end
end

function Art.Exhibit(museum,name,position)
 local gem=copy("P08",museum,CF(position))
 if gem then
  gem.Name=name
  local surface=gem:FindFirstChildWhichIsA("MeshPart")
  if surface then
   local sparkle=Instance.new("PointLight")
   sparkle.Color=Color3.fromRGB(114,209,239) sparkle.Range=12 sparkle.Brightness=.68 sparkle.Parent=surface
  end
 end
 return gem
end

function Art.Lighting()
 if not storage:FindFirstChild("ArtTemplates") then return end
 local lighting=game:GetService("Lighting")
 lighting.LightingStyle=Enum.LightingStyle.Realistic
 lighting.PrioritizeLightingQuality=true
 lighting.EnvironmentDiffuseScale=.52
 lighting.EnvironmentSpecularScale=.62
 lighting.Brightness=2.25
 lighting.ExposureCompensation=-.06
 lighting.Ambient=Color3.fromRGB(112,118,130)
 lighting.OutdoorAmbient=Color3.fromRGB(144,158,172)
end

return Art
]====]},
 ToolModels={Service="ReplicatedStorage",Source=[====[local T={}
local Art=require(script.Parent.ArtLibrary)
local BLACK=Color3.fromRGB(25,28,34)
local WHITE=Color3.fromRGB(236,236,223)
function T.Build(tier,accent,parent,origin)
 local imported=Art.Tool(tier,accent,parent,origin)
 if imported then return imported end
 local m=Instance.new("Model") m.Name="ToolModel"..tier
 origin=origin or CFrame.identity
 local function part(name,size,pos,color,shape,rotation,material)
  local p=Instance.new("Part") p.Name=name p.Size=size p.CFrame=origin*CFrame.new(pos)*(rotation or CFrame.identity)
  p.Color=color p.Material=material or Enum.Material.SmoothPlastic p.Anchored=true p.CanCollide=false p.CanQuery=false p.CastShadow=false
  if shape then p.Shape=shape end p.TopSurface=Enum.SurfaceType.Smooth p.BottomSurface=Enum.SurfaceType.Smooth p.Parent=m return p
 end
 local V=Vector3.new local A=CFrame.Angles local cyl=Enum.PartType.Cylinder
 local function disk(name,radius,depth,pos,color) return part(name,V(depth,radius*2,radius*2),pos,color,cyl,A(0,math.pi/2,0)) end
 local function ring(y,radius,col) return part("Ring",V(.07,radius*2,radius*2),V(0,y,0),col,cyl,A(0,0,math.pi/2)) end
 if tier==1 then
  part("FoldedMicrofiber",V(1.7,.12,1.4),V(0,0,0),WHITE,nil,A(.1,0,.1),Enum.Material.Fabric)
  for i=1,7 do part("WovenSeam",V(1.6,.018,.018),V(0,.075,-.6+i*.15),Color3.fromRGB(214,213,201),nil,nil,Enum.Material.Fabric) end
  part("Fold",V(.15,.15,1.35),V(-.7,.02,0),WHITE,nil,A(0,0,-.2),Enum.Material.Fabric)
 elseif tier==2 then
  part("MineralSponge",V(1.6,.74,1.15),V(0,0,0),Color3.fromRGB(249,218,80),nil,nil,Enum.Material.Sand)
  part("ScouringLayer",V(1.61,.16,1.16),V(0,.43,0),accent,nil,nil,Enum.Material.Fabric)
  local rng=Random.new(21)
  for i=1,22 do part("Pore",V(.05,rng:NextNumber(.04,.1),rng:NextNumber(.04,.1)),V(.806,rng:NextNumber(-.29,.3),rng:NextNumber(-.5,.5)),Color3.fromRGB(190,157,45),Enum.PartType.Ball) end
 elseif tier==3 then
  local pad1=disk("BuffingFace",.97,.14,V(0,0,-.24),WHITE) pad1:SetAttribute("SpinPad",true)
  local pad2=disk("RubberBacking",.88,.22,V(0,0,-.08),BLACK) pad2:SetAttribute("SpinPad",true)
  disk("MotorShell",.68,.36,V(0,0,.1),BLACK)
  disk("SkinTrim",.5,.08,V(0,0,.32),accent)
  disk("ThumbGrip",.4,.24,V(0,0,.42),accent)
  for i=0,15 do local a=i*math.pi/8 local br=part("Bristle",V(.035,.15,.12),V(math.cos(a)*.9,math.sin(a)*.9,-.31),WHITE,nil,A(0,0,a)) br:SetAttribute("SpinPad",true) end
  m:SetAttribute("SpinCenter",V(0,0,-.24))
 elseif tier==4 then
  local pad=disk("WoolPad",1,.13,V(0,.45,-.55),WHITE) pad:SetAttribute("SpinPad",true)
  local rotor=disk("BlackRotor",.9,.19,V(0,.45,-.39),BLACK) rotor:SetAttribute("SpinPad",true)
  part("Gearbox",V(1.15,.72,.95),V(0,.5,-.08),WHITE)
  part("Grip",V(.72,1.35,.61),V(0,-.45,.08),accent,nil,A(-.15,0,0))
  part("Battery",V(.76,.46,.7),V(0,-1.24,.2),BLACK)
  for _,y in {-.15,-.48,-.81} do part("GripStripe",V(.74,.09,.64),V(0,y,.12),BLACK) end
  for _,x in {-1,1} do part("SideHandle",V(.85,.3,.32),V(x*.78,.48,.02),BLACK,cyl) end
  part("Trigger",V(.2,.32,.16),V(.23,-.19,-.29),BLACK)
  for i=0,19 do local a=i*math.pi/10 local wf=part("WoolFiber",V(.045,.13,.13),V(math.cos(a)*.96,.45+math.sin(a)*.96,-.62),WHITE,nil,A(0,0,a),Enum.Material.Fabric) wf:SetAttribute("SpinPad",true) end
  m:SetAttribute("SpinCenter",V(0,.45,-.55))
 elseif tier==5 then
  part("PrecisionGrip",V(1.2,.33,.33),V(0,-.65,0),BLACK,cyl,A(0,0,math.pi/2))
  part("LuminousChamber",V(.95,.41,.41),V(0,.13,0),accent,cyl,A(0,0,math.pi/2),Enum.Material.Neon)
  for _,x in {-.3,.3} do part("ChamberStrut",V(.08,1.05,.09),V(x,.15,0),WHITE) end
  for _,y in {-.35,.65,.82,-1.05} do ring(y,if y==.82 then .46 else .38,if y==.82 then accent else WHITE) end
  local orb=part("PolishingOrb",V(1.55,1.55,1.55),V(0,1.36,0),WHITE,Enum.PartType.Ball) orb:SetAttribute("SpinPad",true)
  local orbRing=ring(1.36,.79,BLACK) orbRing:SetAttribute("SpinPad",true)
  m:SetAttribute("SpinCenter",V(0,1.36,0))
  part("Readout",V(.5,.5,.03),V(0,-.58,-.19),accent,nil,nil,Enum.Material.Neon)
  local panel=Instance.new("SurfaceGui") panel.Face=Enum.NormalId.Front panel.SizingMode=Enum.SurfaceGuiSizingMode.PixelsPerStud panel.PixelsPerStud=130 panel.Parent=m.Readout
  local bg=Instance.new("Frame") bg.Size=UDim2.fromScale(1,1) bg.BackgroundColor3=Color3.fromRGB(36,162,175) bg.BorderSizePixel=0 bg.Parent=panel
  local hdr=Instance.new("TextLabel") hdr.Size=UDim2.fromScale(1,.24) hdr.BackgroundTransparency=1 hdr.Text="PRECISÃO" hdr.TextColor3=WHITE hdr.TextScaled=true hdr.Font=Enum.Font.GothamBold hdr.Parent=bg
  local text=Instance.new("TextLabel") text.Position=UDim2.fromScale(0,.22) text.Size=UDim2.fromScale(1,.42) text.BackgroundTransparency=1 text.Text="99.9%" text.TextColor3=WHITE text.TextScaled=true text.Font=Enum.Font.Code text.Parent=bg
  for b=1,4 do
   local bar=Instance.new("Frame") bar.Size=UDim2.fromScale(.14,.06*b) bar.Position=UDim2.fromScale(.13+(b-1)*.2,.94-.06*b)
   bar.BackgroundColor3=Color3.fromRGB(16,42,58) bar.BorderSizePixel=0 bar.Parent=bg
  end
 else
  part("PulseGrip",V(.48,1.1,.45),V(0,-.75,.15),BLACK,nil,A(-.18,0,0))
  part("PulseBattery",V(.54,.36,.52),V(0,-1.35,.26),accent)
  part("QuantumHousing",V(.82,1.3,.74),V(0,.1,0),BLACK)
  for _,y in {-.35,.1,.55} do ring(y,.52,WHITE) end
  for i=0,5 do part("EnergyCell",V(.09,1.05,.09),V(math.cos(i*math.pi/3)*.37,.1,math.sin(i*math.pi/3)*.37),accent,nil,nil,Enum.Material.Neon) end
  local shroud=disk("EmitterShroud",1.02,.28,V(0,.95,-.25),BLACK)
  local lens=disk("Lens",.86,.22,V(0,.95,-.42),accent) lens.Material=Enum.Material.Neon lens:SetAttribute("SpinPad",true)
  local pulseCore=part("PulseOrb",V(.7,.7,.7),V(0,.95,-.56),WHITE,Enum.PartType.Ball,nil,Enum.Material.Neon) pulseCore:SetAttribute("SpinPad",true)
  m:SetAttribute("SpinCenter",V(0,.95,-.42))
  part("PulseScreen",V(.48,.32,.03),V(0,.1,-.38),accent,nil,nil,Enum.Material.Neon)
  local pg=Instance.new("SurfaceGui") pg.Face=Enum.NormalId.Front pg.SizingMode=Enum.SurfaceGuiSizingMode.PixelsPerStud pg.PixelsPerStud=130 pg.Parent=m.PulseScreen
  local pt=Instance.new("TextLabel") pt.Size=UDim2.fromScale(1,1) pt.BackgroundTransparency=1 pt.Text="PULSO ⚡" pt.TextColor3=BLACK pt.TextScaled=true pt.Font=Enum.Font.GothamBold pt.Parent=pg
 end
 local handle=part("Mount",V(.05,.05,.05),V(0,0,0),WHITE) handle.Transparency=1 m.PrimaryPart=handle m.Parent=parent
 return m
end
return T
]====]},
 ConverterModels={Service="ReplicatedStorage",Source=[====[local M={}
local GOLD=Color3.fromRGB(250,208,73)
local NAVY=Color3.fromRGB(28,42,64)
local WHITE=Color3.fromRGB(247,242,215)
local GREEN=Color3.fromRGB(184,244,141)
function M.BuildRow(parent,origin,sign,prompt)
 local V=Vector3.new local A=CFrame.Angles local cyl=Enum.PartType.Cylinder
 local function model(name,x)
  local m=Instance.new("Model") m.Name=name m:SetAttribute("HomeCFrame",origin*CFrame.new(x,0,0)) m.Parent=parent return m
 end
 local function p(m,name,size,pos,color,shape,rot,mat)
  local q=Instance.new("Part") q.Name=name q.Size=size q.CFrame=m:GetAttribute("HomeCFrame")*CFrame.new(pos)*(rot or CFrame.identity)
  q.Anchored=true q.CanCollide=false q.CanQuery=false q.Color=color q.Material=mat or Enum.Material.SmoothPlastic if shape then q.Shape=shape end
  q:SetAttribute("OriginalColor",color) q:SetAttribute("OriginalTransparency",0) q.Parent=m return q
 end
 local function pedestal(m,w)
  p(m,"Base",V(w,.35,3.5),V(0,.2,0),NAVY)
  p(m,"GoldEdge",V(w,.12,3.5),V(0,.45,0),GOLD)
 end
 local function plaque(m,text,w)
  local plate=p(m,"Plaque",V(w or 3.85,1.45,.15),V(0,1.05,1.85),WHITE)
  local lbl=sign(plate,text,Enum.NormalId.Back) lbl.TextColor3=NAVY lbl.Parent.PixelsPerStud=42 lbl.UIStroke.Thickness=1.1 return plate
 end
 local converter=model("ConverterAssembly",0) pedestal(converter,6.2)
 p(converter,"Cabinet",V(5.8,8,3.4),V(0,4.5,0),GOLD)
 p(converter,"FrontInset",V(5.3,7.5,.15),V(0,4.5,1.78),NAVY)
 p(converter,"FrontPanel",V(4.9,7.15,.12),V(0,4.5,1.88),WHITE)
 local display=p(converter,"Display",V(4.5,2.65,.13),V(0,6.55,1.98),Color3.fromRGB(22,37,21))
 sign(display,"10 ✨ = 💵 1\nInserir brilho",Enum.NormalId.Back) display.Sign.Text.TextColor3=Color3.fromRGB(248,249,172)
 local progressGui=display.Sign
 local bar=Instance.new("Frame") bar.Name="ConversionTrack" bar.Size=UDim2.fromScale(.8,.15) bar.Position=UDim2.fromScale(.1,.72) bar.BackgroundColor3=Color3.fromRGB(36,60,35) bar.BorderSizePixel=0 bar.Visible=false bar.Parent=progressGui
 local corner=Instance.new("UICorner") corner.CornerRadius=UDim.new(1,0) corner.Parent=bar
 local fill=Instance.new("Frame") fill.Name="Fill" fill.Size=UDim2.fromScale(0,1) fill.BackgroundColor3=GREEN fill.BorderSizePixel=0 fill.Parent=bar local c=corner:Clone() c.Parent=fill
 p(converter,"OutputSlot",V(4.2,1.4,.2),V(0,2.05,2),NAVY)
 p(converter,"OutputShelf",V(4.4,.18,.9),V(0,1.28,2.15),GOLD)
 p(converter,"InputSlot",V(1.3,.55,.18),V(-1.3,4.1,2.01),GOLD)
 p(converter,"InputLight",V(1,.12,.05),V(-1.3,4.2,2.14),WHITE,nil,nil,Enum.Material.Neon)
 local clock=p(converter,"Gauge",V(.1,1.35,1.35),V(1.3,4.1,2.05),WHITE,cyl,A(0,math.pi/2,0))
 p(converter,"GaugeNeedle",V(.06,.55,.05),V(1.3,4.3,2.15),Color3.fromRGB(191,61,61),nil,A(0,0,-.55))
 for i=0,11 do local a=i*math.pi/6 p(converter,"GaugeMark",V(.04,.12,.05),V(1.3+math.sin(a)*.52,4.1+math.cos(a)*.52,2.16),NAVY,nil,A(0,0,-a)) end
 local header=p(converter,"Header",V(6.1,1.45,.3),V(0,9.4,1.5),WHITE) sign(header,"✨ BRILHO-MÁTICA ✨",Enum.NormalId.Back) header.Sign.Text.TextColor3=NAVY
 p(converter,"HeaderRoof",V(6.4,.18,1),V(0,10.16,1.35),GOLD)
 local interact=p(converter,"Interaction",V(5,7,3.6),V(0,4,0),GOLD) interact.Transparency=1 interact:SetAttribute("OriginalTransparency",1) prompt(interact,"sell",0,"Construir grátis")
 local ratePipe=Color3.fromRGB(232,146,56) local speedPipe=Color3.fromRGB(74,152,232)
 p(converter,"RatePipeHeader",V(16.2,.28,.28),V(10.8,7.3,-1.25),ratePipe,cyl)
 p(converter,"RatePipeJoin",V(.28,1.8,.28),V(2.9,6.5,-1.25),ratePipe,cyl,A(0,0,math.pi/2))
 p(converter,"SpeedPipeHeader",V(16.2,.28,.28),V(-10.8,7.3,-1.25),speedPipe,cyl)
 p(converter,"SpeedPipeJoin",V(.28,1.8,.28),V(-2.9,6.5,-1.25),speedPipe,cyl,A(0,0,math.pi/2))
 for i=1,4 do
  local x=5.4+(i-1)*4.5 local m=model("RateUpgrade"..i,x) pedestal(m,4)
  if i==1 then
   for _,side in {-1,1} do p(m,"PressPost",V(.4,5,.6),V(side*1.5,3,0),NAVY) end
   p(m,"PressBeam",V(3.9,.45,1.5),V(0,5.75,0),NAVY)
   p(m,"Ram",V(.7,2.5,.7),V(0,4,0),GOLD)
   p(m,"PressPlate",V(2.5,.3,1.7),V(0,2.6,0),GOLD)
   for j=1,4 do p(m,"Coin",V(.18,.45,.45),V((j-2.5)*.6,1.55,.5),GOLD,cyl,A(0,0,math.pi/2)) end
  elseif i==2 then
   local glass=p(m,"GlassRefinery",V(4,2.6,2.6),V(0,3.4,0),Color3.fromRGB(229,239,221),cyl,A(0,0,math.pi/2),Enum.Material.Glass) glass.Transparency=.65 glass:SetAttribute("OriginalTransparency",.65)
   for _,y in {1.6,5.3} do p(m,"ChamberCap",V(.35,3,3),V(0,y,0),GOLD,cyl,A(0,0,math.pi/2)) end
   p(m,"Plunger",V(.4,3.8,.4),V(0,3.5,0),GOLD)
   p(m,"RefineryTop",V(3.8,.35,2.8),V(0,5.7,0),NAVY)
  elseif i==3 then
   for _,x2 in {-1,1} do
    p(m,"SteamCylinder",V(3,1.6,1.6),V(x2*.9,2.5,0),Color3.fromRGB(179,41,47),cyl)
    for _,dx in {-.95,0,.95} do p(m,"BrassBand",V(.12,1.67,1.67),V(x2*.9+dx,2.5,0),GOLD,cyl) end
   end
   p(m,"Pipe",V(.35,2.6,.35),V(1.2,4.1,0),GOLD)
  else
   p(m,"Safe",V(3.5,4.6,2.8),V(0,2.9,0),GOLD)
   p(m,"SafeDoor",V(.25,2.6,2.6),V(0,2.9,1.55),Color3.fromRGB(183,140,44),cyl,A(0,math.pi/2,0))
   for j=0,11 do local a=j*math.pi/6 p(m,"SafeBolt",V(.15,.15,.15),V(math.cos(a)*1.08,2.9+math.sin(a)*1.08,1.7),WHITE,Enum.PartType.Ball) end
   p(m,"SafeHandle",V(1.25,.18,.2),V(0,2.9,1.85),WHITE)
   p(m,"MoneyPipe",V(.4,2,.4),V(0,6.1,0),GOLD)
   p(m,"CoinSign",V(.2,1.5,1.5),V(0,7.2,0),GOLD,cyl,A(0,math.pi/2,0))
  end
  p(m,"FeedPipe",V(.26,2.2,.26),V(0,6.2,-1.25),ratePipe,cyl,A(0,0,math.pi/2))
  plaque(m,({"Prensa de moedas","Refinaria","Impulsionador a vapor","Cofre de ouro"})[i].."\n10 ✨ = 💵 "..(i+1),3.85)
  prompt(m.Base,"rate",i,"Comprar melhoria")
 end
 for i=1,4 do
  local m=model("SpeedUpgrade"..i,-5.4-(i-1)*4.5) pedestal(m,4)
  if i==1 then
   p(m,"Gearbox",V(3.8,3.4,.8),V(0,2.6,0),GOLD)
   p(m,"GearboxPanel",V(3.5,3.1,.12),V(0,2.6,.47),WHITE)
   for j,g in {{-1,2.9,.85},{.9,2.1,.65},{1,3.7,.5}} do
    local col=if j%2==1 then GOLD else Color3.fromRGB(180,120,48)
    p(m,"GearHub",V(.12,g[3]*1.4,g[3]*1.4),V(g[1],g[2],.6),col,cyl,A(0,math.pi/2,0))
    for k=0,9 do local a=k*math.pi/5 p(m,"GearTooth",V(.22,.35,.18),V(g[1]+math.cos(a)*g[3],g[2]+math.sin(a)*g[3],.6),col,nil,A(0,0,a-math.pi/2)) end
   end
  elseif i==2 then
   p(m,"FanStand",V(.6,2,.8),V(0,1.9,0),NAVY)
   p(m,"FanShroud",V(.5,3.8,3.8),V(0,3.9,0),GOLD,cyl,A(0,math.pi/2,0))
   p(m,"FanBlack",V(.54,3.3,3.3),V(0,3.9,.1),NAVY,cyl,A(0,math.pi/2,0))
   local hubOrigin=m:GetAttribute("HomeCFrame")*CFrame.new(0,3.9,.4)
   for j=0,7 do local a=j*math.pi/4 local blade=p(m,"FanBlade",V(.16,1.45,.12),V(math.sin(a)*.8,3.9+math.cos(a)*.8,.4),WHITE,nil,A(0,0,-a)) blade:SetAttribute("Fan",true) blade:SetAttribute("HubOrigin",hubOrigin) blade:SetAttribute("HubOffset",hubOrigin:ToObjectSpace(blade.CFrame)) end
   p(m,"FanHub",V(.3,.75,.75),V(0,3.9,.5),GOLD,cyl,A(0,math.pi/2,0))
  elseif i==3 then
   p(m,"CoilCore",V(4.4,.4,.4),V(0,3.2,0),GOLD,cyl,A(0,0,math.pi/2))
   for y=1.2,5.2,.25 do p(m,"CopperLoop",V(.13,1.15,1.15),V(0,y,0),Color3.fromRGB(192,126,66),cyl,A(0,0,math.pi/2)) end
   p(m,"TeslaCap",V(.25,2,2),V(0,5.55,0),GOLD,cyl,A(0,0,math.pi/2))
   p(m,"ElectricGlow",V(.1,1.8,1.8),V(0,5.74,0),WHITE,cyl,A(0,0,math.pi/2),Enum.Material.Neon)
  else
   p(m,"ClockCase",V(3.4,7.5,1.8),V(0,4.2,0),Color3.fromRGB(112,69,42),nil,nil,Enum.Material.Wood)
   p(m,"ClockInset",V(2.8,6.9,.1),V(0,4.2,1),NAVY)
   p(m,"ClockFace",V(.1,2.4,2.4),V(0,6.35,1.15),WHITE,cyl,A(0,math.pi/2,0))
   for j=0,11 do local a=j*math.pi/6 p(m,"HourMark",V(.06,.22,.05),V(math.sin(a),6.35+math.cos(a),1.24),NAVY,nil,A(0,0,-a)) end
   p(m,"MinuteHand",V(.05,.94,.07),V(0,6.7,1.3),NAVY)
   p(m,"HourHand",V(.67,.06,.07),V(.28,6.35,1.31),NAVY)
   local pOrigin=m:GetAttribute("HomeCFrame")*CFrame.new(0,5.0,1.15)
   local rod=p(m,"PendulumRod",V(.13,2.5,.14),V(0,3.75,1.15),GOLD) rod:SetAttribute("Pendulum",true) rod:SetAttribute("HubOrigin",pOrigin) rod:SetAttribute("HubOffset",pOrigin:ToObjectSpace(rod.CFrame))
   local bob=p(m,"Pendulum",V(.2,1.1,1.1),V(0,2.4,1.15),GOLD,cyl,A(0,math.pi/2,0)) bob:SetAttribute("Pendulum",true) bob:SetAttribute("HubOrigin",pOrigin) bob:SetAttribute("HubOffset",pOrigin:ToObjectSpace(bob.CFrame))
   p(m,"ClockCrown",V(3.8,.4,2.1),V(0,8.15,0),GOLD)
  end
  p(m,"FeedPipe",V(.26,2.2,.26),V(0,6.2,-1.25),speedPipe,cyl,A(0,0,math.pi/2))
  plaque(m,({"Acelerador","Soprador turbo","Bobina de faíscas","Motor crono"})[i].."\n⏱️ "..(5-i).." SEGUNDOS",3.85)
  prompt(m.Base,"speed",i,"Comprar melhoria")
 end
 return converter
end
function M.SetOwned(model,owned)
 if model:GetAttribute("Owned")==owned then return end model:SetAttribute("Owned",owned)
 for _,v in model:GetDescendants() do if v:IsA("BasePart") then
  local original=v:GetAttribute("OriginalColor") or v.Color
  local transparency=v:GetAttribute("OriginalTransparency") or 0
  if v:GetAttribute("ArtColor") then
   v.Color=if owned then original else original:Lerp(Color3.fromRGB(112,135,153),.32)
   v.Transparency=transparency
   if v:GetAttribute("ArtEmissive") then v.Material=if owned then Enum.Material.Neon else Enum.Material.SmoothPlastic end
  else
   v.Color=if owned then original else Color3.fromRGB(82,174,247)
   v.Transparency=if owned then transparency else math.max(.35,transparency)
  end
 end end
end
return M
]====]},
 WorldFactory={Service="ReplicatedStorage",Source=[====[local W={}
local RS=game:GetService("ReplicatedStorage") local G=RS:WaitForChild("DiamondGame")
local C=require(G.Config) local Tools=require(G.ToolModels) local Converter=require(G.ConverterModels) local Machines=require(G.MachineModels)
local Art=require(G.ArtLibrary)
local V=Vector3.new local CF=CFrame.new local A=CFrame.Angles
local white=Color3.fromRGB(241,239,226) local navy=Color3.fromRGB(30,43,63) local cyan=Color3.fromRGB(70,238,228) local wood=Color3.fromRGB(115,65,37) local gold=Color3.fromRGB(248,196,61)
W.LobbyPosition=V(-220,3,115)
function W.Part(parent,name,size,cf,color,material,shape)
 local p=Instance.new("Part") p.Name=name p.Size=size p.CFrame=cf p.Color=color p.Material=material or Enum.Material.SmoothPlastic p.Anchored=true
 p.TopSurface=Enum.SurfaceType.Smooth p.BottomSurface=Enum.SurfaceType.Smooth if shape then p.Shape=shape end p.Parent=parent return p
end
function W.Label(part,text,face)
 local g=Instance.new("SurfaceGui") g.Name="Sign" g.Face=face or Enum.NormalId.Front g.SizingMode=Enum.SurfaceGuiSizingMode.PixelsPerStud g.PixelsPerStud=35 g.Parent=part
 local t=Instance.new("TextLabel") t.Name="Text" t.BackgroundTransparency=1 t.Size=UDim2.fromScale(1,1) t.Font=Enum.Font.FredokaOne t.TextColor3=white t.TextScaled=true t.TextWrapped=true t.Text=text t.Parent=g
 local s=Instance.new("UIStroke") s.Thickness=2 s.Color=Color3.fromRGB(24,26,32) s.Parent=t
 local pad=Instance.new("UIPadding") pad.PaddingTop=UDim.new(.06,0) pad.PaddingBottom=UDim.new(.06,0) pad.PaddingLeft=UDim.new(.04,0) pad.PaddingRight=UDim.new(.04,0) pad.Parent=t return t
end
function W.Prompt(part,kind,id,text)
 local p=Instance.new("ProximityPrompt") p.ActionText=text or "Ver" p.ObjectText=part:GetAttribute("Title") or part.Name p.MaxActivationDistance=11 p.RequiresLineOfSight=false p.Parent=part p:SetAttribute("Kind",kind) p:SetAttribute("Id",id or 0) return p
end
function W.BuildPlot(index)
 local m=Instance.new("Model") m.Name="Plot"..index m:SetAttribute("Index",index) m:SetAttribute("Owner",0)
 local origin=V((index-1)*220,0,-140)
 local function p(n,s,pos,col,mat,rot,shape) return W.Part(m,n,s,CF(origin+pos)*(rot or CFrame.identity),col or white,mat,shape) end
 local function window(x,y,z,rot)
  local o=CF(origin+V(x,y,z))*(rot or CFrame.identity)
  for _,dx in {-6.8,6.8} do W.Part(m,"WindowFrame",V(.4,8.8,.7),o*CF(dx,0,0),white,Enum.Material.Plaster) end
  for _,dy in {-4.2,0,4.2} do W.Part(m,"WindowFrame",V(14,.35,.7),o*CF(0,dy,0),white,Enum.Material.Plaster) end
  W.Part(m,"WindowFrame",V(.25,8.5,.6),o,white,Enum.Material.Plaster)
  local glass=W.Part(m,"WindowGlass",V(14,8,.1),o,Color3.fromRGB(165,220,229),Enum.Material.Glass) glass.Transparency=.82
 end
 local function roof(cx,cz,width,depth,height,pitched)
  if pitched then
   for _,side in {-1,1} do
    local angle=-side*math.rad(19)
    p("Roof",V(width/2+3,.5,depth+2),V(cx+side*width/4,height+3,cz),Color3.fromRGB(63,65,70),Enum.Material.Slate,A(0,0,angle))
    p("Ceiling",V(width/2+2,.25,depth+1),V(cx+side*width/4,height+2.5,cz),white,nil,A(0,0,angle))
    for z=cz-depth/2+3,cz+depth/2-3,8 do p("Rafter",V(width/2+2,.35,.45),V(cx+side*width/4,height+2.15,z),Color3.fromRGB(57,35,28),Enum.Material.Wood,A(0,0,angle)) end
   end
  else p("Ceiling",V(width,.5,depth),V(cx,height,cz),white) end
  for z=cz-depth/2+6,cz+depth/2-6,12 do
   local lamp=p("CeilingLight",V(13,.16,.55),V(cx,height-.6,z),white,Enum.Material.Neon)
   local l=Instance.new("PointLight") l.Range=32 l.Brightness=.65 l.Parent=lamp
  end
 end
 p("WoodFloor",V(80,.45,70),V(0,-.2,0),wood,Enum.Material.WoodPlanks)
 -- Openings are real holes, with windows above short walls.
 for _,x in {-27,27} do
  p("FrontWallLower",V(26,6,1),V(x,3,35),white,Enum.Material.Plaster)
  p("FrontWallUpper",V(26,2,1),V(x,15.5,35),white,Enum.Material.Plaster)
  for _,dx in {-10,10} do p("FrontPier",V(6,9,1),V(x+dx,10,35),white,Enum.Material.Plaster) end
  window(x,10,35)
 end
 p("FrontLintel",V(28,2,1),V(0,15.5,35),white,Enum.Material.Plaster)
 for _,side in {-1,1} do p("FrontDoorJamb",V(10,14.5,1),V(side*9,7.25,35),white,Enum.Material.Plaster) end
 local door=p("FrontDoor",V(8,14.5,.5),V(0,7.25,35),Color3.fromRGB(40,66,104)) W.Prompt(door,"lobby",0,"🏠 Voltar ao lobby") door.CanCollide=false door.Transparency=.3
 for _,x in {-40,40} do for _,z in {-25,25} do p("SideWall",V(1,20,20),V(x,10,z),white,Enum.Material.Plaster) end p("SideLintel",V(1,6,30),V(x,17,0),white,Enum.Material.Plaster) end
 p("BackWall",V(9,20,1),V(-35.5,10,-35),white,Enum.Material.Plaster)
 p("BackWall",V(53,20,1),V(13.5,10,-35),white,Enum.Material.Plaster)
 p("BackLintel",V(18,6,1),V(-22,17,-35),white,Enum.Material.Plaster)
 roof(0,0,80,70,20,true)
 for _,z in {-35,35} do for _,side in {-1,1} do
  local gable=Instance.new("WedgePart") gable.Name="GableWall" gable.Size=V(1,13.7,40) gable.CFrame=CF(origin+V(side*20,23,z))*A(0,-side*math.pi/2,0) gable.Anchored=true gable.Color=white gable.Material=Enum.Material.Plaster gable.Parent=m
 end end
 local entry=p("Entry",V(4,.1,4),V(0,.4,25),navy) entry.Transparency=1 entry.CanCollide=false
 p("Workbench",V(25,1,15),V(0,3,0),wood,Enum.Material.Wood)
 p("WorkbenchMat",V(23,.1,13),V(0,3.56,0),Color3.fromRGB(49,150,143))
 for _,x in {-10,10} do for _,z in {-5,5} do p("TableLeg",V(1,3,1),V(x,1.3,z),wood,Enum.Material.Wood) end end
 for _,x in {-10.5,10.5} do p("GantryPost",V(.45,12,.45),V(x,9.5,0),white) end
 p("Gantry",V(22,.5,.6),V(0,15.5,0),navy) p("Suspension",V(.15,4,.15),V(0,13,0),navy)
 local gem=Instance.new("ProceduralModel") gem.Name="Diamond" gem.Size=V(9,7,9) gem.Generator=G.DiamondGenerator gem:SetAttribute("Progress",0) gem:SetAttribute("Goal",C.Goal(1)) gem:SetAttribute("Cycle",1) gem.Parent=m gem:PivotTo(CF(origin+V(0,9,0)))
 local hit=p("DiamondTarget",V(8.8,7.5,8.8),V(0,8.8,0),cyan) hit.Transparency=1 hit.CanCollide=false hit:SetAttribute("CleanTarget",true)
 local board=p("ProgressBoard",V(24,2.2,.2),V(0,3,7.8),navy)
 local boardText=W.Label(board,"Diamante bruto  •  0.00%\n0 / 250B ✨",Enum.NormalId.Back)
 boardText.Position=UDim2.fromScale(.11,0) boardText.Size=UDim2.fromScale(.73,.90)
 boardText.Parent.LightInfluence=.1
 local badge=Instance.new("TextLabel") badge.Name="ShineIcon" badge.AnchorPoint=Vector2.new(0,.5)
 badge.Size=UDim2.fromOffset(60,60) badge.Position=UDim2.new(0,10,.5,0) badge.BackgroundColor3=Color3.fromRGB(25,108,174)
 badge.Text="✦" badge.TextColor3=cyan badge.Font=Enum.Font.GothamBold badge.TextScaled=true badge.Parent=boardText.Parent
 local corner=Instance.new("UICorner") corner.CornerRadius=UDim.new(1,0) corner.Parent=badge
 local multiplier=Instance.new("TextLabel") multiplier.Name="Multiplier" multiplier.BackgroundTransparency=1
 multiplier.Size=UDim2.fromScale(.15,.82) multiplier.Position=UDim2.fromScale(.84,.04)
 multiplier.Text="×1.00" multiplier.TextColor3=cyan multiplier.Font=Enum.Font.GothamBold multiplier.TextScaled=true multiplier.Parent=boardText.Parent
 local progressTrack=Instance.new("Frame") progressTrack.Name="ProgressTrack" progressTrack.BorderSizePixel=0
 progressTrack.Size=UDim2.fromScale(.81,.045) progressTrack.Position=UDim2.fromScale(.16,.91)
 progressTrack.BackgroundColor3=Color3.fromRGB(58,81,103) progressTrack.Parent=boardText.Parent
 local progressFill=Instance.new("Frame") progressFill.Name="Fill" progressFill.BorderSizePixel=0
 progressFill.Size=UDim2.fromScale(0,1) progressFill.BackgroundColor3=cyan progressFill.Parent=progressTrack
 Converter.BuildRow(m,CF(origin+V(16,0,-31.5)),W.Label,W.Prompt)
 local conv=p("Converter",V(.2,.2,.2),V(16,4,-29),gold) conv.Transparency=1 conv.CanCollide=false
 -- Side rooms have distinct interiors and their own hand tool display.
 for _,area in {2,3} do
  local cx=if area==2 then 62 else -62
  p("RoomFloor",V(44,.4,70),V(cx,-.2,0),Color3.fromRGB(172,174,170),Enum.Material.Concrete)
  p("RoomBack",V(44,18,1),V(cx,9,-35),white,Enum.Material.Plaster)
  p("RoomFront",V(44,18,1),V(cx,9,35),white,Enum.Material.Plaster)
  local side=if area==2 then 84 else -84
  p("OuterLowerWall",V(1,5,70),V(side,2.5,0),white)
  p("OuterUpperWall",V(1,5,70),V(side,15.5,0),white)
  for _,z in {-28,-10,10,28} do p("OuterPier",V(1,9,7),V(side,9,z),white) end
  for _,z in {-20,0,20} do window(side,9,z,A(0,math.pi/2,0)) end
  roof(cx,0,44,70,18,false)
  if area==2 then
   p("RollerDoor",V(23,12,.2),V(cx,6,34.3),Color3.fromRGB(207,208,200))
   for y=1,11,1 do p("DoorSlat",V(23,.05,.1),V(cx,y,34.1),Color3.fromRGB(151,157,160)) end
   for _,z in {-25,25} do p("AirPipe",V(25,.35,.35),V(cx,15,z),Color3.fromRGB(74,142,220)) end
  else
   p("WorkshopBench",V(30,1,4),V(cx,3,-31),wood,Enum.Material.Wood)
   p("ToolPegboard",V(30,6,.3),V(cx,7,-34),Color3.fromRGB(166,133,77))
   for i=1,12 do p("HangingTool",V(.25,2,.35),V(cx-13+i*2,7,-33.7),Color3.fromHSV(i/13,.7,.8)) end
   p("RedDrawers",V(6,5,4),V(cx-14,2.5,25),Color3.fromRGB(180,37,45))
   for y=1,4 do p("DrawerHandle",V(4,.12,.1),V(cx-14,y,27.1),white) end
   for y=2,10,3 do p("StorageShelf",V(10,.3,3),V(cx+15,y,27),navy) for x=-1,1 do p("CardboardBox",V(2.7,2.5,2.7),V(cx+15+x*3,y+1.4,27),Color3.fromRGB(145,112,60)) end end
  end
  local gate=p("Gate"..area,V(.5,14,30),V(if area==2 then 40 else -40,7,0),if area==2 then Color3.fromRGB(85,170,242) else gold,Enum.Material.Glass) gate.Transparency=.3
  gate:SetAttribute("Title",C.Areas[area].Name) W.Label(gate,"🔒 "..C.Areas[area].Name.."\n💵 "..C.Format(C.Areas[area].Cost),if area==2 then Enum.NormalId.Left else Enum.NormalId.Right) W.Prompt(gate,"area",area,"Desbloquear")
 end
 p("LabFloor",V(68,.4,60),V(-6,-.2,-65),Color3.fromRGB(160,172,180),Enum.Material.Concrete)
 for _,x in {-40,40} do p("LabSideWall",V(1,18,60),V(x,9,-65),Color3.fromRGB(212,219,218),Enum.Material.Concrete) end
 p("LabBack",V(80,18,1),V(0,9,-95),white)
 roof(0,-65,80,60,18,false)
 for _,x in {-24,0,24} do
  p("LabCabinet",V(18,3.5,4),V(x,1.8,-92.5),white)
  p("LabCounter",V(18,.3,4.3),V(x,3.7,-92.5),Color3.fromRGB(83,91,96),Enum.Material.Marble)
  local screen=p("Computer",V(4,2.5,.2),V(x,5.2,-92.5),cyan,Enum.Material.Neon)
 end
 local labMetal=Color3.fromRGB(41,63,78)
 local stairColor=Color3.fromRGB(63,82,103)
 local function roomGate(area,size,pos,color)
  local item=C.Areas[area]
  local gate=p("Gate"..area,size,pos,color,Enum.Material.Glass)
  gate.Transparency=.3 gate:SetAttribute("Title",item.Name)
  W.Label(gate,"🔒 "..item.Name.."\n💵 "..C.Format(item.Cost),Enum.NormalId.Back)
  local prompt=W.Prompt(gate,"area",area,"Desbloquear")
  prompt.RequiresLineOfSight=true
  return gate
 end
 roomGate(4,V(18,14,.5),V(-22,7,-35),cyan)
 for _,x in {-31,-13} do
  p("LabDoorFrame",V(.45,14,1.25),V(x,7,-35),labMetal,Enum.Material.Metal)
 end
 local labHeader=p("LabHeader",V(12,1.5,.28),V(-22,12,-34.54),labMetal,Enum.Material.Metal)
 labHeader.CanCollide=false labHeader.CanQuery=false
 W.Label(labHeader,"LABORATÓRIO",Enum.NormalId.Back)
 p("LabThreshold",V(17.5,.06,1.2),V(-22,.03,-35),labMetal,Enum.Material.DiamondPlate)

 local landingFront, stairStart, stairEnd=-35,-45,-83.4
 local stairX, stairWidth=33.75,11.5
 local treadCount, treadDepth, rise=32,1.2,24.25/32
 p("Landing",V(stairWidth,.4,landingFront-stairStart),V(stairX,-.2,(landingFront+stairStart)/2),labMetal,Enum.Material.DiamondPlate)
 roomGate(5,V(stairWidth,7.5,.4),V(stairX,3.75,stairStart+.2),Color3.fromRGB(177,116,229))
 local stairSign=p("BasementHeader",V(stairWidth,1.45,.55),V(stairX,8.22,stairStart),labMetal,Enum.Material.Metal)
 W.Label(stairSign,"PORÃO  ↓",Enum.NormalId.Back).Parent.LightInfluence=.1
 local wayBack=W.Label(stairSign,"LABORATÓRIO  ↑",Enum.NormalId.Front)
 wayBack.Parent.Name="ReturnSign" wayBack.Parent.LightInfluence=.1
 p("StairTransom",V(stairWidth,9.1,.3),V(stairX,13.5,stairStart),labMetal,Enum.Material.Metal)
 for _,x in {28.15,39.45} do
  p("StairDoorFrame",V(.34,7.6,.62),V(x,3.8,stairStart),labMetal,Enum.Material.Metal)
 end
 p("StairFoundation",V(stairWidth,24.25,.5),V(stairX,-12.125,landingFront),stairColor,Enum.Material.Concrete)
 p("StairOuterWall",V(.65,24.25,87),V(39.75,-12.125,-78.5),stairColor,Enum.Material.Concrete)
 -- The retaining wall closes the void beside the top steps. The bottom opens into the basement.
 p("StairRetainingWall",V(.5,24.25,31.5),V(28,-12.125,-60.75),stairColor,Enum.Material.Concrete)
 for i=1,treadCount do
  local z=stairStart-(i-.5)*treadDepth
  local top=-i*rise
  p("BasementStep",V(stairWidth,.82,treadDepth+.02),V(stairX,top-.41,z),stairColor,Enum.Material.DiamondPlate)
  local edge=p("StairNosing",V(stairWidth-.6,.045,.12),V(stairX,top+.028,z-treadDepth/2+.12),
   if i%4==0 then cyan else Color3.fromRGB(152,179,193),Enum.Material.Metal)
  edge.CanCollide=false edge.CanQuery=false
 end
 p("RearLabLanding",V(stairWidth,.4,11.6),V(stairX,-.2,-89.2),labMetal,Enum.Material.DiamondPlate)
 local function railing(pos,length,yaw)
  local rail=p("StairGuard",V(length,3.5,.22),pos,Color3.fromRGB(78,166,193),Enum.Material.Glass,A(0,yaw,0))
  rail.Transparency=.53
  local top=p("StairHandrail",V(length,.18,.27),pos+V(0,1.75,0),labMetal,Enum.Material.Metal,A(0,yaw,0))
  top.CanCollide=false top.CanQuery=false
  local glass=p("StairEnclosure",V(length,14.5,.18),pos+V(0,9,0),Color3.fromRGB(164,218,232),Enum.Material.Glass,A(0,yaw,0))
  glass.Transparency=.87 glass.CastShadow=false
 end
 railing(V(28.12,1.75,(stairStart+stairEnd)/2),stairStart-stairEnd,math.pi/2)
 railing(V(stairX,1.75,stairEnd),stairWidth,0)
 p("BasementFloor",V(80,.5,62),V(0,-24.5,-91),navy,Enum.Material.Metal)
 p("BasementWall",V(1,16,62),V(-40,-16.3,-91),navy)
 p("BasementWall",V(80,16,1),V(0,-16.3,-122),navy)
 p("BasementWall",V(68,16,1),V(-6,-16.3,-60),navy)
 p("BasementCeiling",V(68,.5,62),V(-6,-8.5,-91),navy)
 for _,x in {-20,10} do for _,z in {-70,-91,-112} do
  local lamp=p("BasementLight",V(10,.18,1.2),V(x,-8.9,z),Color3.fromRGB(205,232,255),Enum.Material.Neon) lamp.CanCollide=false
  local l=Instance.new("PointLight") l.Color=Color3.fromRGB(205,232,255) l.Range=46 l.Brightness=1.25 l.Parent=lamp
 end end
 for _,i in {4,12,20,28} do
  local pos=V(39.35,-i*rise+2,stairStart-i*treadDepth)
  p("StairLightHousing",V(.18,.4,1.5),pos,labMetal,Enum.Material.Metal).CanCollide=false
  local lamp=p("StairLight",V(.10,.18,1.2),pos-V(.12,0,0),Color3.fromRGB(164,225,248),Enum.Material.Neon)
  lamp.CanCollide=false lamp.CanQuery=false
  local l=Instance.new("PointLight") l.Color=lamp.Color l.Range=15 l.Brightness=.75 l.Parent=lamp
 end
 for _,x in {-39,39} do p("NeonTrim",V(.12,.12,60),V(x,-23.7,-91),cyan,Enum.Material.Neon) end
 for _,z in {-61,-121} do p("NeonTrim",V(78,.12,.12),V(0,-23.7,z),Color3.fromRGB(220,76,248),Enum.Material.Neon) end
 for x=-35,35,7 do p("FloorGrid",V(.04,.04,60),V(x,-24.2,-91),Color3.fromRGB(63,74,110)) end
 for z=-118,-63,7 do p("FloorGrid",V(78,.04,.04),V(0,-24.2,z),Color3.fromRGB(63,74,110)) end
 for _,x in {-30,30} do
  p("ServerRack",V(4,10,3),V(x,-19,-117),Color3.fromRGB(15,21,30))
  for y=-23,-15,.7 do p("ServerLight",V(2.7,.08,.1),V(x,y,-115.4),cyan,Enum.Material.Neon) end
 end
 -- One purchasable hand tool per room (the starting cloth is already equipped).
 local toolPos={V(27,0,23),V(62,0,24),V(-62,0,24),V(-25,0,-85),V(29,-24,-104)}
 for tier=2,#C.Tools do
  local pos=toolPos[tier-1] local stand=Instance.new("Model") stand.Name="ToolStand"..tier stand.Parent=m
  W.Part(stand,"Top",V(6,.3,3),CF(origin+pos+V(0,3,0)),if tier==5 then white else wood,Enum.Material.Wood)
  for _,x in {-2.5,2.5} do W.Part(stand,"Leg",V(.35,3,.35),CF(origin+pos+V(x,1.5,0)),navy) end
  Tools.Build(tier,C.Tools[tier].Color,stand,CF(origin+pos+V(0,4.2,0)))
  local anchor=W.Part(stand,"Interaction",V(6,5,3),CF(origin+pos+V(0,2.5,0)),white) anchor.Transparency=1 anchor.CanCollide=false anchor:SetAttribute("Title",C.Tools[tier].Name) W.Prompt(anchor,"tool",tier,"Comprar / melhorar")
 end
 local positions={
  {V(-15,0,1),0},{V(15,0,1),0},{V(0,0,-12),0},{V(22,0,-10),-25},{V(-22,0,12),25},{V(27,0,33.4),180},
  {V(52,0,-22),20},{V(73,0,-21),-25},{V(52,0,-3),30},{V(74,0,-2),-30},{V(74,0,16),-35},{V(62,0,-33.2),0},
  {V(-74,0,-20),-25},{V(-54,0,-20),20},{V(-73,0,0),-35},{V(-82.5,0,14),90},{V(-41.5,0,14),-90},{V(-61,0,26),180},
  {V(-28,0,-52),20},{V(16,0,-52),-25},{V(-26,0,-70),25},{V(-38.4,0,-68),90},{V(17,0,-70),-25},{V(-5,0,-68),0},{V(16,0,-84),-25},
  {V(-25,-24,-73),20},{V(-4,-24,-73),0},{V(18,-24,-73),-20},{V(-28,-24,-95),20},{V(-7,-24,-95),0},{V(16,-24,-96),-20},{V(0,-24,-113),0},
 }
 for i,item in C.Machines do
  local entry=positions[i] local pos=if entry then entry[1] else V((i%4-1.5)*16,-24,-105) local yaw=if entry then math.rad(entry[2]) else 0
  Machines.Build(m,i,item,CF(origin+pos)*A(0,yaw,0),W.Label,W.Prompt)
  if i%6==0 then task.wait() end
 end
 local function cable(a,b)
  local d=b-a local c=p("FloorCable",V(.28,.08,d.Magnitude),a:Lerp(b,.5)+V(0,.05,0),Color3.fromRGB(24,28,34))
  c.CFrame=CFrame.lookAt(origin+a:Lerp(b,.5)+V(0,.05,0),origin+b+V(0,.05,0)) c.CanCollide=false c.CanQuery=false
 end
 for _,target in {V(-15,0,1),V(15,0,1),V(0,0,-12),V(22,0,-10),V(-22,0,12),V(16,0,-29)} do cable(V(0,0,-4),target) end
 -- Cozy room details visible around the workbench.
 p("SofaSeat",V(12,2,5),V(-29,2,-17),Color3.fromRGB(218,143,48),Enum.Material.Fabric)
 p("SofaBack",V(12,5,1.3),V(-29,4,-19),Color3.fromRGB(218,143,48),Enum.Material.Fabric)
 for _,x in {-35,-23} do p("SofaArm",V(1.3,3,5),V(x,3,-17),Color3.fromRGB(218,143,48),Enum.Material.Fabric) end
 p("Rug",V(17,.08,10),V(-29,.1,-14),Color3.fromRGB(221,199,137),Enum.Material.Fabric)
 for y=2,14,3 do p("BookShelf",V(10,.3,2),V(30,y,17),wood,Enum.Material.Wood) for j=1,8 do p("Book",V(.8,2,1.5),V(25+j*1.1,y+1.2,17),Color3.fromHSV(j/9,.6,.8)) end end
 for _,x in {-12,12} do
  p("PlantPot",V(2,2,2),V(x,1,32),white)
  for y=2.7,5,1.2 do p("Topiary",V(2.4,2,2.4),V(x,y,32),Color3.fromRGB(72,143,67),Enum.Material.Grass,nil,Enum.PartType.Ball) end
 end
 local flyer=p("MuseumPoster",V(4,3,.1),V(-9,7,34.4),gold) W.Label(flyer,"🏛️ MUSEU\nPROCURAMOS UM DIAMANTE!\n💎 💵 💵")
 p("FrontGarden",V(420,1,260),V(0,-.8,160),Color3.fromRGB(84,145,76),Enum.Material.Grass)
 p("FrontPath",V(13,.08,25),V(0,-.23,47),Color3.fromRGB(184,183,165),Enum.Material.Cobblestone)
 local treeRng=Random.new(190+index)
 for j=1,28 do
  local x=(if j%2==0 then -1 else 1)*treeRng:NextNumber(92,105) local z=treeRng:NextNumber(-120,85)
  p("ForestGround",V(25,1,15),V(x,-.8,z),Color3.fromRGB(84,145,76),Enum.Material.Grass)
  p("Trunk",V(1.6,10,1.6),V(x,4,z),wood,Enum.Material.Wood)
  p("Canopy",V(11,11,10),V(x,13,z),Color3.fromRGB(65,141,70),Enum.Material.Grass,A(.2,j,.1),Enum.PartType.Ball)
 end
 -- Delivery truck used by the closing camera sequence.
 local truck=Instance.new("Model") truck.Name="MuseumTruck" truck.Parent=m
 local function truckPart(name,size,pos,color,material,shape)
  return W.Part(truck,name,size,CF(origin+V(-21,0,52)+pos),color,material,shape)
 end
 local red=Color3.fromRGB(152,39,49)
 truckPart("Chassis",V(8,1,14),V(0,2,0),navy,Enum.Material.Metal)
 truckPart("Cab",V(8,5.6,5),V(0,4.8,-4.9),red,Enum.Material.Metal)
 truckPart("Windscreen",V(6.6,1.9,.16),V(0,6.1,-7.46),Color3.fromRGB(105,166,188),Enum.Material.Glass)
 truckPart("Grille",V(4.5,1.15,.12),V(0,3.68,-7.46),navy,Enum.Material.Metal)
 for i=1,4 do truckPart("GrilleSlat",V(4.25,.06,.09),V(0,3.24+i*.17,-7.55),stairColor,Enum.Material.Metal) end
 for _,x in {-3,3} do
  truckPart("Headlight",V(.95,.66,.15),V(x,3.85,-7.48),Color3.fromRGB(255,237,176),Enum.Material.Neon)
  truckPart("TailLight",V(.7,.42,.14),V(x,2.9,6.52),red,Enum.Material.Neon)
 end
 truckPart("Bumper",V(8.25,.45,.55),V(0,2.8,-7.55),labMetal,Enum.Material.Metal)
 local cargo=truckPart("Cargo",V(8,7.2,9),V(0,6.1,2),white,Enum.Material.Metal)
 local tl=W.Label(cargo,"🏛️ MUSEU\n💎 TRANSPORTE DE JOIAS",Enum.NormalId.Right) tl.Parent.PixelsPerStud=26 tl.UIStroke.Thickness=1.2
 for _,dx in {-1,1} do
  truckPart("CabWindow",V(.16,1.7,2.65),V(dx*4.04,6,-4.9),Color3.fromRGB(105,166,188),Enum.Material.Glass)
  truckPart("DoorHandle",V(.13,.16,.65),V(dx*4.10,4.55,-4.1),navy,Enum.Material.Metal)
  truckPart("CargoStripe",V(.05,.66,8.8),V(dx*4.035,3.43,2),red,Enum.Material.Metal)
  for _,z in {-5,4.4} do
   truckPart("Wheel",V(.9,3,3),V(dx*4,1.35,z),Color3.fromRGB(30,32,37),Enum.Material.Rubber,Enum.PartType.Cylinder)
   truckPart("Hubcap",V(.12,1.5,1.5),V(dx*4.49,1.35,z),Color3.fromRGB(153,167,171),Enum.Material.Metal,Enum.PartType.Cylinder)
  end
 end
 Art.Plot(m,origin)
 m.Parent=workspace.DiamondWorld.Plots return m
end
return W

]====]},
 MuseumFactory={Service="ReplicatedStorage",Source=[====[local M={}
local W=require(script.Parent.WorldFactory) local V=Vector3.new local CF=CFrame.new
local Art=require(script.Parent.ArtLibrary)
local gold=Color3.fromRGB(207,168,71) local white=Color3.fromRGB(235,230,215) local dark=Color3.fromRGB(34,33,39)
function M.Build(world)
 local m=Instance.new("Model") m.Name="Museum" m.Parent=world
 local function p(n,s,pos,c,mat,rot,shape) return W.Part(m,n,s,CF(V(-220,0,210)+pos)*(rot or CFrame.identity),c,mat,shape) end
 p("Floor",V(100,1,60),V(0,-.5,0),white,Enum.Material.Marble)
 for x=-47.5,47.5,5 do for z=-27.5,27.5,5 do p("CheckerTile",V(5,.05,5),V(x,.03,z),if (math.floor((x+47.5)/5)+math.floor((z+27.5)/5))%2==0 then white else dark,Enum.Material.Marble) end end
 p("BackWall",V(101,24,1),V(0,12,30),Color3.fromRGB(115,33,49))
 for _,x in {-50,50} do p("SideWall",V(1,24,60),V(x,12,0),Color3.fromRGB(115,33,49)) end
 p("Ceiling",V(101,.5,60),V(0,24,0),white)
 local title=p("MuseumTitle",V(70,5,.2),V(0,19,29.3),gold) W.Label(title,"🏛️ MUSEU DOS DIAMANTES 💎")
 for _,x in {-45,-15,15,45} do for _,z in {-24,25} do
  p("Column",V(2,20,2),V(x,10,z),white,Enum.Material.Marble)
  for _,y in {1,19.5} do p("ColumnCap",V(3.2,.8,3.2),V(x,y,z),gold,Enum.Material.Metal) end
 end end
 for i=1,4 do local x=-37+(i-1)*25
  p("Pedestal"..i,V(8,3,8),V(x,1.5,5),dark,Enum.Material.Marble)
  p("GoldEdge",V(8.4,.18,8.4),V(x,3.1,5),gold,Enum.Material.Metal)
  for _,dx in {-4,4} do
   local glass=p("GlassSide",V(.1,6.4,8),V(x+dx,6.4,5),Color3.fromRGB(166,223,238),Enum.Material.Glass)
   glass.Transparency=.84 glass.CastShadow=false
  end
  local glassBack=p("GlassBack",V(8,6.4,.1),V(x,6.4,9),Color3.fromRGB(166,223,238),Enum.Material.Glass)
  glassBack.Transparency=.86 glassBack.CastShadow=false
  for _,dx in {-4,4} do for _,dz in {-4,4} do
   p("CaseTrim",V(.13,6.4,.13),V(x+dx,6.4,5+dz),gold,Enum.Material.Metal)
  end end
  local plaque=p("Plaque"..i,V(10,2,.2),V(x,2,.8),dark)
  local plaqueText=W.Label(plaque,"💎 AGUARDANDO DIAMANTE")
  plaqueText.TextColor3=Color3.fromRGB(255,227,150) plaqueText.Parent.LightInfluence=.15
  for _,dx in {-6,6} do for _,z in {-1,12} do
   p("RopePost",V(.25,3,.25),V(x+dx,1.5,z),gold,Enum.Material.Metal)
   p("RopeBall",V(.6,.6,.6),V(x+dx,3,z),gold,nil,nil,Enum.PartType.Ball)
  end end
  for _,dx in {-6,6} do
   p("VelvetRope",V(.25,.25,13),V(x+dx,2.3,5.5),Color3.fromRGB(162,32,51),Enum.Material.Fabric)
  end
  local lamp=p("Spotlight",V(3,.3,3),V(x,23,5),white,Enum.Material.Neon)
  local l=Instance.new("PointLight") l.Brightness=1.1 l.Range=28 l.Color=Color3.fromRGB(255,241,205) l.Parent=lamp
 end
 local exit=p("Exit",V(8,12,.5),V(0,6,-29),Color3.fromRGB(52,79,112)) W.Label(exit,"🏠 VOLTAR AO LOBBY",Enum.NormalId.Back) W.Prompt(exit,"museumexit",0,"Voltar")
 Art.Museum(m)
 return m
end
return M
]====]},
 WorkshopVisuals={Service="ReplicatedStorage",Source=[====[local Visuals={}
local C=require(script.Parent.Config)

local plot,added,removing
local dirty=true
local facets,machines,finishedCrystal={},{},{}
local originalFrames=setmetatable({},{__mode="k"})
local core,gem,converterLabel,converterTrack,multiplierLabel
local previousProgress,previousEffects,previousFacetCount
local nextDisplayUpdate=0
local cleanedFractions={0,.16,.34,.56,.78,.94,.99}

local function markDirty()
 dirty=true
end

local function bindPlot(nextPlot)
 if added then added:Disconnect() removing:Disconnect() end
 plot=nextPlot
 added=plot and plot.DescendantAdded:Connect(markDirty)
 removing=plot and plot.DescendantRemoving:Connect(markDirty)
 dirty=true
end

local function rebuild()
 dirty=false
 table.clear(facets)
 table.clear(machines)
 table.clear(finishedCrystal)
 previousProgress,previousFacetCount=nil,nil
 nextDisplayUpdate=0
 gem=plot and plot:FindFirstChild("Diamond")
 core=gem and gem:FindFirstChild("DiamondCore",true)
 local finished=plot and plot:FindFirstChild("LapidacaoBlender")
 if finished then
  for _,part in finished:GetChildren() do
   if part:IsA("MeshPart") then table.insert(finishedCrystal,part) end
  end
 end
 if gem then
  for _,part in gem:GetDescendants() do
   if part:IsA("BasePart") then
    local number=part:GetAttribute("Facet")
    if number then
     table.insert(facets,{Part=part,Order=((number-1)*13)%32+1,Dirt=part:GetAttribute("Dirt")==true})
    end
   end
  end
 end
 local assembly=plot and plot:FindFirstChild("ConverterAssembly")
 local display=assembly and assembly:FindFirstChild("Display")
 local sign=display and display:FindFirstChild("Sign")
 converterLabel=sign and sign:FindFirstChild("Text")
 converterTrack=sign and sign:FindFirstChild("ConversionTrack")
 local board=plot and plot:FindFirstChild("ProgressBoard")
 local progressSign=board and board:FindFirstChild("Sign")
 multiplierLabel=progressSign and progressSign:FindFirstChild("Multiplier")
 if not plot then return end

 for _,model in plot:GetChildren() do
  if not model:IsA("Model") or not model:GetAttribute("HomeCFrame") then continue end
  local animated={}
  for _,part in model:GetDescendants() do
   if not part:IsA("BasePart") then continue end
   local fan=part:GetAttribute("Fan")
   local swing=part:GetAttribute("Pendulum")
   local slide=part:GetAttribute("RailSlide")
   local spin=part:GetAttribute("Spin")
   if not (fan or swing or slide or spin) then continue end
   local origin=part:GetAttribute("HubOrigin")
   local offset=part:GetAttribute("HubOffset")
   originalFrames[part]=originalFrames[part] or part.CFrame
   table.insert(animated,{Part=part,Base=originalFrames[part],Spin=spin,SpinAxis=part:GetAttribute("SpinAxis"),
    Fan=fan, Swing=swing, Hub=origin, Offset=offset, Slide=slide})
  end
  if #animated>0 then
   table.insert(machines,{Model=model,Parts=animated,SlideAxis=model:GetAttribute("HomeCFrame").ZVector})
  end
 end
end

local function cleanedFraction(progress,goal)
 if progress>=goal then return 1 end
 local stage=math.min(C.Stage(progress),#cleanedFractions-1)
 local minimum,maximum=C.StageThresholds[stage],C.StageThresholds[stage+1]
 local blend=math.clamp((progress-minimum)/(maximum-minimum),0,1)
 return cleanedFractions[stage]+(cleanedFractions[stage+1]-cleanedFractions[stage])*blend
end

local function updateGem(effectsOn)
 if not gem then return end
 local progress=gem:GetAttribute("Progress") or 0
 if progress==previousProgress and effectsOn==previousEffects then return end
 previousProgress,previousEffects=progress,effectsOn
 local clean=cleanedFraction(progress,gem:GetAttribute("Goal") or C.Goal(1))
 local facetCount=math.floor(clean*32)
 if facetCount~=previousFacetCount then
  previousFacetCount=facetCount
  local showSculpture=facetCount==32 and #finishedCrystal>0
  for _,part in finishedCrystal do
   part.Transparency=if showSculpture then (part:GetAttribute("OriginalTransparency") or 0) else 1
  end
  for _,entry in facets do
   local revealed=entry.Order<=facetCount
   entry.Part.LocalTransparencyModifier=if showSculpture or revealed==entry.Dirt then 1 else 0
  end
 end
 if core then
  local glow=math.clamp((clean-.78)/.22,0,1)
  core.Transparency=1-.55*glow
  local light=core:FindFirstChild("AuraLight")
  local sparkles=core:FindFirstChild("AuraSparkle")
  if light then light.Brightness=if effectsOn then glow*1.4 else 0 end
  if sparkles then sparkles.Rate=if effectsOn then glow*12 else 0 end
 end
end

local function updateConverter(state)
 if not converterLabel or not converterTrack then return end
 local fill=converterTrack:FindFirstChild("Fill")
 if not fill then return end
 local remaining=math.max(0,(state.SellingUntil or 0)-workspace:GetServerTimeNow())
 if state.PendingCash>0 then
  converterLabel.Text=if remaining>0 then "Convertendo…\n"..string.format("%.1fs",remaining) else "💵 $"..C.Format(state.PendingCash).." pronto!\nColetar"
 else
  converterLabel.Text=if state.Built then "10 ✨ = 💵 "..(1+state.Rate).."\nInserir brilho • "..(5-state.Speed).."s" else "✨ CONSTRUIR\nGRÁTIS"
 end
 converterTrack.Visible=remaining>0
 fill.Size=UDim2.fromScale(if state.SellDuration>0 then math.clamp(1-remaining/state.SellDuration,0,1) else 0,1)
end

function Visuals.Render(nextPlot,state,now,effectsOn)
 if nextPlot~=plot then bindPlot(nextPlot) end
 if dirty then rebuild() end
 if not plot then return end
 updateGem(effectsOn)
 if now>=nextDisplayUpdate then
  nextDisplayUpdate=now+.1
  updateConverter(state)
  if multiplierLabel then multiplierLabel.Text=string.format("×%.2f",state.ManualMultiplier or 1) end
 end
 local fan=CFrame.Angles(0,0,-now*8)
 local swing=CFrame.Angles(0,0,math.sin(now*2.4)*.22)
 local spin=CFrame.Angles(now*6,0,0)
 local cube=CFrame.Angles(now*1.7,now*2.25,0)
 local slide=-.8+1.9*math.sin(now*1.8)
 for _,machine in machines do
  if machine.Model:GetAttribute("Owned")~=true then continue end
  for _,entry in machine.Parts do
   local frame=entry.Base
   if entry.Hub and entry.Offset then
    frame=entry.Hub*(if entry.Fan then fan else swing)*entry.Offset
   end
   if entry.Slide then frame+=machine.SlideAxis*slide end
   if entry.Spin then frame*=if entry.SpinAxis=="XY" then cube else spin end
   entry.Part.CFrame=frame
  end
 end
end

return Visuals
]====]},
 DiamondService={Service="ServerScriptService",Source=[====[local S={Profiles={},Runtime={},Runs={},Queues={},Closing={},Arrivals={}}
local Players=game:GetService("Players") local RS=game:GetService("ReplicatedStorage") local Run=game:GetService("RunService") local Social=game:GetService("SocialService")
local G=RS:WaitForChild("DiamondGame") local C=require(G.Config) local W=require(G.WorldFactory) local E=require(G.Economy) local Models=require(G.ConverterModels)
local Art=require(G.ArtLibrary)
local P=require(script.Parent.ProfileStore) local Action,State,Effect=G.Action,G.State,G.Effect local rng=Random.new()
local Travel=require(script.Parent.PlaceTravel)
local introSerial=0
local Atrium=require(G:WaitForChild("Atrium"))
local Market=require(G:WaitForChild("MarketCatalog"))
local startPad, entryDecor
local function notify(p,t,kind) Effect:FireClient(p,"toast",{Text=t,Kind=kind or "info"}) end
local function near(p,part,dist)
 local ch=p.Character local root=ch and ch:FindFirstChild("HumanoidRootPart") local hum=ch and ch:FindFirstChildOfClass("Humanoid")
 return root and hum and hum.Health>0 and part and (root.Position-part.Position).Magnitude<dist
end
local function defaultRun(chapter) return {Chapter=chapter or 1,Progress=0,Phase=1,Machines={},Areas={['1']=true},Rate=0,Speed=0,Built=false,Delivered=false,Elapsed=0,ManualCleans=0} end
local function runData(r)
 local d={} for _,k in {"Chapter","Progress","Phase","Machines","Areas","Rate","Speed","Built","Delivered","Elapsed","ManualCleans"} do local v=r[k] d[k]=if type(v)=="table" then P.Copy(v) else v end return d
end
function S.Preserve(p)
 local pr,rt=S.Profiles[p],S.Runtime[p] if pr and rt and rt.Run then pr.Data.Run=runData(rt.Run) end
end
local function spend(p,d,field,cost)
 if cost<0 or d[field]<cost then notify(p,if field=="Gems" then "💎 Gemas insuficientes. Veja as recompensas!" else "💵 Dinheiro insuficiente. Converta o brilho na máquina amarela.","error") return false end
 d[field]-=cost return true
end
function S.Powers(d,r)
 local mod=E.Modifiers(d,r,os.time()) local manual=E.ToolPower(d,r)*mod.Manual local auto=0
 for k,owned in (r and r.Machines or {}) do local item=E.Catalog(r).Machines[tonumber(k)] if owned and item and item.Power then auto+=item.Power/item.Interval*mod.Auto end end
 return manual,auto,mod
end
function S.Snapshot(p)
 local pr,rt=S.Profiles[p],S.Runtime[p] if not pr or not rt then return end
 local d=P.Copy(pr.Data) local r=rt.Run
 d.Mode=rt.Mode d.Plot=if r then r.Plot.Name else nil d.Chapter=if r then r.Chapter else rt.NextChapter or 1
 d.TravelMessage=rt.TravelMessage
 d.OpeningId=if (rt.IntroUntil or 0)>workspace:GetServerTimeNow() then rt.IntroId else nil
 d.Progress=if r then r.Progress else 0 d.Goal=if r and r.Chapter==2 and C.Chapter2 then C.Chapter2.Goal(r.Phase) else C.Goal(1)
 d.Areas=if r then P.Copy(r.Areas) else {['1']=true} d.Machines=if r then P.Copy(r.Machines) else {}
 d.Rate=if r then r.Rate else 0 d.Speed=if r then r.Speed else 0 d.Built=if r then r.Built else false d.Phase=if r then r.Phase else 1
 d.SellingUntil=rt.SellingUntil or 0 d.SellDuration=rt.SellDuration or 0 d.ServerNow=workspace:GetServerTimeNow()
 local mods d.ManualPower,d.AutoPower,mods=S.Powers(d,r) d.CleanRange=mods.Range d.ManualMultiplier=mods.Manual
 d.SavedAt=pr.LastSave d.Resume=pr.Data.Run~=nil and not pr.Data.Run.Delivered d.Members={}
 if r then for member in r.Members do table.insert(d.Members,{UserId=member.UserId,Name=member.DisplayName}) end end
 d.Queues={}
 for _,q in S.Queues do if not q.Entry then table.insert(d.Queues,{Host=q.Host.DisplayName,UserId=q.Host.UserId,Capacity=q.Capacity,Count=#q.Members,Friends=q.Friends,ReadyAt=q.ReadyAt,Chapter=q.Chapter}) end end
 if rt.Queue then local q=rt.Queue d.Queue={Host=q.Host.UserId,Capacity=q.Capacity,Count=#q.Members,ReadyAt=q.ReadyAt,Entry=q.Entry==true,Waiting=q.WaitingForPlot==true} end
 return d
end
function S.Push(p) local d=S.Snapshot(p) if d then State:FireClient(p,d) end end
function S.PushRun(r) for p in r.Members do S.Preserve(p) S.Push(p) end end
local function syncProgress(r)
 local plot=r.Plot local goal=if r.Chapter==2 and C.Chapter2 then C.Chapter2.Goal(r.Phase) else C.Goal(1)
 plot:SetAttribute("Progress",r.Progress) plot:SetAttribute("Chapter",r.Chapter) plot:SetAttribute("Phase",r.Phase)
 plot.Diamond:SetAttribute("Progress",r.Progress) plot.Diamond:SetAttribute("Goal",goal) plot.Diamond:SetAttribute("Stage",C.Stage(r.Progress))
 local sign=plot.ProgressBoard.Sign
 local percentage=math.clamp(r.Progress/goal,0,1)
 sign.Text.Text=string.format("%s  •  %.2f%%\n%s / %s ✨",C.DirtStages[C.Stage(r.Progress)],percentage*100,C.Format(r.Progress),C.Format(goal))
 local track=sign:FindFirstChild("ProgressTrack")
 if track then track.Fill.Size=UDim2.fromScale(percentage,1) end
end
function S.SyncWorld(r)
 local plot=r.Plot
 syncProgress(r)
 for i=2,#E.Catalog(r).Areas do local gate=plot:FindFirstChild("Gate"..i) if gate then
  local owned=r.Areas[tostring(i)]==true gate.CanCollide=not owned gate.Transparency=if owned then 1 else .3 gate.Sign.Enabled=not owned gate.ProximityPrompt.Enabled=not owned
 end end
 Models.SetOwned(plot.ConverterAssembly,r.Built)
 local convPrompt=plot.ConverterAssembly.Interaction:FindFirstChildOfClass("ProximityPrompt")
 if convPrompt then convPrompt.ActionText=if r.Built then "Inserir / coletar" else "Construir grátis" end
 plot.ConverterAssembly:SetAttribute("Rate",1+r.Rate) plot.ConverterAssembly:SetAttribute("Seconds",5-r.Speed) plot.ConverterAssembly:SetAttribute("Built",r.Built)
 for i=1,4 do Models.SetOwned(plot["RateUpgrade"..i],r.Rate>=i) Models.SetOwned(plot["SpeedUpgrade"..i],r.Speed>=i) end
 for i in E.Catalog(r).Machines do local m=plot:FindFirstChild("Machine"..i) if m then
  Models.SetOwned(m,r.Machines[tostring(i)]==true)
  local prompt=m.Interaction.ProximityPrompt prompt.Enabled=not r.Machines[tostring(i)] and r.Areas[tostring(E.Catalog(r).Machines[i].Area)]==true
 end end
end
local function finishRun(r)
 if r.Finished then return end
 r.Finished=true
 for member in r.Members do Effect:FireClient(member,"complete",{Chapter=r.Chapter,Phase=r.Phase}) end
 task.delay(2,function()
  for member in r.Members do
   if S.Runtime[member] and S.Runtime[member].Run==r then
    S.Deliver(member)
    return
   end
  end
 end)
end
function S.AddProgress(p,amount,manual,extra,progressScale)
 local pr,rt=S.Profiles[p],S.Runtime[p] if not pr or not rt or rt.Mode~="Workshop" or not rt.Run then return 0 end
 local r=rt.Run local d=pr.Data local goal=if r.Chapter==2 and C.Chapter2 then C.Chapter2.Goal(r.Phase) else C.Goal(1)
 if r.Delivered then return 0 end
 local scaled=math.max(0,amount)*(extra or 1)*(progressScale or 1)
 local gained=math.min(scaled,math.max(0,goal-r.Progress))
 r.Progress=math.min(goal,r.Progress+gained) d.Shine+=amount d.TotalEarned+=amount
 if manual then d.TotalManual+=1 r.ManualCleans+=1 end
 if r.Progress>=goal then finishRun(r) end
 return amount
end
function S.Manual(p,hit,automatic)
 local pr,rt=S.Profiles[p],S.Runtime[p] if not pr or not rt or not rt.Run or rt.Mode~="Workshop" or (rt.IntroUntil or 0)>workspace:GetServerTimeNow() then return end
 local d=pr.Data local r=rt.Run local power,_,mods=S.Powers(d,r) local tag=nil
 if mods.Classes[7] and not automatic then
  rt.Streak=if os.clock()-(rt.LastStreak or 0)>2 then 1 else math.min(25,(rt.Streak or 0)+1) rt.LastStreak=os.clock() power*=1+rt.Streak*.01
 end
 if (rt.WaxUntil or 0)>workspace:GetServerTimeNow() then power*=1.3 end
 if mods.Classes[8] then local value=rng:NextNumber() if value<.1 then power*=10 tag="🎰 JACKPOT x10" elseif value<.2 then power=0 tag="💨 Nada!" end end
 if power>0 and rng:NextNumber()<mods.Crit then
  power*=2 tag=if tag then "🎰 JACKPOT x20" else "✨ BRILHO SORTUDO x2"
 end
 local amount=S.AddProgress(p,power,not automatic,if mods.Classes[12] then 1.1 else 1)
 if amount>0 or tag then Effect:FireClient(p,"hit",{Amount=amount,Position=hit or r.Plot.DiamondTarget.Position,Tag=tag}) end
end
function S.Clean(p,index,hit)
 local rt=S.Runtime[p] local pr=S.Profiles[p] if not rt or not pr or not rt.Run or rt.Mode~="Workshop" then return end
 if typeof(hit)~="Vector3" or not (math.isfinite(hit.X) and math.isfinite(hit.Y) and math.isfinite(hit.Z)) then return end
 if index~=rt.Run.Plot:GetAttribute("Index") or os.clock()-(rt.LastClean or 0)<.145 then return end rt.LastClean=os.clock()
 local target=rt.Run.Plot.DiamondTarget local mods=E.Modifiers(pr.Data,rt.Run,os.time())
 if not near(p,target,mods.Range) or (hit-target.Position).Magnitude>9 then return end
 local head=p.Character and p.Character:FindFirstChild("Head") if not head then return end
 local params=RaycastParams.new() params.FilterType=Enum.RaycastFilterType.Exclude params.FilterDescendantsInstances={p.Character}
 local ray=workspace:Raycast(head.Position,hit-head.Position,params)
 if ray and ray.Instance~=target and not ray.Instance:IsDescendantOf(rt.Run.Plot.Diamond) then return end
 S.Manual(p,hit,false)
end
function S.Convert(p)
 local pr,rt=S.Profiles[p],S.Runtime[p] if not pr or not rt or not rt.Run then return end
 local r=rt.Run local d=pr.Data local now=workspace:GetServerTimeNow()
 if not near(p,r.Plot.Converter,15) or not r.Built then return end
 if d.PendingCash>0 then
  if (rt.SellingUntil or 0)>now then return end
  local amount=d.PendingCash d.PendingCash=0 d.Cash+=amount rt.SellingUntil=0 notify(p,"💵 +$"..C.Format(amount).." coletados!","success")
 else
  local quote=E.Quote(d,r) if quote.Shine<10 then notify(p,"✨ Junte pelo menos 10 de brilho.","error") return end
  d.Shine-=quote.Shine d.PendingCash=quote.Cash d.TotalConverted+=quote.Shine rt.SellDuration=quote.Duration rt.SellingUntil=now+quote.Duration
 end S.Push(p)
end
function S.Offer(p,prompt)
 local rt,pr=S.Runtime[p],S.Profiles[p] if not rt or not pr then return end
 local r=rt.Run if not r or not prompt:IsDescendantOf(r.Plot) or not near(p,prompt.Parent,14) then return end
 local kind,id=prompt:GetAttribute("Kind"),prompt:GetAttribute("Id") local cat=E.Catalog(r) local item,cost,desc,disabled
 if kind=="sell" then
  if r.Built then S.Convert(p) return end item={Name="✨ Brilho-Mática",Cost=0,Desc="Transforma seu brilho em dinheiro. Começa com 10 ✨ = 💵 1 e leva 5 segundos."} kind="build"
 elseif kind=="tool" then
  item=cat.Tools[id] if not item or not r.Areas[tostring(item.Area)] then return end
  cost=E.ToolCost(pr.Data,r,id) disabled=cost==nil
  desc="Potência: "..C.Format(E.ToolPower({Tool=id,ToolLevels=pr.Data.ToolLevels},r)).." ✨ por esfregada. "..(if pr.Data.OwnedTools[tostring(id)] then "Nível "..(pr.Data.ToolLevels[tostring(id)] or 1).." / 5" else "Uma ferramenta própria desta sala.")
 elseif kind=="machine" then item=cat.Machines[id] if not item or not r.Areas[tostring(item.Area)] then return end disabled=r.Machines[tostring(id)]==true
 elseif kind=="area" then
  item=cat.Areas[id] disabled=r.Areas[tostring(id)]==true
  if item and id>=4 and not r.Areas[tostring(id-1)] then
   notify(p,"🔒 Desbloqueie "..cat.Areas[id-1].Name.." primeiro.","info") return
  end
 elseif kind=="rate" then item=C.Rates[id] disabled=id~=r.Rate+1 or not r.Built
 elseif kind=="speed" then item=C.Speeds[id] disabled=id~=r.Speed+1 or not r.Built
 end
 if not item then return end
 cost=cost or math.floor(item.Cost*E.Modifiers(pr.Data,r,os.time()).Discount)
 rt.Offer={Kind=kind,Id=id,Anchor=prompt.Parent,Until=workspace:GetServerTimeNow()+30}
 Effect:FireClient(p,"buy",{Kind=kind,Id=id,Name=item.Name,Cost=cost,Cash=pr.Data.Cash,Desc=desc or (if kind=="area" then "Abre "..item.Name.." para todos da sua partida. Novas máquinas e uma ferramenta esperam lá dentro." else C.Description(item)),Disabled=disabled,Owned=disabled})
end
function S.Purchase(p)
 local pr,rt=S.Profiles[p],S.Runtime[p] if not pr or not rt or not rt.Run then return end
 local offer=rt.Offer if not offer or offer.Until<workspace:GetServerTimeNow() or not near(p,offer.Anchor,16) then return end
 rt.Offer=nil local r=rt.Run local d=pr.Data local cat=E.Catalog(r) local kind,id=offer.Kind,offer.Id local item,cost
 if kind=="build" and not r.Built then r.Built=true notify(p,"✨ Conversora construída!","success")
 elseif kind=="tool" then
  item=cat.Tools[id] if not item or not r.Areas[tostring(item.Area)] then return end cost=E.ToolCost(d,r,id)
  if cost and spend(p,d,"Cash",cost) then
   if d.OwnedTools[tostring(id)] then d.ToolLevels[tostring(id)]=(d.ToolLevels[tostring(id)] or 1)+1 else d.OwnedTools[tostring(id)]=true d.ToolLevels[tostring(id)]=1 end
   d.Tool=id d.ToolLevel=d.ToolLevels[tostring(id)] notify(p,"🔧 "..item.Name.." equipado!","success")
  end
 elseif kind=="machine" then
  item=cat.Machines[id] if not item or r.Machines[tostring(id)] or not r.Areas[tostring(item.Area)] then return end
  if spend(p,d,"Cash",math.floor(item.Cost*E.Modifiers(d,r,os.time()).Discount)) then r.Machines[tostring(id)]=true notify(p,"⚙️ "..item.Name.." ativado!","success") end
 elseif kind=="area" then
  item=cat.Areas[id] if not item or r.Areas[tostring(id)] or (id>=4 and not r.Areas[tostring(id-1)]) then return end
  if spend(p,d,"Cash",math.floor(item.Cost*E.Modifiers(d,r,os.time()).Discount)) then r.Areas[tostring(id)]=true for member in r.Members do notify(member,"🔓 "..item.Name.." liberado para o grupo!","success") end end
 elseif kind=="rate" or kind=="speed" then
  local current=if kind=="rate" then r.Rate else r.Speed local list=if kind=="rate" then C.Rates else C.Speeds item=list[id]
  if not item or not r.Built or id~=current+1 then return end
  if spend(p,d,"Cash",math.floor(item.Cost*E.Modifiers(d,r,os.time()).Discount)) then if kind=="rate" then r.Rate=id else r.Speed=id end end
 end
 S.SyncWorld(r) S.PushRun(r)
end
function S.CancelQueue(p)
 local rt=S.Runtime[p]
 local q=rt and rt.Queue
 if not q then return end
 if q.Entry then
  local index=table.find(q.Members,p)
  if index then table.remove(q.Members,index) end
  rt.Queue=nil
  rt.Mode="Lobby"
  rt.EntrySuppressed=true
  if q.Host==p then
   if S.Queues[p.UserId]==q then S.Queues[p.UserId]=nil end
   local nextHost=q.Members[1]
   if nextHost then
    q.Host=nextHost
    S.Queues[nextHost.UserId]=q
   end
  end
  if #q.Members==0 and S.EntryQueue==q then S.EntryQueue=nil end
  if p.Parent then S.Push(p) end
  return
 end
 if q.Host==p then
  S.Queues[p.UserId]=nil
  for _,member in q.Members do
   local mr=S.Runtime[member]
   if mr then mr.Queue=nil mr.Mode="Lobby" S.Push(member) end
  end
 else
  local at=table.find(q.Members,p)
  if at then table.remove(q.Members,at) end
  rt.Queue=nil
  rt.Mode="Lobby"
  q.ReadyAt=0
 end
end

function S.EnterStartZone(p,pad,position,now,requested)
 local rt=S.Runtime[p]
 if not rt or rt.Mode~="Lobby" or rt.Queue or (rt.EntrySuppressed and not requested) then return end
 if not Atrium.Contains(pad,position,if requested then .3 else -.6) then return end
 local q=S.EntryQueue
 if q and (q.Starting or #q.Members>=Atrium.Capacity) then
  if requested then notify(p,"Grupo cheio. A próxima partida abre em instantes.","info") end
  return
 end
 local chapter=rt.NextChapter or 1
 if q and q.Chapter~=chapter then
  if requested then notify(p,"O grupo atual vai iniciar outro capítulo.","info") end
  return
 end
 if not q then
  q={
   Host=p, Capacity=Atrium.Capacity, Members={}, Friends=false, Entry=true,
   Chapter=chapter, Expires=now+120, ReadyAt=now+Atrium.StartDelay,
  }
  S.EntryQueue=q
  S.Queues[p.UserId]=q
 end
 table.insert(q.Members,p)
 rt.EntrySuppressed=nil
 rt.Queue=q
 rt.Mode="Queue"
 if #q.Members==Atrium.Capacity and not q.WaitingForPlot then q.ReadyAt=math.min(q.ReadyAt,now+3) end
 S.Push(p)
 return q
end

local function stepEntry(now)
 for p,rt in S.Runtime do
  local char=p.Character
  local root=char and char:FindFirstChild("HumanoidRootPart")
  local hum=char and char:FindFirstChildOfClass("Humanoid")
  local standing=p.Parent and root and hum and hum.Health>0
  local inside=standing and Atrium.Contains(startPad,root.Position,1.7)
  if rt.Queue and rt.Queue.Entry and not rt.Queue.Starting then
   if not inside then S.CancelQueue(p) end
  elseif rt.Mode=="Lobby" then
   if not inside then rt.EntrySuppressed=nil
   elseif standing then S.EnterStartZone(p,startPad,root.Position,now,false) end
  end
 end
 local active=S.EntryQueue
 Atrium.SetStatus(entryDecor,if active then #active.Members else 0,
  if active then math.max(0,math.ceil(active.ReadyAt-now)) else 0,
  active and active.WaitingForPlot)
end
function S.Host(p,capacity)
 local rt=S.Runtime[p] if rt.Mode~="Lobby" or rt.Queue or capacity<1 or capacity>4 then return end
 local members={p} local party=p.PartyId
 if party~="" then local ok,partyMembers=pcall(function() return Social:GetPlayersByPartyId(party) end) if ok then for _,other in partyMembers do if other~=p and S.Runtime[other] and S.Runtime[other].Mode=="Lobby" and not S.Runtime[other].Queue then table.insert(members,other) end end end end
 if #members>4 then notify(p,"👥 Esta partida comporta até 4 pessoas.","error") return end
 capacity=math.max(capacity,#members)
 local q={Host=p,Capacity=capacity,Members=members,Friends=rt.FriendsOnly==true,Chapter=rt.NextChapter or 1,Expires=workspace:GetServerTimeNow()+120,ReadyAt=0}
 if #members==capacity then q.ReadyAt=workspace:GetServerTimeNow()+5 end
 S.Queues[p.UserId]=q for _,member in members do S.Runtime[member].Queue=q S.Runtime[member].Mode="Queue" S.Push(member) end
end
function S.JoinQueue(p,hostId)
 local rt=S.Runtime[p] local q=S.Queues[hostId] if rt.Mode~="Lobby" or rt.Queue or not q or q.Entry or #q.Members>=q.Capacity or q.Starting then return end
 if q.Friends then local ok,isFriend=pcall(function() return p:IsFriendsWithAsync(q.Host.UserId) end) if not ok or not isFriend then notify(p,"👥 Essa partida é apenas para amigos do anfitrião.","error") return end end
 if S.Queues[hostId]~=q or not S.Runtime[p] or S.Runtime[p].Queue or #q.Members>=q.Capacity or q.Starting then return end
 table.insert(q.Members,p) rt.Queue=q rt.Mode="Queue"
 if #q.Members==q.Capacity then q.ReadyAt=workspace:GetServerTimeNow()+5 end
end
local function attachToWorkshop(player, run, resumed)
 local runtime, profile=S.Runtime[player],S.Profiles[player]
 if not runtime or not profile then return end

 runtime.Queue=nil
 runtime.Run=run
 runtime.Mode="Workshop"
 runtime.TravelMessage=nil
 runtime.Offer=nil
 runtime.IntroId=nil
 runtime.IntroUntil=0
 if not resumed then
  introSerial+=1
  runtime.IntroId=introSerial
  runtime.IntroUntil=workspace:GetServerTimeNow()+25
 end
 run.Members[player]=true

 if not resumed then
  local data=profile.Data
  data.Cash=25*data.Upgrades[6]
  data.Shine=0
  data.PendingCash=0
  data.Tool=1
  data.ToolLevel=1
  data.OwnedTools={['1']=true}
  data.ToolLevels={['1']=1}
 end
 if player.Character then player.Character:PivotTo(run.Plot.Entry.CFrame*CFrame.new(0,3,0)) end
 S.Preserve(player)
 S.Push(player)
end

local function teleportQueue(queue)
 local members={}
 for _, player in queue.Members do
  if S.Runtime[player] and S.Runtime[player].Queue==queue then
   table.insert(members,player)
   S.Runtime[player].Mode="Travel"
   S.Runtime[player].Queue=nil
   S.Runtime[player].TravelMessage="💎 Indo para a oficina…"
   S.Push(player)
  end
 end
 S.Queues[queue.Host.UserId]=nil
 if S.EntryQueue==queue then S.EntryQueue=nil end

 Travel.SendGroup(members,queue.Host.UserId,queue.Chapter,function(player)
  local runtime=S.Runtime[player]
  if not runtime then return end
  runtime.Mode="Lobby"
  runtime.TravelMessage=nil
  runtime.EntrySuppressed=true
  S.Push(player)
  notify(player,"Não foi possível entrar na oficina. Inicie a partida novamente.","error")
 end)
end

function S.EnterWorkshop(q)
 if q.Starting then return end q.Starting=true
 if Travel.IsLobby then teleportQueue(q) return end
 local index
 for i=1,4 do if not S.Runs[i] then index=i S.Runs[i]={Reserved=true} break end end
 if not index then
  q.Starting=false
  if q.Entry then
   q.ReadyAt=workspace:GetServerTimeNow()+4
   q.WaitingForPlot=true
  else
   q.ReadyAt=0
   notify(q.Host,"Todas as oficinas estão ocupadas. Aguarde uma vaga.","info")
  end
  return
 end
 q.WaitingForPlot=false
 local hostProfile=S.Profiles[q.Host]
 if not hostProfile then
  S.Runs[index]=nil
  S.CancelQueue(q.Host)
  q.Starting=false
  return
 end
 local old=hostProfile.Data.Run local resume=old and not old.Delivered and (old.Chapter or 1)==q.Chapter
 local r=if resume then P.Copy(old) else defaultRun(q.Chapter)
 for k,v in defaultRun(q.Chapter) do if r[k]==nil then r[k]=v end end
 r.Members={} r.Timers={} r.Finished=false r.Host=q.Host.UserId
 local plot=workspace.DiamondWorld.Plots:FindFirstChild("Plot"..index)
 if plot and (plot:GetAttribute("Chapter") or 1)~=q.Chapter then plot:Destroy() plot=nil end
 if not plot then
  if q.Chapter==2 and G:FindFirstChild("Chapter2World") then plot=require(G.Chapter2World).Build(index) else plot=W.BuildPlot(index) end
 end
 r.Plot=plot plot:SetAttribute("Owner",q.Host.UserId) plot:SetAttribute("Chapter",q.Chapter)
 S.Runs[index]=r S.Queues[q.Host.UserId]=nil
 if S.EntryQueue==q then S.EntryQueue=nil end
 S.SyncWorld(r)
 for _,p in q.Members do attachToWorkshop(p,r,resume) end
 local goal=plot.Diamond:GetAttribute("Goal")
 if r.Progress>=goal then finishRun(r) end
 return r,resume
end
function S.ToLobby(p)
 local rt=S.Runtime[p] if not rt then return end S.CancelQueue(p) S.Preserve(p)
 local r=rt.Run if r then r.Members[p]=nil if not next(r.Members) then S.Runs[r.Plot:GetAttribute("Index")]=nil r.Plot:SetAttribute("Owner",0) end end
 rt.Run=nil rt.Mode="Lobby" rt.Offer=nil rt.IntroUntil=0
 if p.Character then p.Character:PivotTo(CFrame.new(W.LobbyPosition)) end S.Push(p)
end

function S.ReturnToLobby(player)
 if not Travel.IsWorkshop or Run:IsStudio() then S.ToLobby(player) return end
 local runtime, profile=S.Runtime[player],S.Profiles[player]
 if not runtime or not profile or runtime.Mode=="Travel" then return end

 local previousMode=runtime.Mode
 runtime.Mode="Travel"
 runtime.TravelMessage="🏠 Voltando ao lobby…"
 runtime.IntroUntil=0
 S.Preserve(player)
 S.Push(player)

 Travel.GoToLobby(player,function(remainingPlayer)
  local current=S.Runtime[remainingPlayer]
  if current~=runtime then return end
  current.Mode=previousMode
  current.TravelMessage=nil
  S.Push(remainingPlayer)
  notify(remainingPlayer,"Não foi possível voltar ao lobby. Tente novamente.","error")
 end)
end

local function enterArrivals(matchId, group)
 if S.Arrivals[matchId]~=group or group.Run then return end
 local members={}
 local host
 for _, userId in group.Ticket.Members do
  local member=group.Players[userId]
  if member and S.Profiles[member] then
   table.insert(members,member)
   if userId==group.Ticket.HostUserId then host=member end
  end
 end
 if #members==0 then return end
 group.Run,group.Resumed=S.EnterWorkshop({Host=host or members[1], Members=members, Chapter=group.Ticket.Chapter})
 if not group.Run then for _, member in members do S.ReturnToLobby(member) end end
end

local function acceptArrival(player, ticket)
 local group=S.Arrivals[ticket.MatchId]
 if not group then
  group={Ticket=ticket,Players={}}
  S.Arrivals[ticket.MatchId]=group
  task.delay(20,enterArrivals,ticket.MatchId,group)
  task.delay(90,function()
   if S.Arrivals[ticket.MatchId]==group then S.Arrivals[ticket.MatchId]=nil end
  end)
 end
 group.Players[player.UserId]=player
 if group.Run then
  if next(group.Run.Members) then attachToWorkshop(player,group.Run,group.Resumed) else S.ReturnToLobby(player) end
  return
 end
 for _, id in group.Ticket.Members do if not group.Players[id] or not S.Profiles[group.Players[id]] then return end end
 enterArrivals(ticket.MatchId,group)
end
local function reward(p,d,item)
 if item.Gems then d.Gems+=math.floor(item.Gems*E.Modifiers(d,S.Runtime[p].Run,os.time()).Gems) end
 d.Spins+=item.Spins or 0 d.LuckySpins+=item.Lucky or 0
 if item.Boxes then if item.Premium then d.PremiumBoxes+=item.Boxes else d.Boxes+=item.Boxes end end
 if item.Boost then d.Boosts[item.Boost]=math.max(os.time(),d.Boosts[item.Boost] or 0)+900 end
 notify(p,"🎁 "..item.Name.." recebidos!","success")
end
function S.Box(p,kind)
 local d=S.Profiles[p].Data local rt=S.Runtime[p] if kind<1 or kind>3 or os.clock()-(rt.LastBox or -10)<3 then return end
 local item=Market.Boxes[kind]
 local weights=item.Odds
 if item.Key and (d[item.Key] or 0)>0 then
  d[item.Key]-=1
 elseif not spend(p,d,"Gems",item.Price) then return end
 rt.LastBox=os.clock() local roll=rng:NextNumber(0,100) local rarity=6 local total=0
 for i,w in weights do total+=w if roll<total then rarity=i break end end
 local names={"COMUM","INCOMUM","RARO","ÉPICO","LENDÁRIO","MÍTICO"} local pool={}
 for i,item in C.Skins do if i>1 and item.Rarity==names[rarity] then table.insert(pool,i) end end
 local id=pool[rng:NextInteger(1,#pool)] local duplicate=d.OwnedSkins[tostring(id)]==true d.OwnedSkins[tostring(id)]=true
 if duplicate then d.Gems+=5 end Effect:FireClient(p,"box",{Skin=id,Duplicate=duplicate,Kind=kind})
 return true
end
function S.Deliver(p)
 local rt=S.Runtime[p] local r=rt and rt.Run if not r or r.Delivered then return end
 local goal=if r.Chapter==2 and C.Chapter2 then C.Chapter2.Goal(r.Phase) else C.Goal(1)
 if r.Progress<goal then return end
 if r.Chapter==2 and r.Phase==1 then
  r.Phase=2 r.Progress=0 r.Finished=false
  for member in r.Members do notify(member,"💎 A crosta se abriu! Agora revele o brilho do núcleo.","success") end
  S.SyncWorld(r) S.PushRun(r) return
 end
 r.Delivered=true
 local index=r.Plot:GetAttribute("Index")
 local museum=workspace.DiamondWorld.Museum
 local pedestal=museum:FindFirstChild("Pedestal"..index)
 local plaque=museum:FindFirstChild("Plaque"..index)
 local names={}
 for member in r.Members do table.insert(names,member.DisplayName) end
 table.sort(names)
 local credits=table.concat(names,", ")
 if pedestal then
  local old=museum:FindFirstChild("Collection"..index) if old then old:Destroy() end
  local position=pedestal.Position+Vector3.new(0,3.70,0)
  local gem=Art.Exhibit(museum,"Collection"..index,position)
  if not gem then
   gem=Instance.new("ProceduralModel") gem.Name="Collection"..index gem.Generator=G.DiamondGenerator gem.Size=Vector3.new(9,7,9) gem:SetAttribute("Radius",2.2) gem.Parent=museum gem:PivotTo(CFrame.new(position))
   task.spawn(function()
    gem:WaitForGenerationAsync()
    for _,v in gem:GetDescendants() do
     if v:GetAttribute("Dirt") then v:Destroy()
     elseif v:GetAttribute("CoreGlow") then v.Transparency=.52 v.AuraLight.Brightness=1.2 v.AuraSparkle.Rate=10 end
     if v.Name=="CrystalFacet" then
      v.Material=Enum.Material.SmoothPlastic v.Transparency=.04 v.Reflectance=.24
     end
    end
   end)
  end
  if plaque then plaque.Sign.Text.Text="💎 DIAMANTE IMPECÁVEL\nPolido por "..credits end
 end
 local machineCount=0
 for _,owned in r.Machines do if owned then machineCount+=1 end end
 for member in r.Members do
  local d=S.Profiles[member].Data
  local before=d.Gems
  d.Completed+=1 reward(member,d,{Gems=100,Name="Prêmio do Museu"})
  S.Preserve(member)
  if pedestal and workspace.StreamingEnabled then
   member:AddReplicationFocus(pedestal)
   task.delay(18,function()
    if member.Parent==Players and pedestal.Parent then member:RemoveReplicationFocus(pedestal) end
   end)
  end
  Effect:FireClient(member,"ending",{Plot=r.Plot.Name,Diamond=r.Plot.DiamondTarget.Position,Truck=r.Plot.MuseumTruck:GetPivot().Position,
   Pedestal=pedestal and pedestal.Position,Plaque=plaque and plaque.Position,Credits=credits,
   Chapter=r.Chapter,Elapsed=r.Elapsed,ManualCleans=r.ManualCleans,Machines=machineCount,Gems=d.Gems-before})
  S.Push(member)
 end
end
function S.OfferMarket(p,id)
 local pr,rt=S.Profiles[p],S.Runtime[p]
 if not pr or not rt then return end
 local quote=Market.Quote(pr.Data,id)
 if not quote then return end
 rt.MarketSerial=(rt.MarketSerial or 0)+1
 rt.MarketQuote={Id=id,Price=quote.Price,Token=rt.MarketSerial,Expires=os.clock()+38}
 Effect:FireClient(p,"marketQuote",{Id=id,Price=quote.Price,Token=rt.MarketSerial})
end

function S.ConfirmMarket(p,token)
 local pr,rt=S.Profiles[p],S.Runtime[p]
 if not pr or not rt then return end
 local pending=rt.MarketQuote
 if not pending or pending.Token~=token then return end
 rt.MarketQuote=nil
 local quote=Market.Quote(pr.Data,pending.Id)
 local ok=false
 local reason
 if pending.Expires<os.clock() or not quote or pending.Price~=quote.Price then
  reason="A oferta mudou ou expirou. Abra a vitrine novamente."
 elseif pr.Data.Gems<quote.Price then
  reason="Saldo insuficiente para confirmar."
 elseif quote.IsBox then
  ok=S.Box(p,quote.Item.Tier)==true
  if not ok then reason="Aguarde a abertura anterior antes de tentar de novo." end
 else
  ok=S.BuyBoost(p,pending.Id)
 end
 Effect:FireClient(p,"marketResult",{Token=token,Ok=ok,IsBox=quote and quote.IsBox,Text=reason or "Compra confirmada!"})
end

function S.BuyBoost(p,id)
 local item=Market.Boosts[id]
 local profile=S.Profiles[p]
 if not item or not profile or not spend(p,profile.Data,"Gems",item.Price) then return false end
 local boosts=profile.Data.Boosts
 boosts[item.Key]=math.max(os.time(),boosts[item.Key] or 0)+item.Duration
 return true
end

function S.Handle(p,kind,id)
 local pr,rt=S.Profiles[p],S.Runtime[p] if not pr or not rt or type(kind)~="string" or #kind>24 then return end
 if id~=nil and (type(id)~="number" or not math.isfinite(id) or id%1~=0 or math.abs(id)>9e15) then return end id=id or 0
 if kind=="introDone" then
  if rt.Mode=="Workshop" and rt.IntroId then rt.IntroUntil=0 rt.IntroId=nil S.Push(p) end
  return
 end
 if os.clock()-(rt.LastAction or 0)<.1 then return end rt.LastAction=os.clock()
 local d=pr.Data local r=rt.Run
 if kind=="sync" then S.Push(p) return
 elseif rt.Mode=="Travel" or rt.Mode=="Arriving" then return
 elseif kind=="host" then S.Host(p,id)
 elseif kind=="joinqueue" then S.JoinQueue(p,id)
 elseif kind=="cancelqueue" then S.CancelQueue(p)
 elseif kind=="startnow" and rt.Queue and rt.Queue.Host==p and not rt.Queue.Starting then
  local q=rt.Queue
  local ready=workspace:GetServerTimeNow()+3
  q.ReadyAt=if q.ReadyAt>0 then math.min(q.ReadyAt,ready) else ready
 elseif kind=="privacy" and rt.Mode=="Lobby" then rt.FriendsOnly=id==1
 elseif kind=="chapter" and id==1 and rt.Mode=="Lobby" then rt.NextChapter=1
 elseif kind=="buy" then S.Purchase(p)
 elseif kind=="sell" then S.Convert(p)
 elseif kind=="lobby" then S.ReturnToLobby(p)
 elseif kind=="home" and r then if p.Character then p.Character:PivotTo(r.Plot.Entry.CFrame*CFrame.new(0,3,0)) end
 elseif kind=="deliver" then S.Deliver(p)
 elseif kind=="upgrade" and C.Upgrades[id] then local level=d.Upgrades[id] if level<10 and spend(p,d,"Gems",C.UpgradeCosts[level+1]) then d.Upgrades[id]+=1 end
 elseif kind=="slot" and id>=1 and id<=d.ClassSlots then d.SelectedSlot=id
 elseif kind=="unlockslot" and d.ClassSlots<4 and spend(p,d,"Gems",75*d.ClassSlots) then d.ClassSlots+=1
 elseif kind=="class" and C.Classes[id] and d.OwnedClasses[tostring(id)] then
  for _,v in d.EquippedSlots do if v==id then notify(p,"⭐ Essa classe já está equipada.","info") return end end
  d.EquippedSlots[d.SelectedSlot]=id d.Class=d.EquippedSlots[1]
 elseif kind=="unequip" then d.EquippedSlots[d.SelectedSlot]=0 d.Class=d.EquippedSlots[1]
 elseif kind=="spin" and os.clock()-(rt.LastSpin or -10)>3 then
  local lucky=id==1 if lucky then if d.LuckySpins<1 then return end d.LuckySpins-=1
  elseif d.Spins>0 then d.Spins-=1 elseif not spend(p,d,"Gems",10) then return end
  rt.LastSpin=os.clock() local picked=E.RollClass(d.SpinCount,lucky,rng)
  d.SpinCount=if picked>=9 then 0 else d.SpinCount+1 d.OwnedClasses[tostring(picked)]=true
  for slot,cl in d.EquippedSlots do if cl==picked then d.EquippedSlots[slot]=0 end end
  d.EquippedSlots[d.SelectedSlot]=picked d.Class=d.EquippedSlots[1] Effect:FireClient(p,"roll",{Class=picked})
 elseif kind=="skin" and C.Skins[id] and d.OwnedSkins[tostring(id)] then d.Skin=id
 elseif kind=="equiptool" and d.OwnedTools[tostring(id)] then d.Tool=id d.ToolLevel=d.ToolLevels[tostring(id)] or 1
 elseif kind=="box" then S.Box(p,id)
 elseif kind=="daily" then local day=math.floor(os.time()/86400) if d.Daily~=day then d.Streak=if d.Daily==day-1 then d.Streak%7+1 else 1 d.Daily=day reward(p,d,C.Daily[d.Streak]) end
 elseif kind=="reward" and C.Rewards[id] then if d.Playtime>=C.Rewards[id].Seconds and not d.Claims[tostring(id)] then d.Claims[tostring(id)]=true reward(p,d,C.Rewards[id]) end
 elseif kind=="boost" then S.BuyBoost(p,id)
 elseif kind=="marketOffer" then S.OfferMarket(p,id)
 elseif kind=="marketConfirm" then S.ConfirmMarket(p,id)
 elseif kind=="wax" and r then local mods=E.Modifiers(d,r,os.time()) local now=workspace:GetServerTimeNow() if mods.Classes[9] and now-(rt.LastWax or -100)>20 then rt.LastWax=now rt.WaxUntil=now+10 Effect:FireClient(p,"wax",{Until=rt.WaxUntil}) end
 end
 S.Preserve(p) S.Push(p)
end
function S.Join(p)
 local ticket=Travel.ReadArrival(p)
 local studioWorkshop=Travel.IsWorkshop and Run:IsStudio()
 if Travel.IsWorkshop and not ticket and not studioWorkshop then
  Travel.GoToLobby(p,function(player) player:Kick("Inicie a partida pelo lobby de Limpe um Diamante.") end)
  return
 end
 local pr,err=P.Load(p,ticket~=nil or Travel.IsReturn(p))
 if not pr then p:Kick(err) return end
 if not p.Parent then P.Save(pr,true) return end
 S.Profiles[p]=pr
 S.Runtime[p]={Mode=if ticket then "Arriving" else "Lobby",NextChapter=1,
  TravelMessage=if ticket then "👥 Preparando a partida…" else nil}
 local d=pr.Data if d.LastSeen and os.time()-d.LastSeen>43200 then d.Playtime=0 d.Claims={} end
 local stats=Instance.new("Folder") stats.Name="leaderstats" stats.Parent=p
 for _,name in {"Gemas","Diamantes"} do local value=Instance.new("NumberValue") value.Name=name value.Parent=stats end
 local function character(ch)
  ch:WaitForChild("HumanoidRootPart") local rt=S.Runtime[p] if not rt then return end
  ch:PivotTo(if rt.Run then rt.Run.Plot.Entry.CFrame*CFrame.new(0,3,0) else CFrame.new(W.LobbyPosition))
 end
 p.CharacterAdded:Connect(character) if p.Character then task.spawn(character,p.Character) end S.Push(p)
 if ticket then acceptArrival(p,ticket) elseif studioWorkshop then S.EnterWorkshop({Host=p,Members={p},Chapter=1}) end
end
function S.Leave(p)
 S.Preserve(p) S.CancelQueue(p)
 local pr,rt=S.Profiles[p],S.Runtime[p] if pr then S.Closing[p]=pr pr.Data.LastSeen=os.time() end
 if rt and rt.Run then local r=rt.Run r.Members[p]=nil if not next(r.Members) then S.Runs[r.Plot:GetAttribute("Index")]=nil r.Plot:SetAttribute("Owner",0) end end
 S.Profiles[p]=nil S.Runtime[p]=nil
 if pr then if not P.Save(pr,true) then warn("Diamond profile save failed: "..p.UserId) end end S.Closing[p]=nil
end
function S.Tick(dt)
 local now=workspace:GetServerTimeNow()
 if not Travel.IsWorkshop then stepEntry(now) end
 for _,q in S.Queues do
  if not q.Starting then if not q.Entry and q.Expires<=now then S.CancelQueue(q.Host) elseif q.ReadyAt>0 and q.ReadyAt<=now then task.spawn(S.EnterWorkshop,q) end end
 end
 for p,pr in S.Profiles do
  local d=pr.Data local rt=S.Runtime[p] d.Playtime+=dt
  local ch=p.Character
  if ch then
   local mult=E.Modifiers(d,rt.Run,os.time()).Walk
   local manager=ch:FindFirstChildOfClass("ControllerManager") local hum=ch:FindFirstChildOfClass("Humanoid")
   if manager then manager.BaseMoveSpeed=16*mult elseif hum then hum.WalkSpeed=16*mult end
   local root=ch:FindFirstChild("HumanoidRootPart")
   if root and root.Position.Y < -28 then
    ch:PivotTo(if rt.Run then rt.Run.Plot.Entry.CFrame*CFrame.new(0,3,0) else CFrame.new(W.LobbyPosition))
    root.AssemblyLinearVelocity=Vector3.zero
   end
  end
  if p:FindFirstChild("leaderstats") then p.leaderstats.Gemas.Value=d.Gems p.leaderstats.Diamantes.Value=d.Completed end
  if rt.Run and rt.Mode=="Workshop" then
   local _,_,mods=S.Powers(d,rt.Run)
   if mods.Classes[1] and now-(rt.LastElbow or 0)>=1.25 then rt.LastElbow=now S.Manual(p,nil,true) end
   if mods.Classes[12] and now-(rt.LastClone or 0)>=.5 then rt.LastClone=now S.Manual(p,nil,true) end
  end
 end
 for _,r in S.Runs do if not r.Reserved then
  if not r.Finished and not r.Delivered then r.Elapsed+=dt end
  if not r.Finished and not r.Delivered then for k,owned in r.Machines do
   local item=E.Catalog(r).Machines[tonumber(k)]
   if owned and item and item.Power then
    r.Timers[k]=(r.Timers[k] or 0)+dt
    if r.Timers[k]>=item.Interval then r.Timers[k]-=item.Interval
     local memberCount=0 for _ in r.Members do memberCount+=1 end
     local scale=if memberCount>0 then 1/memberCount else 1
     for p in r.Members do local pr=S.Profiles[p] if pr then
      local mods=E.Modifiers(pr.Data,r,os.time()) local amount=S.AddProgress(p,item.Power*mods.Auto,false,1,scale)
      if amount>0 then Effect:FireClient(p,"hit",{Amount=amount,Position=r.Plot.DiamondTarget.Position+Vector3.new(rng:NextNumber(-3,3),rng:NextNumber(-2,3),rng:NextNumber(-2,2)),Machine=tonumber(k)}) end
     end end
    end
   end
  end end
  if r.Progress~=r.Plot:GetAttribute("Progress") then syncProgress(r) end
 end end
 for p in S.Profiles do S.Push(p) end
 local lobby=workspace.DiamondWorld:FindFirstChild("Lobby")
 if lobby then
  for _,field in {"Gems","Wins"} do
   local list={} for p,pr in S.Profiles do table.insert(list,{Name=p.DisplayName,Value=if field=="Gems" then pr.Data.Gems else pr.Data.Completed}) end
   table.sort(list,function(a,b) return a.Value>b.Value end)
   local text=if field=="Gems" then "💎 GEMAS • NESTE SERVIDOR\n" else "🏆 DIAMANTES • NESTE SERVIDOR\n"
   for i=1,math.min(5,#list) do text..="\n"..i..". "..list[i].Name.." • "..C.Format(list[i].Value) end
   lobby["Leaderboard"..field].Sign.Text.Text=text
  end
 end
end
function S.Start()
 if S.Started then return end S.Started=true
 local lobby=workspace:WaitForChild("DiamondWorld"):WaitForChild("Lobby")
 if not Travel.IsWorkshop then
  entryDecor=Atrium.Prepare(lobby)
  startPad=lobby:WaitForChild("StartPad")
 end
 Players.PlayerAdded:Connect(S.Join) Players.PlayerRemoving:Connect(S.Leave)
 for _,p in Players:GetPlayers() do task.spawn(S.Join,p) end
 Action.OnServerEvent:Connect(function(p,kind,id,hit) if kind=="clean" then S.Clean(p,id,hit) else S.Handle(p,kind,id) end end)
 game:GetService("ProximityPromptService").PromptTriggered:Connect(function(prompt,p)
  local rt=S.Runtime[p] if not rt or rt.Mode=="Travel" or rt.Mode=="Arriving" or not near(p,prompt.Parent,14) then return end
  local kind,id=prompt:GetAttribute("Kind"),prompt:GetAttribute("Id")
  if kind=="menu" then Effect:FireClient(p,"menu",{Page=({"Melhorias","Loja","Classes","Visuais","Recompensas"})[id]})
  elseif kind=="startzone" and startPad then
   local root=p.Character and p.Character:FindFirstChild("HumanoidRootPart")
   if root then S.EnterStartZone(p,startPad,root.Position,workspace:GetServerTimeNow(),true) end
  elseif kind=="host" then if rt.Mode=="Lobby" then Effect:FireClient(p,"menu",{Page="Iniciar"}) end
  elseif kind=="boxmenu" then Effect:FireClient(p,"menu",{Page="Caixas",Id=id})
  elseif kind=="museum" and rt.Mode=="Lobby" then if p.Character then p.Character:PivotTo(CFrame.new(-220,3,187)) end
  elseif kind=="museumexit" then S.ReturnToLobby(p)
  elseif kind=="lobby" then Effect:FireClient(p,"menu",{Page="Voltar"})
  else S.Offer(p,prompt) end
 end)
 task.spawn(function() while true do task.wait(.5) local ok,err=xpcall(function() S.Tick(.5) end,debug.traceback) if not ok then warn(err) end end end)
 task.spawn(function() while true do task.wait(60) for p,pr in S.Profiles do S.Preserve(p) pr.Data.LastSeen=os.time() task.spawn(function() if not P.Save(pr,false) then notify(p,"💾 Salvamento indisponível. Tentando novamente…","error") end end) end end end)
 game:BindToClose(function()
  local pending={} for p,pr in S.Profiles do S.Preserve(p) pr.Data.LastSeen=os.time() pending[pr]=true end for _,pr in S.Closing do pending[pr]=true end
  local waiting=0 for pr in pending do waiting+=1 task.spawn(function() P.Save(pr,true) waiting-=1 end) end
  local deadline=os.clock()+25 while waiting>0 and os.clock()<deadline do task.wait(.1) end
 end)
end
return S
]====]},
}
local root=game:GetService("ReplicatedStorage"):FindFirstChild("DiamondGame")
local world=workspace:FindFirstChild("DiamondWorld")
assert(root and world and world:FindFirstChild("Plots"),"Abra a Oficina do Diamante no modo de edição.")
local history=game:GetService("ChangeHistoryService")
local function normalized(name)
 return string.lower(string.gsub(name,"[^%w]",""))
end

local staging=game:GetService("ServerStorage"):FindFirstChild("BlenderImports")
local function sourceRoot(part)
 local ancestor=part
 while ancestor.Parent and ancestor.Parent~=workspace and ancestor.Parent~=staging do ancestor=ancestor.Parent end
 return ancestor
end
local imported={}
local function indexParts(container)
 for _,part in container:GetDescendants() do
  if not part:IsA("MeshPart") or part:IsDescendantOf(world) then continue end
  local name=normalized(part.Name)
  imported[name]=part
  imported[string.gsub(name,"mesh$","")]=part
  imported[string.gsub(name,"node$","")]=part
 end
end
if staging then indexParts(staging) end
indexParts(workspace)

local editable={}
local pending={}
local previous=root:FindFirstChild("ArtTemplates")
for key,asset in manifest.assets do
 local matches={}
 for _,piece in asset.parts do
  local found=imported[normalized(piece.mesh)]
  if found then matches[piece.mesh]=found end
 end
 local complete=true
 for _,piece in asset.parts do if not matches[piece.mesh] then complete=false break end end
 if complete then editable[key]=matches
 elseif not previous or not previous:FindFirstChild(key) then table.insert(pending,key) end
end
assert(next(editable),"Nenhum modelo completo encontrado. Importe o arquivo GLB no Workspace.")
table.sort(pending)
for name,entry in sources do
 local valid,err=loadstring(entry.Source,name)
 assert(valid,err)
end

-- The Studio importer may bake a half turn into the mesh vertices. Determine
-- its sign from asymmetric part positions within each imported assembly.
local scores={}
for key,matches in editable do
 local references={}
 for _,piece in manifest.assets[key].parts do
  local part=matches[piece.mesh]
  local assembly=sourceRoot(part)
  local center=Vector3.new(table.unpack(piece.center))
  local reference=references[assembly]
  if reference then
   local intended=center-reference.center
   local actual=part.Position-reference.position
   local dot=intended.X*actual.X+intended.Z*actual.Z
   scores[assembly]=(scores[assembly] or 0)+dot
  else
   references[assembly]={center=center,position=part.Position}
  end
 end
end

local metal={Steel=true,Copper=true,Ink=true,Slate=true,Ivory=true,Petrol=true,Indigo=true,Amber=true}
local library=if previous then previous:Clone() else Instance.new("Folder")
library.Name="ArtTemplates"
local handles={}
local orientations={}
local modelCount,partCount=0,0
for key,asset in manifest.assets do
 local matches=editable[key]
 if not matches then continue end
 local model=Instance.new("Model")
 model.Name=key
 model.WorldPivot=CFrame.identity
 model:SetAttribute("ArtName",asset.name)
 if asset.spin then model:SetAttribute("SpinCenter",Vector3.new(table.unpack(asset.spin))) end
 for _,piece in asset.parts do
  local original=matches[piece.mesh]
  local source=sourceRoot(original)
  local yaw=if (scores[source] or 0)<-.001 then math.pi else 0
  orientations[piece.mesh]=yaw
  local part=original:Clone()
  part:ClearAllChildren()
  part.Name=piece.mesh
  part.PivotOffset=CFrame.identity
  part.Size=Vector3.new(table.unpack(piece.size))
  part.CFrame=CFrame.new(table.unpack(piece.center))*CFrame.Angles(0,yaw,0)
  part.Color=Color3.fromRGB(table.unpack(manifest.palette[piece.color]))
  part.TextureID=""
  part.Anchored=true part.CanCollide=false part.CanQuery=false part.CanTouch=false
  part.DoubleSided=false
  local emissive=string.match(piece.color,"^Light")~=nil
  local crystal=string.match(piece.color,"^Crystal")~=nil
  local glass=piece.color=="Glass"
  part.Material=if glass then Enum.Material.Glass elseif emissive then Enum.Material.Neon
   elseif metal[piece.color] then Enum.Material.Metal elseif piece.color=="Oak" or piece.color=="Walnut" then Enum.Material.Wood
   elseif piece.color=="Linen" then Enum.Material.Fabric elseif piece.color=="Rubber" then Enum.Material.Rubber
   elseif string.match(piece.color,"^Stone") then Enum.Material.Slate else Enum.Material.SmoothPlastic
  part.Transparency=if glass then .69 else 0
  part.Reflectance=if crystal then .19 else 0
  part.CastShadow=not (glass or emissive)
  part:SetAttribute("OriginalColor",part.Color)
  part:SetAttribute("OriginalTransparency",part.Transparency)
  part:SetAttribute("ArtColor",piece.color)
  part:SetAttribute("ArtGroup",piece.group)
  part:SetAttribute("ArtEmissive",emissive)
  part:SetAttribute("ArtOrientation",yaw)
  part.Parent=model
  partCount+=1
  if source.Parent==workspace then handles[source]=true end
 end
 local prior=library:FindFirstChild(key)
 if prior then prior:Destroy() end
 model.Parent=library
 modelCount+=1
end

history:SetWaypoint("Antes de aplicar as malhas do Blender")
if previous then previous:Destroy() end
library.Parent=root
for name,entry in sources do
 local parent=if entry.Service=="ReplicatedStorage" then root else game:GetService(entry.Service)
 local target=parent:FindFirstChild(name) or Instance.new("ModuleScript")
 target.Name=name
 target.Source=entry.Source
 target.Parent=parent
end

-- Require a fresh instance in Edit because Studio can cache an older source there.
local live=root.ArtLibrary
local editModule=live:Clone()
editModule.Name="ArtLibraryInstallOnce"
editModule.Parent=root
local art=require(editModule)
for _,plot in world.Plots:GetChildren() do
 local entry=plot:FindFirstChild("Entry")
 if entry then art.Plot(plot,entry.Position-Vector3.new(0,.4,25)) end
end
if world:FindFirstChild("Museum") then art.Museum(world.Museum) end
art.Lighting()
editModule:Destroy()

for _,part in world:GetDescendants() do
 if not part:IsA("MeshPart") or not part:GetAttribute("ArtColor") then continue end
 local yaw=orientations[part.Name]
 if yaw==nil then continue end
 local delta=yaw-(part:GetAttribute("ArtOrientation") or 0)
 if math.abs(delta)>.001 then
  part.CFrame*=CFrame.Angles(0,delta,0)
  local hub=part:GetAttribute("HubOrigin")
  if hub then part:SetAttribute("HubOffset",hub:ToObjectSpace(part.CFrame)) end
 end
 part:SetAttribute("ArtOrientation",yaw)
end

staging=staging or Instance.new("Folder")
staging.Name="BlenderImports"
staging.Parent=game:GetService("ServerStorage")
for original in handles do original.Parent=staging end
history:SetWaypoint("Modelos Blender na Oficina do Diamante")
return {installed=modelCount,total=#library:GetChildren(),meshes=partCount,pending=pending,plots=#world.Plots:GetChildren()}
