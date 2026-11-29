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
! package org.allbinary.logic.visual.dhtml.html
module HtmlForm_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StringUtil_m
  use HtmlInput_m
  use HtmlTable_m
  implicit none

  type, extends(JObject) :: HtmlForm
    character(len=:), allocatable :: f_FORMBEGIN
    character(len=:), allocatable :: f_END
    character(len=:), allocatable :: f_FORMEND
    character(len=:), allocatable :: f_ACTION_u6
    character(len=:), allocatable :: f_GET
    character(len=:), allocatable :: f_POST
    type(JString), allocatable :: f_METHODS(:)
    character(len=:), allocatable :: f_METHOD_u6
    character(len=:), allocatable :: f_method_u0
    character(len=:), allocatable :: f_action_u0
    class(BasicArrayList), pointer :: f_inputs => null()
  contains
    procedure :: jm_setPost_0 => HtmlForm_jm_setPost_0
    procedure :: jm_setGet_0 => HtmlForm_jm_setGet_0
    procedure :: jm_addInput_1 => HtmlForm_jm_addInput_1
    procedure :: jm_addTable_1 => HtmlForm_jm_addTable_1
    procedure :: jm_toString_0 => HtmlForm_jm_toString_0
  end type


contains

  function HtmlForm_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlForm), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlForm)
      jresult => object
    end select
  end function

  recursive function HtmlForm_jnew_1(j_action) result(this)
    character(len=*), intent(in) :: j_action
    class(HtmlForm), pointer :: this
    allocate(this)
    this%jclass = 'HtmlForm'
    this%f_FORMBEGIN = ''
    this%f_END = ''
    this%f_FORMEND = ''
    this%f_ACTION_u6 = ''
    this%f_GET = ''
    this%f_POST = ''
    this%f_METHOD_u6 = ''
    this%f_method_u0 = ''
    this%f_action_u0 = ''
    this%f_FORMBEGIN = '<form '
    this%f_END = '>'
    this%f_FORMEND = '</form>'
    this%f_ACTION_u6 = JR_unescape('ACTION=\"')
    this%f_GET = JR_unescape('GET\"')
    this%f_POST = JR_unescape('POST\"')
    this%f_METHODS = [JString :: JString(this%f_GET), JString(this%f_POST)]
    this%f_METHOD_u6 = JR_unescape('METHOD=\"')
    
    
    
        this%f_action_u0 = j_action
        this%f_inputs => BasicArrayListD_jnew_0()
  end function

  recursive subroutine HtmlForm_jm_setPost_0(this)
    class(HtmlForm), target :: this
        this%f_method_u0 = this%f_POST
  end subroutine

  recursive subroutine HtmlForm_jm_setGet_0(this)
    class(HtmlForm), target :: this
        this%f_method_u0 = this%f_GET
  end subroutine

  recursive subroutine HtmlForm_jm_addInput_1(this, j_htmlInput)
    class(HtmlForm), target :: this
    class(HtmlInput), target, optional :: j_htmlInput
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_inputs%jm_add_1(j_htmlInput)
  end subroutine

  recursive subroutine HtmlForm_jm_addTable_1(this, j_htmlTable)
    class(HtmlForm), target :: this
    class(HtmlTable), target, optional :: j_htmlTable
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_inputs%jm_add_1(j_htmlTable)
  end subroutine

  recursive function HtmlForm_jm_toString_0(this) result(jresult)
    class(HtmlForm), target :: this
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: j_stringUtil
    character(len=:), allocatable :: j_result
    type(JRef), allocatable :: j_inputArray(:)
    integer(4) :: j_inputSize
    integer(4) :: j_i
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_result = j_stringUtil%f_EMPTY_STRING
        j_inputArray = this%f_inputs%jm_toArray_0()
        j_inputSize = size(j_inputArray, 1)
        j_result = this%f_FORMBEGIN
        j_result = j_result // this%f_METHOD_u6
        j_result = j_result // this%f_method_u0
        j_result = j_result // JR_unescape('\" ')
        j_result = j_result // this%f_ACTION_u6
        j_result = j_result // this%f_action_u0
        j_result = j_result // JR_unescape('\" ')
        j_result = j_result // this%f_END
        j_i = 0
        do while ((j_i < j_inputSize))
            j_result = j_result // JR_toString(j_inputArray((j_i) + 1)%v)
            j_result = j_result // ' '
            j_i = j_i + 1
        end do
        j_result = j_result // this%f_FORMEND
        jresult = j_result
        return
  end function
end module HtmlForm_m

