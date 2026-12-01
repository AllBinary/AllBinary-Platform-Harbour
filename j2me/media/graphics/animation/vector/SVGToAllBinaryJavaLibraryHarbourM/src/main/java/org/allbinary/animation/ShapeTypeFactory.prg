// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS ShapeTypeFactory INHERIT JObject
   VAR f_KEY_LINE
   VAR f_KEY_CIRCLE
   VAR f_KEY_RECTANGLE
   VAR f_KEY_RECT
   VAR f_LINE
   VAR f_CIRCLE
   VAR f_RECTANGLE
   METHOD initFields_ShapeTypeFactory()
   METHOD jinit_ShapeTypeFactory_0()
ENDCLASS

CREATE CLASS ShapeTypeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ShapeTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShapeTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShapeTypeFactory_jstatics
    ::f_instance := ShapeTypeFactory():jinit_ShapeTypeFactory_0()
   RETURN Self

METHOD initFields_ShapeTypeFactory() CLASS ShapeTypeFactory
   ShapeTypeFactory_jcls()
    ::f_KEY_LINE := e"line"
    ::f_KEY_CIRCLE := e"circle"
    ::f_KEY_RECTANGLE := e"rectangle"
    ::f_KEY_RECT := e"rect"
   RETURN Self

    
METHOD getInstance_0() CLASS ShapeTypeFactory_jstatics
        RETURN ShapeTypeFactory_jcls():f_instance

    
METHOD jinit_ShapeTypeFactory_0() CLASS ShapeTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ShapeTypeFactory()
        Self:f_LINE := ShapeType():jinit_ShapeType_1( Self:f_KEY_LINE )
        Self:f_CIRCLE := ShapeType():jinit_ShapeType_1( Self:f_KEY_CIRCLE )
        Self:f_RECTANGLE := ShapeType():jinit_ShapeType_1( Self:f_KEY_RECTANGLE )
   RETURN Self



