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
! package org.allbinary.logic.visual.dhtml.html.select
module HtmlSelect_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use LineReader_m
  use StringUtil_m
  use HtmlTag_m
  implicit none

  type, extends(HtmlTag) :: HtmlSelect
    character(len=:), allocatable :: f_END
    character(len=:), allocatable :: f_STARTSELECT
    character(len=:), allocatable :: f_ENDSELECT
    character(len=:), allocatable :: f_SIZE_u4
    character(len=:), allocatable :: f_NAME_u4
    character(len=:), allocatable :: f_STARTOPTION
    character(len=:), allocatable :: f_SELETED
    character(len=:), allocatable :: f_ENDOPTION
    character(len=:), allocatable :: f_before
    character(len=:), allocatable :: f_name_u0
    character(len=:), allocatable :: f_after
    character(len=:), allocatable :: f_size_u0
    character(len=:), allocatable :: f_selected
    class(BasicArrayList), pointer :: f_options => null()
    character(len=:), allocatable :: f_multiple
    logical :: f_isMultipleSelect = .false.
  contains
    procedure :: jm_addOption_1 => HtmlSelect_jm_addOption_1
    procedure :: jm_addOptions_1 => HtmlSelect_jm_addOptions_1
    procedure :: jm_setSelected_1 => HtmlSelect_jm_setSelected_1
    procedure :: jm_isMultiple_0 => HtmlSelect_jm_isMultiple_0
    procedure :: jm_setMultiple_1 => HtmlSelect_jm_setMultiple_1
    procedure :: jm_getOptions_0 => HtmlSelect_jm_getOptions_0
    procedure :: jm_toString_0 => HtmlSelect_jm_toString_0
  end type


