// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS AllBinaryCustomDisplayable INHERIT JObject
   MESSAGE initFields_AllBinaryCustomDisplayable METHOD jm1()
   METHOD jinit_AllBinaryCustomDisplayable_0()
   METHOD setTitle_1(l_title)
ENDCLASS

CREATE CLASS AllBinaryCustomDisplayable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryCustomDisplayable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryCustomDisplayable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryCustomDisplayable_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryCustomDisplayable
   AllBinaryCustomDisplayable_jcls()
   RETURN Self

METHOD jinit_AllBinaryCustomDisplayable_0() CLASS AllBinaryCustomDisplayable
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinaryCustomDisplayable()
   RETURN Self

    
METHOD setTitle_1(l_title) CLASS AllBinaryCustomDisplayable
    RETURN NIL



