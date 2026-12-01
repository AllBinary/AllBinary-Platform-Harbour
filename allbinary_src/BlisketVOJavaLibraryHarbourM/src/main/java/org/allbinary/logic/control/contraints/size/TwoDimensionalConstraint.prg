// Generated Code Do Not Modify
// package org.allbinary.logic.control.contraints.size
#include "hbclass.ch"

CREATE CLASS TwoDimensionalConstraint INHERIT JObject
   VAR f_widthSizeConstraintInterface
   VAR f_heightSizeConstraintInterface
   METHOD initFields_TwoDimensionalConstraint()
   METHOD jifaces()
   METHOD jinit_TwoDimensionalConstraint_1(l_node)
   METHOD getHeight_0()
   METHOD getWidth_0()
   METHOD setHeight_1(l_heightSizeConstraintInterface)
   METHOD setWidth_1(l_widthSizeConstraintInterface)
ENDCLASS

CREATE CLASS TwoDimensionalConstraint_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TwoDimensionalConstraint_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TwoDimensionalConstraint_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TwoDimensionalConstraint_jstatics
   RETURN Self

METHOD initFields_TwoDimensionalConstraint() CLASS TwoDimensionalConstraint
   TwoDimensionalConstraint_jcls()
   RETURN Self

METHOD jifaces() CLASS TwoDimensionalConstraint
   RETURN " TwoDimensionalConstraintInterface " + ::JObject:jifaces()

    
METHOD jinit_TwoDimensionalConstraint_1(l_node) CLASS TwoDimensionalConstraint
   ::JObject:jinit_JObject_0()
   ::initFields_TwoDimensionalConstraint()
   RETURN Self

    
METHOD getHeight_0() CLASS TwoDimensionalConstraint
        RETURN Self:f_heightSizeConstraintInterface

    
METHOD getWidth_0() CLASS TwoDimensionalConstraint
        RETURN Self:f_widthSizeConstraintInterface

    
METHOD setHeight_1(l_heightSizeConstraintInterface) CLASS TwoDimensionalConstraint
        Self:f_heightSizeConstraintInterface := l_heightSizeConstraintInterface
    RETURN NIL

    
METHOD setWidth_1(l_widthSizeConstraintInterface) CLASS TwoDimensionalConstraint
        Self:f_widthSizeConstraintInterface := l_widthSizeConstraintInterface
    RETURN NIL



