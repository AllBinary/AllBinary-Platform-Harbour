// Generated Code Do Not Modify
// package org.allbinary.animation.compound
#include "hbclass.ch"

CREATE CLASS CompoundIndexedAnimation INHERIT IndexedAnimation
   VAR f_circularIndexUtil
   VAR f_animationInterfaceArray
   METHOD initFields_CompoundIndexedAnimation()
   METHOD jifaces()
   METHOD jinit_CompoundIndexedAnimation_2(l_animationInterfaceArray, l_animationBehavior)
   METHOD setFrame_1(l_index)
   METHOD getFrame_0()
   METHOD getSize_0()
   METHOD previousFrame_0()
   METHOD setSequence_1(l_sequence)
   METHOD getSequence_0()
   METHOD nextFrame_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z)
   METHOD getCurrentAnimation_0()
   METHOD nextAnimation_0()
   METHOD previousAnimation_0()
   METHOD setAnimation_1(l_index)
   METHOD getAnimationInterfaceArray_0()
   METHOD setAnimationInterfaceArray_1(l_animationInterfaceArray)
   METHOD set_1(l_gl)
ENDCLASS

CREATE CLASS CompoundIndexedAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CompoundIndexedAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompoundIndexedAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompoundIndexedAnimation_jstatics
   RETURN Self

METHOD initFields_CompoundIndexedAnimation() CLASS CompoundIndexedAnimation
   CompoundIndexedAnimation_jcls()
   RETURN Self

METHOD jifaces() CLASS CompoundIndexedAnimation
   RETURN " CompoundAnimationInterface " + ::IndexedAnimation:jifaces()

    
METHOD jinit_CompoundIndexedAnimation_2(l_animationInterfaceArray, l_animationBehavior) CLASS CompoundIndexedAnimation
        ::IndexedAnimation:jinit_IndexedAnimation_1( l_animationBehavior )
        ::initFields_CompoundIndexedAnimation()
        Self:f_animationInterfaceArray := l_animationInterfaceArray
        Self:f_circularIndexUtil := CircularIndexUtil_jcls():createInstance_1( Len( Self:f_animationInterfaceArray ) )
   RETURN Self

    
METHOD setFrame_1(l_index) CLASS CompoundIndexedAnimation
   LOCAL l_indexedAnimation
        l_indexedAnimation := Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]
        l_indexedAnimation:setFrame_1( l_index )
    RETURN NIL

    
METHOD getFrame_0() CLASS CompoundIndexedAnimation
   LOCAL l_indexedAnimation
        l_indexedAnimation := Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]
        RETURN l_indexedAnimation:getFrame_0()

    
METHOD getSize_0() CLASS CompoundIndexedAnimation
   LOCAL l_indexedAnimation
        l_indexedAnimation := Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]
        RETURN l_indexedAnimation:getSize_0()

    
METHOD previousFrame_0() CLASS CompoundIndexedAnimation
   LOCAL l_indexedAnimation
        l_indexedAnimation := Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]
        l_indexedAnimation:previousFrame_0()
    RETURN NIL

    
METHOD setSequence_1(l_sequence) CLASS CompoundIndexedAnimation
    RETURN NIL

    
METHOD getSequence_0() CLASS CompoundIndexedAnimation
        RETURN PrimitiveIntUtil_jcls():getArrayInstance_0()

    
METHOD nextFrame_0() CLASS CompoundIndexedAnimation
        Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]:nextFrame_0()
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS CompoundIndexedAnimation
        Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]:paintXY_3( l_graphics, l_x, l_y )
    RETURN NIL

    
METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) CLASS CompoundIndexedAnimation
        Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]:paintThreedXYZ_4( l_graphics, l_x, l_y, l_z )
    RETURN NIL

    
METHOD getCurrentAnimation_0() CLASS CompoundIndexedAnimation
        RETURN Self:f_animationInterfaceArray[ Self:f_circularIndexUtil:getIndex_0() + 1 ]

    
METHOD nextAnimation_0() CLASS CompoundIndexedAnimation
   LOCAL l_frame
        l_frame := ::getFrame_0()
        Self:f_circularIndexUtil:next_0()
        ::setFrame_1( l_frame )
    RETURN NIL

    
METHOD previousAnimation_0() CLASS CompoundIndexedAnimation
   LOCAL l_frame
        l_frame := ::getFrame_0()
        Self:f_circularIndexUtil:previous_0()
        ::setFrame_1( l_frame )
    RETURN NIL

    
METHOD setAnimation_1(l_index) CLASS CompoundIndexedAnimation
   LOCAL l_frame
        l_frame := ::getFrame_0()
        Self:f_circularIndexUtil:setIndex_1( l_index )
        ::setFrame_1( l_frame )
    RETURN NIL

    
METHOD getAnimationInterfaceArray_0() CLASS CompoundIndexedAnimation
        RETURN Self:f_animationInterfaceArray

    
METHOD setAnimationInterfaceArray_1(l_animationInterfaceArray) CLASS CompoundIndexedAnimation
        Self:f_animationInterfaceArray := l_animationInterfaceArray
    RETURN NIL

    
METHOD set_1(l_gl) CLASS CompoundIndexedAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:set_1( l_gl )
        ENDDO
    RETURN NIL



