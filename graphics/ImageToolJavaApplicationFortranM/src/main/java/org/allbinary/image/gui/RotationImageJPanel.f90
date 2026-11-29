!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.image.gui
module RotationImageJPanel_m
  use JR_m
  use BufferedImage_m
  use RenderedImage_m
  use File_m
  use IOException_m
  use LogUtil_m
  use StringMaker_m
  use ImageArrayRotationUtil_m
  use ImageProcessedVisitor_m
  use ImageProcessorInput_m
  use ImageStrings_m
  use CommonSeps_m
  use CommonStrings_m
  use ActionEvent_m
  use ActionListener_m
  use Short_m
  use Thread_m
  use Graphics_m
  use Thread_m
  implicit none

  type, extends(JPanel) :: RotationImageJPanel
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(ImageStrings), pointer :: f_imageStrings => null()
    class(ImageProcessorInput), pointer :: f_imageProcessorInput => null()
    class(BufferedImage), pointer :: f_result => null()
    class(JButton), pointer :: f_generateJButton => null()
    class(JLabel), pointer :: f_jLabel1 => null()
    class(JLabel), pointer :: f_jLabel2 => null()
    class(JLabel), pointer :: f_jLabel3 => null()
    class(JPanel), pointer :: f_jPanel1 => null()
    class(JPanel), pointer :: f_jPanel2 => null()
    class(JPanel), pointer :: f_jPanel3 => null()
    class(JComboBox), pointer :: f_totalAngleJComboBox => null()
    class(JCheckBox), pointer :: f_writeOverOriginalJCheckBox => null()
  contains
    procedure :: jm_process_0 => RotationImageJPanel_jm_process_0
    procedure :: jm_initComponents_0 => RotationImageJPanel_jm_initComponents_0
    procedure :: jm_generateJButtonActionPerformed_1 => RotationImageJPanel_jm_generateJButtonActionPerformed_1
    procedure :: jm_totalAngleJComboBoxActionPerformed_1 => RotationImageJPanel_jm_totalAngleJComboBoxActionPerformed_1
    procedure :: jm_getImageProcessorInput_0 => RotationImageJPanel_jm_getImageProcessorInput_0
    procedure :: jm_setImageProcessorInput_1 => RotationImageJPanel_jm_setImageProcessorInput_1
    procedure :: jm_visit_3 => RotationImageJPanel_jm_visit_3
  end type

  ! RotationImageJPanel used as a ImageProcessedVisitor
  type, extends(ImageProcessedVisitor) :: RotationImageJPanel_jas_ImageProcessedVisitor
    class(RotationImageJPanel), pointer :: jtarget => null()
  contains
    procedure :: jm_visit_3 => RotationImageJPanel_jas_ImageProcessedVisitor_jm_visit_3
  end type


