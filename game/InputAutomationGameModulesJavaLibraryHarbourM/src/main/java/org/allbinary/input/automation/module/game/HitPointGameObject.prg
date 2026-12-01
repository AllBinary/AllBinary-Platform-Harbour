// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.game
#include "hbclass.ch"

CREATE CLASS HitPointGameObject INHERIT MeteredGameObject
   VAR f_damaged INIT .F.
   VAR f_closeDeath INIT .F.
   VAR f_HP_LABEL
   VAR f_IS_DAMAGED_LABEL
   VAR f_IS_CLOSE_DEATH_LABEL
   METHOD initFields_HitPointGameObject()
   METHOD jifaces()
   METHOD jinit_HitPointGameObject_4(l_bufferedImage, l_minX, l_maxX, l_y)
   METHOD isMoreThan_1(l_aFloat)
   METHOD isCloseDeath_0()
   METHOD setCloseDeath_1(l_closeDeath)
   METHOD isDamaged_0()
   METHOD setDamaged_1(l_damaged)
   METHOD toString_0()
ENDCLASS

CREATE CLASS HitPointGameObject_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HitPointGameObject_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HitPointGameObject_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HitPointGameObject_jstatics
   RETURN Self

METHOD initFields_HitPointGameObject() CLASS HitPointGameObject
   HitPointGameObject_jcls()
    ::f_damaged := .F.
    ::f_closeDeath := .F.
    ::f_HP_LABEL := e"HP: "
    ::f_IS_DAMAGED_LABEL := e"isDamaged: "
    ::f_IS_CLOSE_DEATH_LABEL := e"isCloseDeath: "
   RETURN Self

METHOD jifaces() CLASS HitPointGameObject
   RETURN " HitPointGameObjectInterface " + ::MeteredGameObject:jifaces()

    
METHOD jinit_HitPointGameObject_4(l_bufferedImage, l_minX, l_maxX, l_y) CLASS HitPointGameObject
        ::MeteredGameObject:jinit_MeteredGameObject_4( l_bufferedImage, l_minX, l_maxX, l_y )
        ::initFields_HitPointGameObject()
        IF ( ::getRatios_0()[ JR_I32( Len( l_bufferedImage ) - 1 ) + 1 ]:doubleValue_0() < JR_D( JR_F32( 1.0 ) ) )
            ::setDamaged_1( .T. )
        ELSE
            ::setDamaged_1( .F. )
        ENDIF
        IF ( ::getRatios_0()[ JR_I32( Len( l_bufferedImage ) - 1 ) + 1 ]:doubleValue_0() > JR_D( JR_F32( 0.25 ) ) )
            Self:f_closeDeath := .F.
        ELSE
            Self:f_closeDeath := .T.
        ENDIF
   RETURN Self

    
METHOD isMoreThan_1(l_aFloat) CLASS HitPointGameObject
        IF ( ::getRatios_0()[ JR_I32( Len( ::getRatios_0() ) - 1 ) + 1 ]:doubleValue_0() > JR_D( l_aFloat ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isCloseDeath_0() CLASS HitPointGameObject
        RETURN Self:f_closeDeath

    
METHOD setCloseDeath_1(l_closeDeath) CLASS HitPointGameObject
        Self:f_closeDeath := l_closeDeath
    RETURN NIL

    
METHOD isDamaged_0() CLASS HitPointGameObject
        RETURN Self:f_damaged

    
METHOD setDamaged_1(l_damaged) CLASS HitPointGameObject
        Self:f_damaged := l_damaged
    RETURN NIL

    
METHOD toString_0() CLASS HitPointGameObject
   LOCAL l_commonSeps, l_stringBuffer
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_HP_LABEL )
        l_stringBuffer:append_1( ::MeteredGameObject:toString_0() )
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( Self:f_IS_DAMAGED_LABEL )
        l_stringBuffer:appendboolean_1( ::isDamaged_0() )
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( Self:f_IS_CLOSE_DEATH_LABEL )
        l_stringBuffer:appendboolean_1( ::isCloseDeath_0() )
        RETURN l_stringBuffer:toString_0()



