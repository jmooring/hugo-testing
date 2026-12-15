+++
title = 'S3'

[[cascade]]
[cascade.params]
absolute = 'matched'
[cascade.target]
kind = 'page'
path = '/s1/s2/s3/s4/**'

[[cascade]]
[cascade.params]
relative = 'matched'
[cascade.target]
kind = 'page'
path = 's4/**'

[[cascade]]
[cascade.params]
no_leading_slash = 'matched'
[cascade.target]
kind = 'page'
path = 's1/s2/s3/s4/**'
+++

The cascade defined in this branch bundle has three targets, each setting a
different param. Only the target with a leading slash matches.
