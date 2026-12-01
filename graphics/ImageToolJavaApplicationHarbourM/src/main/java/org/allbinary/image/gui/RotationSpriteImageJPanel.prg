// Generated Code Do Not Modify
// package org.allbinary.image.gui
#include "hbclass.ch"

CREATE CLASS RotationSpriteImageJPanel INHERIT JPanel
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_imageStrings
   VAR f_imageProcessorInput
   VAR f_result
   VAR f_generateJButton
   VAR f_jLabel1
   VAR f_jLabel2
   VAR f_jLabel3
   VAR f_jPanel1
   VAR f_jPanel2
   VAR f_jPanel3
   VAR f_totalAngleJComboBox
   VAR f_totalFramesJComboBox
   VAR f_writeOverOriginalJCheckBox
   METHOD initFields_RotationSpriteImageJPanel()
   METHOD jifaces()
   METHOD jinit_RotationSpriteImageJPanel_1(l_imageProcessorInput)
   METHOD process_0()
   METHOD initComponents_0()
   METHOD generateJButtonActionPerformed_1(l_evt)
   METHOD totalAngleJComboBoxActionPerformed_1(l_evt)
   METHOD getImageProcessorInput_0()
   METHOD setImageProcessorInput_1(l_imageProcessorInput)
ENDCLASS

CREATE CLASS RotationSpriteImageJPanel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RotationSpriteImageJPanel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RotationSpriteImageJPanel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RotationSpriteImageJPanel_jstatics
   RETURN Self

METHOD initFields_RotationSpriteImageJPanel() CLASS RotationSpriteImageJPanel
   RotationSpriteImageJPanel_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_imageStrings := ImageStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS RotationSpriteImageJPanel
   RETURN " ImageProcessorInputCompositeInterface " + ::JPanel:jifaces()

    
METHOD jinit_RotationSpriteImageJPanel_1(l_imageProcessorInput) CLASS RotationSpriteImageJPanel
        ::JPanel:jinit_JPanel_0(  )
        ::initFields_RotationSpriteImageJPanel()
        ::initComponents_0()
        Self:f_imageProcessorInput := l_imageProcessorInput
   RETURN Self

    
METHOD process_0() CLASS RotationSpriteImageJPanel
        RotationSpriteImageJPanel_Rotati_3f93dee70d():jinit_RotationSpriteImageJPanel__fa2a9c3064( Self ):start_0()
    RETURN NIL

    
