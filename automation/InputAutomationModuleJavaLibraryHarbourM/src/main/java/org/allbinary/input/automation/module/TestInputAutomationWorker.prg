// Generated Code Do Not Modify
// package org.allbinary.input.automation.module
#include "hbclass.ch"

CREATE CLASS TestInputAutomationWorker INHERIT JObject
   VAR f_captureWorker
   VAR f_imageComparisonWorker
   VAR f_motionRectanglesWorker
   VAR f_changedPixelsImageComparisonResultsWorker
   VAR f_saveMotionRectanglesAsImagesWorker
   VAR f_moveMouseToFirstMotionRectangl_3705e31ddb
   METHOD initFields_TestInputAutomationWorker()
   METHOD jinit_TestInputAutomationWorker_0()
ENDCLASS

CREATE CLASS TestInputAutomationWorker_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TestInputAutomationWorker_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TestInputAutomationWorker_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TestInputAutomationWorker_jstatics
   RETURN Self

METHOD initFields_TestInputAutomationWorker() CLASS TestInputAutomationWorker
   TestInputAutomationWorker_jcls()
   RETURN Self

    
METHOD jinit_TestInputAutomationWorker_0() CLASS TestInputAutomationWorker
   ::JObject:jinit_JObject_0()
   ::initFields_TestInputAutomationWorker()
        Self:f_captureWorker := ScreenCaptureImagesWorker():jinit_ScreenCaptureImagesWorker_0()
        Self:f_changedPixelsImageComparisonResultsWorker := SaveImageComparisonWorker():jinit_SaveImageComparisonWorker_0()
        Self:f_saveMotionRectanglesAsImagesWorker := SaveMotionRectanglesResultsWorker():jinit_SaveMotionRectanglesResultsWorker_0()
        Self:f_moveMouseToFirstMotionRectangl_3705e31ddb := TestInputForMotionRectanglesResultsWorker():jinit_TestInputForMotionRectangl_721bdf61f0()
        Self:f_motionRectanglesWorker:addListenerInterface_1( Self:f_saveMotionRectanglesAsImagesWorker )
        Self:f_motionRectanglesWorker:addListenerInterface_1( Self:f_moveMouseToFirstMotionRectangl_3705e31ddb )
        Self:f_imageComparisonWorker:addListenerInterface_1( Self:f_changedPixelsImageComparisonResultsWorker )
        Self:f_imageComparisonWorker:addListenerInterface_1( Self:f_motionRectanglesWorker )
        Self:f_captureWorker:addListenerInterface_1( Self:f_imageComparisonWorker )
   RETURN Self



