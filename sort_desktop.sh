DL="$HOME/Downloads"

for f in "$@"; do
  [[ -f $f ]] || continue
  name=${f:t}
  ext=${f:e:l}
  case $ext in
    crdownload|download|part|tmp|opdownload) continue ;;
    jpg|jpeg|png|gif|heic|webp|svg|bmp|tiff|raw) dest=Images ;;
    pdf|doc|docx|txt|rtf|pages|odt|md|epub) dest=Documents ;;
    xls|xlsx|csv|numbers|ods) dest=Spreadsheets ;;
    ppt|pptx|key) dest=Presentations ;;
    mp4|mov|mkv|avi|webm|m4v) dest=Videos ;;
    mp3|wav|aac|flac|m4a|ogg) dest=Audio ;;
    zip|rar|7z|tar|gz|tgz|bz2) dest=Archives ;;
    dmg|pkg|iso) dest=Installers ;;
    py|js|ts|html|css|json|sh|java|c|cpp|swift) dest=Code ;;
    *) dest=Other ;;
  esac

  # screenshots go into a nested folder
  if [[ $dest == Images && ( $name == Screenshot* || $name == "Screen Shot"* ) ]]; then
    dest=Images/Screenshots
  fi

  [[ -d $DL/$dest ]] || mkdir -p "$DL/$dest"
  mv -n -- "$f" "$DL/$dest/"
done