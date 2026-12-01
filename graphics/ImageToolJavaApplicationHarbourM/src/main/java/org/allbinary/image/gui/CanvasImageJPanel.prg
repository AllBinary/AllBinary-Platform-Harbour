// Generated Code Do Not Modify
// package org.allbinary.image.gui
#include "hbclass.ch"

CREATE CLASS CanvasImageJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_commonSeps
   VAR f_imageStrings
   VAR f_imageProcessorInput
   VAR f_result
   VAR f_generateJButton
   VAR f_heightReductionTextField
   VAR f_heightReductionTextField1
   VAR f_jLabel4
   VAR f_jLabel5
   VAR f_jLabel6
   VAR f_jLabel7
   VAR f_jLabel8
   VAR f_jPanel1
   VAR f_jPanel2
   VAR f_widthReductionTextField
   VAR f_widthReductionTextField1
   VAR f_writeOverOriginalJCheckBox
   METHOD initFields_CanvasImageJPanel()
   METHOD jifaces()
   METHOD jinit_CanvasImageJPanel_1(l_imageProcessorInput)
   METHOD process_0()
   METHOD initComponents_0()
   METHOD writeOverOriginalJCheckBoxActionPerformed_1(l_evt)
   METHOD generateJButtonActionPerformed_1(l_evt)
   METHOD widthReductionTextFieldActionPerformed_1(l_evt)
   METHOD widthReductionTextField1ActionPerformed_1(l_evt)
   METHOD getImageProcessorInput_0()
   METHOD setImageProcessorInput_1(l_imageProcessorInput)
   METHOD visit_3(l_generatedBufferedImage, l_name, l_index)
ENDCLASS

CREATE CLASS CanvasImageJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CanvasImageJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CanvasImageJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CanvasImageJPanel_jstatics
   RETURN Self

METHOD initFields_CanvasImageJPanel() CLASS CanvasImageJPanel
   CanvasImageJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_imageStrings := ImageStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CanvasImageJPanel
   RETURN " ImageProcessedVisitor " + ::JPanel:jifaces()

    
METHOD jinit_CanvasImageJPanel_1(l_imageProcessorInput) CLASS CanvasImageJPanel
        ::JPanel:jinit_JPanel_0(  )
        ::initFields_CanvasImageJPanel()
        ::initComponents_0()
        Self:f_imageProcessorInput := l_imageProcessorInput
   RETURN Self

    
METHOD process_0() CLASS CanvasImageJPanel
        CanvasImageJPanel_CanvasImageJPa_7800aff537():jinit_CanvasImageJPanel_CanvasIm_ab309ac60e( Self ):start_0()
    RETURN NIL

    
