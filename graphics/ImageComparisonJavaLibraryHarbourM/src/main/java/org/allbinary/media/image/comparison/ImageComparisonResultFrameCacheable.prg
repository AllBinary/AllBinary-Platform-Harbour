// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison
#include "hbclass.ch"

CREATE CLASS ImageComparisonResultFrameCacheable INHERIT JObject
   VAR f_frame
   VAR f_imageComparisonResult
   MESSAGE initFields_ImageComparisonResult_32f7fa25ff METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageComparisonResultFrameCacheable_2 METHOD jm2(l_imageComparisonResult, l_frame)
   METHOD getKey_0()
   METHOD getFrame_0()
   METHOD setFrame_1(l_frame)
   METHOD getImageComparisonResult_0()
   METHOD setImageComparisonResult_1(l_imageComparisonResult)
   METHOD toString_0()
ENDCLASS

CREATE CLASS ImageComparisonResultFrameCacheable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageComparisonResultFrameCacheable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageComparisonResultFrameCacheable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageComparisonResultFrameCacheable_jstatics
   RETURN Self

METHOD jm1() CLASS ImageComparisonResultFrameCacheable
   ImageComparisonResultFrameCacheable_jcls()
   RETURN Self

METHOD jifaces() CLASS ImageComparisonResultFrameCacheable
   RETURN " CacheableInterface " + ::JObject:jifaces()

    
METHOD jm2(l_imageComparisonResult, l_frame) CLASS ImageComparisonResultFrameCacheable
   ::JObject:jinit_JObject_0()
   ::initFields_ImageComparisonResult_32f7fa25ff()
        ::setImageComparisonResult_1( l_imageComparisonResult )
        Self:f_frame := l_frame
   RETURN Self

    
METHOD getKey_0() CLASS ImageComparisonResultFrameCacheable
        RETURN Self:f_frame

    
METHOD getFrame_0() CLASS ImageComparisonResultFrameCacheable
        RETURN Self:f_frame

    
METHOD setFrame_1(l_frame) CLASS ImageComparisonResultFrameCacheable
        Self:f_frame := l_frame
    RETURN NIL

    
METHOD getImageComparisonResult_0() CLASS ImageComparisonResultFrameCacheable
        RETURN Self:f_imageComparisonResult

    
METHOD setImageComparisonResult_1(l_imageComparisonResult) CLASS ImageComparisonResultFrameCacheable
        Self:f_imageComparisonResult := l_imageComparisonResult
    RETURN NIL

    
METHOD toString_0() CLASS ImageComparisonResultFrameCacheable
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( JR_GetClass( Self ):getName_0() )
        l_stringBuffer:append_1( e" Frame: " )
        l_stringBuffer:appendlong_1( ::getFrame_0() )
        RETURN l_stringBuffer:toString_0()



