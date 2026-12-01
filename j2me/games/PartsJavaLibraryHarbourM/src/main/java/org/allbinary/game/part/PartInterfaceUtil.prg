// Generated Code Do Not Modify
// package org.allbinary.game.part
#include "hbclass.ch"

CREATE CLASS PartInterfaceUtil INHERIT JObject
   METHOD initFields_PartInterfaceUtil()
   METHOD jinit_PartInterfaceUtil_0()
ENDCLASS

CREATE CLASS PartInterfaceUtil_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getZeroArray_0()
ENDCLASS

FUNCTION PartInterfaceUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PartInterfaceUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PartInterfaceUtil_jstatics
    ::f_SINGLETON := JR_NewArray( 0, NIL )
   RETURN Self

METHOD initFields_PartInterfaceUtil() CLASS PartInterfaceUtil
   PartInterfaceUtil_jcls()
   RETURN Self

METHOD jinit_PartInterfaceUtil_0() CLASS PartInterfaceUtil
   ::JObject:jinit_JObject_0()
   ::initFields_PartInterfaceUtil()
   RETURN Self

    
METHOD getZeroArray_0() CLASS PartInterfaceUtil_jstatics
        RETURN PartInterfaceUtil_jcls():f_SINGLETON



