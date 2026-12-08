3.5.2
=====

* Added binary wheels for Linux with musl 1.2+ on x86-64 and ARM64, and for
  macOS 11 or newer on Intel and Apple Silicon.
* Added CPython 3.15 wheels for Linux, macOS, and 64-bit Windows.
* Updated the Gammu library bundled in binary wheels to 1.45.3.

3.5.1
=====

* Updated the Gammu library bundled in binary wheels to 1.45.1.

3.5.0
=====

* Datetime and time values returned by Gammu are now timezone-aware, using
  fixed UTC offsets. Zero offsets use UTC. Aware inputs preserve their UTC
  offset and wall-clock fields; naive inputs retain a zero offset. Code that
  compares or subtracts returned datetimes with naive datetimes needs to use
  compatible timezone-aware values. Phone backends and file formats may not
  preserve timezone information.
* Fixed memory ownership in configuration handling and memory leaks when SMS
  conversion fails.
* Improved bounds checking for Unicode strings and truncated XPM bitmaps, and
  validation of phonebook photo data.
* Reject out-of-range integers, malformed numeric strings, and invalid SMS
  validity values instead of silently accepting or truncating them.
* Preserve MMS indicator metadata during conversion and reject negative message
  sizes.
* Fixed asynchronous worker cleanup after command errors and preserved the
  original Gammu exceptions.
* Updated the Gammu library bundled in binary wheels to 1.45.0.

3.4.1
=====

* Reject malformed and oversized SMS data instead of silently truncating it.
* Updated the Gammu library bundled in binary wheels to 1.44.1.

3.4.0
=====

* Added support for Gammu 1.44.0.
* Fixed validation when activating configuration sections.
* Improved SMS conversion error handling.

3.3.0
=====

* Added Linux binary wheels for 64-bit x86 and ARM systems.

3.2.6
=====

* Avoid exiting Python on SMSD error.
* Dropped compatibility with older Gammu releases.
* Code and packaging cleanups.
* Reject unsafe Gammu execution from callbacks.

3.2.5
=====

* Compatibility with Python 3.11-3.14.
* Dropped support for Python 3.6-3.9.
* Modernized build system.
* Binary wheels are now provided only for 64-bit Windows.
* Fixed depreciation warnings while compiling.
* Safer decoding of Unicode strings.
* Corrected NetworkName return value.

3.2.4
=====

* Compatibility with Python 3.10.

3.2.3
=====

* Fixed uninitialized memory usage in DeleteSMS.

3.2.2
=====

* Fixed metadata in published wheels.
* Avoid using some of deprecated Python APIs.

3.2.1
=====

* Reintroduced 32-bit wheels for Windows.

3.2
===

* Add support for polling on the async worker
* Utilize CI on GitHub
* Modernize codebase using pyupgrade, isort and black

3.1
===

* Fix an issue where the gammu worker thread could be brought down if a callback throws an exception

3.0
===

* Add support for asyncio in the gammu worker
* Dropped support for Python 2.
* Windows binaries built with Gammu 1.41.0.

2.12
====

* Windows binaries built with Gammu 1.40.0.

2.11
====

* Add support for the USSD in SMSD.
* Python 2.7 binaries available for Windows.

2.10
====

* Testsuite compatibility with Gammu 1.38.5.

2.9
===

* Fixed compilation under Windows.

2.8
===

* Make parameters to CancelCall and AnswerCall optional.
* Added support for UTF-16 Unicode chars (emojis).

2.7
===

* Needs Gammu >= 1.37.90 due to API changes.

2.6
===

* Fixed error when creating new contact.
* Fixed possible testsuite errors.

2.5
===

* Compatibility with Gammu >= 1.36.7

2.4
===

* Fixed possible crash when initializing SMSD with invalid parameters.
* Fixed crash on handling diverts on certain architectures.

2.3
===

* License changed tp GPL version 2 or later.
* Documentation improvements.

2.2
===

* Documentation improvements.
* Code cleanups.

2.1
===

* Include data required for tests in tarball.
* Include NEWS.rst in tarball.
* Fixed possible crash when changing debug file.
* Fixed various errors found by coverity.

2.0
===

* Separate Python module.
* Compiles using distutils.
* Support Python 3.
