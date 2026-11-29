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
! package org.allbinary.input.automation.module.actions.script.condition.processors.output
module ImageActionScriptOutput_m
  use JR_m
  use HashMap_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use ModDomHelper_m
  use StdUtil_m
  use LogUtil_m
  use StringMaker_m
  use Document_m
  use Node_m
  use NodeList_m
  use Long_m
  use Boolean_m
  use BasicProfileActionScriptOutput_m
  use ImageActionScriptOutputInterface_m
  use ImageTypes_m
  use ImageActionScriptOutputJPanel_m
  use ImageActionScriptOutputData_m
  use ImageActionScriptOutputProcessor_m
  use Boolean_m
  implicit none

  type, extends(BasicProfileActionScriptOutput) :: ImageActionScriptOutput
    logical :: f_saved = .false.
    logical :: f_display = .false.
    class(ImageTypes), pointer :: f_imageTypes => null()
    class(ImageActionScriptOutputJPanel), pointer :: f_actionScriptOutputJPanel => null()
  contains
    procedure :: jm_getActionScriptOutputJPanel_0 => ImageActionScriptOutput_jm_getActionScriptOutputJPanel_0
    procedure :: jm_toHashMap_0 => ImageActionScriptOutput_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => ImageActionScriptOutput_jm_toXmlNode_1
    procedure :: jm_process_1 => ImageActionScriptOutput_jm_process_1
    procedure :: jm_showDialog_0 => ImageActionScriptOutput_jm_showDialog_0
    procedure :: jm_isSaved_0 => ImageActionScriptOutput_jm_isSaved_0
    procedure :: jm_setSaved_1 => ImageActionScriptOutput_jm_setSaved_1
    procedure :: jm_isDisplay_0 => ImageActionScriptOutput_jm_isDisplay_0
    procedure :: jm_setDisplay_1 => ImageActionScriptOutput_jm_setDisplay_1
    procedure :: jm_future_toString_0 => ImageActionScriptOutput_jm_future_toString_0
    procedure :: jm_log_0 => ImageActionScriptOutput_jm_log_0
    procedure :: jm_getImageTypes_0 => ImageActionScriptOutput_jm_getImageTypes_0
    procedure :: jm_setImageTypes_1 => ImageActionScriptOutput_jm_setImageTypes_1
  end type

  ! ImageActionScriptOutput used as a ImageActionScriptOutputInterface
  type, extends(ImageActionScriptOutputInterface) :: ImageActionScriptOutput_jas_ImageActionScriptOutputInterface
    class(ImageActionScriptOutput), pointer :: jtarget => null()
  contains
    procedure :: jm_isSaved_0 => ImageActionScriptOutput_jas_ImageActionScriptOutputInt_0252b030
    procedure :: jm_setSaved_1 => ImageActionScriptOutput_jas_ImageActionScriptOutputInt_13ad91b5
    procedure :: jm_isDisplay_0 => ImageActionScriptOutput_jas_ImageActionScriptOutputInt_bbf3a9ab
    procedure :: jm_setDisplay_1 => ImageActionScriptOutput_jas_ImageActionScriptOutputInt_e21c3a30
    procedure :: jm_log_0 => ImageActionScriptOutput_jas_ImageActionScriptOutputInt_28bed337
    procedure :: jm_getImageTypes_0 => ImageActionScriptOutput_jas_ImageActionScriptOutputInt_0d373947
    procedure :: jm_setImageTypes_1 => ImageActionScriptOutput_jas_ImageActionScriptOutputInt_43803454
  end type

  character(len=:), allocatable, save :: ImageActionScriptOutput_jcell_NAME
  logical, save :: ImageActionScriptOutput_jset_NAME = .false.

