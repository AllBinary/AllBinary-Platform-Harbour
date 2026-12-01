// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS FormUtil INHERIT JObject
   METHOD initFields_FormUtil()
   METHOD jinit_FormUtil_0()
   METHOD createFormRectangle_0()
ENDCLASS

CREATE CLASS FormUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FormUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FormUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FormUtil_jstatics
    ::f_instance := FormUtil():jinit_FormUtil_0()
   RETURN Self

METHOD initFields_FormUtil() CLASS FormUtil
   FormUtil_jcls()
   RETURN Self

METHOD jinit_FormUtil_0() CLASS FormUtil
   ::JObject:jinit_JObject_0()
   ::initFields_FormUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS FormUtil_jstatics
        RETURN FormUtil_jcls():f_instance

    
METHOD createFormRectangle_0() CLASS FormUtil
   LOCAL l_displayInfo, l_pointFactory, l_rectangle
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        l_pointFactory := PointFactory_jcls():getInstance_0()
        l_rectangle := Rectangle():jinit_Rectangle_3( l_pointFactory:createXY_2( 30, 10 ), JR_I32( l_displayInfo:getLastWidth_0() - 30 ), JR_I32( l_displayInfo:getLastHeight_0() - 35 ) )
        RETURN l_rectangle



