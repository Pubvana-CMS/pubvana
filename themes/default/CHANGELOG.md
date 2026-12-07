# Changelog

All notable changes to the Default theme will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/),
and this project adheres to [Semantic Versioning](https://semver.org/).

## [1.4.38] - 2026-12-07

### Changed
- The active page link in pagination carries `aria-current="page"`, so assistive technology announces the current page.

## [1.4.37] - 2026-11-27

### Added
- Posts show an "Updated" date when it differs from the published date. Pages show an "Updated" date when one is set.

## [1.4.36] - 2026-11-09

### Removed
- The username field on the registration form. Shield derives the username from the
  email address and ignores a posted one.

## [1.4.35] - 2026-11-07

### Added
- The public profile edit page shows tabs. Profile and Security are core, and plugins add more with `profile.tab`.
- The Security tab holds the email and password forms and the list of signed-in devices.

## [1.4.34] - 2026-10-23

### Added

- `provides.blocks` in `pubvana.json`. The list is empty in this theme, ready for themes that ship their own blocks.

## [1.4.33] - 2026-10-17

### Added
- A skip link to `#main`, and `id="main"` with `tabindex="-1"` on the content element.
- A screen-reader-only `h1` on the homepage.

### Changed
- Contrast and focus colours are measured against the surface they sit on.
- The sidebar is an `aside` landmark. The navbar and pagination are labelled `nav` landmarks.
- Form input borders measure 4.54:1.

### Fixed
- The hero title was an `h1`, so a page with the hero had two top-level headings.
- The mobile navbar toggler had no label or `aria-expanded`.

## [1.4.32] - 2026-10-14

### Added
- An All Pages choice for Show Sidebar On.
- Sign-in options from auth plugins (social login, SSO) on the login page.

### Changed
- Blog Layout is now Sidebar Location, and Nowhere is now None.
- The theme icon is now `img/icon.png`.

### Fixed
- Post and page cover images filled the whole column at full size.
## [1.4.31] - 2026-10-07

### Fixed
- The Search block override ignored its Form Action URL, Label, Placeholder, and Button Text options.
- The Search block override had a fixed input id, so two blocks on one page collided.
- The search results page did not print the contributing sources.

## [1.4.30] - 2026-10-07

### Added
- Job title and employer on the Author Card and the profile page.

### Fixed
- The Author Card showed no avatar.
- The Author Card printed its heading on a page with no author.
- The Author Card and the profile page showed the account username.
- The Author Card had no social links.

## [1.4.29] - 2026-10-06

### Fixed
- The Text and HTML block overrides dropped a title or content of "0".

## [1.4.28] - 2026-10-06

### Fixed
- The comment thread template used arithmetic in a class name, which the template engine rejects.
- Comment threads did not render.

## [1.4.27] - 2026-10-05

### Fixed
- The page list had no marker where page numbers were skipped.

## [1.4.26] - 2026-10-04

### Added
- Theme overrides for every plugin block: Blog Archive and Related Posts, Comments Recent Comments, Forms, Profiles Author Card, Search, Social Links, and AI Assistant Fact Check Summary.
- Theme override for the Comments public thread at `pubvana/comments/comments.tpl`.

### Removed
- `partials/comments.tpl`, which nothing included. The Comments plugin resolves its thread through `pubvana/comments/comments.tpl`.

## [1.4.25] - 2026-09-29

### Changed
- `after-content` moved out of the page templates and into the layout.
- Comments partial restored under `partials/`.

## [1.4.24] - 2026-09-28

### Fixed
- Author lookups use the Profiles plugin instead of instantiating its model directly.
- Profile pages no longer leaks the username.

## [1.4.23] - 2026-09-27

### Added
- Force password reset is enforced sitewide, and the reset page offers "Sign out instead".

## [1.4.22] - 2026-09-26

### Changed
- The comments partial moved out of the theme.

## [1.4.21] - 2026-09-24

### Changed
- Theme and update version requirements read from the store.

## [1.4.20] - 2026-09-21

### Fixed
- The sidebar shows only where the Show Sidebar On option says it should.

## [1.4.19] - 2026-09-20

### Added
- Search results show the score and the best possible score.

### Changed
- Store integration updated.

## [1.4.18] - 2026-09-19

### Added
- 404 pages render in the active theme.
- Text block template.

### Changed
- Block templates load from `public/blocks/`, in this order: app override, theme override, plugin default.

## [1.4.17] - 2026-09-14

### Added
- Author Card block template.

## [1.4.16] - 2026-09-13

### Fixed
- Theme override path.
- A `javascript:` URL can no longer be stored through the profile editor.

### Changed
- Block templates moved under their plugin's `public/blocks/` path.

## [1.4.15] - 2026-09-12

### Changed
- Public page templates restructured under `pubvana/`, one folder per plugin.

## [1.4.14] - 2026-09-09

### Added
- Trust client integrated into themes.

## [1.4.13] - 2026-09-07

### Added
- Flash messages on the public side, with an alerts partial.
- Shield login and theme override views.
- Default page and blog post seed data.

### Fixed
- Theme override path.

## [1.4.12] - 2026-09-05

### Added
- Plugin asset CSS resolution with theme override, and `footer_scripts` output.
- Region calls simplified to a single `{% region name %}` call.

### Changed
- The theme serves as the template example for theme builders, with comments throughout.

## [1.4.12] - 2026-08-30

### Added
- Port from Pubvana v2: Bootstrap 5 on the Bootswatch Flatly palette, with a navbar, optional hero, breadcrumbs, a sidebar region, a multi-column footer, and full-page templates for every public content type.


