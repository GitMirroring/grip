
####
#### Copyright (C) 2011 - 2018
#### David Pirotte <david at altosw dot be>

#### This file is part of Grip.
#### A Grip of Really Important Procedures.

#### Grip is free software: you can redistribute it and/or modify it
#### under the terms of the GNU General Public License as published by
#### the Free Software Foundation, either version 3 of the License, or
#### (at your option) any later version.

#### Grip is distributed in the hope that it will be useful WARRANTY;
#### without even the implied warranty of MERCHANTABILITY or FITNESS FOR
#### A PARTICULAR PURPOSE.  See the GNU General Public License for more
#### details.

#### You should have received a copy of the GNU General Public License
#### along with Grip.  If not, see <http://www.gnu.org/licenses/>.
####


# AUTOMAKE_OPTIONS = gnu

info_TEXINFOS = grip.texi

DOC_CSS = \
	$(wildcard css/*)

grip_TEXINFOS =		\
  version.texi		\
  variables.texi	\
  preface.texi     	\
  introduction.texi	\
  using-grip.texi	\
  api-module.texi	\
  api-goops.texi	\
  api-optargs.texi	\
  api-list.texi		\
  api-string.texi	\
  api-iter.texi		\
  api-queue.texi	\
  api-store.texi	\
  api-angle.texi	\
  api-float.texi	\
  api-server.texi	\
  api-xft.texi		\
  api-utils.texi	\
  api.texi		\
  indices.texi		\
  fdl.texi		\
  $(DOC_CSS)


nobase_doc_DATA = \
	$(DOC_IMAGES)	\
	$(DOC_CSS)

EXTRA_DIST = \
	$(DOC_CSS)

AM_MAKEINFOHTMLFLAGS = --css-ref=../css/manual.css
