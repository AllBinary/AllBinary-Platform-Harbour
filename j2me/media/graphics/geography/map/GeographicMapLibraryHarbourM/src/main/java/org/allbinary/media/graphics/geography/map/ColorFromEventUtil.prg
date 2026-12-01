// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS ColorFromEventUtil INHERIT JObject
   VAR f_YELLOW
   VAR f_COLOR_INT INIT 0
   METHOD initFields_ColorFromEventUtil()
   METHOD jinit_ColorFromEventUtil_0()
   METHOD getForegroundColor_1(l_gameCanvasInterface)
ENDCLASS

CREATE CLASS ColorFromEventUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ColorFromEventUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorFromEventUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorFromEventUtil_jstatics
    ::f_instance := ColorFromEventUtil():jinit_ColorFromEventUtil_0()
   RETURN Self

METHOD initFields_ColorFromEventUtil() CLASS ColorFromEventUtil
   ColorFromEventUtil_jcls()
    ::f_YELLOW := BasicColorFactory_jcls():getInstance_0():f_YELLOW
    ::f_COLOR_INT := Self:f_YELLOW:intValue_0()
   RETURN Self

METHOD jinit_ColorFromEventUtil_0() CLASS ColorFromEventUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ColorFromEventUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ColorFromEventUtil_jstatics
        RETURN ColorFromEventUtil_jcls():f_instance

    
METHOD getForegroundColor_1(l_gameCanvasInterface) CLASS ColorFromEventUtil
   LOCAL l_color, l_geographicMapCompositeInterface, l_geographicMapInterface, l_foregroundBasicColor
        l_color := Self:f_YELLOW
        l_geographicMapCompositeInterface := l_gameCanvasInterface:getLayerManager_0()
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        IF ( l_geographicMapInterface != NIL )
            l_foregroundBasicColor := l_geographicMapInterface:getForegroundBasicColor_0()
            l_color := l_foregroundBasicColor
        ENDIF
        RETURN l_color



