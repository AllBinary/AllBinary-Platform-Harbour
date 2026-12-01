// Generated Code Do Not Modify
// package org.allbinary.game.layer.capital
#include "hbclass.ch"

CREATE CLASS Capital INHERIT JObject
   VAR f_value INIT 0
   METHOD initFields_Capital()
   METHOD jinit_Capital_0()
   METHOD getTotalMoney_0()
   METHOD removeMoney_1(l_points)
   METHOD addMoney_1(l_points)
ENDCLASS

CREATE CLASS Capital_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Capital_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Capital_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Capital_jstatics
   RETURN Self

METHOD initFields_Capital() CLASS Capital
   Capital_jcls()
   RETURN Self

    
METHOD jinit_Capital_0() CLASS Capital
   ::JObject:jinit_JObject_0()
   ::initFields_Capital()
   RETURN Self

    
METHOD getTotalMoney_0() CLASS Capital
        RETURN Self:f_value

    
METHOD removeMoney_1(l_points) CLASS Capital
        Self:f_value := JR_I32( Self:f_value - l_points )
    RETURN NIL

    
METHOD addMoney_1(l_points) CLASS Capital
        Self:f_value := JR_I32( Self:f_value + l_points )
    RETURN NIL



