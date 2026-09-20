<!-- SPDX-License-Identifier: LGPL-3.0-or-later -->
# com_engine for Nelson

Component Object Model (COM) / ActiveX **client** interface for the
[Nelson](https://nelson-lang.github.io/nelson-website/) language.

`com_engine` lets Nelson create and drive COM/ActiveX automation servers
(Excel, Word, Outlook, Internet Explorer, Windows Media Player, the XML DOM,
ADODB, SAPI voices, VBScript, ...), read and write their properties, invoke
their methods and release them deterministically.

It is a builtin (native) external module: install it with the Nelson module
manager (`nmm`). A prebuilt gateway ships in the package, so no compiler is
needed to install it.

> **Windows only.** COM/ActiveX ships with the Windows SDK; the module builds
> and loads on Windows (`win64`, `woa64`) only. On other platforms it is a
> no-op (the loader does nothing).

## Features

- **Create / connect to servers**: `actxserver`, `actxGetRunningServer`.
- **Discover components**: `actxcontrollist`, `actxserverlist`.
- **Drive an object**: `get`, `set`, `invoke`, `methods`, `fieldnames`,
  `ismethod`, `isprop`, `class`, `isvalid`, `delete`, and `iscom` to test a
  value.
- **Excel helpers** (Excel automation): `COM_xlsread`, `COM_xlswrite`,
  `COM_xlsfinfo`, `COM_xlsformat`.

## Requirements

- Nelson `>= 2.0.0`.
- Windows (`win64` or `woa64`). No third-party runtime dependency; COM is part
  of the operating system.
- To automate a given application (Excel, Word, ...), that application / COM
  component must be installed on the machine.

## Install

With a package file:

```matlab
nmm('install', 'com_engine-win64-1.0.0.nmz');
nmm('load', 'com_engine');
```

Or, for a local clone, load it directly:

```matlab
run([<path-to-com_engine>, '/builder.m']);
run([<path-to-com_engine>, '/loader.m']);
```

## Usage

Read an XML file through the system XML DOM automation server:

```matlab
xmlDoc = actxserver('Microsoft.XMLDOM');
set(xmlDoc, 'async', false);
invoke(xmlDoc, 'load', [modulepath('com_engine'), '/examples/TheSimpsons.xml']);
root = get(xmlDoc, 'documentElement');
names = invoke(root, 'getElementsByTagName', 'name');
for i = 0:double(get(names, 'length')) - 1
  disp(get(get(names, 'item', i), 'text'));
end
delete(root);
delete(xmlDoc);
```

Read a spreadsheet with the Excel helper:

```matlab
[numericData, textData, rawData] = COM_xlsread('data.xlsx');
```

More runnable examples are in the `examples/` directory (`COM_excel`,
`COM_rw_word`, `COM_outlook`, `COM_ADODB`, `COM_spvoice`, ...).

## Build from source

The package ships a prebuilt gateway, so building is only needed when working
from the sources. `builder.m` compiles the native gateway in place using
Nelson's own `dynamic_link` build helpers (`dlgeneratemake` + `dlmake`); it
needs a C/C++ toolchain and `cmake`, and a Nelson tree providing the SDK
headers and import libraries.

```matlab
run('builder.m');   % regenerates loader.m + help and builds builtin/libnlsCom_engine_builtin
```

## Tests

On Windows, with the module loaded:

```matlab
test_run('com_engine');
```

Some tests require a specific application (for example Excel) and are skipped
when it is not available.

## License

`com_engine` is released under the GNU Lesser General Public License v3.0 or
later (`LGPL-3.0-or-later`). See [LICENSE](LICENSE).
