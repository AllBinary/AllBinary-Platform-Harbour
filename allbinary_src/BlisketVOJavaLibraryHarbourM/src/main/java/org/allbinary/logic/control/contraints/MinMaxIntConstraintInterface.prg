// Generated Code Do Not Modify
// package org.allbinary.logic.control.contraints
#include "hbclass.ch"

CREATE CLASS MinMaxIntConstraintInterface INHERIT JObject
   MESSAGE jinit_MinMaxIntConstraintInterface_0 METHOD jm1()
   METHOD getMax_0()
   METHOD getMin_0()
   METHOD setMax_1(l_max)
   METHOD setMin_1(l_min)
ENDCLASS

CREATE CLASS MinMaxIntConstraintInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MinMaxIntConstraintInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MinMaxIntConstraintInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MinMaxIntConstraintInterface_jstatics
   RETURN Self

METHOD jm1() CLASS MinMaxIntConstraintInterface
   RETURN Self

    
METHOD getMax_0() CLASS MinMaxIntConstraintInterface
   Break( JR_AbstractMethod( "getMax" ) )
   RETURN NIL

    
METHOD getMin_0() CLASS MinMaxIntConstraintInterface
   Break( JR_AbstractMethod( "getMin" ) )
   RETURN NIL

    
METHOD setMax_1(l_max) CLASS MinMaxIntConstraintInterface
   Break( JR_AbstractMethod( "setMax" ) )
   RETURN NIL

    
METHOD setMin_1(l_min) CLASS MinMaxIntConstraintInterface
   Break( JR_AbstractMethod( "setMin" ) )
   RETURN NIL



