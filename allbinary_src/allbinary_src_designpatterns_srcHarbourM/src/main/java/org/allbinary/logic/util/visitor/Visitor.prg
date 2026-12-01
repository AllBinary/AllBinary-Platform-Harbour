// Generated Code Do Not Modify
// package org.allbinary.logic.util.visitor
#include "hbclass.ch"

CREATE CLASS Visitor INHERIT JObject
   VAR f_nullUtil
   METHOD initFields_Visitor()
   METHOD jifaces()
   METHOD jinit_Visitor_0()
   METHOD visit_1(l_anyType)
ENDCLASS

CREATE CLASS Visitor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION Visitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Visitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Visitor_jstatics
    ::f_instance := Visitor():jinit_Visitor_0()
   RETURN Self

METHOD initFields_Visitor() CLASS Visitor
   Visitor_jcls()
    ::f_nullUtil := NullUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS Visitor
   RETURN " VisitorInterface " + ::JObject:jifaces()

METHOD jinit_Visitor_0() CLASS Visitor
   ::JObject:jinit_JObject_0()
   ::initFields_Visitor()
   RETURN Self

    
METHOD visit_1(l_anyType) CLASS Visitor
        RETURN Self:f_nullUtil:f_NULL_OBJECT

    
METHOD getInstance_0() CLASS Visitor_jstatics
        RETURN Visitor_jcls():f_instance