contains

  function RotationImageJPanel_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RotationImageJPanel), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RotationImageJPanel)
      jresult => object
    class is (RotationImageJPanel_jas_ImageProcessedVisitor)
      jresult => object%jtarget
    end select
  end function

  function RotationImageJPanel_jas_ImageProcessedVisitor_jnew(object) result(jresult)
    class(RotationImageJPanel), target :: object
    class(RotationImageJPanel_jas_ImageProcessedVisitor), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'RotationImageJPanel'
    jresult%jtarget => object
  end function

  recursive subroutine RotationImageJPanel_jas_ImageProcessedVisitor_jm_visit_3(this, j_generatedBufferedImage, j_nameEnding, j_index)
    class(RotationImageJPanel_jas_ImageProcessedVisitor), target :: this
    class(BufferedImage), target, optional :: j_generatedBufferedImage
    character(len=*), intent(in) :: j_nameEnding
    integer(4), value :: j_index
    call this%jtarget%jm_visit_3(j_generatedBufferedImage, j_nameEnding, j_index)
  end subroutine

  recursive function RotationImageJPanel_jnew_1(j_imageProcessorInput) result(this)
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
    class(RotationImageJPanel), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'RotationImageJPanel'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_imageStrings => ImageStrings_jm_getInstance_0()
    
    
    
    
    
    
    
    
    
    
    
        continue ! super()
        call this%jm_initComponents_0()
        this%f_imageProcessorInput => j_imageProcessorInput
  end function

  recursive subroutine RotationImageJPanel_jm_process_0(this)
    class(RotationImageJPanel), target :: this
    class(LogUtil), pointer :: j_logUtil
    character(len=:), allocatable :: j_angleAsString
    class(Thread), pointer :: jtemp1
    class(ImageArrayRotationUtil), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => Thread_jnew_0()
        call jtemp1%jm_start_0()
  end subroutine

  recursive subroutine RotationImageJPanel_jm_initComponents_0(this)
    class(RotationImageJPanel), target :: this
    class(GroupLayout), pointer :: j_jPanel1Layout
    class(GroupLayout), pointer :: j_jPanel2Layout
    class(GroupLayout), pointer :: j_jPanel3Layout
    class(GroupLayout), pointer :: j_layout
    class(JObject), pointer :: jtemp3
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jtemp5
    class(JObject), pointer :: jtemp6
    class(JObject), pointer :: jtemp7
    class(JObject), pointer :: jtemp8
    class(JObject), pointer :: jtemp9
    class(JObject), pointer :: jtemp10
    class(JObject), pointer :: jtemp11
    class(JObject), pointer :: jtemp12
    class(JObject), pointer :: jtemp13
    class(JObject), pointer :: jtemp14
    class(JObject), pointer :: jtemp15
    class(JObject), pointer :: jtemp16
    class(JObject), pointer :: jtemp17
    class(JObject), pointer :: jtemp18
    class(JObject), pointer :: jtemp19
    class(JObject), pointer :: jtemp20
    class(JObject), pointer :: jtemp21
    class(JObject), pointer :: jtemp22
    class(JObject), pointer :: jtemp23
    class(JObject), pointer :: jtemp24
    class(JObject), pointer :: jtemp25
    class(JObject), pointer :: jtemp26
    class(JObject), pointer :: jtemp27
    class(JObject), pointer :: jtemp28
    class(JObject), pointer :: jtemp29
    class(JObject), pointer :: jtemp30
    class(JObject), pointer :: jtemp31
    class(JObject), pointer :: jtemp32
    class(JObject), pointer :: jtemp33
    class(JObject), pointer :: jtemp34
    class(JObject), pointer :: jtemp35
    class(JObject), pointer :: jtemp36
    class(JObject), pointer :: jtemp37
    class(JObject), pointer :: jtemp38
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_jPanel1 => JPanel_jnew_0()
        this%f_jPanel2 => JPanel_jnew_0()
        this%f_jLabel1 => JLabel_jnew_0()
        this%f_generateJButton => JButton_jnew_0()
        this%f_totalAngleJComboBox => JComboBox_jnew_0()
        this%f_jLabel3 => JLabel_jnew_0()
        this%f_writeOverOriginalJCheckBox => JCheckBox_jnew_0()
        this%f_jPanel3 => JPanel_jnew_0()
        this%f_jLabel2 => JLabel_jnew_0()
        j_jPanel1Layout => GroupLayout_jnew_1(this%f_jPanel1)
        call this%f_jPanel1%jm_setLayout_1(j_jPanel1Layout)
        associate (jstaticref1 => org_jstatic_jdesktop())
        jtemp3 => j_jPanel1Layout%jm_createParallelGroup_1(jstaticref1%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel1Layout%jm_setHorizontalGroup_1(jtemp3%jm_add_3(0, 436, Short_jstatic_MAX_VALUE()))
        associate (jstaticref2 => org_jstatic_jdesktop())
        jtemp4 => j_jPanel1Layout%jm_createParallelGroup_1(jstaticref2%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel1Layout%jm_setVerticalGroup_1(jtemp4%jm_add_3(0, 227, Short_jstatic_MAX_VALUE()))
        call this%f_generateJButton%jm_setText_1('Generate')
        call this%f_generateJButton%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_totalAngleJComboBox%jm_setModel_1(DefaultComboBoxModel_jnew_1([JString :: JString(this%f_commonStrings%f_UP), JString(this%f_commonStrings%f_DOWN), JString('-90'), JString('90')]))
        call this%f_totalAngleJComboBox%jm_addActionListener_1(ActionListener_jnew_0())
        call this%f_jLabel3%jm_setText_1('Total Angle:')
        call this%f_writeOverOriginalJCheckBox%jm_setText_1('Write Over Original')
        j_jPanel2Layout => GroupLayout_jnew_1(this%f_jPanel2)
        call this%f_jPanel2%jm_setLayout_1(j_jPanel2Layout)
        jtemp16 => j_jPanel2Layout%jm_createSequentialGroup_0()
        jtemp15 => jtemp16%jm_add_3(8, 8, 8)
        jtemp14 => jtemp15%jm_add_1(this%f_jLabel1)
        associate (jstaticref3 => org_jstatic_jdesktop())
        jtemp13 => jtemp14%jm_addPreferredGap_1(jstaticref3%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        jtemp12 => jtemp13%jm_add_1(this%f_jLabel3)
        associate (jstaticref4 => org_jstatic_jdesktop())
        jtemp11 => jtemp12%jm_addPreferredGap_1(jstaticref4%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        associate (jstaticref5 => org_jstatic_jdesktop())
        jtemp10 => jtemp11%jm_add_4(this%f_totalAngleJComboBox, jstaticref5%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref5%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref5%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        associate (jstaticref6 => org_jstatic_jdesktop())
        jtemp9 => jtemp10%jm_addPreferredGap_1(jstaticref6%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        jtemp8 => jtemp9%jm_add_1(this%f_writeOverOriginalJCheckBox)
        associate (jstaticref7 => org_jstatic_jdesktop())
        jtemp7 => jtemp8%jm_addPreferredGap_1(jstaticref7%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        jtemp6 => jtemp7%jm_add_1(this%f_generateJButton)
        associate (jstaticref8 => org_jstatic_jdesktop())
        jtemp5 => j_jPanel2Layout%jm_createParallelGroup_1(jstaticref8%f_layout%f_GroupLayout%f_LEADING)
        end associate
        associate (jstaticref9 => org_jstatic_jdesktop())
        call j_jPanel2Layout%jm_setHorizontalGroup_1(jtemp5%jm_add_1(jtemp6%jm_addContainerGap_2(jstaticref9%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())))
        end associate
        associate (jstaticref10 => org_jstatic_jdesktop())
        jtemp22 => j_jPanel2Layout%jm_createParallelGroup_1(jstaticref10%f_layout%f_GroupLayout%f_BASELINE)
        end associate
        jtemp21 => jtemp22%jm_add_1(this%f_jLabel1)
        jtemp20 => jtemp21%jm_add_1(this%f_generateJButton)
        associate (jstaticref11 => org_jstatic_jdesktop())
        jtemp19 => jtemp20%jm_add_4(this%f_totalAngleJComboBox, jstaticref11%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref11%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref11%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        jtemp18 => jtemp19%jm_add_1(this%f_jLabel3)
        associate (jstaticref12 => org_jstatic_jdesktop())
        jtemp17 => j_jPanel2Layout%jm_createParallelGroup_1(jstaticref12%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel2Layout%jm_setVerticalGroup_1(jtemp17%jm_add_1(jtemp18%jm_add_1(this%f_writeOverOriginalJCheckBox)))
        call this%f_jLabel2%jm_setText_1('Results:')
        j_jPanel3Layout => GroupLayout_jnew_1(this%f_jPanel3)
        call this%f_jPanel3%jm_setLayout_1(j_jPanel3Layout)
        jtemp25 => j_jPanel3Layout%jm_createSequentialGroup_0()
        jtemp24 => jtemp25%jm_add_1(this%f_jLabel2)
        associate (jstaticref13 => org_jstatic_jdesktop())
        jtemp23 => j_jPanel3Layout%jm_createParallelGroup_1(jstaticref13%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel3Layout%jm_setHorizontalGroup_1(jtemp23%jm_add_1(jtemp24%jm_addContainerGap_2(377, Short_jstatic_MAX_VALUE())))
        associate (jstaticref14 => org_jstatic_jdesktop())
        jtemp26 => j_jPanel3Layout%jm_createParallelGroup_1(jstaticref14%f_layout%f_GroupLayout%f_LEADING)
        end associate
        call j_jPanel3Layout%jm_setVerticalGroup_1(jtemp26%jm_add_1(this%f_jLabel2))
        j_layout => GroupLayout_jnew_1(this)
        call this%jm_setLayout_1(j_layout)
        jtemp32 => j_layout%jm_createSequentialGroup_0()
        jtemp31 => jtemp32%jm_addContainerGap_0()
        associate (jstaticref15 => org_jstatic_jdesktop())
        jtemp30 => jtemp31%jm_add_4(this%f_jPanel3, jstaticref15%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref15%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())
        end associate
        associate (jstaticref16 => org_jstatic_jdesktop())
        jtemp29 => j_layout%jm_createParallelGroup_1(jstaticref16%f_layout%f_GroupLayout%f_LEADING)
        end associate
        associate (jstaticref17 => org_jstatic_jdesktop())
        jtemp28 => jtemp29%jm_add_5(jstaticref17%f_layout%f_GroupLayout%f_TRAILING, this%f_jPanel2, jstaticref17%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref17%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())
        end associate
        jtemp27 => jtemp28%jm_add_1(jtemp30%jm_addContainerGap_0())
        associate (jstaticref18 => org_jstatic_jdesktop())
        call j_layout%jm_setHorizontalGroup_1(jtemp27%jm_add_4(this%f_jPanel1, jstaticref18%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref18%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE()))
        end associate
        jtemp38 => j_layout%jm_createSequentialGroup_0()
        associate (jstaticref19 => org_jstatic_jdesktop())
        jtemp37 => jtemp38%jm_add_4(this%f_jPanel2, jstaticref19%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref19%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref19%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        associate (jstaticref20 => org_jstatic_jdesktop())
        jtemp36 => jtemp37%jm_addPreferredGap_1(jstaticref20%f_layout%f_LayoutStyle%f_UNRELATED)
        end associate
        associate (jstaticref21 => org_jstatic_jdesktop())
        jtemp35 => jtemp36%jm_add_4(this%f_jPanel3, jstaticref21%f_layout%f_GroupLayout%f_PREFERRED_SIZE, jstaticref21%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref21%f_layout%f_GroupLayout%f_PREFERRED_SIZE)
        end associate
        associate (jstaticref22 => org_jstatic_jdesktop())
        jtemp34 => jtemp35%jm_addPreferredGap_1(jstaticref22%f_layout%f_LayoutStyle%f_RELATED)
        end associate
        associate (jstaticref23 => org_jstatic_jdesktop())
        jtemp33 => j_layout%jm_createParallelGroup_1(jstaticref23%f_layout%f_GroupLayout%f_LEADING)
        end associate
        associate (jstaticref24 => org_jstatic_jdesktop())
        call j_layout%jm_setVerticalGroup_1(jtemp33%jm_add_1(jtemp34%jm_add_4(this%f_jPanel1, jstaticref24%f_layout%f_GroupLayout%f_DEFAULT_SIZE, jstaticref24%f_layout%f_GroupLayout%f_DEFAULT_SIZE, Short_jstatic_MAX_VALUE())))
        end associate
  end subroutine

  recursive subroutine RotationImageJPanel_jm_generateJButtonActionPerformed_1(this, j_evt)
    class(RotationImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_process_0()
  end subroutine

  recursive subroutine RotationImageJPanel_jm_totalAngleJComboBoxActionPerformed_1(this, j_evt)
    class(RotationImageJPanel), target :: this
    class(ActionEvent), target, optional :: j_evt
    continue
  end subroutine

  recursive function RotationImageJPanel_jm_getImageProcessorInput_0(this) result(jresult)
    class(RotationImageJPanel), target :: this
    class(ImageProcessorInput), pointer :: jresult
        jresult => this%f_imageProcessorInput
        return
  end function

  recursive subroutine RotationImageJPanel_jm_setImageProcessorInput_1(this, j_imageProcessorInput)
    class(RotationImageJPanel), target :: this
    class(ImageProcessorInput), target, optional :: j_imageProcessorInput
        this%f_imageProcessorInput => j_imageProcessorInput
  end subroutine

  recursive subroutine RotationImageJPanel_jm_visit_3(this, j_generatedBufferedImage, j_name, j_index)
    class(RotationImageJPanel), target :: this
    class(BufferedImage), target, optional :: j_generatedBufferedImage
    character(len=*), intent(in) :: j_name
    integer(4), value :: j_index
    class(File), pointer :: j_file
    character(len=:), allocatable :: j_filePath
    integer(4) :: j_extensionIndex
    logical :: j_isWritten
    class(JObject), pointer :: jtemp39
    class(StringMaker), pointer :: jtemp40
    class(StringMaker), pointer :: jtemp41
    class(StringMaker), pointer :: jtemp42
    class(StringMaker), pointer :: jtemp43
    class(StringMaker), pointer :: jtemp44
    class(CommonSeps), pointer :: jtemp45
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_result => j_generatedBufferedImage
        jtemp39 => this%jm_getParent_0()
        call jtemp39%jm_repaint_0()
        associate (jstaticref25 => this%f_imageProcessorInput%jm_getFiles_0())
        j_file => jstaticref25((j_index) + 1)
        end associate
        if ((.not. this%f_writeOverOriginalJCheckBox%jm_isSelected_0())) then
            j_filePath = j_file%jm_getAbsolutePath_0()
            j_extensionIndex = JR_indexOf(j_filePath, this%f_imageStrings%f_PNG_EXTENSION)
            jtemp45 => CommonSeps_jm_getInstance_0()
            jtemp44 => StringMaker_jnew_0()
            jtemp43 => jtemp44%jm_append_1(JR_substring(j_filePath, 0, j_extensionIndex))
            jtemp42 => jtemp43%jm_append_1(jtemp45%f_UNDERSCORE)
            jtemp41 => jtemp42%jm_append_1(j_name)
            jtemp40 => jtemp41%jm_append_1(this%f_imageStrings%f_PNG_EXTENSION)
            j_filePath = jtemp40%jm_toString_0()
            j_file => File_jnew_1(j_filePath)
        end if
        j_isWritten = ImageIO_jm_write_3(RenderedImage_jcast(this%f_result), this%f_imageStrings%f_PNG, j_file)
        call this%f_logUtil%jm_putF_3(((('File: ' // JR_toString(j_file)) // ' Wrote: ') // JR_boolString(j_isWritten)), this, this%f_commonStrings%f_RUN)
  end subroutine
end module RotationImageJPanel_m

