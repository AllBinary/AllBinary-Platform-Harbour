// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS MultipassWaypointPathRunnable INHERIT WaypointPathRunnableBase
   VAR f_logUtil
   VAR f_basicArrayListUtil
   VAR f_multipassState
   VAR f_done INIT .F.
   VAR f_list
   VAR f_pathFindingInfo
   VAR f_FIRST_RUNNABLE
   VAR f_SECOND_RUNNABLE
   VAR f_END_RUNNABLE
   VAR f_ALREADY_ENDED_RUNNABLE
   VAR f_currentPassRunnable
   MESSAGE initFields_MultipassWaypointPathRunnable METHOD jm1()
   MESSAGE jinit_MultipassWaypointPathRunnable_0 METHOD jm2()
   METHOD setRunning_1(l_isRunning)
   METHOD run_0()
   METHOD reset2_0()
   METHOD finish_0()
   METHOD isDone_0()
   METHOD reset_0()
   METHOD processFirstRunnable_0()
   METHOD processSecondRunnable_0()
   METHOD processEndRunnable_0()
ENDCLASS

CREATE CLASS MultipassWaypointPathRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultipassWaypointPathRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultipassWaypointPathRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultipassWaypointPathRunnable_jstatics
   RETURN Self

METHOD jm1() CLASS MultipassWaypointPathRunnable
   MultipassWaypointPathRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicArrayListUtil := BasicArrayListUtil_jcls():getInstance_0()
    ::f_multipassState := MultipassState():jinit_MultipassState_0()
    ::f_done := .F.
    ::f_list := Self:f_basicArrayListUtil:getImmutableInstance_0()
    ::f_pathFindingInfo := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
    ::f_FIRST_RUNNABLE := MultipassWaypointPathRunnable_FirstRunnable():jinit_MultipassWaypointPathRunna_60beb06bc3( Self )
    ::f_SECOND_RUNNABLE := MultipassWaypointPathRunnable_SecondRunnable():jinit_MultipassWaypointPathRunna_5bcd7e8a3f( Self )
    ::f_END_RUNNABLE := MultipassWaypointPathRunnable_EndRunnable():jinit_MultipassWaypointPathRunna_c6fe7db12e( Self )
    ::f_ALREADY_ENDED_RUNNABLE := MultipassWaypointPathRunnable_Mu_02555ab4c5():jinit_MultipassWaypointPathRunna_976ca524b1()
    ::f_currentPassRunnable := Self:f_FIRST_RUNNABLE
   RETURN Self

    
METHOD jm2() CLASS MultipassWaypointPathRunnable
   ::WaypointPathRunnableBase:jinit_WaypointPathRunnableBase_0()
   ::initFields_MultipassWaypointPathRunnable()
   RETURN Self

    
METHOD setRunning_1(l_isRunning) CLASS MultipassWaypointPathRunnable
        Self:f_runningP := l_isRunning
        IF Self:f_runningP
            ::reset_0()
            Self:f_done := .F.
        ENDIF
    RETURN NIL

    
