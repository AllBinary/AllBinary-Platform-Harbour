// Generated Code Do Not Modify
// package org.allbinary.logic.control.contraints
#include "hbclass.ch"

CREATE CLASS MinMaxDoubleConstraintInterface INHERIT JObject
   MESSAGE jinit_MinMaxDoubleConstraintInterface_0 METHOD jm1()
   METHOD getMax_0()
   METHOD getMin_0()
   METHOD setMax_1(l_max)
   METHOD setMin_1(l_min)
ENDCLASS

CREATE CLASS MinMaxDoubleConstraintInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MinMaxDoubleConstraintInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MinMaxDoubleConstraintInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MinMaxDoubleConstraintInterface_jstatics
   RETURN Self

METHOD jm1() CLASS MinMaxDoubleConstraintInterface
   RETURN Self

    
METHOD getMax_0() CLASS MinMaxDoubleConstraintInterface
   Break( JR_AbstractMethod( "getMax" ) )
   RETURN NIL

    
METHOD getMin_0() CLASS MinMaxDoubleConstraintInterface
   Break( JR_AbstractMethod( "getMin" ) )
   RETURN NIL

    
METHOD setMax_1(l_max) CLASS MinMaxDoubleConstraintInterface
   Break( JR_AbstractMethod( "setMax" ) )
   RETURN NIL

    
METHOD setMin_1(l_min) CLASS MinMaxDoubleConstraintInterface
   Break( JR_AbstractMethod( "setMin" ) )
   RETURN NIL



