// Generated Code Do Not Modify
// package org.allbinary.media.image.analysis
#include "hbclass.ch"

CREATE CLASS ColorRange INHERIT JObject
   VAR f_minRed INIT 0
   VAR f_maxRed INIT 0
   VAR f_minGreen INIT 0
   VAR f_maxGreen INIT 0
   VAR f_minBlue INIT 0
   VAR f_maxBlue INIT 0
   METHOD initFields_ColorRange()
   METHOD jifaces()
   METHOD jinit_ColorRange_0()
   METHOD getMinRed_0()
   METHOD setMinRed_1(l_minRed)
   METHOD getMaxRed_0()
   METHOD setMaxRed_1(l_maxRed)
   METHOD getMinGreen_0()
   METHOD setMinGreen_1(l_minGreen)
   METHOD getMaxGreen_0()
   METHOD setMaxGreen_1(l_maxGreen)
   METHOD getMinBlue_0()
   METHOD setMinBlue_1(l_minBlue)
   METHOD getMaxBlue_0()
   METHOD setMaxBlue_1(l_maxBlue)
   METHOD isInRange_1(l_color)
   METHOD toString_0()
ENDCLASS

CREATE CLASS ColorRange_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ColorRange_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorRange_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorRange_jstatics
   RETURN Self

METHOD initFields_ColorRange() CLASS ColorRange
   ColorRange_jcls()
   RETURN Self

METHOD jifaces() CLASS ColorRange
   RETURN " ColorRangeInterface " + ::JObject:jifaces()

    
METHOD jinit_ColorRange_0() CLASS ColorRange
   ::JObject:jinit_JObject_0()
   ::initFields_ColorRange()
        Self:f_minRed := 0
        Self:f_maxRed := 0
        Self:f_minGreen := 0
        Self:f_maxGreen := 0
        Self:f_minBlue := 0
        Self:f_maxBlue := 0
   RETURN Self

    
METHOD getMinRed_0() CLASS ColorRange
        RETURN Self:f_minRed

    
METHOD setMinRed_1(l_minRed) CLASS ColorRange
        Self:f_minRed := l_minRed
    RETURN NIL

    
METHOD getMaxRed_0() CLASS ColorRange
        RETURN Self:f_maxRed

    
METHOD setMaxRed_1(l_maxRed) CLASS ColorRange
        Self:f_maxRed := l_maxRed
    RETURN NIL

    
METHOD getMinGreen_0() CLASS ColorRange
        RETURN Self:f_minGreen

    
METHOD setMinGreen_1(l_minGreen) CLASS ColorRange
        Self:f_minGreen := l_minGreen
    RETURN NIL

    
METHOD getMaxGreen_0() CLASS ColorRange
        RETURN Self:f_maxGreen

    
METHOD setMaxGreen_1(l_maxGreen) CLASS ColorRange
        Self:f_maxGreen := l_maxGreen
    RETURN NIL

    
METHOD getMinBlue_0() CLASS ColorRange
        RETURN Self:f_minBlue

    
METHOD setMinBlue_1(l_minBlue) CLASS ColorRange
        Self:f_minBlue := l_minBlue
    RETURN NIL

    
METHOD getMaxBlue_0() CLASS ColorRange
        RETURN Self:f_maxBlue

    
METHOD setMaxBlue_1(l_maxBlue) CLASS ColorRange
        Self:f_maxBlue := l_maxBlue
    RETURN NIL

    
METHOD isInRange_1(l_color) CLASS ColorRange
        IF ( ( ( ( ( ( l_color:getRed_0() >= ::getMinRed_0() ) .AND. ( l_color:getRed_0() <= ::getMaxRed_0() ) ) .AND. ( l_color:getGreen_0() >= ::getMinGreen_0() ) ) .AND. ( l_color:getGreen_0() <= ::getMaxGreen_0() ) ) .AND. ( l_color:getBlue_0() >= ::getMinBlue_0() ) ) .AND. ( l_color:getBlue_0() <= ::getMaxBlue_0() ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD toString_0() CLASS ColorRange
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"getMinRed(): " )
        l_stringBuffer:appendint_1( ::getMinRed_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
        l_stringBuffer:append_1( e"getMaxRed(): " )
        l_stringBuffer:appendint_1( ::getMaxRed_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
        l_stringBuffer:append_1( e"getMinGreen(): " )
        l_stringBuffer:appendint_1( ::getMinGreen_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
        l_stringBuffer:append_1( e"getMaxGreen(): " )
        l_stringBuffer:appendint_1( ::getMaxGreen_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
        l_stringBuffer:append_1( e"getMinBlue(): " )
        l_stringBuffer:appendint_1( ::getMinGreen_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
        l_stringBuffer:append_1( e"getMaxBlue(): " )
        l_stringBuffer:appendint_1( ::getMaxBlue_0() )
        RETURN l_stringBuffer:toString_0()



