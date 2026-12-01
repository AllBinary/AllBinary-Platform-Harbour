// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS WaypointPathRunnable INHERIT WaypointPathRunnableBase
   VAR f_logUtil
   METHOD initFields_WaypointPathRunnable()
   METHOD jinit_WaypointPathRunnable_0()
   METHOD run_0()
   METHOD isDone_0()
ENDCLASS

CREATE CLASS WaypointPathRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WaypointPathRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WaypointPathRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WaypointPathRunnable_jstatics
   RETURN Self

METHOD initFields_WaypointPathRunnable() CLASS WaypointPathRunnable
   WaypointPathRunnable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_WaypointPathRunnable_0() CLASS WaypointPathRunnable
   ::WaypointPathRunnableBase:jinit_WaypointPathRunnableBase_0()
   ::initFields_WaypointPathRunnable()
   RETURN Self

    
METHOD run_0() CLASS WaypointPathRunnable
   LOCAL l_waypointBehavior, l_geographicMapCellPosition, jvcN71616, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_pathFindingLayer:getWaypointRunnableLogHelper_0():start_1( Self:f_pathFindingLayer )
            l_waypointBehavior := Self:f_pathFindingLayer:getWaypointBehavior_0()
            l_geographicMapCellPosition := Self:f_pathFindingLayer:getCurrentGeographicMapCellPosition_0()
            IF ( l_geographicMapCellPosition == NIL )
                Break( JR_Throwable( Exception():jinit_Exception_1( e"Should never be running here" ) ) )
            ENDIF
            l_waypointBehavior:setWaypointPathsList_1( Self:f_targetPathFindingLayer:getWaypointBehavior_0():getWaypoint_0():getPathsListRunnable_1( l_geographicMapCellPosition ) )
            Self:f_pathFindingLayer:getWaypointRunnableLogHelper_0():end_1( Self:f_pathFindingLayer )
            JThread_jcls():sleep_1( ( 15 + (( Self:f_priorityP * 2 )) ) )
        RECOVER USING jvcN71616
            IF ValType( jvcN71616 ) != "C"
                jvcN71616 := JR_Caught( jvcN71616 )
                IF JR_InstanceOf( jvcN71616, "Exception" )
                l_e := jvcN71616
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_RUN, l_e )
            ::setRunning_1( .F. )
                ELSE
                    Break( jvcN71616 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD isDone_0() CLASS WaypointPathRunnable
        RETURN .T.



