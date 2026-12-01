// Generated Code Do Not Modify
// package org.allbinary.vector
#include "hbclass.ch"

CREATE CLASS VectorInfo INHERIT JObject
   VAR f_width INIT 0
   VAR f_height INIT 0
   VAR f_points
   VAR f_totalFrames INIT 0
   METHOD initFields_VectorInfo()
   METHOD jinit_VectorInfo_4(l_width, l_height, l_points, l_totalFrames)
   METHOD getWidth_0()
   METHOD setWidth_1(l_width)
   METHOD getHeight_0()
   METHOD setHeight_1(l_height)
   METHOD getPoints_0()
   METHOD setPoints_1(l_points)
   METHOD getTotalFrames_0()
   METHOD setTotalFrames_1(l_totalFrames)
ENDCLASS

CREATE CLASS VectorInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VectorInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorInfo_jstatics
   RETURN Self

METHOD initFields_VectorInfo() CLASS VectorInfo
   VectorInfo_jcls()
   RETURN Self

    
METHOD jinit_VectorInfo_4(l_width, l_height, l_points, l_totalFrames) CLASS VectorInfo
   ::JObject:jinit_JObject_0()
   ::initFields_VectorInfo()
        Self:f_width := l_width
        Self:f_height := l_height
        Self:f_points := l_points
        Self:f_totalFrames := l_totalFrames
   RETURN Self

    
METHOD getWidth_0() CLASS VectorInfo
        RETURN Self:f_width

    
METHOD setWidth_1(l_width) CLASS VectorInfo
        Self:f_width := l_width
    RETURN NIL

    
METHOD getHeight_0() CLASS VectorInfo
        RETURN Self:f_height

    
METHOD setHeight_1(l_height) CLASS VectorInfo
        Self:f_height := l_height
    RETURN NIL

    
METHOD getPoints_0() CLASS VectorInfo
        RETURN Self:f_points

    
METHOD setPoints_1(l_points) CLASS VectorInfo
        Self:f_points := l_points
    RETURN NIL

    
METHOD getTotalFrames_0() CLASS VectorInfo
        RETURN Self:f_totalFrames

    
METHOD setTotalFrames_1(l_totalFrames) CLASS VectorInfo
        Self:f_totalFrames := l_totalFrames
    RETURN NIL



