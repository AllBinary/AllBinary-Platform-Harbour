// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
#include "hbclass.ch"

CREATE CLASS UnitWaypointStrings INHERIT JObject
   VAR f_PATHING
   VAR f_WANDERING
   VAR f_THINKING
   VAR f_THINKING_ABOUT_TARGET
   VAR f_TARGET
   VAR f_KILL
   VAR f_STOP
   VAR f_WAYPOINT_DESTROYED_SHORT
   VAR f_WAYPOINT_DESTROYED
   VAR f_ALL_VISITED_SHORT
   VAR f_ALL_VISITED
   VAR f_ALREADY_THERE_SHORT
   VAR f_ALREADY_THERE
   VAR f_NEXT_PATH_NODE
   VAR f__ALL_VISITED_SHORT
   VAR f__ALREADY_THERE_SHORT
   VAR f_VISITED_MOST_OF_THE_PATH
   VAR f_RETURNING_AS_WAYPOINT_PATH_LIST
   METHOD initFields_UnitWaypointStrings()
   METHOD jinit_UnitWaypointStrings_0()
ENDCLASS

CREATE CLASS UnitWaypointStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION UnitWaypointStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UnitWaypointStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UnitWaypointStrings_jstatics
    ::f_instance := UnitWaypointStrings():jinit_UnitWaypointStrings_0()
   RETURN Self

METHOD initFields_UnitWaypointStrings() CLASS UnitWaypointStrings
   UnitWaypointStrings_jcls()
    ::f_PATHING := e"Pathing"
    ::f_WANDERING := e"Order?"
    ::f_THINKING := e"Thinking"
    ::f_THINKING_ABOUT_TARGET := e"Hmmm"
    ::f_TARGET := e"Target"
    ::f_KILL := e"Kill!"
    ::f_STOP := e"Stop"
    ::f_WAYPOINT_DESTROYED_SHORT := e"Uh Oh"
    ::f_WAYPOINT_DESTROYED := e"Waypoint Destroyed"
    ::f_ALL_VISITED_SHORT := e"Arrived"
    ::f_ALL_VISITED := e"All Visited"
    ::f_ALREADY_THERE_SHORT := e"Again?"
    ::f_ALREADY_THERE := e"Already There"
    ::f_NEXT_PATH_NODE := ( CommonLabels_jcls():getInstance_0():f_NEXT + e" Path Node" )
    ::f__ALL_VISITED_SHORT := e" Arrived"
    ::f__ALREADY_THERE_SHORT := e" Again?"
    ::f_VISITED_MOST_OF_THE_PATH := e" visited most of the path"
    ::f_RETURNING_AS_WAYPOINT_PATH_LIST := e" returning as waypointPathsList was runningWaypointPathList"
   RETURN Self

METHOD jinit_UnitWaypointStrings_0() CLASS UnitWaypointStrings
   ::JObject:jinit_JObject_0()
   ::initFields_UnitWaypointStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS UnitWaypointStrings_jstatics
        RETURN UnitWaypointStrings_jcls():f_instance



