// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.topview
#include "hbclass.ch"

CREATE CLASS BasicTopViewGeographicMapStrings INHERIT JObject
   VAR f_DEFAULT
   VAR f_OTHER
   VAR f_WALL
   VAR f_OFF_MAP
   VAR f_FLOOR
   VAR f_DOOR
   VAR f_STAIRS_UP
   VAR f_STAIRS_DOWN
   MESSAGE initFields_BasicTopViewGeographicMapStrings METHOD jm1()
   MESSAGE jinit_BasicTopViewGeographicMapStrings_0 METHOD jm2()
ENDCLASS

CREATE CLASS BasicTopViewGeographicMapStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicTopViewGeographicMapStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTopViewGeographicMapStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTopViewGeographicMapStrings_jstatics
    ::f_instance := BasicTopViewGeographicMapStrings():jinit_BasicTopViewGeographicMapStrings_0()
   RETURN Self

METHOD jm1() CLASS BasicTopViewGeographicMapStrings
   BasicTopViewGeographicMapStrings_jcls()
    ::f_DEFAULT := e"Default"
    ::f_OTHER := e"Other"
    ::f_WALL := e"Wall"
    ::f_OFF_MAP := e"OffMap"
    ::f_FLOOR := e"Floor"
    ::f_DOOR := e"Door"
    ::f_STAIRS_UP := e"StairsUp"
    ::f_STAIRS_DOWN := e"StairsDown"
   RETURN Self

METHOD jm2() CLASS BasicTopViewGeographicMapStrings
   ::JObject:jinit_JObject_0()
   ::initFields_BasicTopViewGeographicMapStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicTopViewGeographicMapStrings_jstatics
        RETURN BasicTopViewGeographicMapStrings_jcls():f_instance



