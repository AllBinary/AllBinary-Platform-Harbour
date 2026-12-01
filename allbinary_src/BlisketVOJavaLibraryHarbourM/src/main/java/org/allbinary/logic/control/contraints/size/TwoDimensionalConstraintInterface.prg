// Generated Code Do Not Modify
// package org.allbinary.logic.control.contraints.size
#include "hbclass.ch"

CREATE CLASS TwoDimensionalConstraintInterface INHERIT JObject
   MESSAGE jinit_TwoDimensionalConstraintInterface_0 METHOD jm1()
   METHOD getHeight_0()
   METHOD getWidth_0()
   METHOD setHeight_1(l_heightSizeConstraintInterface)
   METHOD setWidth_1(l_widthSizeConstraintInterface)
ENDCLASS

CREATE CLASS TwoDimensionalConstraintInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TwoDimensionalConstraintInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TwoDimensionalConstraintInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TwoDimensionalConstraintInterface_jstatics
   RETURN Self

METHOD jm1() CLASS TwoDimensionalConstraintInterface
   RETURN Self

    
METHOD getHeight_0() CLASS TwoDimensionalConstraintInterface
   Break( JR_AbstractMethod( "getHeight" ) )
   RETURN NIL

    
METHOD getWidth_0() CLASS TwoDimensionalConstraintInterface
   Break( JR_AbstractMethod( "getWidth" ) )
   RETURN NIL

    
METHOD setHeight_1(l_heightSizeConstraintInterface) CLASS TwoDimensionalConstraintInterface
   Break( JR_AbstractMethod( "setHeight" ) )
   RETURN NIL

    
METHOD setWidth_1(l_widthSizeConstraintInterface) CLASS TwoDimensionalConstraintInterface
   Break( JR_AbstractMethod( "setWidth" ) )
   RETURN NIL



