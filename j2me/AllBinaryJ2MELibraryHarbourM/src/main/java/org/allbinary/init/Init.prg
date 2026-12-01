// Generated Code Do Not Modify
// package org.allbinary.init
#include "hbclass.ch"

CREATE CLASS Init INHERIT JObject
   VAR f_commonStrings
   METHOD initFields_Init()
   METHOD jifaces()
   METHOD jinit_Init_0()
   METHOD init_0()
ENDCLASS

CREATE CLASS Init_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Init_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Init_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Init_jstatics
   RETURN Self

METHOD initFields_Init() CLASS Init
   Init_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS Init
   RETURN " InitInterface " + ::JObject:jifaces()

METHOD jinit_Init_0() CLASS Init
   ::JObject:jinit_JObject_0()
   ::initFields_Init()
   RETURN Self

    
METHOD init_0() CLASS Init
    RETURN NIL



