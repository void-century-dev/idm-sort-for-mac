DL="$HOME/Downloads"

for f in "$@"; do
  [ -f "$f" ] || continue                      # skip folders

  name=$(basename "$f")
  ext="${name##*.}"
  ext=$(echo "$ext" | tr '[:upper:]' '[:lower:]')

  case "$ext" in
    crdownload|download|part|tmp|opdownload) continue ;;   # unfinished downloads
    jpg|jpeg|png|gif|heic|webp|svg|bmp|tiff|raw) dest="Images" ;;
    pdf|doc|docx|txt|rtf|pages|odt|md|epub)      dest="Documents" ;;
    xls|xlsx|csv|numbers|ods)                    dest="Spreadsheets" ;;
    ppt|pptx|key)                                dest="Presentations" ;;
    mp4|mov|mkv|avi|webm|m4v)                    dest="Videos" ;;
    mp3|wav|aac|flac|m4a|ogg)                    dest="Audio" ;;
    zip|rar|7z|tar|gz|tgz|bz2)                   dest="Archives" ;;
    dmg|pkg|iso|app)                             dest="Installers" ;;
    py|js|ts|html|css|json|sh|java|c|cpp|ipynb)  dest="Code" ;;
    *)                                           dest="Other" ;;
  esac

  mkdir -p "$DL/$dest"
  mv -n "$f" "$DL/$dest/"                        # -n = never overwrite
done