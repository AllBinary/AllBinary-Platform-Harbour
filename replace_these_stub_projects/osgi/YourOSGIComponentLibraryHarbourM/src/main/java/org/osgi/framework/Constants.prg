// Generated Code Do Not Modify
// package org.osgi.framework
#include "hbclass.ch"

CREATE CLASS Constants INHERIT JObject
   METHOD jinit_Constants_0()
ENDCLASS

CREATE CLASS Constants_jstatics
   VAR f_BUNDLE_SYMBOLICNAME
   METHOD jclinit()
ENDCLASS

FUNCTION Constants_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Constants_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Constants_jstatics
    ::f_BUNDLE_SYMBOLICNAME := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

METHOD jinit_Constants_0() CLASS Constants
   RETURN Self



