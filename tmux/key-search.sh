#!/bin/sh
# 선택한 키를 실행하지 않고 현재 서버의 등록 내용만 표시합니다.
{
    tmux list-keys -Na -T prefix -P 'Ctrl+b '
    tmux list-keys -N -T find -P 'Ctrl+b f '
    tmux list-keys -N -T goto -P 'Ctrl+b g '
    tmux list-keys -N -T session -P 'Ctrl+b S '
    tmux list-keys -N -T window -P 'Ctrl+b W '
    tmux list-keys -N -T pane -P 'Ctrl+b P '
    tmux list-keys -T root
    tmux list-keys -T copy-mode-vi
} | fzf --layout=reverse --prompt='단축키 검색 > ' --header='Enter 또는 Esc로 닫기' >/dev/null
