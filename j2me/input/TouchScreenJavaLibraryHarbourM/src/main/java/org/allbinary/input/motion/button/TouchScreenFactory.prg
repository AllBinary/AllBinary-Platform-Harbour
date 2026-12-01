// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchScreenFactory INHERIT JObject
   VAR f_logUtil
   VAR f_touch INIT .F.
   VAR f_multiTouch INIT .F.
   VAR f_multiTouchDistinct INIT .F.
   VAR f_touchScreenType
   METHOD initFields_TouchScreenFactory()
   METHOD jinit_TouchScreenFactory_0()
   METHOD setMultiTouch_1(l_multiTouch)
   METHOD isMultiTouch_0()
   METHOD setTouch_1(l_touch)
   METHOD isTouch_0()
   METHOD setMultiTouchDistinct_1(l_multiTouchDistinct)
   METHOD isMultiTouchDistinct_0()
   METHOD setTouchScreenType_1(l_touchScreenType)
   METHOD getTouchScreenType_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS TouchScreenFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TouchScreenFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchScreenFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchScreenFactory_jstatics
    ::f_SINGLETON := TouchScreenFactory():jinit_TouchScreenFactory_0()
   RETURN Self

METHOD initFields_TouchScreenFactory() CLASS TouchScreenFactory
   TouchScreenFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_touchScreenType := TouchScreenTypesFactory_jcls():getInstance_0():f_NOTOUCH
   RETURN Self

    
METHOD jinit_TouchScreenFactory_0() CLASS TouchScreenFactory
   LOCAL jvcN67756, l_e, l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_TouchScreenFactory()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::setTouch_1( .T. )
            ::setMultiTouch_1( .F. )
        RECOVER USING jvcN67756
            IF ValType( jvcN67756 ) != "C"
                jvcN67756 := JR_Caught( jvcN67756 )
                IF JR_InstanceOf( jvcN67756, "Exception" )
                l_e := jvcN67756
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, TouchScreenFactory_jcls():f_SINGLETON, l_commonStrings:f_GET_INSTANCE, l_e )
                ELSE
                    Break( jvcN67756 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD getInstance_0() CLASS TouchScreenFactory_jstatics
        RETURN TouchScreenFactory_jcls():f_SINGLETON

    
METHOD setMultiTouch_1(l_multiTouch) CLASS TouchScreenFactory
        Self:f_multiTouch := l_multiTouch
    RETURN NIL

    
METHOD isMultiTouch_0() CLASS TouchScreenFactory
        RETURN Self:f_multiTouch

    
METHOD setTouch_1(l_touch) CLASS TouchScreenFactory
        Self:f_touch := l_touch
    RETURN NIL

    
METHOD isTouch_0() CLASS TouchScreenFactory
        RETURN Self:f_touch

    
METHOD setMultiTouchDistinct_1(l_multiTouchDistinct) CLASS TouchScreenFactory
        Self:f_multiTouchDistinct := l_multiTouchDistinct
    RETURN NIL

    
METHOD isMultiTouchDistinct_0() CLASS TouchScreenFactory
        RETURN Self:f_multiTouchDistinct

    
METHOD setTouchScreenType_1(l_touchScreenType) CLASS TouchScreenFactory
        Self:f_touchScreenType := l_touchScreenType
    RETURN NIL

    
METHOD getTouchScreenType_0() CLASS TouchScreenFactory
        RETURN Self:f_touchScreenType

    
METHOD toString_0() CLASS TouchScreenFactory
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"TouchScreen: " )
        l_stringBuffer:appendboolean_1( ::isTouch_0() )
        l_stringBuffer:append_1( e" MultiTouch: " )
        l_stringBuffer:appendboolean_1( ::isMultiTouch_0() )
        l_stringBuffer:append_1( e" Distinct MultiTouch: " )
        l_stringBuffer:appendboolean_1( ::isMultiTouchDistinct_0() )
        l_stringBuffer:append_1( e" TouchScreenType: " )
        l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( ::getTouchScreenType_0() ) )
        RETURN l_stringBuffer:toString_0()