METHOD initComponents_0() CLASS RotationSpriteImageJPanel
   LOCAL l_jPanel1Layout, l_jPanel2Layout, l_jPanel3Layout, l_layout
        Self:f_jPanel1 := RotationSpriteImageJPanel_Rotati_acc120cc4c():jinit_RotationSpriteImageJPanel__9b3c33cc79( Self )
        Self:f_jPanel2 := JPanel():jinit_JPanel_0()
        Self:f_totalFramesJComboBox := JComboBox():jinit_JComboBox_0()
        Self:f_jLabel1 := JLabel():jinit_JLabel_0()
        Self:f_generateJButton := JButton():jinit_JButton_0()
        Self:f_totalAngleJComboBox := JComboBox():jinit_JComboBox_0()
        Self:f_jLabel3 := JLabel():jinit_JLabel_0()
        Self:f_writeOverOriginalJCheckBox := JCheckBox():jinit_JCheckBox_0()
        Self:f_jPanel3 := JPanel():jinit_JPanel_0()
        Self:f_jLabel2 := JLabel():jinit_JLabel_0()
        l_jPanel1Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel1 )
        Self:f_jPanel1:setLayout_1( l_jPanel1Layout )
        l_jPanel1Layout:setHorizontalGroup_1( l_jPanel1Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_3( 0, 436, Short_jcls():f_MAX_VALUE ) )
        l_jPanel1Layout:setVerticalGroup_1( l_jPanel1Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_3( 0, 227, Short_jcls():f_MAX_VALUE ) )
        Self:f_totalFramesJComboBox:setModel_1( DefaultComboBoxModel():jinit_DefaultComboBoxModel_1( { CommonPhoneStrings_jcls():getInstance_0():f_FOUR, CommonPhoneStrings_jcls():getInstance_0():f_NINE, e"18", e"20", e"36" } ) )
        Self:f_jLabel1:setText_1( e"Total Frames:" )
        Self:f_generateJButton:setText_1( e"Generate" )
        Self:f_generateJButton:addActionListener_1( RotationSpriteImageJPanel_Rotati_acc120cc4d():jinit_RotationSpriteImageJPanel__9b3c33d03a( Self ) )
        Self:f_totalAngleJComboBox:setModel_1( DefaultComboBoxModel():jinit_DefaultComboBoxModel_1( { e"360", e"90" } ) )
        Self:f_totalAngleJComboBox:addActionListener_1( RotationSpriteImageJPanel_Rotati_acc120cc4e():jinit_RotationSpriteImageJPanel__9b3c33d3fb( Self ) )
        Self:f_jLabel3:setText_1( e"Total Angle:" )
        Self:f_writeOverOriginalJCheckBox:setText_1( e"Write Over Original" )
        l_jPanel2Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel2 )
        Self:f_jPanel2:setLayout_1( l_jPanel2Layout )
        l_jPanel2Layout:setHorizontalGroup_1( l_jPanel2Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_jPanel2Layout:createSequentialGroup_0():add_3( 8, 8, 8 ):add_1( ::f_jLabel1 ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_4( ::f_totalFramesJComboBox, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_1( ::f_jLabel3 ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_4( ::f_totalAngleJComboBox, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_1( ::f_writeOverOriginalJCheckBox ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_1( ::f_generateJButton ):addContainerGap_2( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ) )
        l_jPanel2Layout:setVerticalGroup_1( l_jPanel2Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_jPanel2Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_BASELINE ):add_1( ::f_jLabel1 ):add_4( ::f_totalFramesJComboBox, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):add_1( ::f_generateJButton ):add_4( ::f_totalAngleJComboBox, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):add_1( ::f_jLabel3 ):add_1( ::f_writeOverOriginalJCheckBox ) ) )
        Self:f_jLabel2:setText_1( e"Results:" )
        l_jPanel3Layout := GroupLayout():jinit_GroupLayout_1( Self:f_jPanel3 )
        Self:f_jPanel3:setLayout_1( l_jPanel3Layout )
        l_jPanel3Layout:setHorizontalGroup_1( l_jPanel3Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_jPanel3Layout:createSequentialGroup_0():add_1( ::f_jLabel2 ):addContainerGap_2( 377, Short_jcls():f_MAX_VALUE ) ) )
        l_jPanel3Layout:setVerticalGroup_1( l_jPanel3Layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( ::f_jLabel2 ) )
        l_layout := GroupLayout():jinit_GroupLayout_1( Self )
        ::setLayout_1( l_layout )
        l_layout:setHorizontalGroup_1( l_layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_5( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_TRAILING, ::f_jPanel2, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):add_1( l_layout:createSequentialGroup_0():addContainerGap_0():add_4( ::f_jPanel3, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ):addContainerGap_0() ):add_4( ::f_jPanel1, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) )
        l_layout:setVerticalGroup_1( l_layout:createParallelGroup_1( org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_LEADING ):add_1( l_layout:createSequentialGroup_0():add_4( ::f_jPanel2, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_UNRELATED ):add_4( ::f_jPanel3, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_PREFERRED_SIZE ):addPreferredGap_1( org_jcls():f_jdesktop:f_layout:f_LayoutStyle:f_RELATED ):add_4( ::f_jPanel1, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, org_jcls():f_jdesktop:f_layout:f_GroupLayout:f_DEFAULT_SIZE, Short_jcls():f_MAX_VALUE ) ) )
    RETURN NIL

    
METHOD generateJButtonActionPerformed_1(l_evt) CLASS RotationSpriteImageJPanel
        ::process_0()
    RETURN NIL

    
METHOD totalAngleJComboBoxActionPerformed_1(l_evt) CLASS RotationSpriteImageJPanel
    RETURN NIL

    
METHOD getImageProcessorInput_0() CLASS RotationSpriteImageJPanel
        RETURN Self:f_imageProcessorInput

    
METHOD setImageProcessorInput_1(l_imageProcessorInput) CLASS RotationSpriteImageJPanel
        Self:f_imageProcessorInput := l_imageProcessorInput
    RETURN NIL


CREATE CLASS RotationSpriteImageJPanel_Rotati_3f93dee70d INHERIT JThread
   VAR f_jouter
   MESSAGE initFields_RotationSpriteImageJP_28994854b9 METHOD jm1()
   MESSAGE jinit_RotationSpriteImageJPanel__fa2a9c3064 METHOD jm2(l_jouter)
   METHOD run_0()
ENDCLASS

CREATE CLASS RotationSpriteImageJPanel_Rotati_3f93dee70d_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RotationSpriteImageJPanel_Rotati_3f93dee70d_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RotationSpriteImageJPanel_Rotati_3f93dee70d_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RotationSpriteImageJPanel_Rotati_3f93dee70d_jstatics
   RETURN Self

METHOD jm1() CLASS RotationSpriteImageJPanel_Rotati_3f93dee70d
   RotationSpriteImageJPanel_Rotati_3f93dee70d_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS RotationSpriteImageJPanel_Rotati_3f93dee70d
            ::JThread:jinit_JThread_0(  )
            ::initFields_RotationSpriteImageJP_28994854b9()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD run_0() CLASS RotationSpriteImageJPanel_Rotati_3f93dee70d
   LOCAL l_logUtil, l_generatedBufferedImageArray, l_imageProcessorInput, l_bufferedImageArray, l_index, jvforN76669, l_totalFrames, l_totalAngle, l_file, l_filePath, l_extensionIndex, l_isWritten, jvcN76540, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_generatedBufferedImageArray := NIL
                l_imageProcessorInput := ::f_jouter:getImageProcessorInput_0()
                l_bufferedImageArray := l_imageProcessorInput:getBufferedImageArray_0()
                l_index := 0
                jvforN76669 := .T.
                DO WHILE IIF( jvforN76669, ( jvforN76669 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_bufferedImageArray ) ) )
                    l_totalFrames := Integer_jcls():valueOf_1( ::f_jouter:f_totalFramesJComboBox:getSelectedItem_0() )
                    l_totalAngle := Integer_jcls():valueOf_1( ::f_jouter:f_totalAngleJComboBox:getSelectedItem_0() )
                    l_generatedBufferedImageArray := ImageJ2SERotationUtil_jcls():getInstance_0():getRotatedImages_3( l_bufferedImageArray[ l_index + 1 ], l_totalFrames, l_totalAngle )
                    ::f_jouter:f_result := ImageJ2SERotationUtil_jcls():getInstance_0():createSpriteImage_1( l_generatedBufferedImageArray )
                    ::f_jouter:getParent_0():repaint_0()
                    l_file := l_imageProcessorInput:getFiles_0()[ l_index + 1 ]
                    IF ( ! ::f_jouter:f_writeOverOriginalJCheckBox:isSelected_0() )
                        l_filePath := l_file:getAbsolutePath_0()
                        l_extensionIndex := l_filePath:indexOf_1( ::f_jouter:f_imageStrings:f_PNG_EXTENSION )
                        l_filePath := StringMaker():jinit_StringMaker_0():append_1( l_filePath:substring_2( 0, l_extensionIndex ) ):append_1( CommonSeps_jcls():getInstance_0():f_UNDERSCORE ):append_1( e"sprite" ):append_1( ::f_jouter:f_imageStrings:f_PNG_EXTENSION ):toString_0()
                        l_logUtil:putF_3( ( e"New File Path: " + l_filePath ), Self, ::f_jouter:f_commonStrings:f_RUN )
                        l_file := JFile():jinit_JFile_1( l_filePath )
                    ENDIF
                    l_isWritten := ImageIO_jcls():write_3( ::f_jouter:f_result, ::f_jouter:f_imageStrings:f_PNG, l_file )
                    l_logUtil:putF_3( ( ( ( e"File: " + JR_Str( l_file ) ) + e" Wrote: " ) + JR_BoolString( l_isWritten ) ), Self, ::f_jouter:f_commonStrings:f_RUN )
                ENDDO
            RECOVER USING jvcN76540
                IF ValType( jvcN76540 ) != "C"
                    jvcN76540 := JR_Caught( jvcN76540 )
                    IF JR_InstanceOf( jvcN76540, "Exception" )
                    l_e := jvcN76540
                l_logUtil:put_4( ::f_jouter:f_commonStrings:f_EXCEPTION, Self, ::f_jouter:f_commonStrings:f_RUN, l_e )
                    ELSE
                        Break( jvcN76540 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL


CREATE CLASS RotationSpriteImageJPanel_Rotati_acc120cc4c INHERIT JPanel
   VAR f_jouter
   MESSAGE initFields_RotationSpriteImageJP_682efce520 METHOD jm1()
   MESSAGE jinit_RotationSpriteImageJPanel__9b3c33cc79 METHOD jm2(l_jouter)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS RotationSpriteImageJPanel_Rotati_acc120cc4c_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RotationSpriteImageJPanel_Rotati_acc120cc4c_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RotationSpriteImageJPanel_Rotati_acc120cc4c_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RotationSpriteImageJPanel_Rotati_acc120cc4c_jstatics
   RETURN Self

METHOD jm1() CLASS RotationSpriteImageJPanel_Rotati_acc120cc4c
   RotationSpriteImageJPanel_Rotati_acc120cc4c_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS RotationSpriteImageJPanel_Rotati_acc120cc4c
            ::JPanel:jinit_JPanel_0(  )
            ::initFields_RotationSpriteImageJP_682efce520()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD paint_1(l_graphics) CLASS RotationSpriteImageJPanel_Rotati_acc120cc4c
            IF ( ::f_jouter:f_result != NIL )
                l_graphics:drawImage_6( ::f_jouter:f_result, 0, 0, ::f_jouter:f_result:getWidth_1( NIL ), ::f_jouter:f_result:getHeight_1( NIL ), NIL )
            ENDIF
        RETURN NIL


CREATE CLASS RotationSpriteImageJPanel_Rotati_acc120cc4d INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_RotationSpriteImageJP_682efce521 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_RotationSpriteImageJPanel__9b3c33d03a METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS RotationSpriteImageJPanel_Rotati_acc120cc4d_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RotationSpriteImageJPanel_Rotati_acc120cc4d_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RotationSpriteImageJPanel_Rotati_acc120cc4d_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RotationSpriteImageJPanel_Rotati_acc120cc4d_jstatics
   RETURN Self

METHOD jm1() CLASS RotationSpriteImageJPanel_Rotati_acc120cc4d
   RotationSpriteImageJPanel_Rotati_acc120cc4d_jcls()
   RETURN Self

METHOD jifaces() CLASS RotationSpriteImageJPanel_Rotati_acc120cc4d
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS RotationSpriteImageJPanel_Rotati_acc120cc4d
   ::JObject:jinit_JObject_0()
   ::initFields_RotationSpriteImageJP_682efce521()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS RotationSpriteImageJPanel_Rotati_acc120cc4d
            ::f_jouter:generateJButtonActionPerformed_1( l_evt )
        RETURN NIL


CREATE CLASS RotationSpriteImageJPanel_Rotati_acc120cc4e INHERIT JObject
   VAR f_jouter
   MESSAGE initFields_RotationSpriteImageJP_682efce522 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_RotationSpriteImageJPanel__9b3c33d3fb METHOD jm2(l_jouter)
   METHOD actionPerformed_1(l_evt)
ENDCLASS

CREATE CLASS RotationSpriteImageJPanel_Rotati_acc120cc4e_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RotationSpriteImageJPanel_Rotati_acc120cc4e_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RotationSpriteImageJPanel_Rotati_acc120cc4e_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RotationSpriteImageJPanel_Rotati_acc120cc4e_jstatics
   RETURN Self

METHOD jm1() CLASS RotationSpriteImageJPanel_Rotati_acc120cc4e
   RotationSpriteImageJPanel_Rotati_acc120cc4e_jcls()
   RETURN Self

METHOD jifaces() CLASS RotationSpriteImageJPanel_Rotati_acc120cc4e
   RETURN " ActionListener " + ::JObject:jifaces()

        
METHOD jm2(l_jouter) CLASS RotationSpriteImageJPanel_Rotati_acc120cc4e
   ::JObject:jinit_JObject_0()
   ::initFields_RotationSpriteImageJP_682efce522()
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD actionPerformed_1(l_evt) CLASS RotationSpriteImageJPanel_Rotati_acc120cc4e
            ::f_jouter:totalAngleJComboBoxActionPerformed_1( l_evt )
        RETURN NIL



