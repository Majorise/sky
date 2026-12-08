local Lighting = game:GetService("Lighting")
 
local Skybox = {}
Skybox.Folder = "Roblox/Skyboxes"
Skybox.Selected = nil
Skybox.Locked = false
Skybox.Connection = nil
Skybox.Applying = false
Skybox.Downloading = false
Skybox.Dropdown = nil
Skybox.CustomInputs = { Lf = "", Rt = "", Up = "", Dn = "", Ft = "", Bk = "" }

Skybox.Skyboxes = {
    ["Ai Hayasaka"] = {
        Folder = "AiHayasaka",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/AiHayasaka/Front.sky", File = "AiHayasaka_Front.png", Size = 1233650 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/AiHayasaka/Right.sky", File = "AiHayasaka_Right.png", Size = 679184 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/AiHayasaka/Back.sky", File = "AiHayasaka_Back.png", Size = 1035963 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/AiHayasaka/Left.sky", File = "AiHayasaka_Left.png", Size = 1479229 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/AiHayasaka/Up.sky", File = "AiHayasaka_Up.png", Size = 834977 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/AiHayasaka/Down.sky", File = "AiHayasaka_Down.png", Size = 909784 },
        },
    },
    ["Alisa Mikhailovna Kujou"] = {
        Folder = "Alya",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Alya/Front.sky", File = "Alya_Front.png", Size = 1144463 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Alya/Right.sky", File = "Alya_Right.png", Size = 634910 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Alya/Back.sky", File = "Alya_Back.png", Size = 953080 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Alya/Left.sky", File = "Alya_Left.png", Size = 333075 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Alya/Up.sky", File = "Alya_Up.png", Size = 471821 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Alya/Down.sky", File = "Alya_Down.png", Size = 657588 },
        },
    },
    ["Alisa Mikhailovna Kujou 2"] = {
        Folder = "Alya2",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Alya2/Front.sky", File = "Alya2_Front.png", Size = 800204 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Alya2/Right.sky", File = "Alya2_Right.png", Size = 410546 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Alya2/Back.sky", File = "Alya2_Back.png", Size = 873320 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Alya2/Left.sky", File = "Alya2_Left.png", Size = 429031 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Alya2/Up.sky", File = "Alya2_Up.png", Size = 870510 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Alya2/Down.sky", File = "Alya2_Down.png", Size = 783066 },
        },
    },
    ["Castorice"] = {
        Folder = "Castorice",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Castorice/Front.sky", File = "Castorice_Front.png", Size = 2883168 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Castorice/Right.sky", File = "Castorice_Right.png", Size = 2210047 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Castorice/Back.sky", File = "Castorice_Back.png", Size = 3408698 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Castorice/Left.sky", File = "Castorice_Left.png", Size = 2318462 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Castorice/Up.sky", File = "Castorice_Up.png", Size = 3025724 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Castorice/Down.sky", File = "Castorice_Down.png", Size = 4156435 },
        },
    },
    ["Cryene"] = {
        Folder = "Cryene",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Cryene/Front.sky", File = "Cryene_Front.png", Size = 3504207 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Cryene/Right.sky", File = "Cryene_Right.png", Size = 1144469 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Cryene/Back.sky", File = "Cryene_Back.png", Size = 2797030 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Cryene/Left.sky", File = "Cryene_Left.png", Size = 1451566 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Cryene/Up.sky", File = "Cryene_Up.png", Size = 3153990 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Cryene/Down.sky", File = "Cryene_Down.png", Size = 2719535 },
        },
    },
    ["Elbe"] = {
        Folder = "Elbe",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Elbe/Front.sky", File = "Elbe_Front.png", Size = 1176985 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Elbe/Right.sky", File = "Elbe_Right.png", Size = 1002786 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Elbe/Back.sky", File = "Elbe_Back.png", Size = 1020363 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Elbe/Left.sky", File = "Elbe_Left.png", Size = 1007949 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Elbe/Up.sky", File = "Elbe_Up.png", Size = 1020776 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Elbe/Down.sky", File = "Elbe_Down.png", Size = 485481 },
        },
    },
    ["Ellen Joe"] = {
        Folder = "EllenJoe",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/EllenJoe/Front.sky", File = "EllenJoe_Front.png", Size = 1335909 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/EllenJoe/Right.sky", File = "EllenJoe_Right.png", Size = 1768449 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/EllenJoe/Back.sky", File = "EllenJoe_Back.png", Size = 1400432 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/EllenJoe/Left.sky", File = "EllenJoe_Left.png", Size = 1042575 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/EllenJoe/Up.sky", File = "EllenJoe_Up.png", Size = 675957 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/EllenJoe/Down.sky", File = "EllenJoe_Down.png", Size = 1287008 },
        },
    },
    ["Evernight"] = {
        Folder = "Evernight",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Evernight/Front.sky", File = "Evernight_Front.png", Size = 1107513 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Evernight/Right.sky", File = "Evernight_Right.png", Size = 1254494 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Evernight/Back.sky", File = "Evernight_Back.png", Size = 1178516 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Evernight/Left.sky", File = "Evernight_Left.png", Size = 937767 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Evernight/Up.sky", File = "Evernight_Up.png", Size = 725240 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Evernight/Down.sky", File = "Evernight_Down.png", Size = 555547 },
        },
    },
    ["Furina de Fontaine"] = {
        Folder = "Furina",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Furina/Front.sky", File = "Furina_Front.png", Size = 3999415 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Furina/Right.sky", File = "Furina_Right.png", Size = 4246350 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Furina/Back.sky", File = "Furina_Back.png", Size = 3852392 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Furina/Left.sky", File = "Furina_Left.png", Size = 4162612 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Furina/Up.sky", File = "Furina_Up.png", Size = 5018419 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Furina/Down.sky", File = "Furina_Down.png", Size = 3047854 },
        },
    },
    ["Hakari Hananozo"] = {
        Folder = "Hakari",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Hakari/Front.sky", File = "Hakari_Front.png", Size = 1205700 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Hakari/Right.sky", File = "Hakari_Right.png", Size = 1049969 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Hakari/Back.sky", File = "Hakari_Back.png", Size = 1278444 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Hakari/Left.sky", File = "Hakari_Left.png", Size = 481130 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Hakari/Up.sky", File = "Hakari_Up.png", Size = 586812 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Hakari/Down.sky", File = "Hakari_Down.png", Size = 940399 },
        },
    },
    ["Iochi Mari"] = {
        Folder = "IochiMari",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/IochiMari/Front.sky", File = "IochiMari_Front.png", Size = 2070615 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/IochiMari/Right.sky", File = "IochiMari_Right.png", Size = 1853850 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/IochiMari/Back.sky", File = "IochiMari_Back.png", Size = 2137520 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/IochiMari/Left.sky", File = "IochiMari_Left.png", Size = 2116535 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/IochiMari/Up.sky", File = "IochiMari_Up.png", Size = 1967249 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/IochiMari/Down.sky", File = "IochiMari_Down.png", Size = 2037371 },
        },
    },
    ["Itsuki Nakano"] = {
        Folder = "Itsuki",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Itsuki/Front.sky", File = "Itsuki_Front.png", Size = 1185794 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Itsuki/Right.sky", File = "Itsuki_Right.png", Size = 1399559 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Itsuki/Back.sky", File = "Itsuki_Back.png", Size = 1174671 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Itsuki/Left.sky", File = "Itsuki_Left.png", Size = 631681 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Itsuki/Up.sky", File = "Itsuki_Up.png", Size = 462092 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Itsuki/Down.sky", File = "Itsuki_Down.png", Size = 870417 },
        },
    },
    ["Itsuki Nakano 2"] = {
        Folder = "Itsuki2",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Itsuki2/Front.sky", File = "Itsuki2_Front.png", Size = 1274828 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Itsuki2/Right.sky", File = "Itsuki2_Right.png", Size = 1021346 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Itsuki2/Back.sky", File = "Itsuki2_Back.png", Size = 1340376 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Itsuki2/Left.sky", File = "Itsuki2_Left.png", Size = 1088022 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Itsuki2/Up.sky", File = "Itsuki2_Up.png", Size = 1109987 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Itsuki2/Down.sky", File = "Itsuki2_Down.png", Size = 1022715 },
        },
    },
    ["Lilith Asami"] = {
        Folder = "LilithAsami",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/LilithAsami/Front.sky", File = "LilithAsami_Front.png", Size = 1073559 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/LilithAsami/Right.sky", File = "LilithAsami_Right.png", Size = 1406976 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/LilithAsami/Back.sky", File = "LilithAsami_Back.png", Size = 1163227 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/LilithAsami/Left.sky", File = "LilithAsami_Left.png", Size = 643432 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/LilithAsami/Up.sky", File = "LilithAsami_Up.png", Size = 796684 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/LilithAsami/Down.sky", File = "LilithAsami_Down.png", Size = 888366 },
        },
    },
    ["Lucoa"] = {
        Folder = "Lucoa",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Lucoa/Front.sky", File = "Lucoa_Front.png", Size = 444207 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Lucoa/Right.sky", File = "Lucoa_Right.png", Size = 470119 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Lucoa/Back.sky", File = "Lucoa_Back.png", Size = 456997 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Lucoa/Left.sky", File = "Lucoa_Left.png", Size = 434234 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Lucoa/Up.sky", File = "Lucoa_Up.png", Size = 441477 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Lucoa/Down.sky", File = "Lucoa_Down.png", Size = 339911 },
        },
    },
    ["Mai Sakurajima"] = {
        Folder = "MaiSakurajima",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/MaiSakurajima/Front.sky", File = "MaiSakurajima_Front.png", Size = 3066756 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/MaiSakurajima/Right.sky", File = "MaiSakurajima_Right.png", Size = 3179785 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/MaiSakurajima/Back.sky", File = "MaiSakurajima_Back.png", Size = 3100087 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/MaiSakurajima/Left.sky", File = "MaiSakurajima_Left.png", Size = 2754166 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/MaiSakurajima/Up.sky", File = "MaiSakurajima_Up.png", Size = 2807358 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/MaiSakurajima/Down.sky", File = "MaiSakurajima_Down.png", Size = 2684490 },
        },
    },
    ["Hatsune Miku"] = {
        Folder = "Miku",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Miku/Front.sky", File = "Miku_Front.png", Size = 813653 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Miku/Right.sky", File = "Miku_Right.png", Size = 956279 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Miku/Back.sky", File = "Miku_Back.png", Size = 834593 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Miku/Left.sky", File = "Miku_Left.png", Size = 1089146 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Miku/Up.sky", File = "Miku_Up.png", Size = 1008975 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Miku/Down.sky", File = "Miku_Down.png", Size = 1375928 },
        },
    },
    ["Miku Nakano"] = {
        Folder = "MikuNakano",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/MikuNakano/Front.sky", File = "MikuNakano_Front.png", Size = 939486 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/MikuNakano/Right.sky", File = "MikuNakano_Right.png", Size = 1615849 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/MikuNakano/Back.sky", File = "MikuNakano_Back.png", Size = 1145382 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/MikuNakano/Left.sky", File = "MikuNakano_Left.png", Size = 969541 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/MikuNakano/Up.sky", File = "MikuNakano_Up.png", Size = 922278 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/MikuNakano/Down.sky", File = "MikuNakano_Down.png", Size = 974019 },
        },
    },
    ["Mitsuri Kanroji"] = {
        Folder = "Mitsuri",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Mitsuri/Front.sky", File = "Mitsuri_Front.png", Size = 1242761 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Mitsuri/Right.sky", File = "Mitsuri_Right.png", Size = 874635 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Mitsuri/Back.sky", File = "Mitsuri_Back.png", Size = 1273435 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Mitsuri/Left.sky", File = "Mitsuri_Left.png", Size = 587958 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Mitsuri/Up.sky", File = "Mitsuri_Up.png", Size = 1041593 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Mitsuri/Down.sky", File = "Mitsuri_Down.png", Size = 1072647 },
        },
    },
    ["Nakiri Ayame"] = {
        Folder = "NakiriAyame",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/NakiriAyame/Front.sky", File = "NakiriAyame_Front.png", Size = 13096294 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/NakiriAyame/Right.sky", File = "NakiriAyame_Right.png", Size = 11792084 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/NakiriAyame/Back.sky", File = "NakiriAyame_Back.png", Size = 12471432 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/NakiriAyame/Left.sky", File = "NakiriAyame_Left.png", Size = 13544923 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/NakiriAyame/Up.sky", File = "NakiriAyame_Up.png", Size = 13553461 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/NakiriAyame/Down.sky", File = "NakiriAyame_Down.png", Size = 8952139 },
        },
    },
    ["Rem"] = {
        Folder = "Rem",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Rem/Front.sky", File = "Rem_Front.png", Size = 2010375 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Rem/Right.sky", File = "Rem_Right.png", Size = 2081131 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Rem/Back.sky", File = "Rem_Back.png", Size = 2028563 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Rem/Left.sky", File = "Rem_Left.png", Size = 1935482 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Rem/Up.sky", File = "Rem_Up.png", Size = 2028209 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Rem/Down.sky", File = "Rem_Down.png", Size = 1817457 },
        },
    },
    ["Rio Tsukatsuki"] = {
        Folder = "RioTsukatsuki",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/RioTsukatsuki/Front.sky", File = "RioTsukatsuki_Front.png", Size = 4219156 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/RioTsukatsuki/Right.sky", File = "RioTsukatsuki_Right.png", Size = 4959765 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/RioTsukatsuki/Back.sky", File = "RioTsukatsuki_Back.png", Size = 3788486 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/RioTsukatsuki/Left.sky", File = "RioTsukatsuki_Left.png", Size = 1409066 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/RioTsukatsuki/Up.sky", File = "RioTsukatsuki_Up.png", Size = 1902376 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/RioTsukatsuki/Down.sky", File = "RioTsukatsuki_Down.png", Size = 3404572 },
        },
    },
    ["Rossweisse"] = {
        Folder = "Rossweisse",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Rossweisse/Front.sky", File = "Rossweisse_Front.png", Size = 3561124 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Rossweisse/Right.sky", File = "Rossweisse_Right.png", Size = 3198005 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Rossweisse/Back.sky", File = "Rossweisse_Back.png", Size = 3550238 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Rossweisse/Left.sky", File = "Rossweisse_Left.png", Size = 3732564 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Rossweisse/Up.sky", File = "Rossweisse_Up.png", Size = 3176896 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Rossweisse/Down.sky", File = "Rossweisse_Down.png", Size = 4050920 },
        },
    },
    ["Kaoruko Waguri"] = {
        Folder = "Waguri",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Waguri/Front.sky", File = "Waguri_Front.png", Size = 843573 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Waguri/Right.sky", File = "Waguri_Right.png", Size = 875338 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Waguri/Back.sky", File = "Waguri_Back.png", Size = 800583 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Waguri/Left.sky", File = "Waguri_Left.png", Size = 518741 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Waguri/Up.sky", File = "Waguri_Up.png", Size = 1481145 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/Waguri/Down.sky", File = "Waguri_Down.png", Size = 1333228 },
        },
    },
    ["Tohka Yatogami"] = {
        Folder = "YohkaYatogami",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/YohkaYatogami/Front.sky", File = "YohkaYatogami_Front.png", Size = 1667935 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/YohkaYatogami/Right.sky", File = "YohkaYatogami_Right.png", Size = 761363 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/YohkaYatogami/Back.sky", File = "YohkaYatogami_Back.png", Size = 1737646 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/YohkaYatogami/Left.sky", File = "YohkaYatogami_Left.png", Size = 804185 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/YohkaYatogami/Up.sky", File = "YohkaYatogami_Up.png", Size = 782511 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/YohkaYatogami/Down.sky", File = "YohkaYatogami_Down.png", Size = 1038864 },
        },
    },
    ["Tohka Yatogami 2"] = {
        Folder = "YohkaYatogami2",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/YohkaYatogami2/Front.sky", File = "YohkaYatogami2_Front.png", Size = 963508 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/YohkaYatogami2/Right.sky", File = "YohkaYatogami2_Right.png", Size = 1093867 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/YohkaYatogami2/Back.sky", File = "YohkaYatogami2_Back.png", Size = 1059548 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/YohkaYatogami2/Left.sky", File = "YohkaYatogami2_Left.png", Size = 1646279 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/YohkaYatogami2/Up.sky", File = "YohkaYatogami2_Up.png", Size = 908599 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/YohkaYatogami2/Down.sky", File = "YohkaYatogami2_Down.png", Size = 1140563 },
        },
    },
    ["Yor Forger"] = {
        Folder = "YorForger",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxFt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/YorForger/Front.sky", File = "YorForger_Front.png", Size = 375018 },
            { Prop = "SkyboxRt", Url = "https://raw.githubusercontent.com/Majorise/sky/main/YorForger/Right.sky", File = "YorForger_Right.png", Size = 399633 },
            { Prop = "SkyboxBk", Url = "https://raw.githubusercontent.com/Majorise/sky/main/YorForger/Back.sky", File = "YorForger_Back.png", Size = 353340 },
            { Prop = "SkyboxLf", Url = "https://raw.githubusercontent.com/Majorise/sky/main/YorForger/Left.sky", File = "YorForger_Left.png", Size = 354597 },
            { Prop = "SkyboxUp", Url = "https://raw.githubusercontent.com/Majorise/sky/main/YorForger/Up.sky", File = "YorForger_Up.png", Size = 68979 },
            { Prop = "SkyboxDn", Url = "https://raw.githubusercontent.com/Majorise/sky/main/YorForger/Down.sky", File = "YorForger_Down.png", Size = 10829 },
        },
    },
    ["Xenovia Quarta"] = {
        Folder = "XenoviaQuarta",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxLf", Url = "https://od.lk/d/NjNfOTg0NjM0ODhf/if.png", File = "XenoviaQuarta_Lf.png", Size = 1593918 },
            { Prop = "SkyboxBk", Url = "https://od.lk/d/NjNfOTg0NjM0ODlf/ft.png", File = "XenoviaQuarta_Bk.png", Size = 1071618 },
            { Prop = "SkyboxDn", Url = "https://od.lk/d/NjNfOTg0NjM0OTBf/dn.png", File = "XenoviaQuarta_Dn.png", Size = 1109997 },
            { Prop = "SkyboxFt", Url = "https://od.lk/d/NjNfOTg0NjM0OTFf/bk.png", File = "XenoviaQuarta_Ft.png", Size = 1067359 },
            { Prop = "SkyboxUp", Url = "https://od.lk/d/NjNfOTg0NjM0ODZf/up.png", File = "XenoviaQuarta_Up.png", Size = 1163627 },
            { Prop = "SkyboxRt", Url = "https://od.lk/d/NjNfOTg0NjM0ODdf/rt.png", File = "XenoviaQuarta_Rt.png", Size = 1586782 },
        },
    },
    ["Nino Nakano"] = {
        Folder = "NinoNakano",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxRt", Url = "https://od.lk/d/NjNfOTg0NjQyODNf/right1.png", File = "NinoNakano_Rt.png" },
            { Prop = "SkyboxLf", Url = "https://od.lk/d/NjNfOTg0NjQyNzhf/back.png", File = "NinoNakano_Lf.png" },
            { Prop = "SkyboxFt", Url = "https://od.lk/d/NjNfOTg0NjQyODBf/front.png", File = "NinoNakano_Ft.png" },
            { Prop = "SkyboxBk", Url = "https://od.lk/d/NjNfOTg0NjQyODJf/left1.png", File = "NinoNakano_Bk.png" },
            { Prop = "SkyboxDn", Url = "https://od.lk/d/NjNfOTg0NjQyNzlf/down.png", File = "NinoNakano_Dn.png" },
            { Prop = "SkyboxUp", Url = "https://od.lk/d/NjNfOTg0NjQyODFf/up.png", File = "NinoNakano_Up.png" },
        },
    },
    ["Nino Nakano 2"] = {
        Folder = "NinoNakano2",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxRt", Url = "https://od.lk/d/NjNfOTg0NjQyNTJf/rt.png", File = "NinoNakano2_Rt.png", Size = 225442 },
            { Prop = "SkyboxUp", Url = "https://od.lk/d/NjNfOTg0NjQyNTBf/up.png", File = "NinoNakano2_Up.png", Size = 466968 },
            { Prop = "SkyboxDn", Url = "https://od.lk/d/NjNfOTg0NjQyNTVf/dn.png", File = "NinoNakano2_Dn.png", Size = 442974 },
            { Prop = "SkyboxBk", Url = "https://od.lk/d/NjNfOTg0NjQyNTNf/if.png", File = "NinoNakano2_Bk.png", Size = 216234 },
            { Prop = "SkyboxFt", Url = "https://od.lk/d/NjNfOTg0NjQyNTZf/bk.png", File = "NinoNakano2_Ft.png", Size = 206421 },
            { Prop = "SkyboxLf", Url = "https://od.lk/d/NjNfOTg0NjQyNTRf/ft.png", File = "NinoNakano2_Lf.png", Size = 1275855 },
        },
    },
    ["Saki Saki"] = {
        Folder = "SakiSaki",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxRt", Url = "https://od.lk/d/NjNfOTg0NjQyNzNf/right.png", File = "SakiSaki_Rt.png" },
            { Prop = "SkyboxLf", Url = "https://od.lk/d/NjNfOTg0NjQyNzBf/left.png", File = "SakiSaki_Lf.png", Size = 1166082 },
            { Prop = "SkyboxFt", Url = "https://od.lk/d/NjNfOTg0NjQyNjhf/front1.png", File = "SakiSaki_Ft.png", Size = 863337 },
            { Prop = "SkyboxBk", Url = "https://od.lk/d/NjNfOTg0NjQyNjZf/back1.png", File = "SakiSaki_Bk.png", Size = 884515 },
            { Prop = "SkyboxDn", Url = "https://od.lk/d/NjNfOTg0NjQyNjdf/down1.png", File = "SakiSaki_Dn.png", Size = 792317 },
            { Prop = "SkyboxUp", Url = "https://od.lk/d/NjNfOTg0NjQyNjlf/Up1.png", File = "SakiSaki_Up.png" },
        },
    },
    ["Rias Gremory"] = {
        Folder = "RiasGremory",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxRt", Url = "https://od.lk/d/NjNfOTg0NzkyOTFf/RightRias.png", File = "RiasGremory_Rt.png" },
            { Prop = "SkyboxBk", Url = "https://od.lk/d/NjNfOTg0NzkyOTNf/leftRias.png", File = "RiasGremory_Bk.png", Size = 815115 },
            { Prop = "SkyboxFt", Url = "https://od.lk/d/NjNfOTg0NzkyOTVf/front%20Rias.png", File = "RiasGremory_Ft.png", Size = 724048 },
            { Prop = "SkyboxLf", Url = "https://od.lk/d/NjNfOTg0NzkyOTRf/BackRias.png", File = "RiasGremory_Lf.png", Size = 1215285 },
            { Prop = "SkyboxDn", Url = "https://od.lk/d/NjNfOTg0NzkyOThf/downRias.png", File = "RiasGremory_Dn.png", Size = 682042 },
            { Prop = "SkyboxUp", Url = "https://od.lk/d/NjNfOTg0NzkyOTJf/UpRias.png", File = "RiasGremory_Up.png", Size = 642454 },
        },
    },
    ["Yotsuba Nakano"] = {
        Folder = "YotsubaNakano",
        ResetHaze = true,
        Faces = {
            { Prop = "SkyboxRt", Url = "https://od.lk/d/NjNfOTg0NzkzMzdf/YotsubaRt.png", File = "YotsubaNakano_Rt.png", Size = 1772378 },
            { Prop = "SkyboxUp", Url = "https://od.lk/d/NjNfOTg0NzkzMzhf/YotsubaUp.png", File = "YotsubaNakano_Up.png", Size = 1046129 },
            { Prop = "SkyboxDn", Url = "https://od.lk/d/NjNfOTg0NzkzMzNf/YotsubaDn.png", File = "YotsubaNakano_Dn.png", Size = 1028434 },
            { Prop = "SkyboxFt", Url = "https://od.lk/d/NjNfOTg0NzkzMzRf/YotsubaFt.png", File = "YotsubaNakano_Ft.png", Size = 1003395 },
            { Prop = "SkyboxBk", Url = "https://od.lk/d/NjNfOTg0NzkzMzFf/YotsubaBk.png", File = "YotsubaNakano_Bk.png", Size = 997851 },
            { Prop = "SkyboxLf", Url = "https://od.lk/d/NjNfOTg0NzkzMzZf/YotsubaLeft.png", File = "YotsubaNakano_Lf.png", Size = 1399256 },
        },
    },
    ["Iteration 3.2.0"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxLf = "rbxassetid://111969418190645",
            SkyboxFt = "rbxassetid://86300370158690",
            SkyboxRt = "rbxassetid://90660761614046",
            SkyboxBk = "rbxassetid://94155581950702",
            SkyboxDn = "rbxassetid://74377450776557",
            SkyboxUp = "rbxassetid://110123630908028",
        },
        StarCount = 3000,
        SunAngularSize = 0,
        MoonAngularSize = 0,
    },
    ["IterationT Remake"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxLf = "rbxassetid://131895067742893",
            SkyboxFt = "rbxassetid://139394863985793",
            SkyboxRt = "rbxassetid://93313124175539",
            SkyboxBk = "rbxassetid://93271230842735",
            SkyboxDn = "rbxassetid://72142305760362",
            SkyboxUp = "rbxassetid://86656757951125",
        },
        StarCount = 3000,
        SunAngularSize = 0,
        MoonAngularSize = 0,
    },
    ["Solas"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxLf = "rbxassetid://114101438300462",
            SkyboxFt = "rbxassetid://81853755030851",
            SkyboxRt = "rbxassetid://105249527747322",
            SkyboxBk = "rbxassetid://74791000689563",
            SkyboxDn = "rbxassetid://116875029841325",
            SkyboxUp = "rbxassetid://100091829278615",
        },
        StarCount = 3000,
        SunAngularSize = 0,
        MoonAngularSize = 0,
    },
    ["Black Storm"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://15502511288",
            SkyboxDn = "rbxassetid://15502508460",
            SkyboxFt = "rbxassetid://15502510289",
            SkyboxLf = "rbxassetid://15502507918",
            SkyboxRt = "rbxassetid://15502509398",
            SkyboxUp = "rbxassetid://15502511911",
        },
    },
    ["HD"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://16553658937",
            SkyboxDn = "rbxassetid://16553660713",
            SkyboxFt = "rbxassetid://16553662144",
            SkyboxLf = "rbxassetid://16553664042",
            SkyboxRt = "rbxassetid://16553665766",
            SkyboxUp = "rbxassetid://16553667750",
        },
    },
    ["Snow"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://155657655",
            SkyboxDn = "rbxassetid://155674246",
            SkyboxFt = "rbxassetid://155657609",
            SkyboxLf = "rbxassetid://155657671",
            SkyboxRt = "rbxassetid://155657619",
            SkyboxUp = "rbxassetid://155674931",
        },
    },
    ["Blue Space"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://15536110634",
            SkyboxDn = "rbxassetid://15536112543",
            SkyboxFt = "rbxassetid://15536116141",
            SkyboxLf = "rbxassetid://15536114370",
            SkyboxRt = "rbxassetid://15536118762",
            SkyboxUp = "rbxassetid://15536117282",
        },
    },
    ["Realistic"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://653719502",
            SkyboxDn = "rbxassetid://653718790",
            SkyboxFt = "rbxassetid://653719067",
            SkyboxLf = "rbxassetid://653719190",
            SkyboxRt = "rbxassetid://653718931",
            SkyboxUp = "rbxassetid://653719321",
        },
    },
    ["Stormy"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://18703245834",
            SkyboxDn = "rbxassetid://18703243349",
            SkyboxFt = "rbxassetid://18703240532",
            SkyboxLf = "rbxassetid://18703237556",
            SkyboxRt = "rbxassetid://18703235430",
            SkyboxUp = "rbxassetid://18703232671",
        },
    },
    ["Pink"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://12216109205",
            SkyboxDn = "rbxassetid://12216109875",
            SkyboxFt = "rbxassetid://12216109489",
            SkyboxLf = "rbxassetid://12216110170",
            SkyboxRt = "rbxassetid://12216110471",
            SkyboxUp = "rbxassetid://12216108877",
        },
    },
    ["Sunset"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://600830446",
            SkyboxDn = "rbxassetid://600831635",
            SkyboxFt = "rbxassetid://600832720",
            SkyboxLf = "rbxassetid://600886090",
            SkyboxRt = "rbxassetid://600833862",
            SkyboxUp = "rbxassetid://600835177",
        },
    },
    ["Arctic"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://225469390",
            SkyboxDn = "rbxassetid://225469395",
            SkyboxFt = "rbxassetid://225469403",
            SkyboxLf = "rbxassetid://225469450",
            SkyboxRt = "rbxassetid://225469471",
            SkyboxUp = "rbxassetid://225469481",
        },
    },
    ["Space"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://166509999",
            SkyboxDn = "rbxassetid://166510057",
            SkyboxFt = "rbxassetid://166510116",
            SkyboxLf = "rbxassetid://166510092",
            SkyboxRt = "rbxassetid://166510131",
            SkyboxUp = "rbxassetid://166510114",
        },
    },
    ["Roblox Default"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxasset://textures/sky/sky512_bk.tex",
            SkyboxDn = "rbxasset://textures/sky/sky512_dn.tex",
            SkyboxFt = "rbxasset://textures/sky/sky512_ft.tex",
            SkyboxLf = "rbxasset://textures/sky/sky512_lf.tex",
            SkyboxRt = "rbxasset://textures/sky/sky512_rt.tex",
            SkyboxUp = "rbxasset://textures/sky/sky512_up.tex",
        },
    },
    ["Red Night"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://401664839",
            SkyboxDn = "rbxassetid://401664862",
            SkyboxFt = "rbxassetid://401664960",
            SkyboxLf = "rbxassetid://401664881",
            SkyboxRt = "rbxassetid://401664901",
            SkyboxUp = "rbxassetid://401664936",
        },
    },
    ["Deep Space 1"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://149397692",
            SkyboxDn = "rbxassetid://149397686",
            SkyboxFt = "rbxassetid://149397697",
            SkyboxLf = "rbxassetid://149397684",
            SkyboxRt = "rbxassetid://149397688",
            SkyboxUp = "rbxassetid://149397702",
        },
    },
    ["Pink Skies"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://151165214",
            SkyboxDn = "rbxassetid://151165197",
            SkyboxFt = "rbxassetid://151165224",
            SkyboxLf = "rbxassetid://151165191",
            SkyboxRt = "rbxassetid://151165206",
            SkyboxUp = "rbxassetid://151165227",
        },
    },
    ["Purple Sunset"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://264908339",
            SkyboxDn = "rbxassetid://264907909",
            SkyboxFt = "rbxassetid://264909420",
            SkyboxLf = "rbxassetid://264909758",
            SkyboxRt = "rbxassetid://264908886",
            SkyboxUp = "rbxassetid://264907379",
        },
    },
    ["Blue Night"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://12064107",
            SkyboxDn = "rbxassetid://12064152",
            SkyboxFt = "rbxassetid://12064121",
            SkyboxLf = "rbxassetid://12063984",
            SkyboxRt = "rbxassetid://12064115",
            SkyboxUp = "rbxassetid://12064131",
        },
    },
    ["Blossom Daylight"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://271042516",
            SkyboxDn = "rbxassetid://271077243",
            SkyboxFt = "rbxassetid://271042556",
            SkyboxLf = "rbxassetid://271042310",
            SkyboxRt = "rbxassetid://271042467",
            SkyboxUp = "rbxassetid://271077958",
        },
    },
    ["Blue Nebula"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://135207744",
            SkyboxDn = "rbxassetid://135207662",
            SkyboxFt = "rbxassetid://135207770",
            SkyboxLf = "rbxassetid://135207615",
            SkyboxRt = "rbxassetid://135207695",
            SkyboxUp = "rbxassetid://135207794",
        },
    },
    ["Blue Planet"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://218955819",
            SkyboxDn = "rbxassetid://218953419",
            SkyboxFt = "rbxassetid://218954524",
            SkyboxLf = "rbxassetid://218958493",
            SkyboxRt = "rbxassetid://218957134",
            SkyboxUp = "rbxassetid://218950090",
        },
    },
    ["Deep Space 2"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://159248188",
            SkyboxDn = "rbxassetid://159248183",
            SkyboxFt = "rbxassetid://159248187",
            SkyboxLf = "rbxassetid://159248173",
            SkyboxRt = "rbxassetid://159248192",
            SkyboxUp = "rbxassetid://159248176",
        },
    },
    ["Summer"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://16648590964",
            SkyboxDn = "rbxassetid://16648617436",
            SkyboxFt = "rbxassetid://16648595424",
            SkyboxLf = "rbxassetid://16648566370",
            SkyboxRt = "rbxassetid://16648577071",
            SkyboxUp = "rbxassetid://16648598180",
        },
    },
    ["Galaxy"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://15983968922",
            SkyboxDn = "rbxassetid://15983966825",
            SkyboxFt = "rbxassetid://15983965025",
            SkyboxLf = "rbxassetid://15983967420",
            SkyboxRt = "rbxassetid://15983966246",
            SkyboxUp = "rbxassetid://15983964246",
        },
    },
    ["Stylized"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://18351376859",
            SkyboxDn = "rbxassetid://18351374919",
            SkyboxFt = "rbxassetid://18351376800",
            SkyboxLf = "rbxassetid://18351376469",
            SkyboxRt = "rbxassetid://18351376457",
            SkyboxUp = "rbxassetid://18351377189",
        },
    },
    ["Minecraft"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://8735166756",
            SkyboxDn = "rbxassetid://8735166707",
            SkyboxFt = "rbxassetid://8735231668",
            SkyboxLf = "rbxassetid://8735166755",
            SkyboxRt = "rbxassetid://8735166751",
            SkyboxUp = "rbxassetid://8735166729",
        },
    },
    ["Cloudy Rain"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://4498828382",
            SkyboxDn = "rbxassetid://4498828812",
            SkyboxFt = "rbxassetid://4498829917",
            SkyboxLf = "rbxassetid://4498830911",
            SkyboxRt = "rbxassetid://4498830417",
            SkyboxUp = "rbxassetid://4498831746",
        },
    },
    ["Black Cloudy Rain"] = {
        ResetHaze = true,
        RbxAssetIds = {
            SkyboxBk = "rbxassetid://149679669",
            SkyboxDn = "rbxassetid://149681979",
            SkyboxFt = "rbxassetid://149679690",
            SkyboxLf = "rbxassetid://149679709",
            SkyboxRt = "rbxassetid://149679722",
            SkyboxUp = "rbxassetid://149680199",
        },
    },
}

