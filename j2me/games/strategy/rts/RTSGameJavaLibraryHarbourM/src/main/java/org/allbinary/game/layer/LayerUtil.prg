// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS LayerUtil INHERIT JObject
   METHOD initFields_LayerUtil()
   METHOD jinit_LayerUtil_0()
ENDCLASS

CREATE CLASS LayerUtil_jstatics
   VAR f_HASHTABLE INIT e"Hashtable: "
   METHOD jclinit()
   METHOD toString_4(l_hashtable, l_x, l_y, l_z)
ENDCLASS

FUNCTION LayerUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerUtil_jstatics
   RETURN Self

METHOD initFields_LayerUtil() CLASS LayerUtil
   LayerUtil_jcls()
   RETURN Self

METHOD jinit_LayerUtil_0() CLASS LayerUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LayerUtil()
   RETURN Self

    
METHOD toString_4(l_hashtable, l_x, l_y, l_z) CLASS LayerUtil_jstatics
   LOCAL l_commonSeps, l_positionStrings, l_stringBuffer
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_positionStrings := PositionStrings_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( LayerUtil_jcls():f_HASHTABLE )
        l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( l_hashtable ) )
        l_stringBuffer:append_1( l_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_positionStrings:f_X_LABEL )
        l_stringBuffer:appendint_1( l_x )
        l_stringBuffer:append_1( l_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_positionStrings:f_Y_LABEL )
        l_stringBuffer:appendint_1( l_y )
        l_stringBuffer:append_1( l_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_positionStrings:f_Z_LABEL )
        l_stringBuffer:appendint_1( l_z )
        RETURN l_stringBuffer:toString_0()



