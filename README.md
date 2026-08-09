![#gruvium](./resource/gruvium-banner.svg "Banner")

---

Gruvium is a minimal colorscheme that derives it's colors from vim [gruvbox](https://www.github.com/morhetz/gruvbox) colorscheme.

> [!note]
> Gruvium is a personal project of mine **right now** and all your plugins might not see support. If you feel that something is missing feel welcome to submit a **PR** or **Issue** (see [contributing](#contributing)).

## Colorscheme Features

 * **Minimal**  - Gruvium takes a minimal approach to the gruvium colorscheme. This means that *unique* elements like strings, number, etc gets *highlights*, while things like *common* elements such as keywords *don't*.
 * **Light and Dark mode** - gruvium supports both light and dark colors from the Gruvbox color palette.
 * **Extensive features** - To be concise, features are properties of the colorscheme. See [feature system](#feature-System)  for more information.

## Feature System

Features are properties of the colorscheme, that modify what or how highlight groups are applied. You can search through features through `:help gruvium-auto-features.txt`. Each feature has an ID that you can use to change what id does via vim global variables. For details see TODO.

~~~vim
let g:gruvium_<id> = <option>
let g:gruvium_comment_italic = 1 " example
~~~

## Contributing



## TODO

 - [ ] Add an user interface for toggling features.