function Skybox:SetFolder(Folder)
    self.Folder = Folder
    self:BuildFolderTree()
end

function Skybox:SetLibrary(Library)
    self.Library = Library
end

function Skybox:BuildFolderTree()
    local Paths = {}
    local Parts = self.Folder:split("/")
    for Index = 1, #Parts do
        Paths[#Paths + 1] = table.concat(Parts, "/", 1, Index)
    end
    table.insert(Paths, self.Folder .. "/Custom")

    for Index = 1, #Paths do
        local Path = Paths[Index]
        if not isfolder(Path) then
            makefolder(Path)
        end
    end
end

function Skybox:GetNames()
    local Names = {}
    for Name, Data in pairs(self.Skyboxes) do
        table.insert(Names, Name)
    end
    table.sort(Names)
    return Names
end

function Skybox:Notify(Content)
    if not self.Library then return end
    self.Library:Notify({
        Title = "Skybox",
        Content = Content,
        Duration = 3,
    })
end

function Skybox:FacePath(Data, Face)
    return self.Folder .. "/" .. Data.Folder .. "/" .. self:LocalName(Face.File)
end

function Skybox:NormalizeUrl(Url)
    Url = tostring(Url or "")
    local User, Repo, Rest = Url:match("^https?://github%.com/([^/]+)/([^/]+)/blob/(.+)$")
    if User then
        return "https://raw.githubusercontent.com/" .. User .. "/" .. Repo .. "/" .. Rest
    end
    return Url
end

function Skybox:LocalName(Name)
    return (tostring(Name):gsub("%.[Ss][Kk][Yy]$", ".png"))
end

function Skybox:Download(Url, Path)
    Url = self:NormalizeUrl(Url)
    Path = self:LocalName(Path)
    local Success, Body = pcall(game.HttpGet, game, Url, true)

    if not Success or type(Body) ~= "string" or #Body == 0 then
        return nil
    end

    if not pcall(writefile, Path, Body) then
        return nil
    end

    return #Body
end

function Skybox:GetAverageSize()
    local Sum, Count = 0, 0

    for _, Data in pairs(self.Skyboxes) do
        for _, Face in ipairs(Data.Faces or {}) do
            if Face.Size then
                Sum = Sum + Face.Size
                Count = Count + 1
            end
        end
    end

    return Count > 0 and Sum / Count or 2 * 1048576
end

function Skybox:IsGitHub(Data)
    for _, Face in ipairs(Data.Faces) do
        if not Face.Url:find("raw.githubusercontent.com", 1, true) then
            return false
        end
    end

    return true
end

function Skybox:GetQueue()
    local Queue = {}
    local Seen = {}

    for _, Name in ipairs(self:GetNames()) do
        local Data = self.Skyboxes[Name]
        local Faces = {}

        for _, Face in ipairs(Data.Faces or {}) do
            local Path = self:FacePath(Data, Face)

            if not isfile(Path) and not Seen[Path] then
                Seen[Path] = true
                table.insert(Faces, { Face = Face, Path = Path })
            end
        end

        if #Faces > 0 then
            table.insert(Queue, { Name = Name, Data = Data, Faces = Faces, GitHub = self:IsGitHub(Data) })
        end
    end

    table.sort(Queue, function(A, B)
        if A.GitHub ~= B.GitHub then
            return A.GitHub
        end

        return A.Name < B.Name
    end)

    return Queue
end

function Skybox:FormatSize(Bytes)
    return string.format("%.1f", Bytes / 1048576)
end

function Skybox:FormatProgress(Done, Total, Estimated)
    return string.format("%s / %s%s MB", self:FormatSize(Done), Estimated and "~" or "", self:FormatSize(Total))
end

function Skybox:DownloadAll()
    if self.Downloading then
        return self:Notify("A download is already in progress.")
    end

    local Queue = self:GetQueue()

    if #Queue == 0 then
        return self:Notify("All skybox images are already downloaded.")
    end

    self:BuildFolderTree()
    self.Downloading = true

    local Average = self:GetAverageSize()
    local Estimated = 0
    local AllTotal = 0

    for _, Item in ipairs(Queue) do
        for _, Entry in ipairs(Item.Faces) do
            Entry.Size = Entry.Face.Size or Average
            AllTotal = AllTotal + Entry.Size

            if not Entry.Face.Size then
                Estimated = Estimated + 1
            end
        end
    end

    local Session = { Cancelled = false }
    local Lines = { "", "" }
    local Titles = { "All Skyboxes", "" }

    local Dialog = self.Library.Window:Dialog({
        Title = "Downloading Skyboxes",
        Description = "Starting...",
        Buttons = {
            {
                Title = "Cancel",
                Style = "danger",
                Callback = function()
                    Session.Cancelled = true
                end,
            },
        },
    })

    local function Report(Index, Alpha, Value, Title)
        Titles[Index] = Title or Titles[Index]
        Lines[Index] = string.format("%s\n%s  (%d%%)", Titles[Index], Value, math.floor(Alpha * 100))
        pcall(Dialog.SetDescription, Dialog, table.concat(Lines, "\n\n"))
    end

    Report(1, 0, self:FormatProgress(0, AllTotal, Estimated > 0), "All Skyboxes")

    task.spawn(function()
        local AllDone = 0
        local Failed = 0
        local Finished = 0

        for Position, Item in ipairs(Queue) do
            if Session.Cancelled then
                break
            end

            local SkyTotal = 0
            local SkyDone = 0

            for _, Entry in ipairs(Item.Faces) do
                SkyTotal = SkyTotal + Entry.Size
            end

            pcall(makefolder, self.Folder .. "/" .. Item.Data.Folder)

            for _, Entry in ipairs(Item.Faces) do
                if Session.Cancelled then
                    break
                end

                Report(
                    2,
                    SkyDone / SkyTotal,
                    self:FormatProgress(SkyDone, SkyTotal, not Entry.Face.Size),
                    string.format("%s  %d / %d", Item.Name, Position, #Queue)
                )

                local Bytes = self:Download(Entry.Face.Url, Entry.Path)

                if Bytes then
                    AllTotal = AllTotal - Entry.Size + Bytes
                    SkyTotal = SkyTotal - Entry.Size + Bytes
                    AllDone = AllDone + Bytes
                    SkyDone = SkyDone + Bytes
                else
                    Failed = Failed + 1
                    AllTotal = AllTotal - Entry.Size
                    SkyTotal = SkyTotal - Entry.Size
                end

                if not Entry.Face.Size then
                    Estimated = Estimated - 1
                end

                Report(1, AllDone / math.max(AllTotal, 1), self:FormatProgress(AllDone, AllTotal, Estimated > 0), "All Skyboxes")
                Report(2, SkyDone / math.max(SkyTotal, 1), self:FormatProgress(SkyDone, SkyTotal, false))
                task.wait()
            end

            Finished = Position
        end

        self.Downloading = false

        if Session.Cancelled then
            pcall(Dialog.Close, Dialog)
            return self:Notify(string.format("Download cancelled. %d of %d skyboxes finished.", Finished, #Queue))
        end

        Report(1, 1, self:FormatProgress(AllDone, AllDone, false), "All Skyboxes")
        task.wait(0.5)

        pcall(Dialog.Close, Dialog)

        if Failed > 0 then
            self:Notify(string.format("Download finished with %d failed images.", Failed))
        else
            self:Notify("All skyboxes downloaded.")
        end
    end)
end

function Skybox:ClearSky()
    for _, Child in pairs(Lighting:GetChildren()) do
        if Child:IsA("Sky") then Child:Destroy() end
    end
end

function Skybox:ResetSky()
    self:ClearSky()

    local NativeSky = Instance.new("Sky")
    NativeSky.SkyboxBk = "rbxasset://textures/sky/sky512_bk.tex"
    NativeSky.SkyboxDn = "rbxasset://textures/sky/sky512_dn.tex"
    NativeSky.SkyboxFt = "rbxasset://textures/sky/sky512_ft.tex"
    NativeSky.SkyboxLf = "rbxasset://textures/sky/sky512_lf.tex"
    NativeSky.SkyboxRt = "rbxasset://textures/sky/sky512_rt.tex"
    NativeSky.SkyboxUp = "rbxasset://textures/sky/sky512_up.tex"
    NativeSky.Parent = Lighting
    NativeSky:Destroy()

    for _, Child in pairs(Lighting:GetChildren()) do
        if Child:IsA("Atmosphere") then Child.Haze = 0 end
    end
end

function Skybox:CreateSky(Data, Assets)
    local SkyInstance = Instance.new("Sky")
    SkyInstance.Name = "Sky"
    SkyInstance.CelestialBodiesShown = false
    SkyInstance.StarCount = Data.StarCount or 0

    if Data.SunAngularSize then SkyInstance.SunAngularSize = Data.SunAngularSize end
    if Data.MoonAngularSize then SkyInstance.MoonAngularSize = Data.MoonAngularSize end

    for Prop, Asset in pairs(Assets) do
        SkyInstance[Prop] = Asset
    end

    SkyInstance.Parent = Lighting
    return SkyInstance
end

function Skybox:ResolveAssets(Data)
    local Assets = {}

    if Data.RbxAssetIds then
        for Prop, Id in pairs(Data.RbxAssetIds) do
            Assets[Prop] = Id
        end
    elseif Data.Faces then
        self:BuildFolderTree()
        pcall(makefolder, self.Folder .. "/" .. Data.Folder)

        for _, Face in ipairs(Data.Faces) do
            local Path = self:FacePath(Data, Face)

            if not isfile(Path) and not self:Download(Face.Url, Path) then
                error("Failed to download " .. Face.File)
            end

            Assets[Face.Prop] = getcustomasset(Path)
        end
    end

    return Assets
end

function Skybox:Apply(Data)
    local Assets = self:ResolveAssets(Data)

    self:ResetSky()
    self:CreateSky(Data, Assets)
end

function Skybox:ApplySelected()
    local Data = self.Skyboxes[self.Selected]
    if not Data then return false end
    return pcall(self.Apply, self, Data)
end

function Skybox:ApplySelectedSafely()
    if not self.Skyboxes[self.Selected] then return end
    self.Applying = true
    self:ApplySelected()
    task.wait(0.2)
    self.Applying = false
end

function Skybox:SetLock(State)
    self.Locked = State
    if self.Connection then
        self.Connection:Disconnect()
        self.Connection = nil
    end
    if not State then return end

    self:ApplySelectedSafely()
    self.Connection = Lighting.ChildAdded:Connect(function(Child)
        if not self.Locked then return end
        if self.Applying then return end
        if Child:IsA("Sky") then
            task.wait(0.1)
            self:ApplySelectedSafely()
        end
    end)
end

function Skybox:ResolveInput(Value, FaceName)
    Value = tostring(Value or ""):gsub("^%s*(.-)%s*$", "%1")
    if Value == "" then return nil end
    if Value:match("^rbxassetid://") then
        return Value
    elseif Value:match("^%d+$") then
        return "rbxassetid://" .. Value
    elseif Value:match("^https?://") then
        self:BuildFolderTree()
        local Path = self.Folder .. "/Custom/" .. FaceName .. ".png"
        local Ok = pcall(function() writefile(Path, game:HttpGet(self:NormalizeUrl(Value), true)) end)
        if Ok then return getcustomasset(Path) end
    end
    return nil
end

function Skybox:ApplyCustom()
    local PropMap = { Lf = "SkyboxLf", Rt = "SkyboxRt", Up = "SkyboxUp", Dn = "SkyboxDn", Ft = "SkyboxFt", Bk = "SkyboxBk" }
    local Assets = {}
    local Count = 0

    for Face, Prop in pairs(PropMap) do
        local Resolved = self:ResolveInput(self.CustomInputs[Face], Face)

        if Resolved then
            Assets[Prop] = Resolved
            Count = Count + 1
        end
    end

    if Count == 0 then
        return self:Notify("No valid inputs provided.")
    end

    self:ResetSky()
    self:CreateSky({}, Assets)
    self:Notify("Custom skybox applied.")
end

function Skybox:RefreshNames()
    if not self.Dropdown then
        return
    end

    local Names = self:GetNames()
    local Current = self.Skyboxes[self.Selected]

    self.Dropdown:SetValues(Names)

    if not Current then
        self.Selected = Names[1]
        self.Dropdown:SetValue(Names[1])
    end
end

function Skybox:BuildSkyboxSection(Tab)
    assert(self.Library, "Must set Skybox.Library")

    local Names = self:GetNames()
    self.Selected = self.Selected or Names[1]

    local Changer = Tab:AddSection("Skybox Changer")

    self.Dropdown = Changer:AddDropdown("Skybox_BuiltIn", {
        Title = "Skybox",
        Icon = "cloud",
        Values = Names,
        Default = self.Selected,
        Search = true,
        Variant = "Field",
        Callback = function(Value) self.Selected = Value end
    })

    Changer:AddButton({
        Title = "Apply Skybox",
        Description = "Apply the selected skybox",
        Variant = "Accent",
        ButtonText = "Apply",
        ButtonIcon = "check",
        Callback = function()
            local Data = self.Skyboxes[self.Selected]
            if not Data then return end
            if self:ApplySelected() then
                self:Notify(self.Selected .. " applied.")
            else
                self:Notify("Failed to apply skybox.")
            end
        end
    })

    Changer:AddButton({
        Title = "Download All",
        Description = "Cache every skybox image so they apply instantly",
        Variant = "Tonal",
        ButtonText = "Download",
        ButtonIcon = "download",
        Callback = function() self:DownloadAll() end
    })

    Changer:AddToggle("Skybox_Lock", {
        Title = "Lock Skybox",
        Icon = "lock",
        Variant = "Radio",
        Default = false,
        Callback = function(State) self:SetLock(State) end
    })

    Changer:AddParagraph({
        Title = "Skybox Info",
        Variant = "Info",
        Content = "Apply custom skyboxes. Some may take a moment to load. Use Lock/force mode to keep it Forever."
    })

    local Custom = Tab:AddSection("Custom Skybox")
    local Faces = {
        { Key = "Lf", Title = "Left (Lf)" },
        { Key = "Rt", Title = "Right (Rt)" },
        { Key = "Up", Title = "Top (Up)" },
        { Key = "Dn", Title = "Down (Dn)" },
        { Key = "Ft", Title = "Front (Ft)" },
        { Key = "Bk", Title = "Back (Bk)" },
    }

    for _, Face in ipairs(Faces) do
        Custom:AddInput("Skybox_" .. Face.Key, {
            Title = Face.Title,
            Variant = "Field",
            Placeholder = "rbxassetid or URL",
            Finished = false,
            Callback = function(Value) self.CustomInputs[Face.Key] = Value end
        })
    end

    Custom:AddButton({
        Title = "Apply Custom Skybox",
        Description = "Build a sky from the inputs above",
        Variant = "Accent",
        ButtonText = "Apply",
        ButtonIcon = "check",
        Callback = function() self:ApplyCustom() end
    })

    Custom:AddParagraph({
        Title = "Custom Skybox Info",
        Variant = "Info",
        Content = "Upload 6 cube skybox faces to Roblox or use direct download links, then enter the URL or rbxassetid into the 6 inputs in the correct cube directions."
    })
end

Skybox:BuildFolderTree()

return Skybox
