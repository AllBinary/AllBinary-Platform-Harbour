// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration.profile
#include "hbclass.ch"

CREATE CLASS SavedCaptureGenericProfileDataWorkerType INHERIT GenericProfileDataWorkerType
   VAR f_path
   VAR f_lastFrame INIT 0
   MESSAGE initFields_SavedCaptureGenericPr_1193b675a4 METHOD jm1()
   MESSAGE jinit_SavedCaptureGenericProfile_5fe35197d1 METHOD jm2(l_name, l_path, l_lastFrame)
   METHOD getPath_0()
   METHOD setPath_1(l_path)
   METHOD getLastFrame_0()
   METHOD setLastFrame_1(l_lastFrame)
ENDCLASS

CREATE CLASS SavedCaptureGenericProfileDataWorkerType_jstatics
   VAR f_SAVED_CAPTURE
   METHOD jclinit()
ENDCLASS

FUNCTION SavedCaptureGenericProfileDataWorkerType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SavedCaptureGenericProfileDataWorkerType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SavedCaptureGenericProfileDataWorkerType_jstatics
    ::f_SAVED_CAPTURE := SavedCaptureGenericProfileDataWorkerType():jinit_SavedCaptureGenericProfile_5fe35197d1( ( e"Saved " + InputImageType_jcls():f_CAPTURE:getName_0() ), e"c:\\share\\captures\\2\\", 100 )
   RETURN Self

METHOD jm1() CLASS SavedCaptureGenericProfileDataWorkerType
   SavedCaptureGenericProfileDataWorkerType_jcls()
   RETURN Self

    
METHOD jm2(l_name, l_path, l_lastFrame) CLASS SavedCaptureGenericProfileDataWorkerType
        ::GenericProfileDataWorkerType:jinit_GenericProfileDataWorkerType_1( l_name )
        ::initFields_SavedCaptureGenericPr_1193b675a4()
        ::setPath_1( l_path )
        ::setLastFrame_1( l_lastFrame )
   RETURN Self

    
METHOD getPath_0() CLASS SavedCaptureGenericProfileDataWorkerType
        RETURN Self:f_path

    
METHOD setPath_1(l_path) CLASS SavedCaptureGenericProfileDataWorkerType
        Self:f_path := l_path
    RETURN NIL

    
METHOD getLastFrame_0() CLASS SavedCaptureGenericProfileDataWorkerType
        RETURN Self:f_lastFrame

    
METHOD setLastFrame_1(l_lastFrame) CLASS SavedCaptureGenericProfileDataWorkerType
        Self:f_lastFrame := l_lastFrame
    RETURN NIL



