// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ImageSegmentAnimation INHERIT ImageAnimation
   VAR f_startX INIT 0
   VAR f_startY INIT 0
   VAR f_drawWidth INIT 0
   VAR f_drawHeight INIT 0
   VAR f_circularIndexUtil
   VAR f_sequenceArray
   METHOD initFields_ImageSegmentAnimation()
   METHOD jinit_ImageSegmentAnimation_3(l_image, l_sequenceArray, l_animationBehavior)
   METHOD nextFrame_0()
   METHOD previousFrame_0()
   METHOD setFrame_1(l_index)
   METHOD getFrame_0()
   METHOD getSize_0()
   METHOD setSequence_1(l_sequenceArray)
   METHOD getSequence_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD getStartX_0()
   METHOD setStartX_1(l_startX)
   METHOD getStartY_0()
   METHOD setStartY_1(l_startY)
   METHOD getDrawWidth_0()
   METHOD setDrawWidth_1(l_drawWidth)
   METHOD getDrawHeight_0()
   METHOD setDrawHeight_1(l_drawHeight)
ENDCLASS

CREATE CLASS ImageSegmentAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageSegmentAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageSegmentAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageSegmentAnimation_jstatics
   RETURN Self

METHOD initFields_ImageSegmentAnimation() CLASS ImageSegmentAnimation
   ImageSegmentAnimation_jcls()
   RETURN Self

    
METHOD jinit_ImageSegmentAnimation_3(l_image, l_sequenceArray, l_animationBehavior) CLASS ImageSegmentAnimation
        ::ImageAnimation:jinit_ImageAnimation_2( l_image, l_animationBehavior )
        ::initFields_ImageSegmentAnimation()
        Self:f_startX := 0
        Self:f_startY := 0
        Self:f_drawWidth := ::getImage_0():getWidth_0()
        Self:f_drawHeight := ::getImage_0():getHeight_0()
        Self:f_circularIndexUtil := CircularIndexUtil_jcls():createInstance_1( Self:f_drawHeight )
        Self:f_sequenceArray := l_sequenceArray
   RETURN Self

    
METHOD nextFrame_0() CLASS ImageSegmentAnimation
        Self:f_circularIndexUtil:next_0()
    RETURN NIL

    
METHOD previousFrame_0() CLASS ImageSegmentAnimation
        Self:f_circularIndexUtil:previous_0()
    RETURN NIL

    
METHOD setFrame_1(l_index) CLASS ImageSegmentAnimation
        Self:f_circularIndexUtil:setIndex_1( l_index )
    RETURN NIL

    
METHOD getFrame_0() CLASS ImageSegmentAnimation
        RETURN Self:f_circularIndexUtil:getIndex_0()

    
METHOD getSize_0() CLASS ImageSegmentAnimation
        RETURN Self:f_circularIndexUtil:getSize_0()

    
METHOD setSequence_1(l_sequenceArray) CLASS ImageSegmentAnimation
        Self:f_sequenceArray := l_sequenceArray
    RETURN NIL

    
METHOD getSequence_0() CLASS ImageSegmentAnimation
        RETURN Self:f_sequenceArray

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS ImageSegmentAnimation
    RETURN NIL

    
METHOD getStartX_0() CLASS ImageSegmentAnimation
        RETURN Self:f_startX

    
METHOD setStartX_1(l_startX) CLASS ImageSegmentAnimation
        Self:f_startX := l_startX
    RETURN NIL

    
METHOD getStartY_0() CLASS ImageSegmentAnimation
        RETURN Self:f_startY

    
METHOD setStartY_1(l_startY) CLASS ImageSegmentAnimation
        Self:f_startY := l_startY
    RETURN NIL

    
METHOD getDrawWidth_0() CLASS ImageSegmentAnimation
        RETURN Self:f_drawWidth

    
METHOD setDrawWidth_1(l_drawWidth) CLASS ImageSegmentAnimation
        Self:f_drawWidth := l_drawWidth
    RETURN NIL

    
METHOD getDrawHeight_0() CLASS ImageSegmentAnimation
        RETURN Self:f_drawHeight

    
METHOD setDrawHeight_1(l_drawHeight) CLASS ImageSegmentAnimation
        Self:f_drawHeight := l_drawHeight
    RETURN NIL



