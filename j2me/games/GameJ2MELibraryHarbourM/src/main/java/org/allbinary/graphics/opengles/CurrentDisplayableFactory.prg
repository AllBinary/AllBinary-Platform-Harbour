// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include "hbclass.ch"

CREATE CLASS CurrentDisplayableFactory INHERIT JObject
   VAR f_commonStrings
   VAR f_canvasStrings
   VAR f_stringUtil
   VAR f_SET_DISPLAYABLE
   VAR f_SET_RUNNABLE
   VAR f_CLEAR_RUNNABLE
   VAR f_SET_USED_RUNNABLE
   VAR f_RUNNABLE_8
   VAR f_RUNNABLE_WAS_ALREADY_IN_USE
   VAR f_DEFAULT_CHILD_NAME_LIST
   VAR f_displayable
   VAR f_openGlReadydisplayable
   VAR f_runnable_0
   VAR f_usedRunnable
   METHOD initFields_CurrentDisplayableFactory()
   METHOD jinit_CurrentDisplayableFactory_0()
   METHOD setMyCanvas_1(l_displayable)
   METHOD setDisplayable_1(l_displayable)
   METHOD setOpenGlReadydisplayable_1(l_openGlReadydisplayable)
   METHOD getOpenGlReadydisplayable_0()
   METHOD setRunnable_1(l_runnable)
   METHOD clearRunnable_0()
   METHOD update_0()
   METHOD getDisplayable_0()
   METHOD getUsedRunnable_0()
   METHOD setUsedRunnable_1(l_usedRunnable)
ENDCLASS

CREATE CLASS CurrentDisplayableFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CurrentDisplayableFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CurrentDisplayableFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CurrentDisplayableFactory_jstatics
    ::f_instance := CurrentDisplayableFactory():jinit_CurrentDisplayableFactory_0()
   RETURN Self

METHOD initFields_CurrentDisplayableFactory() CLASS CurrentDisplayableFactory
   CurrentDisplayableFactory_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_canvasStrings := CanvasStrings_jcls():getInstance_0()
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
    ::f_SET_DISPLAYABLE := e"setDisplayable"
    ::f_SET_RUNNABLE := e"setRunnable"
    ::f_CLEAR_RUNNABLE := e"clearRunnable"
    ::f_SET_USED_RUNNABLE := e"setUsedRunnable"
    ::f_RUNNABLE_8 := e"Runnable: "
    ::f_RUNNABLE_WAS_ALREADY_IN_USE := e"Runnable was already in use: "
    ::f_DEFAULT_CHILD_NAME_LIST := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_displayable := NullDisplayable_jcls():getInstance_0()
    ::f_openGlReadydisplayable := NullDisplayable_jcls():getInstance_0()
    ::f_runnable_0 := NullWaitGameRunnable_jcls():getInstance_0()
    ::f_usedRunnable := NullWaitGameRunnable_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS CurrentDisplayableFactory_jstatics
        RETURN CurrentDisplayableFactory_jcls():f_instance

    
METHOD jinit_CurrentDisplayableFactory_0() CLASS CurrentDisplayableFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CurrentDisplayableFactory()
        Self:f_DEFAULT_CHILD_NAME_LIST:add_1( Self:f_canvasStrings:f_ABOUT )
        Self:f_DEFAULT_CHILD_NAME_LIST:add_1( Self:f_canvasStrings:f_OPTIONS )
        Self:f_DEFAULT_CHILD_NAME_LIST:add_1( GameInputMappingCanvas_jcls():f_NAME )
        Self:f_DEFAULT_CHILD_NAME_LIST:add_1( GameInputMappingInstructionsCanvas_jcls():f_NAME )
        Self:f_DEFAULT_CHILD_NAME_LIST:add_1( HighScoresCanvas_jcls():f_NAME )
   RETURN Self

    
METHOD setMyCanvas_1(l_displayable) CLASS CurrentDisplayableFactory
        IF JR_InstanceOf( Self:f_displayable, "MyCanvas" )
            IF l_displayable:hasChild_1( Self:f_displayable )
                PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( e"Child Displayable is already set for: " ):append_1( Self:f_stringUtil:toString_1( l_displayable ) ):toString_0(), Self, Self:f_SET_DISPLAYABLE )
                RETURN NIL
            ENDIF
        ENDIF
        ::setDisplayable_1( l_displayable )
    RETURN NIL

    
METHOD setDisplayable_1(l_displayable) CLASS CurrentDisplayableFactory
        Self:f_displayable := l_displayable
        ::setOpenGlReadydisplayable_1( l_displayable )
    RETURN NIL

    
METHOD setOpenGlReadydisplayable_1(l_openGlReadydisplayable) CLASS CurrentDisplayableFactory
        Self:f_openGlReadydisplayable := l_openGlReadydisplayable
        ::update_0()
    RETURN NIL

    
