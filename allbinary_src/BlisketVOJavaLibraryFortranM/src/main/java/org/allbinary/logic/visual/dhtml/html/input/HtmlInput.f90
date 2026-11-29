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
! package org.allbinary.logic.visual.dhtml.html.input
module HtmlInput_m
  use JR_m
  use StringUtil_m
  use HtmlTag_m
  implicit none

  type, extends(HtmlTag) :: HtmlInput
    character(len=:), allocatable :: f_END
    character(len=:), allocatable :: f_STARTINPUT
    character(len=:), allocatable :: f_ENDINPUT
    character(len=:), allocatable :: f_TYPE_u4
    character(len=:), allocatable :: f_NAME_u4
    character(len=:), allocatable :: f_before
    character(len=:), allocatable :: f_type_u0
    character(len=:), allocatable :: f_name_u0
    character(len=:), allocatable :: f_after
  contains
    procedure :: jm_toString_0 => HtmlInput_jm_toString_0
  end type


contains

  function HtmlInput_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlInput), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlInput)
      jresult => object
    end select
  end function

  recursive function HtmlInput_jnew_4(j_before, j_type, j_name, j_after) result(this)
    character(len=*), intent(in) :: j_before
    character(len=*), intent(in) :: j_type
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_after
    class(HtmlInput), pointer :: this
    allocate(this)
    this%jclass = 'HtmlInput'
    this%f_END = ''
    this%f_STARTINPUT = ''
    this%f_ENDINPUT = ''
    this%f_TYPE_u4 = ''
    this%f_NAME_u4 = ''
    this%f_before = ''
    this%f_type_u0 = ''
    this%f_name_u0 = ''
    this%f_after = ''
    this%f_END = '>'
    this%f_STARTINPUT = '<INPUT '
    this%f_ENDINPUT = '</INPUT>'
    this%f_TYPE_u4 = JR_unescape('TYPE=\"')
    this%f_NAME_u4 = JR_unescape('NAME=\"')
    
    
    
    
        this%f_before = j_before
        this%f_type_u0 = j_type
        this%f_name_u0 = j_name
        this%f_after = j_after
  end function

  recursive function HtmlInput_jm_toString_0(this) result(jresult)
    class(HtmlInput), target :: this
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: j_stringUtil
    character(len=:), allocatable :: j_result
    type(JRef), allocatable :: j_attributeKeys(:)
    integer(4) :: j_attributeSize
    character(len=:), allocatable :: j_key
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    class(JObject), pointer :: jtemp1
    logical :: jsc_N67335
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_result = j_stringUtil%f_EMPTY_STRING
        jtemp1 => this%f_otherAttributes%jm_keySet_0()
        j_attributeKeys = jtemp1%jm_toArray_0()
        j_attributeSize = size(j_attributeKeys, 1)
        j_result = this%f_before
        j_result = j_result // this%f_STARTINPUT
        j_result = j_result // this%f_TYPE_u4
        j_result = j_result // this%f_type_u0
        j_result = j_result // JR_unescape('\" ')
        j_result = j_result // this%f_NAME_u4
        j_result = j_result // this%f_name_u0
        j_result = j_result // JR_unescape('\" ')
        j_i = 0
        do while ((j_i < j_attributeSize))
            j_key = JR_toString(j_attributeKeys((j_i) + 1)%v)
            j_value = JR_toString(this%f_otherAttributes%jm_get_1(j_key))
            jsc_N67335 = .true.
            if (jsc_N67335) then
                jsc_N67335 = (JR_compareTo(j_value, j_stringUtil%f_EMPTY_STRING) /= 0)
            end if
            if (jsc_N67335) then
                j_result = j_result // j_key
                j_result = j_result // JR_unescape('=\"')
                j_result = j_result // j_value
                j_result = j_result // JR_unescape('\" ')
            end if
            j_i = j_i + 1
        end do
        j_result = j_result // this%f_END
        j_result = j_result // this%f_ENDINPUT
        j_result = j_result // this%f_after
        jresult = j_result
        return
  end function
end module HtmlInput_m

function HtmlInput_jnew_4_jext(p1, p2, p3, p4) result(this)
  use HtmlInput_m, only: JObject, HtmlInput_jnew_4
  implicit none
      character(len=*), intent(in) :: p1
      character(len=*), intent(in) :: p2
      character(len=*), intent(in) :: p3
      character(len=*), intent(in) :: p4
  class(JObject), pointer :: this
  this => HtmlInput_jnew_4(p1, p2, p3, p4)
end function

