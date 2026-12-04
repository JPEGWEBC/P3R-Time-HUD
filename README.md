## Persona 3:Reload TIME HUD for Rainmeter
**CREDITS SHOULD BE AT THE BOTTOM SECTION OF THIS**
***
A Persona 3: Reload Time HUD skin featured inside the game! A preview should be right here:
<p align="center">
  <img src="40a3cc23-c3c6-419b-a141-d7c1e7f96bbe.jfif" alt="P1" width="500">
</p>
<p align="center">
<img src="d0ed021e-187e-4042-9d6d-7fc7de359548.jfif" alt="P2" width="500">
</p>

It features WEEKDAY, WEEKEND, HOLIDAY and DARK HOUR (yes, it turns to green). The banners are just static .png's and aren't animated to save CPU usage. The date and day tracks real time from your own desktop, while the moon follows the lunar cycles.

**INFORMATION!** The skin only features pink and blue (pink set as a default) when loaded, if you're gonna edit it to blue, go to the _.lua_ file and change the .png names to "weekday_blue.png" and so forth. Only the Dark Hour is remained green. If you want to change the text color below the date, go to the _.ini_ file to set your desired RGBA values and .lua file to set changes.
> If you need other colors, you can edit the .png files to your desired editing app. Alternatively, you can download pre-existing colours [here](https://drive.google.com/drive/folders/1i2WmrRZALWgqqUP2uKPRNqbT9XtNCScM)

**!! YOU NEED THE LATEST VERSION OF RAINMETER FOR THIS !!**
***
<p align="center">
  INSTALLATION GUIDE IF YOU'RE GONNA DOWNLOAD FROM MY <a href="https://333lol.netlify.app">WEBSITE</a>
</p>

<p align="center">
  <img src="https://github.com/JPEGWEBC/P3R-Time-HUD/blob/main/wowo.gif?raw=true" width="600" alt="instraktions">
</p>

<blockquote>
  <a href="https://github.com/JPEGWEBC/P3R-Time-HUD/releases/latest">Alternatively, you can go to here to download.</a>
</blockquote>

***

_**GUIDE QUESTIONS**_

-----

**QUESTION 1**
> How do I download?

It depends. You can download either through the [website](https://333lol.netlify.app) mentioned, [releases hub](https://github.com/JPEGWEBC/P3R-Time-HUD/releases/latest) or through the MediaFire link (listed in RELEASES HUB). Just click on the source code or click P3R:HUD (on my website). The file should be installed on both installation directories. After that, extract using WinRAR and install the .rmskin file. You're all set!

**QUESTION 2**
> How do I change the colors of the texts (weekday, weekend, holiday)?

To change it to blue, simply go to _Rainmeter/Skins/P3R HUD (or P3R HUD DL)/Scripts/.lua_. Find the section _function Update()_, you will see the .png files used. Find **elseif isWeekend then currentStatusPng = "weekend.png"**, change the "weekend.png" to "weekend_blue.png". Do the rest for the Weekend and Holday, press "Save" and refresh the skin.

**QUESTION 3**
> I want it to be neither pink or blue, how?

Visit this [link](https://drive.google.com/drive/folders/1i2WmrRZALWgqqUP2uKPRNqbT9XtNCScM), go to the color files (e.g. RED), download the three .pngs inside the color folder you have chosen. Move the .png's to _Rainmeter/Skins/P3R HUD (or P3R HUD DL)/@Resources/STATUS TEXTS_, after, go to the .lua file and change the "weekend.png" to "weekend_(color you chosen).png". Repeat the steps for the other ones and you're done. Simply refresh the skin.

**QUESTION 4**
> I want the Time-of-Day (the text below the date) to be a different color rather than pink, how?

Go to the _.ini_ file and look for this directory:

**; Colors (R,G,B,A)
LightPink=255,192,222,255
DarkPink=165,24,92,255
LightGreen=180,255,195,255
DarkGreen=18,110,48,255
WhiteText=255,255,255,255
DarkOutline=20,20,30,220**

The **LightPink** represents the main text color, while the **DarkPink** represents the outline. Simply change the RGBA and the name (e.g. LightPink to Red) values of those two to your desired liking. After that, find this other directory:

**; 5. Time-of-Day / Status
[MeterTimeOfDay]
Meter=String
Text=[&MeasureScript:GetTimeOfDayText()]
DynamicVariables=1
X=45
Y=73
FontFace=#FontName#
FontSize=17
FontColor=#LightPink#
OutlineColor=#DarkPink#
StringEffect=Border
FontWeight=690
AntiAlias=1**

Change both the **FontColor** and **OutlineColor** to the ones you've changed.

After that, go to your _.lua_ file, for this case I will open it via Visual Studio Code. Look for **SKIN:Bang("!SetOption", "MeterTimeOfDay", "FontColor", SKIN:GetVariable("LightPink"))**, change it to the name you've changed it to and save. The color should change once you've refreshed.

****

**CREDITS**

[haruno19](https://www.deviantart.com/haruno19) for the inspiration for the Persona 3 clock, to which led this idea.

[EdLegacy](https://www.youtube.com/@edlegacy100) for the inspiration.

ATLUS, Sega for the wallpaper and for their HUD.

[sojjeoi](https://github.com/sojjeoi) for the Persona 3 Music Player.

[alatsombath](https://www.deviantart.com/alatsombath) for the Fountain of Colors.

[APIIUM](https://www.deviantart.com/apiium) for the Honeycomb Icons.

JPEGWEBC / 333 for the entire graphics recreation (except for the moon)

***

This is an unofficial project that is not affiliated, endorsed or sponsored by ATLUS or SEGA, and the entire original visual designs are by ATLUS, including the intellectual property. This is a non-commercial fan-made project. The entire graphics were made entirely by me while it remakes the visual layout of the P3:R Time HUD from the game, with of course, with my own assets. 

If any bugs are encountered, let me know by contacting me via [Instagram](https://instagram.com/wolftrbl) or Discord: i012180o
