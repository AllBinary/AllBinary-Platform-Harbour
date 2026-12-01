// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS BasicColorArrayIndexer INHERIT JObject
   VAR f_basicColorArray
   VAR f_circularIndexUtil
   METHOD initFields_BasicColorArrayIndexer()
   METHOD jinit_BasicColorArrayIndexer_1(l_basicColorArray)
   METHOD next_0()
   METHOD get_0()
   METHOD getBasicColorArray_0()
ENDCLASS

CREATE CLASS BasicColorArrayIndexer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicColorArrayIndexer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicColorArrayIndexer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicColorArrayIndexer_jstatics
   RETURN Self

METHOD initFields_BasicColorArrayIndexer() CLASS BasicColorArrayIndexer
   BasicColorArrayIndexer_jcls()
   RETURN Self

    
METHOD jinit_BasicColorArrayIndexer_1(l_basicColorArray) CLASS BasicColorArrayIndexer
   ::JObject:jinit_JObject_0()
   ::initFields_BasicColorArrayIndexer()
        Self:f_basicColorArray := l_basicColorArray
        Self:f_circularIndexUtil := CircularIndexUtil_jcls():createInstance_1( Len( Self:f_basicColorArray ) )
   RETURN Self

    
METHOD next_0() CLASS BasicColorArrayIndexer
        Self:f_circularIndexUtil:next_0()
    RETURN NIL

    
METHOD get_0() CLASS BasicColorArrayIndexer
        RETURN Self:f_basicColorArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]

    
METHOD getBasicColorArray_0() CLASS BasicColorArrayIndexer
        RETURN Self:f_basicColorArray



