// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS AllBinaryCustomScreen INHERIT AllBinaryCustomDisplayable
   METHOD initFields_AllBinaryCustomScreen()
   METHOD jinit_AllBinaryCustomScreen_0()
ENDCLASS

CREATE CLASS AllBinaryCustomScreen_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryCustomScreen_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryCustomScreen_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryCustomScreen_jstatics
   RETURN Self

METHOD initFields_AllBinaryCustomScreen() CLASS AllBinaryCustomScreen
   AllBinaryCustomScreen_jcls()
   RETURN Self

METHOD jinit_AllBinaryCustomScreen_0() CLASS AllBinaryCustomScreen
   ::AllBinaryCustomDisplayable:jinit_AllBinaryCustomDisplayable_0()
   ::initFields_AllBinaryCustomScreen()
   RETURN Self



