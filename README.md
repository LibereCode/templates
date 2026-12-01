# TEMPLATE README

```markdown
<!-- NOTE:
    This `codeblock.md` is just description of this dir's (_Templates_) content
-->

- _\*.xyz_ => Templates for different files._xyz_ (mostly script/code)
- _LICENSE/\*_ => LICENSEs' i commonly use.
- _edit.conf/\*_ => contains both _notHidden.conf_ and _.hidden.conf_ project
  config files (EX: _pyproject.toml_ and _.editorconfi_)
- _projects/\*\*_ => Contains _dirs_ of project specific init config
```

## TOC

- [ABOUT](#about)
- [README snippets](#readme-snippets)
- [TODO](#todo)
- [Credits](#credits)
- [Licenses](#licenses)

## ABOUT

Stuff about the project

See also [reference-example]

Also for links:

- internal header-link [toc]
- header in another file:
  - Via reference: [another-file-header]
  - [direct link](projects/Project_Structure/README.md#introduction)

## README snippets

```markdown
**NEED TO FIX THE COMMENTS TO USE**

< !-- markdownlint-disable start -->
**markdownlint** disabled
< !-- markdownlint-disable end -->
**markdownlint** enabled

< !-- vale off -->
**vale** disabled
< !-- vale on -->
**vale** enabled
```

```markdown
<!-- vale off -->

`vale` is diabled between the comments

<!-- vale on -->
```

## TODO

- [ ] Stuff to do.
  - more stuff
    extend point

## Credits

- [foo-bar] for authoring [./bar.xyz]

## Licenses

The project is licensed under the **FooBar**-license.
See a copy of the [LICENSE].

## References

[reference-example]: https://example.com 'Just a example'
[toc]: #toc
[another-file-header]: projects/Project_Structure/README.md#introduction
[foo-bar]: https://github.com/foo/bar 'Another example'
[LICENSE]: ./LICENSE/EUPL.LICENSE