contains

  function HtmlSelect_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlSelect), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlSelect)
      jresult => object
    end select
  end function

  recursive function HtmlSelect_jnew_4(j_before, j_size, j_name, j_after) result(this)
    character(len=*), intent(in) :: j_before
    character(len=*), intent(in) :: j_size
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_after
    class(HtmlSelect), pointer :: this
    allocate(this)
    this%jclass = 'HtmlSelect'
    this%f_END = ''
    this%f_STARTSELECT = ''
    this%f_ENDSELECT = ''
    this%f_SIZE_u4 = ''
    this%f_NAME_u4 = ''
    this%f_STARTOPTION = ''
    this%f_SELETED = ''
    this%f_ENDOPTION = ''
    this%f_before = ''
    this%f_name_u0 = ''
    this%f_after = ''
    this%f_size_u0 = ''
    this%f_selected = ''
    this%f_multiple = ''
    this%f_END = '>'
    this%f_STARTSELECT = '<SELECT '
    this%f_ENDSELECT = '</SELECT>'
    this%f_SIZE_u4 = JR_unescape('SIZE=\"')
    this%f_NAME_u4 = JR_unescape('NAME=\"')
    this%f_STARTOPTION = '<OPTION'
    this%f_SELETED = 'SELECTED'
    this%f_ENDOPTION = '</OPTION>'
    
    
    
    
    
    
    this%f_multiple = 'multiple'
    this%f_isMultipleSelect = .false.
        this%f_before = j_before
        this%f_size_u0 = j_size
        this%f_name_u0 = j_name
        this%f_after = j_after
        this%f_options => BasicArrayListD_jnew_0()
  end function

  recursive subroutine HtmlSelect_jm_addOption_1(this, j_key)
    class(HtmlSelect), target :: this
    character(len=*), intent(in) :: j_key
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_options%jm_add_1(JR_boxString(j_key))
  end subroutine

  recursive subroutine HtmlSelect_jm_addOptions_1(this, j_fileName)
    class(HtmlSelect), target :: this
    character(len=*), intent(in) :: j_fileName
    class(LineReader), pointer :: j_lineReader
    character(len=:), allocatable :: j_option
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_lineReader => LineReader_jnew_1(j_fileName)
            do while (j_lineReader%jm_hasNext_0())
                j_option = j_lineReader%jm_next_0()
                call this%jm_addOption_1(j_option)
            end do
  end subroutine

  recursive subroutine HtmlSelect_jm_setSelected_1(this, j_selected)
    class(HtmlSelect), target :: this
    character(len=*), intent(in) :: j_selected
        this%f_selected = j_selected
  end subroutine

  recursive function HtmlSelect_jm_isMultiple_0(this) result(jresult)
    class(HtmlSelect), target :: this
    logical :: jresult
        jresult = this%f_isMultipleSelect
        return
  end function

  recursive subroutine HtmlSelect_jm_setMultiple_1(this, j_value)
    class(HtmlSelect), target :: this
    logical, value :: j_value
        this%f_isMultipleSelect = j_value
  end subroutine

  recursive function HtmlSelect_jm_getOptions_0(this) result(jresult)
    class(HtmlSelect), target :: this
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: j_stringUtil
    character(len=:), allocatable :: j_result
    type(JRef), allocatable :: j_optionsArray(:)
    integer(4) :: j_optionsSize
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    logical :: jsc_N70441
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_result = j_stringUtil%f_EMPTY_STRING
        j_optionsArray = this%f_options%jm_toArray_0()
        j_optionsSize = size(j_optionsArray, 1)
        j_i = 0
        do while ((j_i < j_optionsSize))
            j_value = JR_toString(j_optionsArray((j_i) + 1)%v)
            jsc_N70441 = .true.
            if (jsc_N70441) then
                jsc_N70441 = (JR_compareTo(j_value, j_stringUtil%f_EMPTY_STRING) /= 0)
            end if
            if (jsc_N70441) then
                j_result = j_result // this%f_STARTOPTION
                j_result = j_result // this%f_END
                j_result = j_result // j_value
                j_result = j_result // this%f_ENDOPTION
            end if
            j_i = j_i + 1
        end do
        jresult = j_result
        return
  end function

  recursive function HtmlSelect_jm_toString_0(this) result(jresult)
    class(HtmlSelect), target :: this
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: j_stringUtil
    character(len=:), allocatable :: j_result
    type(JRef), allocatable :: j_attributeKeys(:)
    integer(4) :: j_attributeSize
    character(len=:), allocatable :: j_key
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    class(JObject), pointer :: jtemp1
    logical :: jsc_N71268
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_result = j_stringUtil%f_EMPTY_STRING
        jtemp1 => this%f_otherAttributes%jm_keySet_0()
        j_attributeKeys = jtemp1%jm_toArray_0()
        j_attributeSize = size(j_attributeKeys, 1)
        j_result = this%f_before
        j_result = j_result // this%f_STARTSELECT
        j_result = j_result // this%f_NAME_u4
        j_result = j_result // this%f_name_u0
        j_result = j_result // JR_unescape('\" ')
        j_result = j_result // this%f_SIZE_u4
        j_result = j_result // this%f_size_u0
        j_result = j_result // JR_unescape('\" ')
        j_i = 0
        do while ((j_i < j_attributeSize))
            j_key = JR_toString(j_attributeKeys((j_i) + 1)%v)
            j_value = JR_toString(this%f_otherAttributes%jm_get_1(j_key))
            jsc_N71268 = .true.
            if (jsc_N71268) then
                jsc_N71268 = (JR_compareTo(j_value, j_stringUtil%f_EMPTY_STRING) /= 0)
            end if
            if (jsc_N71268) then
                j_result = j_result // j_key
                j_result = j_result // JR_unescape('=\"')
                j_result = j_result // j_value
                j_result = j_result // JR_unescape('\" ')
            end if
            j_i = j_i + 1
        end do
        if (this%jm_isMultiple_0()) then
            j_result = j_result // ((' ' // this%f_multiple) // ' ')
        end if
        j_result = j_result // this%f_END
        j_result = j_result // this%jm_getOptions_0()
        j_result = j_result // this%f_ENDSELECT
        j_result = j_result // this%f_after
        jresult = j_result
        return
  end function
end module HtmlSelect_m

function HtmlSelect_jnew_4_jext(p1, p2, p3, p4) result(this)
  use HtmlSelect_m, only: JObject, HtmlSelect_jnew_4
  implicit none
      character(len=*), intent(in) :: p1
      character(len=*), intent(in) :: p2
      character(len=*), intent(in) :: p3
      character(len=*), intent(in) :: p4
  class(JObject), pointer :: this
  this => HtmlSelect_jnew_4(p1, p2, p3, p4)
end function