METHOD initComponents_0() CLASS CanvasImageJPanel
   LOCAL l_jPanel1Layout, l_jPanel2Layout, l_layout
        Self:f_writeOverOriginalJCheckBox := JCheckBox():jinit_JCheckBox_0()
        Self:f_jPanel1 := CanvasImageJPanel_CanvasImageJPa_f3d2955ae2():jinit_CanvasImageJPanel_CanvasIm_cc271b638f( Self )
        Self:f_generateJButton := JButton():jinit_JButton_0()
        Self:f_jLabel4 := JLabel():jinit_JLabel_0()
        Self:f_jPanel2 := JPanel():jinit_JPanel_0()
        Self:f_jLabel5 := JLabel():jinit_JLabel_0()
        Self:f_widthReductionTextField := JTextField():jinit_JTextField_0()
        Self:f_jLabel6 := JLabel():jinit_JLabel_0()
        Self:f_heightReductionTextField := JTextField():jinit_JTextField_0()
        Self:f_widthReductionTextField1 := JTextField():jinit_JTextField_0()
        Self:f_jLabel7 := JLabel():jinit_JLabel_0()
        Self:f_jLabel8 := JLabel():jinit_JLabel_0()
        Self:f_heightReductionTextField1 := JTextField():jinit_JTextField_0()
        Self:f_writeOverOriginalJCheckBox:setSelected_1( .T. )
        Self:f_writeOverOriginalJCheckBox:setText_1( e"Write Over Original" )
        Self:f_writeOverOriginalJCheckBox:addActionListener_1( CanvasImageJPanel_CanvasImageJPa_f3d2955ae3():jinit_CanvasImageJPanel_CanvasIm_cc271b6750( Self ) )
        l_jPanel1Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel1 )
        Self:f_jPanel1:setLayout_1( l_jPanel1Layout )
        l_jPanel1Layout:setHorizontalGroup_1( l_jPanel1Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 0, Short_jcls():f_MAX_VALUE ) )
        l_jPanel1Layout:setVerticalGroup_1( l_jPanel1Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGap_3( 0, 196, Short_jcls():f_MAX_VALUE ) )
        Self:f_generateJButton:setText_1( e"Generate" )
        Self:f_generateJButton:addActionListener_1( CanvasImageJPanel_CanvasImageJPa_f3d2955ae4():jinit_CanvasImageJPanel_CanvasIm_cc271b6b11( Self ) )
        Self:f_jLabel4:setText_1( e"Results:" )
        Self:f_jLabel5:setText_1( e"Right:" )
        Self:f_widthReductionTextField:setText_1( CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
        Self:f_widthReductionTextField:addActionListener_1( CanvasImageJPanel_CanvasImageJPa_f3d2955ae5():jinit_CanvasImageJPanel_CanvasIm_cc271b6ed2( Self ) )
        Self:f_jLabel6:setText_1( e"Bottom" )
        Self:f_heightReductionTextField:setText_1( CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
        Self:f_widthReductionTextField1:setText_1( CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
        Self:f_widthReductionTextField1:addActionListener_1( CanvasImageJPanel_CanvasImageJPa_f3d2955ae6():jinit_CanvasImageJPanel_CanvasIm_cc271b7293( Self ) )
        Self:f_jLabel7:setText_1( e"Top" )
        Self:f_jLabel8:setText_1( e"Left:" )
        Self:f_heightReductionTextField1:setText_1( CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
        l_jPanel2Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel2 )
        Self:f_jPanel2:setLayout_1( l_jPanel2Layout )
        l_jPanel2Layout:setHorizontalGroup_1( l_jPanel2Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_jPanel2Layout:createSequentialGroup_0():addContainerGap_0():addComponent_1( ::f_jLabel8 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_widthReductionTextField1, GroupLayout_jcls():f_PREFERRED_SIZE, 41, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_jLabel5 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_widthReductionTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 41, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_jLabel7 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_heightReductionTextField1, GroupLayout_jcls():f_PREFERRED_SIZE, 46, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_jLabel6 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_heightReductionTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 46, GroupLayout_jcls():f_PREFERRED_SIZE ):addContainerGap_2( 140, Short_jcls():f_MAX_VALUE ) ) )
        l_jPanel2Layout:setVerticalGroup_1( l_jPanel2Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_2( GroupLayout_jcls():f_Alignment:f_TRAILING, l_jPanel2Layout:createSequentialGroup_0():addGap_3( 0, 16, Short_jcls():f_MAX_VALUE ):addGroup_1( l_jPanel2Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_jPanel2Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel6 ):addComponent_4( ::f_heightReductionTextField, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addGroup_1( l_jPanel2Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel8 ):addComponent_4( ::f_widthReductionTextField1, GroupLayout_jcls():f_PREFERRED_SIZE, 22, GroupLayout_jcls():f_PREFERRED_SIZE ):addComponent_1( ::f_jLabel7 ):addComponent_4( ::f_heightReductionTextField1, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ) ):addGroup_1( l_jPanel2Layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_BASELINE ):addComponent_1( ::f_jLabel5 ):addComponent_4( ::f_widthReductionTextField, GroupLayout_jcls():f_PREFERRED_SIZE, 22, GroupLayout_jcls():f_PREFERRED_SIZE ) ) ) ) )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_4( ::f_jPanel2, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):addGap_3( 78, 78, 78 ) ):addGroup_1( l_layout:createSequentialGroup_0():addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addContainerGap_0():addComponent_4( ::f_jPanel1, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ):addGroup_1( l_layout:createSequentialGroup_0():addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_1( ::f_jLabel4 ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_1( ::f_writeOverOriginalJCheckBox ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_generateJButton ) ) ):addGap_3( 0, 0, Short_jcls():f_MAX_VALUE ) ) ):addContainerGap_0() ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addGroup_1( l_layout:createSequentialGroup_0():addComponent_4( ::f_jPanel2, GroupLayout_jcls():f_PREFERRED_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_PREFERRED_SIZE ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addGroup_1( l_layout:createParallelGroup_1( GroupLayout_jcls():f_Alignment:f_LEADING ):addComponent_1( ::f_generateJButton ):addComponent_1( ::f_writeOverOriginalJCheckBox ) ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_1( ::f_jLabel4 ):addPreferredGap_1( LayoutStyle_jcls():f_ComponentPlacement:f_RELATED ):addComponent_4( ::f_jPanel1, GroupLayout_jcls():f_DEFAULT_SIZE, GroupLayout_jcls():f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ) )
    RETURN NIL

    
METHOD writeOverOriginalJCheckBoxActionPerformed_1(l_evt) CLASS CanvasImageJPanel
    RETURN NIL

    
METHOD generateJButtonActionPerformed_1(l_evt) CLASS CanvasImageJPanel
        ::process_0()
    RETURN NIL

    
METHOD widthReductionTextFieldActionPerformed_1(l_evt) CLASS CanvasImageJPanel
    RETURN NIL

    
METHOD widthReductionTextField1ActionPerformed_1(l_evt) CLASS CanvasImageJPanel
    RETURN NIL

    
METHOD getImageProcessorInput_0() CLASS CanvasImageJPanel
        RETURN Self:f_imageProcessorInput

    
METHOD setImageProcessorInput_1(l_imageProcessorInput) CLASS CanvasImageJPanel
        Self:f_imageProcessorInput := l_imageProcessorInput
    RETURN NIL

    
METHOD visit_3(l_generatedBufferedImage, l_name, l_index) CLASS CanvasImageJPanel
   LOCAL l_file, l_filePath, l_extensionIndex, l_isWritten
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_VISIT, Self, Self:f_commonStrings:f_VISIT )
        Self:f_result := l_generatedBufferedImage
        ::getParent_0():repaint_0()
        l_file := Self:f_imageProcessorInput:getFiles_0()[ l_index + 1 ]
        IF ( ! Self:f_writeOverOriginalJCheckBox:isSelected_0() )
            l_filePath := l_file:getAbsolutePath_0()
            l_extensionIndex := l_filePath:indexOf_1( Self:f_imageStrings:f_PNG_EXTENSION )
            l_filePath := StringMaker():jinit_StringMaker_0():append_1( l_filePath:substring_2( 0, l_extensionIndex ) ):append_1( Self:f_commonSeps:f_UNDERSCORE ):append_1( l_name ):append_1( Self:f_imageStrings:f_PNG_EXTENSION ):toString_0()
            l_file := JFile():jinit_JFile_1( l_filePath )
        ENDIF
        l_isWritten := ImageIO_jcls():write_3( Self:f_result, ::f_imageStrings:f_PNG, l_file )
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"File: " ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_file ) ):append_1( e" Wrote: " ):appendboolean_1( l_isWritten ):toString_0(), Self, Self:f_commonStrings:f_RUN )
    RETURN NIL


