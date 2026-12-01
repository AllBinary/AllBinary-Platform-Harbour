// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.game
#include "hbclass.ch"

CREATE CLASS MagicGameObject INHERIT MeteredGameObject
   VAR f_MP_LABEL
   METHOD initFields_MagicGameObject()
   METHOD jifaces()
   METHOD jinit_MagicGameObject_4(l_bufferedImage, l_minX, l_maxX, l_y)
   METHOD toString_0()
ENDCLASS

CREATE CLASS MagicGameObject_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MagicGameObject_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MagicGameObject_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MagicGameObject_jstatics
   RETURN Self

METHOD initFields_MagicGameObject() CLASS MagicGameObject
   MagicGameObject_jcls()
    ::f_MP_LABEL := e"MP:"
   RETURN Self

METHOD jifaces() CLASS MagicGameObject
   RETURN " MagicGameObjectInterface " + ::MeteredGameObject:jifaces()

    
METHOD jinit_MagicGameObject_4(l_bufferedImage, l_minX, l_maxX, l_y) CLASS MagicGameObject
        ::MeteredGameObject:jinit_MeteredGameObject_4( l_bufferedImage, l_minX, l_maxX, l_y )
        ::initFields_MagicGameObject()
   RETURN Self

    
METHOD toString_0() CLASS MagicGameObject
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
        l_stringBuffer:append_1( Self:f_MP_LABEL )
        l_stringBuffer:append_1( ::MeteredGameObject:toString_0() )
        RETURN l_stringBuffer:toString_0()