METHOD getOpenGlReadydisplayable_0() CLASS CurrentDisplayableFactory
        RETURN Self:f_openGlReadydisplayable

    
METHOD setRunnable_1(l_runnable) CLASS CurrentDisplayableFactory
        PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_RUNNABLE_8 ):append_1( Self:f_stringUtil:toString_1( l_runnable ) ):toString_0(), Self, Self:f_SET_RUNNABLE )
        Self:f_runnable_0 := l_runnable
        IF ( ! JR_Eq( Self:f_usedRunnable, Self:f_runnable_0 ) )
            ::update_0()
        ELSE
            PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_RUNNABLE_WAS_ALREADY_IN_USE ):append_1( Self:f_stringUtil:toString_1( l_runnable ) ):toString_0(), Self, Self:f_SET_RUNNABLE )
        ENDIF
    RETURN NIL

    
METHOD clearRunnable_0() CLASS CurrentDisplayableFactory
        PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_RUNNABLE_8 ):append_1( Self:f_stringUtil:toString_1( NullRunnable_jcls():getInstance_0() ) ):toString_0(), Self, Self:f_CLEAR_RUNNABLE )
        ::setUsedRunnable_1( NullWaitGameRunnable_jcls():getInstance_0() )
    RETURN NIL

    
METHOD update_0() CLASS CurrentDisplayableFactory
   LOCAL l_commonSeps, l_features, l_stringMaker
        // synchronized
            l_commonSeps := CommonSeps_jcls():getInstance_0()
            l_features := Features_jcls():getInstance_0()
            l_stringMaker := StringMaker():jinit_StringMaker_0()
            l_stringMaker:append_1( Self:f_stringUtil:toString_1( Self:f_openGlReadydisplayable ) )
            IF ( SWTUtil_jcls():f_isSWT .AND. ( ! l_features:isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL ) ) )
                PreLogUtil_jcls():put_3( l_stringMaker:append_1( l_commonSeps:f_SPACE ):append_1( SWTUtil_jcls():f_SWT ):append_1( l_commonSeps:f_SPACE ):append_1( Self:f_RUNNABLE_8 ):append_1( Self:f_stringUtil:toString_1( NullRunnable_jcls():getInstance_0() ) ):toString_0(), Self, Self:f_commonStrings:f_UPDATE )
                ::setUsedRunnable_1( NullWaitGameRunnable_jcls():getInstance_0() )
            ELSEIF J2MEUtil_jcls():isHTML_0()
                PreLogUtil_jcls():put_3( l_stringMaker:append_1( l_commonSeps:f_SPACE ):append_1( GraphicsStrings_jcls():getInstance_0():f_HTML ):append_1( l_commonSeps:f_SPACE ):append_1( Self:f_RUNNABLE_8 ):append_1( Self:f_stringUtil:toString_1( Self:f_runnable_0 ) ):toString_0(), Self, Self:f_commonStrings:f_UPDATE )
                ::setUsedRunnable_1( Self:f_runnable_0 )
            ELSEIF ( ( JR_InstanceOf( Self:f_openGlReadydisplayable, "DemoCanvas" ) .OR. JR_InstanceOf( Self:f_openGlReadydisplayable, "AllBinaryGameCanvas" ) ) .OR. l_features:isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL ) )
                PreLogUtil_jcls():put_3( l_stringMaker:append_1( l_commonSeps:f_SPACE ):append_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL:toString_0() ):append_1( l_commonSeps:f_SPACE ):append_1( Self:f_RUNNABLE_8 ):append_1( Self:f_stringUtil:toString_1( Self:f_runnable_0 ) ):toString_0(), Self, Self:f_commonStrings:f_UPDATE )
                ::setUsedRunnable_1( Self:f_runnable_0 )
            ELSE
                PreLogUtil_jcls():put_3( l_stringMaker:append_1( Self:f_RUNNABLE_8 ):append_1( Self:f_stringUtil:toString_1( NullRunnable_jcls():getInstance_0() ) ):toString_0(), Self, Self:f_commonStrings:f_UPDATE )
                ::setUsedRunnable_1( NullWaitGameRunnable_jcls():getInstance_0() )
            ENDIF
    RETURN NIL

    
METHOD getDisplayable_0() CLASS CurrentDisplayableFactory
        RETURN Self:f_displayable

    
METHOD getUsedRunnable_0() CLASS CurrentDisplayableFactory
        RETURN Self:f_usedRunnable

    
METHOD setUsedRunnable_1(l_usedRunnable) CLASS CurrentDisplayableFactory
        PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_RUNNABLE_8 ):append_1( Self:f_stringUtil:toString_1( Self:f_runnable_0 ) ):append_1( CommonSeps_jcls():getInstance_0():f_COLON_SEP ):append_1( Self:f_stringUtil:toString_1( l_usedRunnable ) ):toString_0(), Self, Self:f_SET_USED_RUNNABLE )
        Self:f_usedRunnable := l_usedRunnable
    RETURN NIL



