// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS ImmediateCommandFormInputProcessor INHERIT CommandFormInputProcessor
   VAR f_timeHelper
   VAR f_gameCommandCanvas
   MESSAGE initFields_ImmediateCommandFormI_d1071b4a37 METHOD jm1()
   MESSAGE jinit_ImmediateCommandFormInputProcessor_4 METHOD jm2(l_gameKeyEventList, l_playerInputId, l_gameCommandCanvas, l_form)
   METHOD onPressGameKeyEvent_1(l_gameKeyEvent)
   METHOD onDownGameKeyEvent_1(l_gameKeyEvent)
   METHOD onUpGameKeyEvent_1(l_gameKeyEvent)
   METHOD onMotionGestureEvent_1(l_motionGestureEvent)
ENDCLASS

CREATE CLASS ImmediateCommandFormInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImmediateCommandFormInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImmediateCommandFormInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImmediateCommandFormInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS ImmediateCommandFormInputProcessor
   ImmediateCommandFormInputProcessor_jcls()
    ::f_timeHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 25 )
   RETURN Self

    
METHOD jm2(l_gameKeyEventList, l_playerInputId, l_gameCommandCanvas, l_form) CLASS ImmediateCommandFormInputProcessor
        ::CommandFormInputProcessor:jinit_CommandFormInputProcessor_4( l_gameKeyEventList, l_playerInputId, l_gameCommandCanvas, l_form )
        ::initFields_ImmediateCommandFormI_d1071b4a37()
        Self:f_gameCommandCanvas := l_gameCommandCanvas
   RETURN Self

    
METHOD onPressGameKeyEvent_1(l_gameKeyEvent) CLASS ImmediateCommandFormInputProcessor
   LOCAL jvcN80470, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::CommandFormInputProcessor:onPressGameKeyEvent_1( l_gameKeyEvent )
            IF Self:f_timeHelper:isTimeTNT_0()
                ::processInputList_0()
                Self:f_gameCommandCanvas:f_repaintBehavior:onChangeRepaint_1( ::getCanvas_0() )
            ENDIF
        RECOVER USING jvcN80470
            IF ValType( jvcN80470 ) != "C"
                jvcN80470 := JR_Caught( jvcN80470 )
                IF JR_InstanceOf( jvcN80470, "Exception" )
                l_e := jvcN80470
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_gameInputStrings:f_ON_PRESS_GAME_KEY, l_e )
                ELSE
                    Break( jvcN80470 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD onDownGameKeyEvent_1(l_gameKeyEvent) CLASS ImmediateCommandFormInputProcessor
   LOCAL jvcN80768, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::CommandFormInputProcessor:onDownGameKeyEvent_1( l_gameKeyEvent )
            IF Self:f_timeHelper:isTimeTNT_0()
                ::processInputList_0()
                Self:f_gameCommandCanvas:f_repaintBehavior:onChangeRepaint_1( ::getCanvas_0() )
            ENDIF
        RECOVER USING jvcN80768
            IF ValType( jvcN80768 ) != "C"
                jvcN80768 := JR_Caught( jvcN80768 )
                IF JR_InstanceOf( jvcN80768, "Exception" )
                l_e := jvcN80768
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_gameInputStrings:f_ON_DOWN_GAME_KEY, l_e )
                ELSE
                    Break( jvcN80768 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD onUpGameKeyEvent_1(l_gameKeyEvent) CLASS ImmediateCommandFormInputProcessor
   LOCAL jvcN81066, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::CommandFormInputProcessor:onUpGameKeyEvent_1( l_gameKeyEvent )
            IF Self:f_timeHelper:isTimeTNT_0()
                ::processInputList_0()
                Self:f_gameCommandCanvas:f_repaintBehavior:onChangeRepaint_1( ::getCanvas_0() )
            ENDIF
        RECOVER USING jvcN81066
            IF ValType( jvcN81066 ) != "C"
                jvcN81066 := JR_Caught( jvcN81066 )
                IF JR_InstanceOf( jvcN81066, "Exception" )
                l_e := jvcN81066
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_gameInputStrings:f_ON_UP_GAME_KEY, l_e )
                ELSE
                    Break( jvcN81066 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD onMotionGestureEvent_1(l_motionGestureEvent) CLASS ImmediateCommandFormInputProcessor
   LOCAL jvcN81364, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::CommandFormInputProcessor:onMotionGestureEvent_1( l_motionGestureEvent )
            IF Self:f_timeHelper:isTimeTNT_0()
                ::processInputList_0()
                Self:f_gameCommandCanvas:f_repaintBehavior:onChangeRepaint_1( ::getCanvas_0() )
            ENDIF
        RECOVER USING jvcN81364
            IF ValType( jvcN81364 ) != "C"
                jvcN81364 := JR_Caught( jvcN81364 )
                IF JR_InstanceOf( jvcN81364, "Exception" )
                l_e := jvcN81364
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"onMotionGestureEvent", l_e )
                ELSE
                    Break( jvcN81364 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



