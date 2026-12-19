+++
title = 'S[1]'

[[cascade]]
[cascade.params]
absolute = 'matched'
[cascade.target]
kind = 'page'
path = '/s[1]/p1'

[[cascade]]
[cascade.params]
absolute_escaped = 'matched'
[cascade.target]
kind = 'page'
path = '/s[[]1]/p1'

[[cascade]]
[cascade.params]
relative = 'matched'
[cascade.target]
kind = 'page'
path = 'p1'
+++