METHOD run_0() CLASS MultipassWaypointPathRunnable
   LOCAL l_logUtil, jvcN72279, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_currentPassRunnable:run_0()
        RECOVER USING jvcN72279
            IF ValType( jvcN72279 ) != "C"
                jvcN72279 := JR_Caught( jvcN72279 )
                IF JR_InstanceOf( jvcN72279, "Exception" )
                l_e := jvcN72279
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
            ::setRunning_1( .F. )
                ELSE
                    Break( jvcN72279 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD reset2_0() CLASS MultipassWaypointPathRunnable
        Self:f_multipassState:f_step := 0
        Self:f_multipassState:f_iteration := 0
        Self:f_multipassState:f_iteration2 := 0
        Self:f_pathFindingInfo := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
    RETURN NIL

    
METHOD finish_0() CLASS MultipassWaypointPathRunnable
        ::reset2_0()
        Self:f_currentPassRunnable := Self:f_ALREADY_ENDED_RUNNABLE
        Self:f_done := .T.
    RETURN NIL

    
METHOD isDone_0() CLASS MultipassWaypointPathRunnable
        RETURN Self:f_done

    
METHOD reset_0() CLASS MultipassWaypointPathRunnable
        ::reset2_0()
        Self:f_currentPassRunnable := Self:f_FIRST_RUNNABLE
        Self:f_done := .F.
    RETURN NIL

    
METHOD processFirstRunnable_0() CLASS MultipassWaypointPathRunnable
   LOCAL l_geographicMapCellPosition, l_localPathFindingInfo, jvcN72945, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_pathFindingLayer:getWaypointRunnableLogHelper_0():start_1( Self:f_pathFindingLayer )
            ::reset2_0()
            l_geographicMapCellPosition := Self:f_pathFindingLayer:getCurrentGeographicMapCellPosition_0()
            IF ( l_geographicMapCellPosition == NIL )
                Break( JR_Throwable( Exception():jinit_Exception_1( e"Should never be running here" ) ) )
            ENDIF
            Self:f_pathFindingInfo := Self:f_targetPathFindingLayer:getWaypointBehavior_0():getWaypoint_0():getPathFindingInfo_1( l_geographicMapCellPosition )
            l_localPathFindingInfo := Self:f_pathFindingInfo
            Self:f_list := Self:f_targetPathFindingLayer:getWaypointBehavior_0():getWaypoint_0():getPathsList_3( l_geographicMapCellPosition, l_localPathFindingInfo, Self:f_multipassState )
            IF ( ! JR_Eq( Self:f_list, Self:f_basicArrayListUtil:getImmutableInstance_0() ) )
                Self:f_END_RUNNABLE:run_0()
            ELSE
                Self:f_currentPassRunnable := Self:f_SECOND_RUNNABLE
            ENDIF
        RECOVER USING jvcN72945
            IF ValType( jvcN72945 ) != "C"
                jvcN72945 := JR_Caught( jvcN72945 )
                IF JR_InstanceOf( jvcN72945, "Exception" )
                l_e := jvcN72945
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
            ::setRunning_1( .F. )
            ::finish_0()
                ELSE
                    Break( jvcN72945 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD processSecondRunnable_0() CLASS MultipassWaypointPathRunnable
   LOCAL l_geographicMapCellPosition, l_localPathFindingInfo, jvcN73655, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_geographicMapCellPosition := Self:f_pathFindingLayer:getCurrentGeographicMapCellPosition_0()
            l_localPathFindingInfo := Self:f_pathFindingInfo
            Self:f_list := Self:f_targetPathFindingLayer:getWaypointBehavior_0():getWaypoint_0():getPathsList_3( l_geographicMapCellPosition, l_localPathFindingInfo, Self:f_multipassState )
            IF ( ! JR_Eq( Self:f_list, Self:f_basicArrayListUtil:getImmutableInstance_0() ) )
                Self:f_END_RUNNABLE:run_0()
            ENDIF
        RECOVER USING jvcN73655
            IF ValType( jvcN73655 ) != "C"
                jvcN73655 := JR_Caught( jvcN73655 )
                IF JR_InstanceOf( jvcN73655, "Exception" )
                l_e := jvcN73655
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
            ::setRunning_1( .F. )
            ::finish_0()
                ELSE
                    Break( jvcN73655 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD processEndRunnable_0() CLASS MultipassWaypointPathRunnable
   LOCAL l_waypointBehavior, jvcN74151, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_waypointBehavior := Self:f_pathFindingLayer:getWaypointBehavior_0()
            l_waypointBehavior:setWaypointPathsList_1( Self:f_list )
            Self:f_pathFindingLayer:getWaypointRunnableLogHelper_0():end_1( Self:f_pathFindingLayer )
        RECOVER USING jvcN74151
            IF ValType( jvcN74151 ) != "C"
                jvcN74151 := JR_Caught( jvcN74151 )
                IF JR_InstanceOf( jvcN74151, "Exception" )
                l_e := jvcN74151
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
            ::setRunning_1( .F. )
                ELSE
                    Break( jvcN74151 )
                ENDIF
            ENDIF
        END SEQUENCE
        ::finish_0()
    RETURN NIL


CREATE CLASS MultipassWaypointPathRunnable_FirstRunnable INHERIT ARunnable
   VAR f_multipassWaypointPathRunnable
   MESSAGE initFields_MultipassWaypointPath_b5f7df30aa METHOD jm1()
   MESSAGE jinit_MultipassWaypointPathRunna_60beb06bc3 METHOD jm2(l_multipassWaypointPathRunnable)
   METHOD run_0()
ENDCLASS

CREATE CLASS MultipassWaypointPathRunnable_FirstRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultipassWaypointPathRunnable_FirstRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultipassWaypointPathRunnable_FirstRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultipassWaypointPathRunnable_FirstRunnable_jstatics
   RETURN Self

METHOD jm1() CLASS MultipassWaypointPathRunnable_FirstRunnable
   MultipassWaypointPathRunnable_FirstRunnable_jcls()
   RETURN Self

        
METHOD jm2(l_multipassWaypointPathRunnable) CLASS MultipassWaypointPathRunnable_FirstRunnable
   ::ARunnable:jinit_ARunnable_0()
   ::initFields_MultipassWaypointPath_b5f7df30aa()
            Self:f_multipassWaypointPathRunnable := l_multipassWaypointPathRunnable
   RETURN Self

        
METHOD run_0() CLASS MultipassWaypointPathRunnable_FirstRunnable
            Self:f_multipassWaypointPathRunnable:processFirstRunnable_0()
        RETURN NIL


CREATE CLASS MultipassWaypointPathRunnable_SecondRunnable INHERIT ARunnable
   VAR f_multipassWaypointPathRunnable
   MESSAGE initFields_MultipassWaypointPath_41ed92c894 METHOD jm1()
   MESSAGE jinit_MultipassWaypointPathRunna_5bcd7e8a3f METHOD jm2(l_multipassWaypointPathRunnable)
   METHOD run_0()
ENDCLASS

CREATE CLASS MultipassWaypointPathRunnable_SecondRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultipassWaypointPathRunnable_SecondRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultipassWaypointPathRunnable_SecondRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultipassWaypointPathRunnable_SecondRunnable_jstatics
   RETURN Self

METHOD jm1() CLASS MultipassWaypointPathRunnable_SecondRunnable
   MultipassWaypointPathRunnable_SecondRunnable_jcls()
   RETURN Self

        
METHOD jm2(l_multipassWaypointPathRunnable) CLASS MultipassWaypointPathRunnable_SecondRunnable
   ::ARunnable:jinit_ARunnable_0()
   ::initFields_MultipassWaypointPath_41ed92c894()
            Self:f_multipassWaypointPathRunnable := l_multipassWaypointPathRunnable
   RETURN Self

        
METHOD run_0() CLASS MultipassWaypointPathRunnable_SecondRunnable
            Self:f_multipassWaypointPathRunnable:processSecondRunnable_0()
        RETURN NIL


CREATE CLASS MultipassWaypointPathRunnable_EndRunnable INHERIT ARunnable
   VAR f_multipassWaypointPathRunnable
   MESSAGE initFields_MultipassWaypointPath_e1cc0b1715 METHOD jm1()
   MESSAGE jinit_MultipassWaypointPathRunna_c6fe7db12e METHOD jm2(l_multipassWaypointPathRunnable)
   METHOD run_0()
ENDCLASS

CREATE CLASS MultipassWaypointPathRunnable_EndRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultipassWaypointPathRunnable_EndRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultipassWaypointPathRunnable_EndRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultipassWaypointPathRunnable_EndRunnable_jstatics
   RETURN Self

METHOD jm1() CLASS MultipassWaypointPathRunnable_EndRunnable
   MultipassWaypointPathRunnable_EndRunnable_jcls()
   RETURN Self

        
METHOD jm2(l_multipassWaypointPathRunnable) CLASS MultipassWaypointPathRunnable_EndRunnable
   ::ARunnable:jinit_ARunnable_0()
   ::initFields_MultipassWaypointPath_e1cc0b1715()
            Self:f_multipassWaypointPathRunnable := l_multipassWaypointPathRunnable
   RETURN Self

        
METHOD run_0() CLASS MultipassWaypointPathRunnable_EndRunnable
            Self:f_multipassWaypointPathRunnable:processEndRunnable_0()
        RETURN NIL


CREATE CLASS MultipassWaypointPathRunnable_Mu_02555ab4c5 INHERIT ARunnable
   MESSAGE initFields_MultipassWaypointPath_d144b2a599 METHOD jm1()
   MESSAGE jinit_MultipassWaypointPathRunna_976ca524b1 METHOD jm2()
   METHOD run_0()
ENDCLASS

CREATE CLASS MultipassWaypointPathRunnable_Mu_02555ab4c5_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultipassWaypointPathRunnable_Mu_02555ab4c5_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultipassWaypointPathRunnable_Mu_02555ab4c5_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultipassWaypointPathRunnable_Mu_02555ab4c5_jstatics
   RETURN Self

METHOD jm1() CLASS MultipassWaypointPathRunnable_Mu_02555ab4c5
   MultipassWaypointPathRunnable_Mu_02555ab4c5_jcls()
   RETURN Self

        
METHOD jm2() CLASS MultipassWaypointPathRunnable_Mu_02555ab4c5
            ::ARunnable:jinit_ARunnable_0(  )
            ::initFields_MultipassWaypointPath_d144b2a599()
   RETURN Self

        
METHOD run_0() CLASS MultipassWaypointPathRunnable_Mu_02555ab4c5
            Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