contains

  function ImageActionScriptOutput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageActionScriptOutput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageActionScriptOutput)
      jresult => object
    class is (ImageActionScriptOutput_jas_ImageActionScriptOutputInterface)
      jresult => object%jtarget
    end select
  end function

  function ImageActionScriptOutput_jas_ImageActionScriptOutputInt_a7d1db34(object) result(jresult)
    class(ImageActionScriptOutput), target :: object
    class(ImageActionScriptOutput_jas_ImageActionScriptOutputInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'ImageActionScriptOutput'
    jresult%jtarget => object
  end function

  recursive function ImageActionScriptOutput_jas_ImageActionScriptOutputInt_0252b030(this) result(jresult)
    class(ImageActionScriptOutput_jas_ImageActionScriptOutputInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isSaved_0()
  end function

  recursive subroutine ImageActionScriptOutput_jas_ImageActionScriptOutputInt_13ad91b5(this, j_saved)
    class(ImageActionScriptOutput_jas_ImageActionScriptOutputInterface), target :: this
    logical, value :: j_saved
    call this%jtarget%jm_setSaved_1(j_saved)
  end subroutine

  recursive function ImageActionScriptOutput_jas_ImageActionScriptOutputInt_bbf3a9ab(this) result(jresult)
    class(ImageActionScriptOutput_jas_ImageActionScriptOutputInterface), target :: this
    logical :: jresult
    jresult = this%jtarget%jm_isDisplay_0()
  end function

  recursive subroutine ImageActionScriptOutput_jas_ImageActionScriptOutputInt_e21c3a30(this, j_display)
    class(ImageActionScriptOutput_jas_ImageActionScriptOutputInterface), target :: this
    logical, value :: j_display
    call this%jtarget%jm_setDisplay_1(j_display)
  end subroutine

  recursive subroutine ImageActionScriptOutput_jas_ImageActionScriptOutputInt_28bed337(this)
    class(ImageActionScriptOutput_jas_ImageActionScriptOutputInterface), target :: this
    call this%jtarget%jm_log_0()
  end subroutine

  recursive function ImageActionScriptOutput_jas_ImageActionScriptOutputInt_0d373947(this) result(jresult)
    class(ImageActionScriptOutput_jas_ImageActionScriptOutputInterface), target :: this
    class(ImageTypes), pointer :: jresult
    jresult => this%jtarget%jm_getImageTypes_0()
  end function

  recursive subroutine ImageActionScriptOutput_jas_ImageActionScriptOutputInt_43803454(this, j_imageTypes)
    class(ImageActionScriptOutput_jas_ImageActionScriptOutputInterface), target :: this
    class(ImageTypes), target, optional :: j_imageTypes
    call this%jtarget%jm_setImageTypes_1(j_imageTypes)
  end subroutine

  function ImageActionScriptOutput_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. ImageActionScriptOutput_jset_NAME) then
      ImageActionScriptOutput_jset_NAME = .true.
      ImageActionScriptOutput_jcell_NAME = 'Captures'
    end if
    jresult = ImageActionScriptOutput_jcell_NAME
  end function

  subroutine ImageActionScriptOutput_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    ImageActionScriptOutput_jset_NAME = .true.
    ImageActionScriptOutput_jcell_NAME = jvalue
  end subroutine

  recursive function ImageActionScriptOutput_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(ImageActionScriptOutput), pointer :: this
    class(Node), pointer :: j_actionNode
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_childNode
    character(len=:), allocatable :: j_booleanString
    integer(4) :: j_index
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    logical :: jtemp4
    logical :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ImageActionScriptOutput'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_saved = .false.
    this%f_display = .false.
    
    
        continue ! super()
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        j_actionNode => DomSearchHelper_jm_getNode_2(ImageActionScriptOutputData_jstatic_NAME(), j_node%jm_getChildNodes_0())
        if (associated(j_actionNode)) then
            j_nodeList => j_actionNode%jm_getChildNodes_0()
            j_index = 0
            do while ((j_index < j_nodeList%jm_getLength_0()))
                j_childNode => j_nodeList%jm_item_1(j_index)
                jtemp1 => j_childNode%jm_getNodeName_0()
                if ((jtemp1%jm_compareTo_1(ImageActionScriptOutputData_jstatic_SAVE()) == 0)) then
                    j_booleanString = DomNodeHelper_jm_getTextNodeValue_1(j_childNode)
                    jtemp5 = j_booleanString
                    call this%jm_setSaved_1(jtemp5%jm_booleanValue_0())
                else
                    jtemp2 => j_childNode%jm_getNodeName_0()
                if ((jtemp2%jm_compareTo_1(ImageActionScriptOutputData_jstatic_DISPLAY()) == 0)) then
                    j_booleanString = DomNodeHelper_jm_getTextNodeValue_1(j_childNode)
                    jtemp4 = j_booleanString
                    call this%jm_setSaved_1(jtemp4%jm_booleanValue_0())
                else
                    jtemp3 => j_childNode%jm_getNodeName_0()
                if ((jtemp3%jm_compareTo_1(ImageActionScriptOutputData_jstatic_TYPES()) == 0)) then
                    call this%jm_setImageTypes_1(ImageTypes_jnew_1(j_childNode))
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                end if
                end if
                j_index = j_index + 1
            end do
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        call this%jm_setAllowsChildren_1(.false.)
        this%f_actionScriptOutputJPanel => ImageActionScriptOutputJPanel_jnew_1(ImageActionScriptOutput_jas_ImageActionScriptOutputInt_a7d1db34(this))
  end function

  recursive function ImageActionScriptOutput_jnew_0() result(this)
    class(ImageActionScriptOutput), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'ImageActionScriptOutput'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_saved = .false.
    this%f_display = .false.
    
    
        continue ! super()
        call this%jm_setImageTypes_1(ImageTypes_jnew_0())
        call this%jm_setAllowsChildren_1(.false.)
        this%f_actionScriptOutputJPanel => ImageActionScriptOutputJPanel_jnew_1(ImageActionScriptOutput_jas_ImageActionScriptOutputInt_a7d1db34(this))
  end function

  recursive function ImageActionScriptOutput_jm_getActionScriptOutputJPanel_0(this) result(jresult)
    class(ImageActionScriptOutput), target :: this
    class(ImageActionScriptOutputJPanel), pointer :: jresult
        jresult => this%f_actionScriptOutputJPanel
        return
  end function

  recursive function ImageActionScriptOutput_jm_toHashMap_0(this) result(jresult)
    class(ImageActionScriptOutput), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp6 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp6%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2(ImageActionScriptOutputData_jstatic_DISPLAY(), JR_boolString(this%jm_isDisplay_0()))
        jdiscardRef => j_hashMap%jm_put_2(ImageActionScriptOutputData_jstatic_SAVE(), JR_boolString(this%jm_isSaved_0()))
        call this%f_logUtil%jm_putF_3(('HashMap: ' // j_hashMap%jm_toString_0()), this, 'toHashMap()')
        jresult => j_hashMap
        return
  end function

  recursive function ImageActionScriptOutput_jm_toXmlNode_1(this, j_document) result(jresult)
    class(ImageActionScriptOutput), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(Node), pointer :: j_newNode
    class(ImageTypes), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => this%BasicProfileActionScriptOutput%jm_toXmlNode_1(j_document)
        j_newNode => ModDomHelper_jm_createNodeWithValueNodes_3(j_document, ImageActionScriptOutputData_jstatic_NAME(), this%jm_toHashMap_0())
        jtemp7 => this%jm_getImageTypes_0()
        call j_newNode%jm_appendChild_1(jtemp7%jm_toXmlNode_1(j_document))
        call j_node%jm_appendChild_1(j_newNode)
        jresult => j_node
        return
  end function

  recursive subroutine ImageActionScriptOutput_jm_process_1(this, j_frame)
    class(ImageActionScriptOutput), target :: this
    integer(8), value :: j_frame
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call ImageActionScriptOutputProcessor_jm_process_2(ImageActionScriptOutput_jas_ImageActionScriptOutputInt_a7d1db34(this), j_frame)
  end subroutine

  recursive subroutine ImageActionScriptOutput_jm_showDialog_0(this)
    class(ImageActionScriptOutput), target :: this
    class(JDialog), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp8 => this%f_actionScriptOutputJPanel%jm_getCapturedImageActionJDialog_0()
        call jtemp8%jm_setVisible_1(.true.)
  end subroutine

  recursive function ImageActionScriptOutput_jm_isSaved_0(this) result(jresult)
    class(ImageActionScriptOutput), target :: this
    logical :: jresult
        jresult = this%f_saved
        return
  end function

  recursive subroutine ImageActionScriptOutput_jm_setSaved_1(this, j_saved)
    class(ImageActionScriptOutput), target :: this
    logical, value :: j_saved
        this%f_saved = j_saved
  end subroutine

  recursive function ImageActionScriptOutput_jm_isDisplay_0(this) result(jresult)
    class(ImageActionScriptOutput), target :: this
    logical :: jresult
        jresult = this%f_display
        return
  end function

  recursive subroutine ImageActionScriptOutput_jm_setDisplay_1(this, j_display)
    class(ImageActionScriptOutput), target :: this
    logical, value :: j_display
        this%f_display = j_display
  end subroutine

  recursive function ImageActionScriptOutput_jm_future_toString_0(this) result(jresult)
    class(ImageActionScriptOutput), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(ImageTypes), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(' Is Save: ')
        jdiscardRef => j_stringBuffer%jm_appendboolean_1(this%jm_isSaved_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Is Display: ')
        jdiscardRef => j_stringBuffer%jm_appendboolean_1(this%jm_isDisplay_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' ')
        jtemp9 => this%jm_getImageTypes_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp9%jm_toString_0())
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive subroutine ImageActionScriptOutput_jm_log_0(this)
    class(ImageActionScriptOutput), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%jm_future_toString_0(), this, 'log')
  end subroutine

  recursive function ImageActionScriptOutput_jm_getImageTypes_0(this) result(jresult)
    class(ImageActionScriptOutput), target :: this
    class(ImageTypes), pointer :: jresult
        jresult => this%f_imageTypes
        return
  end function

  recursive subroutine ImageActionScriptOutput_jm_setImageTypes_1(this, j_imageTypes)
    class(ImageActionScriptOutput), target :: this
    class(ImageTypes), target, optional :: j_imageTypes
        this%f_imageTypes => j_imageTypes
  end subroutine
end module ImageActionScriptOutput_m

function ImageActionScriptOutput_jnew_0_jext() result(this)
  use ImageActionScriptOutput_m, only: JObject, ImageActionScriptOutput_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => ImageActionScriptOutput_jnew_0()
end function

