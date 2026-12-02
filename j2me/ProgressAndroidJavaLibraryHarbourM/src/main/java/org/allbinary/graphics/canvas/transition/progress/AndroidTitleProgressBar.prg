// Generated Code Do Not Modify
// package org.allbinary.graphics.canvas.transition.progress
#include "hbclass.ch"

CREATE CLASS AndroidTitleProgressBar INHERIT ProgressCanvas
   VAR f_showTitleProgressBarRunnable
   VAR f_dismissTitleProgressBarRunnable
   VAR f_progressDialogPortionSetProgressRunnable
   VAR f_progressDialogSetProgressRunnable
   VAR f_progressActivity
   VAR f_portion INIT 0
   METHOD initFields_AndroidTitleProgressBar()
   METHOD jinit_AndroidTitleProgressBar_3(l_title, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD init_1_ProgressActivityInterface(l_activity)
   METHOD isInitialized_0()
   METHOD start_0()
   METHOD end_0()
   METHOD addPortion_3(l_value, l_text, l_index)
   METHOD addNormalPortion_2(l_value, l_text)
   METHOD setValue_1(l_value)
   METHOD waitUntilDisplayed_0()
   METHOD paint_1(l_graphics)
   METHOD init_1_AllBinaryMidlet(a1)
   METHOD init_1(a1)
ENDCLASS

CREATE CLASS AndroidTitleProgressBar_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidTitleProgressBar_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidTitleProgressBar_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidTitleProgressBar_jstatics
   RETURN Self

METHOD initFields_AndroidTitleProgressBar() CLASS AndroidTitleProgressBar
   AndroidTitleProgressBar_jcls()
    ::f_showTitleProgressBarRunnable := AndroidTitleProgressBar_ShowTitl_737d64b56f():jinit_AndroidTitleProgressBar_Sh_039b2e3306( Self )
    ::f_dismissTitleProgressBarRunnable := AndroidTitleProgressBar_DismissT_91c1067ace():jinit_AndroidTitleProgressBar_Di_c03d975b3b( Self )
    ::f_progressDialogPortionSetProgressRunnable := AndroidTitleProgressBar_TitlePro_435f5c5ffa():jinit_AndroidTitleProgressBar_Ti_390c9f2211( Self )
    ::f_progressDialogSetProgressRunnable := AndroidTitleProgressBar_TitlePro_625c5ff017():jinit_AndroidTitleProgressBar_Ti_a811000cc4( Self )
    ::f_progressActivity := NullProgressActivity_jcls():f_NULL_PROGRESS_ACTIVITY
    ::f_portion := 0
   RETURN Self

    
METHOD jinit_AndroidTitleProgressBar_3(l_title, l_backgroundBasicColor, l_foregroundBasicColor) CLASS AndroidTitleProgressBar
        ::ProgressCanvas:jinit_ProgressCanvas_3( l_title, l_backgroundBasicColor, l_foregroundBasicColor )
        ::initFields_AndroidTitleProgressBar()
   RETURN Self

    
METHOD init_1_ProgressActivityInterface(l_activity) CLASS AndroidTitleProgressBar
        Self:f_progressActivity := l_activity
    RETURN NIL

    
METHOD isInitialized_0() CLASS AndroidTitleProgressBar
        IF ( ! JR_Eq( Self:f_progressActivity, NullProgressActivity_jcls():f_NULL_PROGRESS_ACTIVITY ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD start_0() CLASS AndroidTitleProgressBar
   LOCAL jvcN82322, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_START_METHOD_NAME )
            ::ProgressCanvas:start_0()
            Self:f_progressActivity:runOnUiThread_1( Self:f_showTitleProgressBarRunnable )
        RECOVER USING jvcN82322
            IF ValType( jvcN82322 ) != "C"
                jvcN82322 := JR_Caught( jvcN82322 )
                IF JR_InstanceOf( jvcN82322, "Exception" )
                l_e := jvcN82322
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_START_METHOD_NAME, l_e )
                ELSE
                    Break( jvcN82322 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD end_0() CLASS AndroidTitleProgressBar
   LOCAL jvcN82599, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_END_METHOD_NAME )
            Self:f_progressActivity:runOnUiThread_1( Self:f_dismissTitleProgressBarRunnable )
            ::ProgressCanvas:end_0()
        RECOVER USING jvcN82599
            IF ValType( jvcN82599 ) != "C"
                jvcN82599 := JR_Caught( jvcN82599 )
                IF JR_InstanceOf( jvcN82599, "Exception" )
                l_e := jvcN82599
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_END_METHOD_NAME, l_e )
                ELSE
                    Break( jvcN82599 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD addPortion_3(l_value, l_text, l_index) CLASS AndroidTitleProgressBar
   LOCAL jvcN82876, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::ProgressCanvas:addPortion_3( l_value, l_text, l_index )
            Self:f_portion := l_value
            Self:f_progressActivity:runOnUiThread_1( Self:f_progressDialogPortionSetProgressRunnable )
        RECOVER USING jvcN82876
            IF ValType( jvcN82876 ) != "C"
                jvcN82876 := JR_Caught( jvcN82876 )
                IF JR_InstanceOf( jvcN82876, "Exception" )
                l_e := jvcN82876
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_ADD_PORTION, l_e )
                ELSE
                    Break( jvcN82876 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD addNormalPortion_2(l_value, l_text) CLASS AndroidTitleProgressBar
   LOCAL jvcN83179, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::ProgressCanvas:addNormalPortion_2( l_value, l_text )
            Self:f_portion := l_value
            Self:f_progressActivity:runOnUiThread_1( Self:f_progressDialogPortionSetProgressRunnable )
        RECOVER USING jvcN83179
            IF ValType( jvcN83179 ) != "C"
                jvcN83179 := JR_Caught( jvcN83179 )
                IF JR_InstanceOf( jvcN83179, "Exception" )
                l_e := jvcN83179
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_ADD_PORTION, l_e )
                ELSE
                    Break( jvcN83179 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setValue_1(l_value) CLASS AndroidTitleProgressBar
   LOCAL jvcN83461, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::ProgressCanvas:setValue_1( l_value )
            Self:f_progressActivity:runOnUiThread_1( Self:f_progressDialogSetProgressRunnable )
        RECOVER USING jvcN83461
            IF ValType( jvcN83461 ) != "C"
                jvcN83461 := JR_Caught( jvcN83461 )
                IF JR_InstanceOf( jvcN83461, "Exception" )
                l_e := jvcN83461
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setValue", l_e )
                ELSE
                    Break( jvcN83461 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD waitUntilDisplayed_0() CLASS AndroidTitleProgressBar
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS AndroidTitleProgressBar
    RETURN NIL


METHOD init_1_AllBinaryMidlet(a1) CLASS AndroidTitleProgressBar
    RETURN __objSendMsg( ::ProgressCanvas, "init_1", a1 )

METHOD init_1(a1) CLASS AndroidTitleProgressBar
    IF JR_IsA(a1, "ProgressActivityInterface")
        RETURN ::init_1_ProgressActivityInterface(a1)
    ENDIF
    IF JR_IsA(a1, "AllBinaryMidlet")
        RETURN ::init_1_AllBinaryMidlet(a1)
    ENDIF
    RETURN ::init_1_ProgressActivityInterface(a1)

CREATE CLASS AndroidTitleProgressBar_TitlePro_625c5ff017 INHERIT JObject
   VAR f_androidTitleProgressBar
   MESSAGE initFields_AndroidTitleProgressB_9e3b034beb METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AndroidTitleProgressBar_Ti_a811000cc4 METHOD jm2(l_androidTitleProgressBar)
   METHOD run_0()
ENDCLASS

CREATE CLASS AndroidTitleProgressBar_TitlePro_625c5ff017_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidTitleProgressBar_TitlePro_625c5ff017_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidTitleProgressBar_TitlePro_625c5ff017_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidTitleProgressBar_TitlePro_625c5ff017_jstatics
   RETURN Self

METHOD jm1() CLASS AndroidTitleProgressBar_TitlePro_625c5ff017
   AndroidTitleProgressBar_TitlePro_625c5ff017_jcls()
   RETURN Self

METHOD jifaces() CLASS AndroidTitleProgressBar_TitlePro_625c5ff017
   RETURN " Runnable " + ::JObject:jifaces()

        
METHOD jm2(l_androidTitleProgressBar) CLASS AndroidTitleProgressBar_TitlePro_625c5ff017
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidTitleProgressB_9e3b034beb()
            Self:f_androidTitleProgressBar := l_androidTitleProgressBar
   RETURN Self

        
METHOD run_0() CLASS AndroidTitleProgressBar_TitlePro_625c5ff017
   LOCAL l_logUtil, l_commonStrings, l_value, jvcN80092, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_value := JR_D2I( Self:f_androidTitleProgressBar:getValue_0() )
                Self:f_androidTitleProgressBar:f_progressActivity:onTitleProgressBarSetProgress_1( l_value )
            RECOVER USING jvcN80092
                IF ValType( jvcN80092 ) != "C"
                    jvcN80092 := JR_Caught( jvcN80092 )
                    IF JR_InstanceOf( jvcN80092, "Exception" )
                    l_e := jvcN80092
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN80092 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL


CREATE CLASS AndroidTitleProgressBar_TitlePro_435f5c5ffa INHERIT JObject
   VAR f_androidTitleProgressBar
   MESSAGE initFields_AndroidTitleProgressB_2c64c5cda6 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AndroidTitleProgressBar_Ti_390c9f2211 METHOD jm2(l_androidTitleProgressBar)
   METHOD run_0()
ENDCLASS

CREATE CLASS AndroidTitleProgressBar_TitlePro_435f5c5ffa_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidTitleProgressBar_TitlePro_435f5c5ffa_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidTitleProgressBar_TitlePro_435f5c5ffa_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidTitleProgressBar_TitlePro_435f5c5ffa_jstatics
   RETURN Self

METHOD jm1() CLASS AndroidTitleProgressBar_TitlePro_435f5c5ffa
   AndroidTitleProgressBar_TitlePro_435f5c5ffa_jcls()
   RETURN Self

METHOD jifaces() CLASS AndroidTitleProgressBar_TitlePro_435f5c5ffa
   RETURN " Runnable " + ::JObject:jifaces()

        
METHOD jm2(l_androidTitleProgressBar) CLASS AndroidTitleProgressBar_TitlePro_435f5c5ffa
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidTitleProgressB_2c64c5cda6()
            Self:f_androidTitleProgressBar := l_androidTitleProgressBar
   RETURN Self

        
METHOD run_0() CLASS AndroidTitleProgressBar_TitlePro_435f5c5ffa
   LOCAL l_logUtil, l_commonStrings, l_value, jvcN80565, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_value := JR_D2I( (( Self:f_androidTitleProgressBar:getValue_0() + JR_FDiv( Self:f_androidTitleProgressBar:getMaxValue_0(), Self:f_androidTitleProgressBar:f_portion ) )) )
                Self:f_androidTitleProgressBar:f_progressActivity:onTitleProgressBarSetProgress_1( l_value )
            RECOVER USING jvcN80565
                IF ValType( jvcN80565 ) != "C"
                    jvcN80565 := JR_Caught( jvcN80565 )
                    IF JR_InstanceOf( jvcN80565, "Exception" )
                    l_e := jvcN80565
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN80565 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL


CREATE CLASS AndroidTitleProgressBar_ShowTitl_737d64b56f INHERIT JObject
   VAR f_androidTitleProgressBar
   MESSAGE initFields_AndroidTitleProgressB_4dd85c401b METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AndroidTitleProgressBar_Sh_039b2e3306 METHOD jm2(l_androidTitleProgressBar)
   METHOD run_0()
ENDCLASS

CREATE CLASS AndroidTitleProgressBar_ShowTitl_737d64b56f_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidTitleProgressBar_ShowTitl_737d64b56f_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidTitleProgressBar_ShowTitl_737d64b56f_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidTitleProgressBar_ShowTitl_737d64b56f_jstatics
   RETURN Self

METHOD jm1() CLASS AndroidTitleProgressBar_ShowTitl_737d64b56f
   AndroidTitleProgressBar_ShowTitl_737d64b56f_jcls()
   RETURN Self

METHOD jifaces() CLASS AndroidTitleProgressBar_ShowTitl_737d64b56f
   RETURN " Runnable " + ::JObject:jifaces()

        
METHOD jm2(l_androidTitleProgressBar) CLASS AndroidTitleProgressBar_ShowTitl_737d64b56f
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidTitleProgressB_4dd85c401b()
            Self:f_androidTitleProgressBar := l_androidTitleProgressBar
   RETURN Self

        
METHOD run_0() CLASS AndroidTitleProgressBar_ShowTitl_737d64b56f
   LOCAL l_logUtil, l_commonStrings, l_maxValue, jvcN81090, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_maxValue := JR_D2I( Self:f_androidTitleProgressBar:getMaxValue_0() )
                Self:f_androidTitleProgressBar:f_progressActivity:onShowTitleProgressBar_2( l_maxValue, .F. )
            RECOVER USING jvcN81090
                IF ValType( jvcN81090 ) != "C"
                    jvcN81090 := JR_Caught( jvcN81090 )
                    IF JR_InstanceOf( jvcN81090, "Exception" )
                    l_e := jvcN81090
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN81090 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL


CREATE CLASS AndroidTitleProgressBar_DismissT_91c1067ace INHERIT JObject
   VAR f_androidTitleProgressBar
   MESSAGE initFields_AndroidTitleProgressB_d1adb8e0a2 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AndroidTitleProgressBar_Di_c03d975b3b METHOD jm2(l_androidTitleProgressBar)
   METHOD run_0()
ENDCLASS

CREATE CLASS AndroidTitleProgressBar_DismissT_91c1067ace_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidTitleProgressBar_DismissT_91c1067ace_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidTitleProgressBar_DismissT_91c1067ace_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidTitleProgressBar_DismissT_91c1067ace_jstatics
   RETURN Self

METHOD jm1() CLASS AndroidTitleProgressBar_DismissT_91c1067ace
   AndroidTitleProgressBar_DismissT_91c1067ace_jcls()
   RETURN Self

METHOD jifaces() CLASS AndroidTitleProgressBar_DismissT_91c1067ace
   RETURN " Runnable " + ::JObject:jifaces()

        
METHOD jm2(l_androidTitleProgressBar) CLASS AndroidTitleProgressBar_DismissT_91c1067ace
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidTitleProgressB_d1adb8e0a2()
            Self:f_androidTitleProgressBar := l_androidTitleProgressBar
   RETURN Self

        
METHOD run_0() CLASS AndroidTitleProgressBar_DismissT_91c1067ace
   LOCAL l_logUtil, l_commonStrings, jvcN81567, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                Self:f_androidTitleProgressBar:f_progressActivity:onDismissTitleProgressBar_0()
            RECOVER USING jvcN81567
                IF ValType( jvcN81567 ) != "C"
                    jvcN81567 := JR_Caught( jvcN81567 )
                    IF JR_InstanceOf( jvcN81567, "Exception" )
                    l_e := jvcN81567
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN81567 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL



