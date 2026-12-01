// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS RTSGameStrings INHERIT JObject
   VAR f_DRAG_TO_SPOT
   VAR f_NOT_YOURS
   VAR f_NEW_UNIT
   VAR f_NEW_WAYPOINT
   VAR f_BUILDING
   VAR f_UPGRADE
   VAR f_DOWNGRADE
   VAR f_NO_MONEY
   VAR f_SPOT_TAKEN
   VAR f_BUILDING_COLLISION
   VAR f_STRUCTURE_TO_CLOSE
   VAR f_MAP_EDGE
   VAR f_ROAD_COLLISION
   VAR f_SELECT_BUILD_SPOT
   VAR f_BUILD_ON_PATH
   VAR f_DRAGGABLE
   METHOD initFields_RTSGameStrings()
   METHOD jinit_RTSGameStrings_0()
ENDCLASS

CREATE CLASS RTSGameStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RTSGameStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSGameStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSGameStrings_jstatics
    ::f_instance := RTSGameStrings():jinit_RTSGameStrings_0()
   RETURN Self

METHOD initFields_RTSGameStrings() CLASS RTSGameStrings
   RTSGameStrings_jcls()
    ::f_DRAG_TO_SPOT := e"Please Drag"
    ::f_NOT_YOURS := e"Not Yours"
    ::f_NEW_UNIT := e"New Unit"
    ::f_NEW_WAYPOINT := e"New Waypoint"
    ::f_BUILDING := e"Building"
    ::f_UPGRADE := e"Upgrading"
    ::f_DOWNGRADE := e"Downgrading"
    ::f_NO_MONEY := e"Not Enough Money"
    ::f_SPOT_TAKEN := e"Spot Taken"
    ::f_BUILDING_COLLISION := e"Building Collision"
    ::f_STRUCTURE_TO_CLOSE := e"Building To Close"
    ::f_MAP_EDGE := e"Map Edge"
    ::f_ROAD_COLLISION := e"Road Collision"
    ::f_SELECT_BUILD_SPOT := e"Select Build Spot"
    ::f_BUILD_ON_PATH := e"Not On Path"
    ::f_DRAGGABLE := e"Draggable"
   RETURN Self

METHOD jinit_RTSGameStrings_0() CLASS RTSGameStrings
   ::JObject:jinit_JObject_0()
   ::initFields_RTSGameStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS RTSGameStrings_jstatics
        RETURN RTSGameStrings_jcls():f_instance



