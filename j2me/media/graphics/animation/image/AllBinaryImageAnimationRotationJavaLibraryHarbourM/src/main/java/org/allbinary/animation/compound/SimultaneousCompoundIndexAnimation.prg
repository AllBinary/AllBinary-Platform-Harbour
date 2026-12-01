// Generated Code Do Not Modify
// package org.allbinary.animation.compound
#include "hbclass.ch"

CREATE CLASS SimultaneousCompoundIndexAnimation INHERIT IndexedAnimation
   VAR f_animationInterfaceArray
   MESSAGE initFields_SimultaneousCompoundI_0a4888ea29 METHOD jm1()
   MESSAGE jinit_SimultaneousCompoundIndexAnimation_2 METHOD jm2(l_animationInterfaceArray, l_animationBehavior)
   METHOD setFrame_1(l_frameIndex)
   METHOD getFrame_0()
   METHOD getAnimationSize_0()
   METHOD getSize_0()
   METHOD previousFrame_0()
   METHOD nextFrame_0()
   METHOD setSequence_1(l_sequence)
   METHOD getSequence_0()
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z)
   METHOD set_1(l_gl)
   METHOD getAnimationInterfaceArray_0()
   METHOD setAnimationInterfaceArray_1(l_animationInterfaceArray)
ENDCLASS

CREATE CLASS SimultaneousCompoundIndexAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SimultaneousCompoundIndexAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimultaneousCompoundIndexAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimultaneousCompoundIndexAnimation_jstatics
   RETURN Self

METHOD jm1() CLASS SimultaneousCompoundIndexAnimation
   SimultaneousCompoundIndexAnimation_jcls()
   RETURN Self

    
METHOD jm2(l_animationInterfaceArray, l_animationBehavior) CLASS SimultaneousCompoundIndexAnimation
        ::IndexedAnimation:jinit_IndexedAnimation_1( l_animationBehavior )
        ::initFields_SimultaneousCompoundI_0a4888ea29()
        Self:f_animationInterfaceArray := l_animationInterfaceArray
   RETURN Self

    
METHOD setFrame_1(l_frameIndex) CLASS SimultaneousCompoundIndexAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:setFrame_1( l_frameIndex )
        ENDDO
    RETURN NIL

    
METHOD getFrame_0() CLASS SimultaneousCompoundIndexAnimation
        RETURN Self:f_animationInterfaceArray[ 1 ]:getFrame_0()

    
METHOD getAnimationSize_0() CLASS SimultaneousCompoundIndexAnimation
        RETURN Self:f_animationInterfaceArray[ 1 ]:getAnimationSize_0()

    
METHOD getSize_0() CLASS SimultaneousCompoundIndexAnimation
        RETURN Self:f_animationInterfaceArray[ 1 ]:getSize_0()

    
METHOD previousFrame_0() CLASS SimultaneousCompoundIndexAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:previousFrame_0()
        ENDDO
    RETURN NIL

    
METHOD nextFrame_0() CLASS SimultaneousCompoundIndexAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:nextFrame_0()
        ENDDO
    RETURN NIL

    
METHOD setSequence_1(l_sequence) CLASS SimultaneousCompoundIndexAnimation
    RETURN NIL

    
METHOD getSequence_0() CLASS SimultaneousCompoundIndexAnimation
        RETURN PrimitiveIntUtil_jcls():getArrayInstance_0()

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS SimultaneousCompoundIndexAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:paintXY_3( l_graphics, l_x, l_y )
        ENDDO
    RETURN NIL

    
METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) CLASS SimultaneousCompoundIndexAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:paintThreedXYZ_4( l_graphics, l_x, l_y, l_z )
        ENDDO
    RETURN NIL

    
METHOD set_1(l_gl) CLASS SimultaneousCompoundIndexAnimation
   LOCAL l_index
        l_index := Len( Self:f_animationInterfaceArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationInterfaceArray[ l_index + 1 ]:set_1( l_gl )
        ENDDO
    RETURN NIL

    
METHOD getAnimationInterfaceArray_0() CLASS SimultaneousCompoundIndexAnimation
        RETURN Self:f_animationInterfaceArray

    
METHOD setAnimationInterfaceArray_1(l_animationInterfaceArray) CLASS SimultaneousCompoundIndexAnimation
        Self:f_animationInterfaceArray := l_animationInterfaceArray
    RETURN NIL



