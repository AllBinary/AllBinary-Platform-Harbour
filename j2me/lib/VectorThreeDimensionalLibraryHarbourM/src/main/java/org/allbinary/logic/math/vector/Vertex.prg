// Generated Code Do Not Modify
// package org.allbinary.logic.math.vector
#include "hbclass.ch"

CREATE CLASS Vertex INHERIT JObject
   VAR f_x
   VAR f_y
   VAR f_z
   METHOD initFields_Vertex()
   METHOD jinit_Vertex_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS Vertex_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Vertex_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Vertex_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Vertex_jstatics
   RETURN Self

METHOD initFields_Vertex() CLASS Vertex
   Vertex_jcls()
    ::f_x := BasicDecimal():jinit_BasicDecimal_1( 0 )
    ::f_y := BasicDecimal():jinit_BasicDecimal_1( 0 )
    ::f_z := BasicDecimal():jinit_BasicDecimal_1( 0 )
   RETURN Self

    
METHOD jinit_Vertex_0() CLASS Vertex
   ::JObject:jinit_JObject_0()
   ::initFields_Vertex()
   RETURN Self

    
METHOD toString_0() CLASS Vertex
   LOCAL l_stringBuffer, l_positionStrings
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_positionStrings := PositionStrings_jcls():getInstance_0()
        l_stringBuffer:append_1( l_positionStrings:f_X_LABEL )
        l_stringBuffer:append_1( Self:f_x:toString_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_stringBuffer:append_1( l_positionStrings:f_Y_LABEL )
        l_stringBuffer:append_1( Self:f_y:toString_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_stringBuffer:append_1( l_positionStrings:f_Z_LABEL )
        l_stringBuffer:append_1( Self:f_z:toString_0() )
        RETURN l_stringBuffer:toString_0()



