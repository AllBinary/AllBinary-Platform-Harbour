// Generated Code Do Not Modify
// package org.allbinary.game.input.form
#include "hbclass.ch"

CREATE CLASS AssignWaypointsUtil INHERIT JObject
   VAR f_logUtil
   VAR f_WAYPOINT_EVENT
   METHOD initFields_AssignWaypointsUtil()
   METHOD jinit_AssignWaypointsUtil_0()
   METHOD set_2(l_unitLayer, l_ownerAdvancedRTSGameLayer)
ENDCLASS

CREATE CLASS AssignWaypointsUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AssignWaypointsUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AssignWaypointsUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AssignWaypointsUtil_jstatics
    ::f_instance := AssignWaypointsUtil():jinit_AssignWaypointsUtil_0()
   RETURN Self

METHOD initFields_AssignWaypointsUtil() CLASS AssignWaypointsUtil
   AssignWaypointsUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_WAYPOINT_EVENT := RTSLayerEvent():jinit_RTSLayerEvent_1( NullPathFindingLayer_jcls():f_NULL_PATH_FINDING_LAYER )
   RETURN Self

METHOD jinit_AssignWaypointsUtil_0() CLASS AssignWaypointsUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AssignWaypointsUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS AssignWaypointsUtil_jstatics
        RETURN AssignWaypointsUtil_jcls():f_instance

    
METHOD set_2(l_unitLayer, l_ownerAdvancedRTSGameLayer) CLASS AssignWaypointsUtil
   LOCAL l_list, l_unitWaypointBehavior, l_index, jvforN79148, l_ownedWaypointLayer, l_waypointLayer, jvcN79034, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_list := l_ownerAdvancedRTSGameLayer:getWaypointBehavior_0():getOwnedWaypointList_0()
            l_unitWaypointBehavior := l_unitLayer:getWaypointBehavior_0()
            l_index := JR_I32( l_list:size_0() - 1 )
            jvforN79148 := .T.
            DO WHILE IIF( jvforN79148, ( jvforN79148 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
                l_ownedWaypointLayer := l_list:get_1( l_index )
                Self:f_WAYPOINT_EVENT:setRtsLayer_1( l_ownedWaypointLayer )
                l_unitWaypointBehavior:onWaypointEvent_1( Self:f_WAYPOINT_EVENT )
            ENDDO
            l_waypointLayer := PrimaryWaypointHelper_jcls():getInstance_0():getWaypointLayer_0()
            IF ( ! JR_Eq( l_waypointLayer, NullPathFindingLayer_jcls():f_NULL_PATH_FINDING_LAYER ) )
                Self:f_WAYPOINT_EVENT:setRtsLayer_1( l_waypointLayer )
                l_unitWaypointBehavior:onWaypointEvent_1( Self:f_WAYPOINT_EVENT )
            ENDIF
        RECOVER USING jvcN79034
            IF ValType( jvcN79034 ) != "C"
                jvcN79034 := JR_Caught( jvcN79034 )
                IF JR_InstanceOf( jvcN79034, "Exception" )
                l_e := jvcN79034
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"set", l_e )
                ELSE
                    Break( jvcN79034 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



