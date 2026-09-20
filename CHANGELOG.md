# Changelog

All notable changes to the `com_engine` module are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-09-20

First release of `com_engine` as a standalone external module for Nelson, split
out of the Nelson core tree and packaged for the module manager (`nmm`). Windows
only (`win64`, `woa64`); a prebuilt native gateway ships in the package, so no
compiler is required to install it.

### Added

- COM/ActiveX automation server creation and connection: `actxserver`,
  `actxGetRunningServer`.
- Component discovery: `actxcontrollist`, `actxserverlist`.
- COM object interaction: `get`, `set`, `invoke`, `methods`, `fieldnames`,
  `ismethod`, `isprop`, `class`, `isvalid`, `delete`, and `iscom`.
- Excel automation helpers: `COM_xlsread`, `COM_xlswrite`, `COM_xlsfinfo`,
  `COM_xlsformat`.
- Runnable examples (Excel, Word, Outlook, Internet Explorer, Windows Media
  Player, XML DOM, ADODB, SAPI voice, VBScript) and English/French help.

### Notes

- Requires Nelson `>= 2.0.0`. COM/ActiveX is provided by the operating system;
  automating a given application requires that application to be installed.
- On non-Windows platforms the module loads to a no-op.
