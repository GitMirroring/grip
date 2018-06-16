
####
#### Copyright (C) 2015 - 2018
#### David Pirotte <david at altosw dot be>

#### This file is part of Grip.
#### A Grip of Really Important Procedures.

#### Grip is free software: you can redistribute it and/or modify it
#### under the terms of the GNU General Public License as published by
#### the Free Software Foundation, either version 3 of the License, or
#### (at your option) any later version.

#### Grip is distributed in the hope that it will be useful, but
#### WITHOUT ANY WARRANTY; without even the implied warranty of
#### MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
#### General Public License for more details.

#### You should have received a copy of the GNU General Public License
#### along with Grip.  If not, see <http://www.gnu.org/licenses/>.
####


TESTS = \
	tests/optargs.scm	\
	tests/list.scm		\
	tests/string.scm	\
	tests/queue.scm		\
	tests/store.scm		\
	tests/angle.scm		\
	tests/float.scm		\
	tests/server.scm	\
	tests/xft.scm		\
	tests/utils.scm

TEST_EXTENSIONS = .scm

TESTS_ENVIRONMENT = \
	$(abs_top_builddir)/pre-inst-env		\
	$(GUILE) -L $(abs_top_builddir)/test-suite	\
		 --no-auto-compile

EXTRA_DIST = \
	$(TESTS)
