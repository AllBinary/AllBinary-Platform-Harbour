// Generated Code Do Not Modify
// package org.allbinary.game.layer.capital
#include "hbclass.ch"

CREATE CLASS HudCapital INHERIT Capital
   VAR f_capitalGraphic
   METHOD initFields_HudCapital()
   METHOD jinit_HudCapital_1(l_moneyGraphic)
   METHOD removeMoney_1(l_points)
   METHOD getTotalMoney_0()
   METHOD addMoney_1(l_points)
ENDCLASS

CREATE CLASS HudCapital_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HudCapital_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HudCapital_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HudCapital_jstatics
   RETURN Self

METHOD initFields_HudCapital() CLASS HudCapital
   HudCapital_jcls()
   RETURN Self

    
METHOD jinit_HudCapital_1(l_moneyGraphic) CLASS HudCapital
   ::Capital:jinit_Capital_0()
   ::initFields_HudCapital()
        Self:f_capitalGraphic := l_moneyGraphic
   RETURN Self

    
METHOD removeMoney_1(l_points) CLASS HudCapital
        ::Capital:removeMoney_1( l_points )
        Self:f_capitalGraphic:reduce_1( l_points )
    RETURN NIL

    
METHOD getTotalMoney_0() CLASS HudCapital
        RETURN Self:f_capitalGraphic:get_0()

    
METHOD addMoney_1(l_points) CLASS HudCapital
        ::Capital:addMoney_1( l_points )
        Self:f_capitalGraphic:add_1( l_points )
    RETURN NIL



