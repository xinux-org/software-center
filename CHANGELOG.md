## Unreleased

- other
  -

- features
  -

## [0.5.1] - 2026-12-24

- other
  - [#79](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/79): refactor(nix): migrate to flake-parts
  - [#82](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/82): feat: display error specific status pages
  - [#84](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/84): refactor: remove tracker crate

- features
  - [#69](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/69):
    - feat: improve network error handling
    - feat: check network conditions concurrently to reduce load times
    - feat: react to network changes

## [0.5.0] - 2026-09-30

- features
  - [#65](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/65): feat: implement featured apps carousel on explorer page
  - [#66](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/66): feat: add shortcuts

- other
  - [#70](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/70): single main window

## [0.4.0] - 2026-09-24 (GMT+5)

<!--start release-notes-assistant-->
<!--URL:https://git.oss.uzinfocom.uz/xinux/software-center-->

- features
  - [PR](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/62): <!--number 62 --><!--line 0 --><!--description ZmVhdChwYWNrYWdlLXBhZ2UpOiByZWFjdCB0byBBcHBTdHJlYW0gZGF0YSBjaGFuZ2Vz-->feat(package-page): react to AppStream data changes<!--description-->
  - [PR](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/60): <!--number 60 --><!--line 0 --><!--description ZmVhdDogaW1wbGVtZW50IHNpZGViYXIgd2l0aCBzcGxpdHZpZXc=-->feat: implement sidebar with splitview<!--description-->
  - [PR](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/56): <!--number 56 --><!--line 0 --><!--description ZmVhdDogaW5zdGFsbCBwcmUtY29tbWl0IGhvb2sgYW5kIGVuYWJsZSBydXN0Zm10-->feat: install pre-commit hook and enable rustfmt<!--description-->
  - [PR](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/58): <!--number 58 --><!--line 0 --><!--description ZmVhdDogaW5zdGFsbCBwcmUtY29tbWl0IGhvb2sgYW5kIGVuYWJsZSBydXN0Zm10-->feat: install pre-commit hook and enable rustfmt<!--description-->
- bug fixes
  - [PR](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/63): <!--number 63 --><!--line 0 --><!--description Zml4KHBhY2thZ2UtcGFnZSk6IHVwZGF0ZSBpY29uIGFuZCBzY3JlZW5zaG90IHZhbHVlcyBpbnN0ZWFkIG9mIHJlY3JlYXRpbmc=-->fix(package-page): update icon and screenshot values instead of recreating<!--description-->
- other
  - [PR](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/64): <!--number 64 --><!--line 0 --><!--description dXBkYXRlIHRyYW5zbGF0aW9ucyAmIHJlbGVhc2UgMC40LjA=-->update translations & release 0.4.0<!--description-->
  - [PR](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/59): <!--number 59 --><!--line 0 --><!--description cmVmYWN0b3I6IHJlY3JlYXRlIHBhY2thZ2UgcGFnZSBlYWNoIHRpbWUgaXQgaXMgb3BlbmVk-->refactor: recreate package page each time it is opened<!--description-->
  - [PR](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/55): <!--number 55 --><!--line 0 --><!--description aW5zdGFsbGVkIHBhY2thZ2VzOiBzaGFyZWQgc3RhdGU=-->installed packages: shared state<!--description-->
  - [PR](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/53): <!--number 53 --><!--line 0 --><!--description cmVmYWN0b3I6IG1vdmUgZXhwbG9yZSBwYWdlIHRvIGl0cyBvd24gcGF0aA==-->refactor: move explore page to its own path<!--description-->

<!--end release-notes-assistant-->

```bash
nix run git+https://git.oss.uzinfocom.uz/uzinfocom/pkgs.git#release-notes-assistant -- --forgejo-url https://git.oss.uzinfocom.uz --repository xinux/software-center --token $FTOKEN --storage-location ./CHANGELOG.md release 0.4.0
```

## [0.3.0]

<!--start release-notes-assistant-->
<!--URL:https://git.oss.uzinfocom.uz/xinux/software-center-->

- features
  - [PR](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/52): <!--number 52 --><!--line 0 --><!--description ZmVhdDogYWRkIG1pc3NpbmcgdHJhbnNsYXRpb25z-->feat: add missing translations<!--description-->
  - [PR](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/51): <!--number 51 --><!--line 0 --><!--description ZmVhdChzZWFyY2gpOiBzaG93IGVtcHR5IHN0YXR1cyB3aGVuIG5vIHJlc3VsdHMgZm91bmQ=-->feat(search): show empty status when no results found<!--description-->
  - [PR](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/50): <!--number 50 --><!--line 0 --><!--description ZmVhdDogcmVkZXNpZ24gaW5zdGFsbGVkIHBhY2thZ2VzIHBhZ2U=-->feat: redesign installed packages page<!--description-->
  - [PR](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/44): <!--number 44 --><!--line 0 --><!--description ZmVhdDogcmVkZXNpZ24gcGFja2FnZSBwYWdl-->feat: redesign package page<!--description-->
- other
  - [PR](https://git.oss.uzinfocom.uz/xinux/software-center/pulls/49): <!--number 49 --><!--line 0 --><!--description YWRkIGVudW0tYXNzb2M=-->add enum-assoc<!--description-->

<!--end release-notes-assistant-->

## [0.2.0]

## [0.1.4]

## [0.1.2]
