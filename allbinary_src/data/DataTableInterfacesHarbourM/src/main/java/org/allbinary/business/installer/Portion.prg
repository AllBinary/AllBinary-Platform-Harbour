// Generated Code Do Not Modify
// package org.allbinary.business.installer
#include "hbclass.ch"

CREATE CLASS Portion INHERIT JObject
   VAR f_current
   VAR f_total
   METHOD initFields_Portion()
   METHOD jinit_Portion_1(l_hashMap)
   METHOD getCurrent_0()
   METHOD getTotal_0()
ENDCLASS

CREATE CLASS Portion_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Portion_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Portion_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Portion_jstatics
   RETURN Self

METHOD initFields_Portion() CLASS Portion
   Portion_jcls()
   RETURN Self

    
METHOD jinit_Portion_1(l_hashMap) CLASS Portion
   ::JObject:jinit_JObject_0()
   ::initFields_Portion()
        Self:f_current := l_hashMap:get_1( e"current" )
        Self:f_total := l_hashMap:get_1( e"total" )
   RETURN Self

    
METHOD getCurrent_0() CLASS Portion
        RETURN Self:f_current

    
METHOD getTotal_0() CLASS Portion
        RETURN Self:f_total



