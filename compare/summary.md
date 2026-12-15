| section | element | form | input | result |
|-|-|-|-|-|
| plain | blockquote | form-00 | `{class="foo bar" id="baz"}` | same |
| plain | blockquote | form-01 | `{.foo .bar #baz}` | same |
| plain | blockquote | form-02 | `{class=foo}` | same |
| plain | blockquote | form-03 | `{.foo data-x="y"}` | same |
| plain | blockquote | form-04 | `{class=foo,id=bar}` | **differs** |
| plain | blockquote | form-05 | `{.a foo=bar,baz=qux}` | same |
| plain | blockquote | form-06 | `{class="foo", id="bar"}` | same |
| plain | blockquote | form-07 | `{class="foo",id="bar"}` | **differs** |
| plain | blockquote | form-08 | `{class='foo bar'}` | **differs** |
| plain | blockquote | form-09 | `{title="say \"hi\""}` | **differs** |
| plain | blockquote | form-10 | `{data-x=true data-n=3}` | **differs** |
| plain | blockquote | form-11 | `{data-x=[1,2]}` | **differs** |
| plain | blockquote | form-12 | `{hidden=hidden}` | same |
| plain | blockquote | form-13 | `{width=50%}` | **differs** |
| plain | blockquote | form-14 | `{data-url=https://example.org/a?b=c&d=e}` | **differs** |
| plain | blockquote | form-15 | `{style="color: red;"}` | same |
| plain | blockquote | form-16 | `{ .foo }` | same |
| plain | blockquote | form-17 | `{.foo-bar_baz}` | same |
| plain | blockquote | form-18 | `{#an-id}` | same |
| plain | blockquote | form-19 | `{data-foo=""}` | same |
| plain | blockquote | form-20 | `{lang=en-US}` | same |
| plain | blockquote | form-21 | `{}` | same |
| plain | codeblock | form-00 | `{class="foo bar" id="baz"}` | same |
| plain | codeblock | form-01 | `{.foo .bar #baz}` | same |
| plain | codeblock | form-02 | `{class=foo}` | same |
| plain | codeblock | form-03 | `{.foo data-x="y"}` | same |
| plain | codeblock | form-04 | `{class=foo,id=bar}` | same |
| plain | codeblock | form-05 | `{.a foo=bar,baz=qux}` | same |
| plain | codeblock | form-06 | `{class="foo", id="bar"}` | same |
| plain | codeblock | form-07 | `{class="foo",id="bar"}` | same |
| plain | codeblock | form-08 | `{class='foo bar'}` | same |
| plain | codeblock | form-09 | `{title="say \"hi\""}` | same |
| plain | codeblock | form-10 | `{data-x=true data-n=3}` | same |
| plain | codeblock | form-11 | `{data-x=[1,2]}` | same |
| plain | codeblock | form-12 | `{hidden=hidden}` | same |
| plain | codeblock | form-13 | `{width=50%}` | same |
| plain | codeblock | form-14 | `{data-url=https://example.org/a?b=c&d=e}` | same |
| plain | codeblock | form-15 | `{style="color: red;"}` | same |
| plain | codeblock | form-16 | `{ .foo }` | same |
| plain | codeblock | form-17 | `{.foo-bar_baz}` | same |
| plain | codeblock | form-18 | `{#an-id}` | same |
| plain | codeblock | form-19 | `{data-foo=""}` | same |
| plain | codeblock | form-20 | `{lang=en-US}` | same |
| plain | codeblock | form-21 | `{}` | same |
| plain | heading | form-00 | `{class="foo bar" id="baz"}` | same |
| plain | heading | form-01 | `{.foo .bar #baz}` | same |
| plain | heading | form-02 | `{class=foo}` | same |
| plain | heading | form-03 | `{.foo data-x="y"}` | same |
| plain | heading | form-04 | `{class=foo,id=bar}` | **differs** |
| plain | heading | form-05 | `{.a foo=bar,baz=qux}` | **differs** |
| plain | heading | form-06 | `{class="foo", id="bar"}` | **differs** |
| plain | heading | form-07 | `{class="foo",id="bar"}` | **differs** |
| plain | heading | form-08 | `{class='foo bar'}` | **differs** |
| plain | heading | form-09 | `{title="say \"hi\""}` | **differs** |
| plain | heading | form-10 | `{data-x=true data-n=3}` | same |
| plain | heading | form-11 | `{data-x=[1,2]}` | **differs** |
| plain | heading | form-12 | `{hidden=hidden}` | same |
| plain | heading | form-13 | `{width=50%}` | **differs** |
| plain | heading | form-14 | `{data-url=https://example.org/a?b=c&d=e}` | **differs** |
| plain | heading | form-15 | `{style="color: red;"}` | same |
| plain | heading | form-16 | `{ .foo }` | same |
| plain | heading | form-17 | `{.foo-bar_baz}` | same |
| plain | heading | form-18 | `{#an-id}` | same |
| plain | heading | form-19 | `{data-foo=""}` | same |
| plain | heading | form-20 | `{lang=en-US}` | same |
| plain | heading | form-21 | `{}` | same |
| plain | highlight | form-00 | `{linenos=true}` | same |
| plain | highlight | form-01 | `{linenos=false}` | same |
| plain | highlight | form-02 | `{linenos="true"}` | same |
| plain | highlight | form-03 | `{linenos=table}` | same |
| plain | highlight | form-04 | `{linenos=inline}` | same |
| plain | highlight | form-05 | `{linenos="inline"}` | same |
| plain | highlight | form-06 | `{linenos=true lineNoStart=10}` | same |
| plain | highlight | form-07 | `{linenos=true lineNoStart="10"}` | same |
| plain | highlight | form-08 | `{linenos=true linenostart=10}` | same |
| plain | highlight | form-09 | `{hl_lines=2}` | same |
| plain | highlight | form-10 | `{hl_lines="2"}` | same |
| plain | highlight | form-11 | `{hl_lines=[2]}` | same |
| plain | highlight | form-12 | `{hl_lines="2-4"}` | same |
| plain | highlight | form-13 | `{hl_lines=["2-4"]}` | same |
| plain | highlight | form-14 | `{hl_lines=[2,"4-5"]}` | same |
| plain | highlight | form-15 | `{hl_lines=[2 "4-5"]}` | same |
| plain | highlight | form-16 | `{hl_lines="2 4-5"}` | same |
| plain | highlight | form-17 | `{hl_lines=[1,3] hl_inline=true}` | same |
| plain | highlight | form-18 | `{style=monokai noClasses=true}` | same |
| plain | highlight | form-19 | `{style="monokai" noClasses="true"}` | same |
| plain | highlight | form-20 | `{anchorLineNos=true lineAnchors=foo linenos=table}` | same |
| plain | highlight | form-21 | `{.myclass #myid linenos=true hl_lines=[2]}` | same |
| plain | highlight | form-22 | `{linenos=true,hl_lines=[2],lineNoStart=10}` | same |
| plain | highlight | form-23 | `{linenos=true, hl_lines=[2], lineNoStart=10}` | same |
| plain | highlight | form-24 | `{tabWidth=8}` | same |
| plain | highlight | form-25 | `{data-x=true data-n=3}` | same |
| plain | hr | form-00 | `{class="foo bar" id="baz"}` | same |
| plain | hr | form-01 | `{.foo .bar #baz}` | same |
| plain | hr | form-02 | `{class=foo}` | same |
| plain | hr | form-03 | `{.foo data-x="y"}` | same |
| plain | hr | form-04 | `{class=foo,id=bar}` | **differs** |
| plain | hr | form-05 | `{.a foo=bar,baz=qux}` | same |
| plain | hr | form-06 | `{class="foo", id="bar"}` | same |
| plain | hr | form-07 | `{class="foo",id="bar"}` | **differs** |
| plain | hr | form-08 | `{class='foo bar'}` | **differs** |
| plain | hr | form-09 | `{title="say \"hi\""}` | **differs** |
| plain | hr | form-10 | `{data-x=true data-n=3}` | **differs** |
| plain | hr | form-11 | `{data-x=[1,2]}` | **differs** |
| plain | hr | form-12 | `{hidden=hidden}` | same |
| plain | hr | form-13 | `{width=50%}` | **differs** |
| plain | hr | form-14 | `{data-url=https://example.org/a?b=c&d=e}` | **differs** |
| plain | hr | form-15 | `{style="color: red;"}` | same |
| plain | hr | form-16 | `{ .foo }` | same |
| plain | hr | form-17 | `{.foo-bar_baz}` | same |
| plain | hr | form-18 | `{#an-id}` | same |
| plain | hr | form-19 | `{data-foo=""}` | same |
| plain | hr | form-20 | `{lang=en-US}` | same |
| plain | hr | form-21 | `{}` | same |
| plain | image | form-00 | `{class="foo bar" id="baz"}` | same |
| plain | image | form-01 | `{.foo .bar #baz}` | same |
| plain | image | form-02 | `{class=foo}` | same |
| plain | image | form-03 | `{.foo data-x="y"}` | same |
| plain | image | form-04 | `{class=foo,id=bar}` | **differs** |
| plain | image | form-05 | `{.a foo=bar,baz=qux}` | **differs** |
| plain | image | form-06 | `{class="foo", id="bar"}` | **differs** |
| plain | image | form-07 | `{class="foo",id="bar"}` | **differs** |
| plain | image | form-08 | `{class='foo bar'}` | **differs** |
| plain | image | form-09 | `{title="say \"hi\""}` | **differs** |
| plain | image | form-10 | `{data-x=true data-n=3}` | same |
| plain | image | form-11 | `{data-x=[1,2]}` | v1 error |
| plain | image | form-12 | `{hidden=hidden}` | same |
| plain | image | form-13 | `{width=50%}` | **differs** |
| plain | image | form-14 | `{data-url=https://example.org/a?b=c&d=e}` | **differs** |
| plain | image | form-15 | `{style="color: red;"}` | same |
| plain | image | form-16 | `{ .foo }` | same |
| plain | image | form-17 | `{.foo-bar_baz}` | same |
| plain | image | form-18 | `{#an-id}` | same |
| plain | image | form-19 | `{data-foo=""}` | same |
| plain | image | form-20 | `{lang=en-US}` | same |
| plain | image | form-21 | `{}` | same |
| plain | list | form-00 | `{class="foo bar" id="baz"}` | same |
| plain | list | form-01 | `{.foo .bar #baz}` | same |
| plain | list | form-02 | `{class=foo}` | same |
| plain | list | form-03 | `{.foo data-x="y"}` | same |
| plain | list | form-04 | `{class=foo,id=bar}` | **differs** |
| plain | list | form-05 | `{.a foo=bar,baz=qux}` | same |
| plain | list | form-06 | `{class="foo", id="bar"}` | same |
| plain | list | form-07 | `{class="foo",id="bar"}` | **differs** |
| plain | list | form-08 | `{class='foo bar'}` | **differs** |
| plain | list | form-09 | `{title="say \"hi\""}` | **differs** |
| plain | list | form-10 | `{data-x=true data-n=3}` | **differs** |
| plain | list | form-11 | `{data-x=[1,2]}` | **differs** |
| plain | list | form-12 | `{hidden=hidden}` | same |
| plain | list | form-13 | `{width=50%}` | **differs** |
| plain | list | form-14 | `{data-url=https://example.org/a?b=c&d=e}` | **differs** |
| plain | list | form-15 | `{style="color: red;"}` | same |
| plain | list | form-16 | `{ .foo }` | same |
| plain | list | form-17 | `{.foo-bar_baz}` | same |
| plain | list | form-18 | `{#an-id}` | same |
| plain | list | form-19 | `{data-foo=""}` | same |
| plain | list | form-20 | `{lang=en-US}` | same |
| plain | list | form-21 | `{}` | same |
| plain | paragraph | form-00 | `{class="foo bar" id="baz"}` | same |
| plain | paragraph | form-01 | `{.foo .bar #baz}` | same |
| plain | paragraph | form-02 | `{class=foo}` | same |
| plain | paragraph | form-03 | `{.foo data-x="y"}` | same |
| plain | paragraph | form-04 | `{class=foo,id=bar}` | **differs** |
| plain | paragraph | form-05 | `{.a foo=bar,baz=qux}` | same |
| plain | paragraph | form-06 | `{class="foo", id="bar"}` | same |
| plain | paragraph | form-07 | `{class="foo",id="bar"}` | **differs** |
| plain | paragraph | form-08 | `{class='foo bar'}` | **differs** |
| plain | paragraph | form-09 | `{title="say \"hi\""}` | **differs** |
| plain | paragraph | form-10 | `{data-x=true data-n=3}` | **differs** |
| plain | paragraph | form-11 | `{data-x=[1,2]}` | **differs** |
| plain | paragraph | form-12 | `{hidden=hidden}` | same |
| plain | paragraph | form-13 | `{width=50%}` | **differs** |
| plain | paragraph | form-14 | `{data-url=https://example.org/a?b=c&d=e}` | **differs** |
| plain | paragraph | form-15 | `{style="color: red;"}` | same |
| plain | paragraph | form-16 | `{ .foo }` | same |
| plain | paragraph | form-17 | `{.foo-bar_baz}` | same |
| plain | paragraph | form-18 | `{#an-id}` | same |
| plain | paragraph | form-19 | `{data-foo=""}` | same |
| plain | paragraph | form-20 | `{lang=en-US}` | same |
| plain | paragraph | form-21 | `{}` | same |
| plain | table | form-00 | `{class="foo bar" id="baz"}` | same |
| plain | table | form-01 | `{.foo .bar #baz}` | same |
| plain | table | form-02 | `{class=foo}` | same |
| plain | table | form-03 | `{.foo data-x="y"}` | same |
| plain | table | form-04 | `{class=foo,id=bar}` | **differs** |
| plain | table | form-05 | `{.a foo=bar,baz=qux}` | **differs** |
| plain | table | form-06 | `{class="foo", id="bar"}` | **differs** |
| plain | table | form-07 | `{class="foo",id="bar"}` | **differs** |
| plain | table | form-08 | `{class='foo bar'}` | **differs** |
| plain | table | form-09 | `{title="say \"hi\""}` | **differs** |
| plain | table | form-10 | `{data-x=true data-n=3}` | same |
| plain | table | form-11 | `{data-x=[1,2]}` | v1 error |
| plain | table | form-12 | `{hidden=hidden}` | same |
| plain | table | form-13 | `{width=50%}` | **differs** |
| plain | table | form-14 | `{data-url=https://example.org/a?b=c&d=e}` | **differs** |
| plain | table | form-15 | `{style="color: red;"}` | same |
| plain | table | form-16 | `{ .foo }` | same |
| plain | table | form-17 | `{.foo-bar_baz}` | same |
| plain | table | form-18 | `{#an-id}` | same |
| plain | table | form-19 | `{data-foo=""}` | same |
| plain | table | form-20 | `{lang=en-US}` | same |
| plain | table | form-21 | `{}` | same |
| hooks | blockquote | form-00 | `{class="foo bar" id="baz"}` | same |
| hooks | blockquote | form-01 | `{.foo .bar #baz}` | same |
| hooks | blockquote | form-02 | `{class=foo}` | same |
| hooks | blockquote | form-03 | `{.foo data-x="y"}` | same |
| hooks | blockquote | form-04 | `{class=foo,id=bar}` | **differs** |
| hooks | blockquote | form-05 | `{.a foo=bar,baz=qux}` | **differs** |
| hooks | blockquote | form-06 | `{class="foo", id="bar"}` | **differs** |
| hooks | blockquote | form-07 | `{class="foo",id="bar"}` | **differs** |
| hooks | blockquote | form-08 | `{class='foo bar'}` | **differs** |
| hooks | blockquote | form-09 | `{title="say \"hi\""}` | **differs** |
| hooks | blockquote | form-10 | `{data-x=true data-n=3}` | **differs** |
| hooks | blockquote | form-11 | `{data-x=[1,2]}` | **differs** |
| hooks | blockquote | form-12 | `{hidden=hidden}` | same |
| hooks | blockquote | form-13 | `{width=50%}` | **differs** |
| hooks | blockquote | form-14 | `{data-url=https://example.org/a?b=c&d=e}` | **differs** |
| hooks | blockquote | form-15 | `{style="color: red;"}` | same |
| hooks | blockquote | form-16 | `{ .foo }` | same |
| hooks | blockquote | form-17 | `{.foo-bar_baz}` | same |
| hooks | blockquote | form-18 | `{#an-id}` | same |
| hooks | blockquote | form-19 | `{data-foo=""}` | same |
| hooks | blockquote | form-20 | `{lang=en-US}` | same |
| hooks | blockquote | form-21 | `{}` | same |
| hooks | codeblock | form-00 | `{class="foo bar" id="baz"}` | same |
| hooks | codeblock | form-01 | `{.foo .bar #baz}` | same |
| hooks | codeblock | form-02 | `{class=foo}` | same |
| hooks | codeblock | form-03 | `{.foo data-x="y"}` | same |
| hooks | codeblock | form-04 | `{class=foo,id=bar}` | same |
| hooks | codeblock | form-05 | `{.a foo=bar,baz=qux}` | same |
| hooks | codeblock | form-06 | `{class="foo", id="bar"}` | same |
| hooks | codeblock | form-07 | `{class="foo",id="bar"}` | same |
| hooks | codeblock | form-08 | `{class='foo bar'}` | same |
| hooks | codeblock | form-09 | `{title="say \"hi\""}` | same |
| hooks | codeblock | form-10 | `{data-x=true data-n=3}` | same |
| hooks | codeblock | form-11 | `{data-x=[1,2]}` | same |
| hooks | codeblock | form-12 | `{hidden=hidden}` | same |
| hooks | codeblock | form-13 | `{width=50%}` | same |
| hooks | codeblock | form-14 | `{data-url=https://example.org/a?b=c&d=e}` | same |
| hooks | codeblock | form-15 | `{style="color: red;"}` | same |
| hooks | codeblock | form-16 | `{ .foo }` | same |
| hooks | codeblock | form-17 | `{.foo-bar_baz}` | same |
| hooks | codeblock | form-18 | `{#an-id}` | same |
| hooks | codeblock | form-19 | `{data-foo=""}` | same |
| hooks | codeblock | form-20 | `{lang=en-US}` | same |
| hooks | codeblock | form-21 | `{}` | same |
| hooks | heading | form-00 | `{class="foo bar" id="baz"}` | same |
| hooks | heading | form-01 | `{.foo .bar #baz}` | same |
| hooks | heading | form-02 | `{class=foo}` | same |
| hooks | heading | form-03 | `{.foo data-x="y"}` | same |
| hooks | heading | form-04 | `{class=foo,id=bar}` | **differs** |
| hooks | heading | form-05 | `{.a foo=bar,baz=qux}` | **differs** |
| hooks | heading | form-06 | `{class="foo", id="bar"}` | **differs** |
| hooks | heading | form-07 | `{class="foo",id="bar"}` | **differs** |
| hooks | heading | form-08 | `{class='foo bar'}` | **differs** |
| hooks | heading | form-09 | `{title="say \"hi\""}` | **differs** |
| hooks | heading | form-10 | `{data-x=true data-n=3}` | **differs** |
| hooks | heading | form-11 | `{data-x=[1,2]}` | **differs** |
| hooks | heading | form-12 | `{hidden=hidden}` | same |
| hooks | heading | form-13 | `{width=50%}` | **differs** |
| hooks | heading | form-14 | `{data-url=https://example.org/a?b=c&d=e}` | **differs** |
| hooks | heading | form-15 | `{style="color: red;"}` | same |
| hooks | heading | form-16 | `{ .foo }` | same |
| hooks | heading | form-17 | `{.foo-bar_baz}` | same |
| hooks | heading | form-18 | `{#an-id}` | same |
| hooks | heading | form-19 | `{data-foo=""}` | same |
| hooks | heading | form-20 | `{lang=en-US}` | same |
| hooks | heading | form-21 | `{}` | same |
| hooks | highlight | form-00 | `{linenos=true}` | same |
| hooks | highlight | form-01 | `{linenos=false}` | same |
| hooks | highlight | form-02 | `{linenos="true"}` | same |
| hooks | highlight | form-03 | `{linenos=table}` | same |
| hooks | highlight | form-04 | `{linenos=inline}` | same |
| hooks | highlight | form-05 | `{linenos="inline"}` | same |
| hooks | highlight | form-06 | `{linenos=true lineNoStart=10}` | same |
| hooks | highlight | form-07 | `{linenos=true lineNoStart="10"}` | same |
| hooks | highlight | form-08 | `{linenos=true linenostart=10}` | same |
| hooks | highlight | form-09 | `{hl_lines=2}` | same |
| hooks | highlight | form-10 | `{hl_lines="2"}` | same |
| hooks | highlight | form-11 | `{hl_lines=[2]}` | same |
| hooks | highlight | form-12 | `{hl_lines="2-4"}` | same |
| hooks | highlight | form-13 | `{hl_lines=["2-4"]}` | same |
| hooks | highlight | form-14 | `{hl_lines=[2,"4-5"]}` | same |
| hooks | highlight | form-15 | `{hl_lines=[2 "4-5"]}` | same |
| hooks | highlight | form-16 | `{hl_lines="2 4-5"}` | same |
| hooks | highlight | form-17 | `{hl_lines=[1,3] hl_inline=true}` | same |
| hooks | highlight | form-18 | `{style=monokai noClasses=true}` | same |
| hooks | highlight | form-19 | `{style="monokai" noClasses="true"}` | same |
| hooks | highlight | form-20 | `{anchorLineNos=true lineAnchors=foo linenos=table}` | same |
| hooks | highlight | form-21 | `{.myclass #myid linenos=true hl_lines=[2]}` | same |
| hooks | highlight | form-22 | `{linenos=true,hl_lines=[2],lineNoStart=10}` | same |
| hooks | highlight | form-23 | `{linenos=true, hl_lines=[2], lineNoStart=10}` | same |
| hooks | highlight | form-24 | `{tabWidth=8}` | same |
| hooks | highlight | form-25 | `{data-x=true data-n=3}` | same |
| hooks | hr | form-00 | `{class="foo bar" id="baz"}` | same |
| hooks | hr | form-01 | `{.foo .bar #baz}` | same |
| hooks | hr | form-02 | `{class=foo}` | same |
| hooks | hr | form-03 | `{.foo data-x="y"}` | same |
| hooks | hr | form-04 | `{class=foo,id=bar}` | **differs** |
| hooks | hr | form-05 | `{.a foo=bar,baz=qux}` | same |
| hooks | hr | form-06 | `{class="foo", id="bar"}` | same |
| hooks | hr | form-07 | `{class="foo",id="bar"}` | **differs** |
| hooks | hr | form-08 | `{class='foo bar'}` | **differs** |
| hooks | hr | form-09 | `{title="say \"hi\""}` | **differs** |
| hooks | hr | form-10 | `{data-x=true data-n=3}` | **differs** |
| hooks | hr | form-11 | `{data-x=[1,2]}` | **differs** |
| hooks | hr | form-12 | `{hidden=hidden}` | same |
| hooks | hr | form-13 | `{width=50%}` | **differs** |
| hooks | hr | form-14 | `{data-url=https://example.org/a?b=c&d=e}` | **differs** |
| hooks | hr | form-15 | `{style="color: red;"}` | same |
| hooks | hr | form-16 | `{ .foo }` | same |
| hooks | hr | form-17 | `{.foo-bar_baz}` | same |
| hooks | hr | form-18 | `{#an-id}` | same |
| hooks | hr | form-19 | `{data-foo=""}` | same |
| hooks | hr | form-20 | `{lang=en-US}` | same |
| hooks | hr | form-21 | `{}` | same |
| hooks | image | form-00 | `{class="foo bar" id="baz"}` | same |
| hooks | image | form-01 | `{.foo .bar #baz}` | same |
| hooks | image | form-02 | `{class=foo}` | same |
| hooks | image | form-03 | `{.foo data-x="y"}` | same |
| hooks | image | form-04 | `{class=foo,id=bar}` | **differs** |
| hooks | image | form-05 | `{.a foo=bar,baz=qux}` | **differs** |
| hooks | image | form-06 | `{class="foo", id="bar"}` | **differs** |
| hooks | image | form-07 | `{class="foo",id="bar"}` | **differs** |
| hooks | image | form-08 | `{class='foo bar'}` | **differs** |
| hooks | image | form-09 | `{title="say \"hi\""}` | **differs** |
| hooks | image | form-10 | `{data-x=true data-n=3}` | **differs** |
| hooks | image | form-11 | `{data-x=[1,2]}` | **differs** |
| hooks | image | form-12 | `{hidden=hidden}` | same |
| hooks | image | form-13 | `{width=50%}` | **differs** |
| hooks | image | form-14 | `{data-url=https://example.org/a?b=c&d=e}` | **differs** |
| hooks | image | form-15 | `{style="color: red;"}` | same |
| hooks | image | form-16 | `{ .foo }` | same |
| hooks | image | form-17 | `{.foo-bar_baz}` | same |
| hooks | image | form-18 | `{#an-id}` | same |
| hooks | image | form-19 | `{data-foo=""}` | same |
| hooks | image | form-20 | `{lang=en-US}` | same |
| hooks | image | form-21 | `{}` | same |
| hooks | list | form-00 | `{class="foo bar" id="baz"}` | same |
| hooks | list | form-01 | `{.foo .bar #baz}` | same |
| hooks | list | form-02 | `{class=foo}` | same |
| hooks | list | form-03 | `{.foo data-x="y"}` | same |
| hooks | list | form-04 | `{class=foo,id=bar}` | **differs** |
| hooks | list | form-05 | `{.a foo=bar,baz=qux}` | same |
| hooks | list | form-06 | `{class="foo", id="bar"}` | same |
| hooks | list | form-07 | `{class="foo",id="bar"}` | **differs** |
| hooks | list | form-08 | `{class='foo bar'}` | **differs** |
| hooks | list | form-09 | `{title="say \"hi\""}` | **differs** |
| hooks | list | form-10 | `{data-x=true data-n=3}` | **differs** |
| hooks | list | form-11 | `{data-x=[1,2]}` | **differs** |
| hooks | list | form-12 | `{hidden=hidden}` | same |
| hooks | list | form-13 | `{width=50%}` | **differs** |
| hooks | list | form-14 | `{data-url=https://example.org/a?b=c&d=e}` | **differs** |
| hooks | list | form-15 | `{style="color: red;"}` | same |
| hooks | list | form-16 | `{ .foo }` | same |
| hooks | list | form-17 | `{.foo-bar_baz}` | same |
| hooks | list | form-18 | `{#an-id}` | same |
| hooks | list | form-19 | `{data-foo=""}` | same |
| hooks | list | form-20 | `{lang=en-US}` | same |
| hooks | list | form-21 | `{}` | same |
| hooks | paragraph | form-00 | `{class="foo bar" id="baz"}` | same |
| hooks | paragraph | form-01 | `{.foo .bar #baz}` | same |
| hooks | paragraph | form-02 | `{class=foo}` | same |
| hooks | paragraph | form-03 | `{.foo data-x="y"}` | same |
| hooks | paragraph | form-04 | `{class=foo,id=bar}` | **differs** |
| hooks | paragraph | form-05 | `{.a foo=bar,baz=qux}` | same |
| hooks | paragraph | form-06 | `{class="foo", id="bar"}` | same |
| hooks | paragraph | form-07 | `{class="foo",id="bar"}` | **differs** |
| hooks | paragraph | form-08 | `{class='foo bar'}` | **differs** |
| hooks | paragraph | form-09 | `{title="say \"hi\""}` | **differs** |
| hooks | paragraph | form-10 | `{data-x=true data-n=3}` | **differs** |
| hooks | paragraph | form-11 | `{data-x=[1,2]}` | **differs** |
| hooks | paragraph | form-12 | `{hidden=hidden}` | same |
| hooks | paragraph | form-13 | `{width=50%}` | **differs** |
| hooks | paragraph | form-14 | `{data-url=https://example.org/a?b=c&d=e}` | **differs** |
| hooks | paragraph | form-15 | `{style="color: red;"}` | same |
| hooks | paragraph | form-16 | `{ .foo }` | same |
| hooks | paragraph | form-17 | `{.foo-bar_baz}` | same |
| hooks | paragraph | form-18 | `{#an-id}` | same |
| hooks | paragraph | form-19 | `{data-foo=""}` | same |
| hooks | paragraph | form-20 | `{lang=en-US}` | same |
| hooks | paragraph | form-21 | `{}` | same |
| hooks | table | form-00 | `{class="foo bar" id="baz"}` | same |
| hooks | table | form-01 | `{.foo .bar #baz}` | same |
| hooks | table | form-02 | `{class=foo}` | same |
| hooks | table | form-03 | `{.foo data-x="y"}` | same |
| hooks | table | form-04 | `{class=foo,id=bar}` | **differs** |
| hooks | table | form-05 | `{.a foo=bar,baz=qux}` | **differs** |
| hooks | table | form-06 | `{class="foo", id="bar"}` | **differs** |
| hooks | table | form-07 | `{class="foo",id="bar"}` | **differs** |
| hooks | table | form-08 | `{class='foo bar'}` | **differs** |
| hooks | table | form-09 | `{title="say \"hi\""}` | **differs** |
| hooks | table | form-10 | `{data-x=true data-n=3}` | **differs** |
| hooks | table | form-11 | `{data-x=[1,2]}` | **differs** |
| hooks | table | form-12 | `{hidden=hidden}` | same |
| hooks | table | form-13 | `{width=50%}` | **differs** |
| hooks | table | form-14 | `{data-url=https://example.org/a?b=c&d=e}` | **differs** |
| hooks | table | form-15 | `{style="color: red;"}` | same |
| hooks | table | form-16 | `{ .foo }` | same |
| hooks | table | form-17 | `{.foo-bar_baz}` | same |
| hooks | table | form-18 | `{#an-id}` | same |
| hooks | table | form-19 | `{data-foo=""}` | same |
| hooks | table | form-20 | `{lang=en-US}` | same |
| hooks | table | form-21 | `{}` | same |
