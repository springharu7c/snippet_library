declare -A INCLUDED_FILES
expand() {
	local file="$1"
	local abs_path dir line tmp real_path
	abs_path=$(realpath "$file")
	if [[ -v INCLUDED_FILES["$abs_path"] ]]; then
		return
	fi
	INCLUDED_FILES["$abs_path"]=1
	dir=$(dirname "$abs_path")
	while IFS= read -r line || [[ -n "$line" ]]; do
		case "$line" in
			require_relative[[:space:]]*)
				tmp="${line#require_relative*[\"\']}"
				tmp="${tmp%[\"\']*}"
				case "$tmp" in
					/*) real_path="$tmp" ;;
					*) real_path="$dir/$tmp" ;;
				esac
				[[ "$real_path" == *.rb ]] || real_path="$real_path.rb"
				if [[ -f "$real_path" ]]; then
					expand "$real_path"
				else
					echo "$line"
				fi ;;

			*) echo "$line" ;;
		esac
	done < "$file"
}
if [[ $# -ne 1 ]]; then
	echo "Usage: $0 filename" >&2
	exit 1
fi
expand "$1"
