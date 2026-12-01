// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ImageArrayAnimation INHERIT IndexedAnimation
   VAR f_imageArray
   VAR f_totalFrames INIT 0
   VAR f_circularIndexUtil
   VAR f_anchor INIT 0
   METHOD initFields_ImageArrayAnimation()
   METHOD jinit_ImageArrayAnimation_2(l_imageArray, l_animationBehavior)
   METHOD getAnimationSize_0()
   METHOD nextFrame_0()
   METHOD previousFrame_0()
   METHOD setFrame_1(l_index)
   METHOD getFrame_0()
   METHOD getSize_0()
   METHOD setSequence_1(l_sequence)
   METHOD getSequence_0()
   METHOD getImage_1(l_index)
   METHOD getImageArray_0()
   METHOD setImageArray_1(l_imageArray)
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS ImageArrayAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageArrayAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageArrayAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageArrayAnimation_jstatics
   RETURN Self

METHOD initFields_ImageArrayAnimation() CLASS ImageArrayAnimation
   ImageArrayAnimation_jcls()
    ::f_imageArray := NullImage_jcls():f_NULL_IMAGE_ARRAY
    ::f_circularIndexUtil := CircularIndexUtil_jcls():f_NULL_CIRCULAR_INDEX_UTIL
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

    
METHOD jinit_ImageArrayAnimation_2(l_imageArray, l_animationBehavior) CLASS ImageArrayAnimation
        ::IndexedAnimation:jinit_IndexedAnimation_1( l_animationBehavior )
        ::initFields_ImageArrayAnimation()
        ::setImageArray_1( l_imageArray )
   RETURN Self

    
METHOD getAnimationSize_0() CLASS ImageArrayAnimation
        RETURN ::getSize_0()

    
METHOD nextFrame_0() CLASS ImageArrayAnimation
        Self:f_circularIndexUtil:next_0()
    RETURN NIL

    
METHOD previousFrame_0() CLASS ImageArrayAnimation
        Self:f_circularIndexUtil:previous_0()
    RETURN NIL

    
METHOD setFrame_1(l_index) CLASS ImageArrayAnimation
        Self:f_circularIndexUtil:setIndex_1( l_index )
    RETURN NIL

    
METHOD getFrame_0() CLASS ImageArrayAnimation
        RETURN Self:f_circularIndexUtil:getIndex_0()

    
METHOD getSize_0() CLASS ImageArrayAnimation
        RETURN Self:f_totalFrames

    
METHOD setSequence_1(l_sequence) CLASS ImageArrayAnimation
    RETURN NIL

    
METHOD getSequence_0() CLASS ImageArrayAnimation
        RETURN PrimitiveIntUtil_jcls():getArrayInstance_0()

    
METHOD getImage_1(l_index) CLASS ImageArrayAnimation
        RETURN Self:f_imageArray[ l_index + 1 ]

    
METHOD getImageArray_0() CLASS ImageArrayAnimation
        RETURN Self:f_imageArray

    
METHOD setImageArray_1(l_imageArray) CLASS ImageArrayAnimation
        Self:f_imageArray := l_imageArray
        Self:f_totalFrames := Len( l_imageArray )
        Self:f_circularIndexUtil := CircularIndexUtil_jcls():createInstance_1( Self:f_totalFrames )
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS ImageArrayAnimation
        l_graphics:drawImage_4( Self:f_imageArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ], l_x, l_y, Self:f_anchor )
    RETURN NIL



