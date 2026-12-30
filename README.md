# Hugo GitHub Issue #15924

Details: <https://github.com/gohugoio/hugo/issues/15924>

Description: Front matter date sources under params: cascade and dotted keys (follow-up to #15888)

## Instructions

Clone this branch of the repository and build the site.

```text
git clone --single-branch -b hugo-github-issue-15924 https://github.com/jmooring/hugo-testing hugo-github-issue-15924
cd hugo-github-issue-15924
hugo && cat public/index.html
```

Expected:

```text
p1|Date: 2000-12-31|PublishDate: 2001-12-31|
p2|Date: 2002-12-31|PublishDate: 2003-12-31|
p3|Date: 2004-12-31|PublishDate: 2005-12-31|
p4|Date: 2006-12-31|PublishDate: 2007-12-31|
p5|Date: 2008-12-31|PublishDate: 2009-12-31|
p6|Date: 2010-12-31|PublishDate: 2011-12-31|
p7|Date: 2012-12-31|PublishDate: 2013-12-31|
p8|Date: 2014-12-31|PublishDate: 2015-12-31|
p9|Date: 2016-12-31|PublishDate: 2017-12-31|my.publishDate type: time.Time|
```
