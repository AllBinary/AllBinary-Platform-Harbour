// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.game
#include "hbclass.ch"

CREATE CLASS MeteredGameObject INHERIT JObject
   VAR f_ratios
   VAR f_good INIT .F.
   VAR f_dropping INIT .F.
   VAR f_minX
   VAR f_maxX
   VAR f_y
   VAR f_size
   VAR f_RATIOS_LABEL
   VAR f_IS_GOOD_LABEL
   VAR f_IS_DROPPPING_LABEL
   METHOD initFields_MeteredGameObject()
   METHOD jifaces()
   METHOD jinit_MeteredGameObject_4(l_bufferedImage, l_minX, l_maxX, l_y)
   METHOD isGood_0()
   METHOD setGood_1(l_good)
   METHOD isDropping_0()
   METHOD setDropping_1(l_dropping)
   METHOD getRatios_0()
   METHOD toString_0()
   METHOD setRatios_1(l_ratios)
   METHOD getMinX_0()
   METHOD setMinX_1(l_minX)
   METHOD getMaxX_0()
   METHOD setMaxX_1(l_maxX)
   METHOD getY_0()
   METHOD setY_1(l_y)
   METHOD getSize_0()
   METHOD setSize_1(l_size)
ENDCLASS

CREATE CLASS MeteredGameObject_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MeteredGameObject_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MeteredGameObject_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MeteredGameObject_jstatics
   RETURN Self

METHOD initFields_MeteredGameObject() CLASS MeteredGameObject
   MeteredGameObject_jcls()
    ::f_good := .F.
    ::f_dropping := .F.
    ::f_RATIOS_LABEL := e"Ratios: "
    ::f_IS_GOOD_LABEL := e"isGood: "
    ::f_IS_DROPPPING_LABEL := e"isDropping: "
   RETURN Self

METHOD jifaces() CLASS MeteredGameObject
   RETURN " MeteredGameObjectInterface " + ::JObject:jifaces()

    
METHOD jinit_MeteredGameObject_4(l_bufferedImage, l_minX, l_maxX, l_y) CLASS MeteredGameObject
   LOCAL l_index, jvforN67255, l_nominator
   ::JObject:jinit_JObject_0()
   ::initFields_MeteredGameObject()
        ::setRatios_1( JR_NewArray( Len( l_bufferedImage ), NIL ) )
        ::setMinX_1( l_minX )
        ::setMaxX_1( l_maxX )
        ::setY_1( l_y )
        ::setSize_1( ( l_maxX - l_minX ) )
        l_index := 0
        jvforN67255 := .T.
        DO WHILE IIF( jvforN67255, ( jvforN67255 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_bufferedImage ) ) )
            l_nominator := GraphicsAnalysisUtil_jcls():getNominator_4( l_bufferedImage[ l_index + 1 ], ::getMinX_0(), ::getMaxX_0(), ::getY_0() )
            ::getRatios_0()[ l_index + 1 ] := JR_FDiv( l_nominator, ::getSize_0() )
        ENDDO
        IF ( ::getRatios_0()[ JR_I32( Len( l_bufferedImage ) - 1 ) + 1 ]:doubleValue_0() > JR_D( JR_F32( 0.93 ) ) )
            ::setGood_1( .T. )
        ELSE
            ::setGood_1( .F. )
        ENDIF
        IF ( ::getRatios_0()[ JR_I32( Len( l_bufferedImage ) - 1 ) + 1 ]:doubleValue_0() < ::getRatios_0()[ 1 ]:doubleValue_0() )
            ::setDropping_1( .T. )
        ELSE
            ::setDropping_1( .F. )
        ENDIF
   RETURN Self

    
METHOD isGood_0() CLASS MeteredGameObject
        RETURN Self:f_good

    
METHOD setGood_1(l_good) CLASS MeteredGameObject
        Self:f_good := l_good
    RETURN NIL

    
METHOD isDropping_0() CLASS MeteredGameObject
        RETURN Self:f_dropping

    
METHOD setDropping_1(l_dropping) CLASS MeteredGameObject
        Self:f_dropping := l_dropping
    RETURN NIL

    
METHOD getRatios_0() CLASS MeteredGameObject
        RETURN Self:f_ratios

    
METHOD toString_0() CLASS MeteredGameObject
   LOCAL l_stringBuffer, l_commonSeps, l_index, jvforN68318
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( Self:f_RATIOS_LABEL )
        l_index := 0
        jvforN68318 := .T.
        DO WHILE IIF( jvforN68318, ( jvforN68318 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( ::getRatios_0() ) ) )
            l_stringBuffer:append_1( ::getRatios_0()[ l_index + 1 ]:toString_0() )
            IF ( l_index < JR_I32( Len( ::getRatios_0() ) - 1 ) )
                l_stringBuffer:append_1( l_commonSeps:f_COMMA_SEP )
            ENDIF
        ENDDO
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( Self:f_IS_GOOD_LABEL )
        l_stringBuffer:appendboolean_1( ::isGood_0() )
        l_stringBuffer:append_1( l_commonSeps:f_NEW_LINE )
        l_stringBuffer:append_1( Self:f_IS_DROPPPING_LABEL )
        l_stringBuffer:appendboolean_1( ::isDropping_0() )
        RETURN l_stringBuffer:toString_0()

    
METHOD setRatios_1(l_ratios) CLASS MeteredGameObject
        Self:f_ratios := l_ratios
    RETURN NIL

    
METHOD getMinX_0() CLASS MeteredGameObject
        RETURN Self:f_minX

    
METHOD setMinX_1(l_minX) CLASS MeteredGameObject
        Self:f_minX := l_minX
    RETURN NIL

    
METHOD getMaxX_0() CLASS MeteredGameObject
        RETURN Self:f_maxX

    
METHOD setMaxX_1(l_maxX) CLASS MeteredGameObject
        Self:f_maxX := l_maxX
    RETURN NIL

    
METHOD getY_0() CLASS MeteredGameObject
        RETURN Self:f_y

    
METHOD setY_1(l_y) CLASS MeteredGameObject
        Self:f_y := l_y
    RETURN NIL

    
METHOD getSize_0() CLASS MeteredGameObject
        RETURN Self:f_size

    
METHOD setSize_1(l_size) CLASS MeteredGameObject
        Self:f_size := l_size
    RETURN NIL



