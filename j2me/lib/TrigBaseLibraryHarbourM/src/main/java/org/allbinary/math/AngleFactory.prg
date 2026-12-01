// Generated Code Do Not Modify
// package org.allbinary.math
#include "hbclass.ch"

CREATE CLASS AngleFactory INHERIT JObject
   VAR f_logUtil
   VAR f_TOTAL_ANGLE INIT 0
   VAR f_QUARTER_TOTAL_ANGLE INIT 0
   VAR f_angleArray
   VAR f_NEGATIVE_ONE INIT 0
   VAR f_NOT_ANGLE
   VAR f_DOWN
   VAR f_UP
   VAR f_LEFT
   VAR f_RIGHT
   VAR f_frameUtil
   METHOD initFields_AngleFactory()
   METHOD jinit_AngleFactory_0()
   METHOD getAt_1(l_index)
   METHOD getClosestDirection_1(l_angle)
   METHOD getGeneralDirection_0()
ENDCLASS

CREATE CLASS AngleFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION AngleFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AngleFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AngleFactory_jstatics
    ::f_instance := AngleFactory():jinit_AngleFactory_0()
   RETURN Self

METHOD initFields_AngleFactory() CLASS AngleFactory
   AngleFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_TOTAL_ANGLE := 360
    ::f_QUARTER_TOTAL_ANGLE := 90
    ::f_angleArray := JR_NewArray( Self:f_TOTAL_ANGLE, NIL )
    ::f_NEGATIVE_ONE := JR_I16( JR_I32( - ( 1 ) ) )
    ::f_NOT_ANGLE := NamedAngle():jinit_NamedAngle_2( Self:f_NEGATIVE_ONE, CommonStrings_jcls():getInstance_0():f_EMPTY )
    ::f_frameUtil := FrameUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS AngleFactory_jstatics
        RETURN AngleFactory_jcls():f_instance

    
METHOD jinit_AngleFactory_0() CLASS AngleFactory
   LOCAL l_commonPhoneStrings, l_total, l_index, jvforN68548, jvforN68783, jvforN69018, jvforN69253
   ::JObject:jinit_JObject_0()
   ::initFields_AngleFactory()
        l_commonPhoneStrings := CommonPhoneStrings_jcls():getInstance_0()
        l_total := JR_I16( Len( Self:f_angleArray ) )
        Self:f_UP := NamedAngle():jinit_NamedAngle_2( JR_I16( 0 ), l_commonPhoneStrings:f_UP )
        Self:f_angleArray[ 1 ] := Self:f_UP
        l_index := 1
        jvforN68548 := .T.
        DO WHILE IIF( jvforN68548, ( jvforN68548 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < 90 ) )
            Self:f_angleArray[ l_index + 1 ] := Angle():jinit_Angle_1( JR_I16( l_index ) )
        ENDDO
        Self:f_RIGHT := NamedAngle():jinit_NamedAngle_2( JR_I16( 90 ), l_commonPhoneStrings:f_RIGHT )
        Self:f_angleArray[ 91 ] := Self:f_RIGHT
        l_index := 91
        jvforN68783 := .T.
        DO WHILE IIF( jvforN68783, ( jvforN68783 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < 180 ) )
            Self:f_angleArray[ l_index + 1 ] := Angle():jinit_Angle_1( JR_I16( l_index ) )
        ENDDO
        Self:f_DOWN := NamedAngle():jinit_NamedAngle_2( JR_I16( 180 ), l_commonPhoneStrings:f_DOWN )
        Self:f_angleArray[ 181 ] := Self:f_DOWN
        l_index := 181
        jvforN69018 := .T.
        DO WHILE IIF( jvforN69018, ( jvforN69018 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < 270 ) )
            Self:f_angleArray[ l_index + 1 ] := Angle():jinit_Angle_1( JR_I16( l_index ) )
        ENDDO
        Self:f_LEFT := NamedAngle():jinit_NamedAngle_2( JR_I16( 270 ), l_commonPhoneStrings:f_LEFT )
        Self:f_angleArray[ 271 ] := Self:f_LEFT
        l_index := 271
        jvforN69253 := .T.
        DO WHILE IIF( jvforN69253, ( jvforN69253 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_total ) )
            Self:f_angleArray[ l_index + 1 ] := Angle():jinit_Angle_1( JR_I16( l_index ) )
        ENDDO
   RETURN Self

    
METHOD getAt_1(l_index) CLASS AngleFactory
   LOCAL l_adjustedIndex
        l_adjustedIndex := Self:f_frameUtil:adjustAngleToFrameAngle_1( l_index )
        RETURN Self:f_angleArray[ l_adjustedIndex + 1 ]

    
METHOD getClosestDirection_1(l_angle) CLASS AngleFactory
        IF ( (( ( l_angle >= 315 ) .AND. ( l_angle < 360 ) )) .OR. (( ( l_angle >= 0 ) .AND. ( l_angle < 45 ) )) )
            RETURN Self:f_UP
        ELSEIF ( ( l_angle >= 45 ) .AND. ( l_angle < 135 ) )
            RETURN Self:f_RIGHT
        ELSEIF ( ( l_angle >= 135 ) .AND. ( l_angle < 225 ) )
            RETURN Self:f_DOWN
        ELSEIF ( ( l_angle >= 225 ) .AND. ( l_angle < 315 ) )
            RETURN Self:f_LEFT
        ENDIF
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getGeneralDirection_0() CLASS AngleFactory
        RETURN Self:f_NOT_ANGLE

    
METHOD main_1(l_args) CLASS AngleFactory_jstatics
   LOCAL l_stringMaker, l_angleFactory, l_index, jvforN70173
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        l_angleFactory := AngleFactory_jcls():getInstance_0()
        l_index := 0
        jvforN70173 := .T.
        DO WHILE IIF( jvforN70173, ( jvforN70173 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < 360 ) )
            l_stringMaker:appendint_1( l_index ):append_1( CommonSeps_jcls():getInstance_0():f_FORWARD_SLASH ):appendshort_1( l_angleFactory:getClosestDirection_1( l_index ):getValue_0() ):append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
        ENDDO
        LogUtil_jcls():getInstance_0():putF_3( l_stringMaker:toString_0(), e"main", e"main" )
    RETURN NIL



