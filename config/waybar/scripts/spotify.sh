#!/bin/bash

PLAYER="spotify"

if ! playerctl -p "$PLAYER" status &>/dev/null; then
    echo ""
    exit 0
fi

STATUS=$(playerctl -p "$PLAYER" status 2>/dev/null)
ARTIST=$(playerctl -p "$PLAYER" metadata artist 2>/dev/null)
TITLE=$(playerctl -p "$PLAYER" metadata title 2>/dev/null)

if [[ "$STATUS" == "Playing" ]]; then
    ICON="󰏤"
else
    ICON="󰐊"
fi

echo "{\"text\":\"$ICON  $ARTIST - $TITLE\", \"tooltip\":\"$TITLE - $ARTIST\", \"class\":\"$STATUS\"}"