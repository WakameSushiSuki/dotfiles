ws=$(hyprctl activeworkspace -j | jq ".id")

hyprctl clients -j | jq -r ".[] | select(.workspace.id == $ws) | .address" | while read addr; do
    hyprctl dispatch closewindow address:$addr
done