CREATE CLASS CanvasImageJPanel_CanvasImageJPa_7800aff537 INHERIT JThread
   VAR f_jouter
   MESSAGE initFields_CanvasImageJPanel_Can_a42f223ae3 METHOD jm1()
   MESSAGE jinit_CanvasImageJPanel_CanvasIm_ab309ac60e METHOD jm2(l_jouter)
   METHOD run_0()
ENDCLASS

CREATE CLASS CanvasImageJPanel_CanvasImageJPa_7800aff537_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CanvasImageJPanel_CanvasImageJPa_7800aff537_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CanvasImageJPanel_CanvasImageJPa_7800aff537_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CanvasImageJPanel_CanvasImageJPa_7800aff537_jstatics
   RETURN Self

METHOD jm1() CLASS CanvasImageJPanel_CanvasImageJPa_7800aff537
   CanvasImageJPanel_CanvasImageJPa_7800aff537_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS CanvasImageJPanel_CanvasImageJPa_7800aff537
            ::JThread:jinit_JThread_0(  )
            ::initFields_CanvasImageJPanel_Can_a42f223ae3()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD run_0() CLASS CanvasImageJPanel_CanvasImageJPa_7800aff537
   LOCAL l_logUtil, l_canvasTrimUtil, l_canvasExpandUtil, l_leftReduction, l_topReduction, l_widthReduction, l_heightReduction, jvcN77438, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_canvasTrimUtil := CanvasTrimUtil_jcls():getInstance_0()
                l_canvasExpandUtil := CanvasExpandUtil_jcls():getInstance_0()
                l_leftReduction := Integer_jcls():valueOf_1( ::f_jouter:f_widthReductionTextField1:getText_0() )
                l_topReduction := Integer_jcls():valueOf_1( ::f_jouter:f_heightReductionTextField1:getText_0() )
                l_widthReduction := Integer_jcls():valueOf_1( ::f_jouter:f_widthReductionTextField:getText_0() )
                l_heightReduction := Integer_jcls():valueOf_1( ::f_jouter:f_heightReductionTextField:getText_0() )
                IF ( ( ( ( l_leftReduction <= 0 ) .OR. ( l_topReduction <= 0 ) ) .OR. ( l_widthReduction <= 0 ) ) .OR. ( l_heightReduction <= 0 ) )
                    l_canvasTrimUtil:process_6( ::f_jouter:getImageProcessorInput_0(), JR_I32( - ( l_leftReduction ) ), JR_I32( - ( l_topReduction ) ), JR_I32( - ( l_widthReduction ) ), JR_I32( - ( l_heightReduction ) ), ::f_jouter )
                ELSE
                    l_canvasExpandUtil:process_4( ::f_jouter:getImageProcessorInput_0(), l_leftReduction, l_topReduction, ::f_jouter )
                ENDIF
            RECOVER USING jvcN77438
                IF ValType( jvcN77438 ) != "C"
                    jvcN77438 := JR_Caught( jvcN77438 )
                    IF JR_InstanceOf( jvcN77438, "Exception" )
                    l_e := jvcN77438
                l_logUtil:put_4( ::f_jouter:f_commonStrings:f_EXCEPTION, Self, ::f_jouter:f_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN77438 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL


CREATE CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae2 INHERIT JPanel
   VAR f_jouter
   MESSAGE initFields_CanvasImageJPanel_Can_eb5c459bb6 METHOD jm1()
   MESSAGE jinit_CanvasImageJPanel_CanvasIm_cc271b638f METHOD jm2(l_jouter)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae2_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CanvasImageJPanel_CanvasImageJPa_f3d2955ae2_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CanvasImageJPanel_CanvasImageJPa_f3d2955ae2_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae2_jstatics
   RETURN Self

METHOD jm1() CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae2
   CanvasImageJPanel_CanvasImageJPa_f3d2955ae2_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae2
            ::JPanel:jinit_JPanel_0(  )
            ::initFields_CanvasImageJPanel_Can_eb5c459bb6()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD paint_1(l_graphics) CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae2
            IF ( ::f_jouter:f_result != NIL )
                l_graphics:drawImage_6( ::f_jouter:f_result, 0, 0, ::f_jouter:f_result:getWidth_1( NIL ), ::f_jouter:f_result:getHeight_1( NIL ), NIL )
            ENDIF
        RETURN NIL


CREATE CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae3 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_CanvasImageJPanel_Can_eb5c459bb7 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_CanvasImageJPanel_CanvasIm_cc271b6750 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae3_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CanvasImageJPanel_CanvasImageJPa_f3d2955ae3_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CanvasImageJPanel_CanvasImageJPa_f3d2955ae3_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae3_jstatics
   RETURN Self

METHOD jm1() CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae3
   CanvasImageJPanel_CanvasImageJPa_f3d2955ae3_jcls()
   RETURN Self

METHOD jifaces() CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae3
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae3
   ::JObject:jinit_JObject_0()
   ::initFields_CanvasImageJPanel_Can_eb5c459bb7()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae3
            ::f_jouter:writeOverOriginalJCheckBoxActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae4 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_CanvasImageJPanel_Can_eb5c459bb8 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_CanvasImageJPanel_CanvasIm_cc271b6b11 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae4_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CanvasImageJPanel_CanvasImageJPa_f3d2955ae4_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CanvasImageJPanel_CanvasImageJPa_f3d2955ae4_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae4_jstatics
   RETURN Self

METHOD jm1() CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae4
   CanvasImageJPanel_CanvasImageJPa_f3d2955ae4_jcls()
   RETURN Self

METHOD jifaces() CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae4
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae4
   ::JObject:jinit_JObject_0()
   ::initFields_CanvasImageJPanel_Can_eb5c459bb8()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae4
            ::f_jouter:generateJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae5 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_CanvasImageJPanel_Can_eb5c459bb9 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_CanvasImageJPanel_CanvasIm_cc271b6ed2 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae5_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CanvasImageJPanel_CanvasImageJPa_f3d2955ae5_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CanvasImageJPanel_CanvasImageJPa_f3d2955ae5_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae5_jstatics
   RETURN Self

METHOD jm1() CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae5
   CanvasImageJPanel_CanvasImageJPa_f3d2955ae5_jcls()
   RETURN Self

METHOD jifaces() CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae5
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae5
   ::JObject:jinit_JObject_0()
   ::initFields_CanvasImageJPanel_Can_eb5c459bb9()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae5
            ::f_jouter:widthReductionTextFieldActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae6 INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_CanvasImageJPanel_Can_eb5c459bba METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_CanvasImageJPanel_CanvasIm_cc271b7293 METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae6_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CanvasImageJPanel_CanvasImageJPa_f3d2955ae6_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CanvasImageJPanel_CanvasImageJPa_f3d2955ae6_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae6_jstatics
   RETURN Self

METHOD jm1() CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae6
   CanvasImageJPanel_CanvasImageJPa_f3d2955ae6_jcls()
   RETURN Self

METHOD jifaces() CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae6
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae6
   ::JObject:jinit_JObject_0()
   ::initFields_CanvasImageJPanel_Can_eb5c459bba()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS CanvasImageJPanel_CanvasImageJPa_f3d2955ae6
            ::f_jouter:widthReductionTextField1ActionPerformed_1( l_evt )
        RETURN NIL



