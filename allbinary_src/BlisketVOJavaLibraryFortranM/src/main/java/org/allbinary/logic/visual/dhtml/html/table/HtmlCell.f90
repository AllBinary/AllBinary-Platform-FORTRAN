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
! package org.allbinary.logic.visual.dhtml.html.table
module HtmlCell_m
  use JR_m
  use StringUtil_m
  use HtmlTag_m
  implicit none

  type, extends(HtmlTag) :: HtmlCell
    character(len=:), allocatable :: f_END
    character(len=:), allocatable :: f_START
    character(len=:), allocatable :: f_ENDTAG
    character(len=:), allocatable :: f_HEIGHT_u6
    character(len=:), allocatable :: f_WIDTH_u5
    character(len=:), allocatable :: f_height_u0
    character(len=:), allocatable :: f_width_u0
    character(len=:), allocatable :: f_before
    character(len=:), allocatable :: f_body
    character(len=:), allocatable :: f_after
  contains
    procedure :: jm_addText_1 => HtmlCell_jm_addText_1
    procedure :: jm_toString_0 => HtmlCell_jm_toString_0
  end type


contains

  function HtmlCell_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlCell), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlCell)
      jresult => object
    end select
  end function

  recursive function HtmlCell_jnew_4(j_before, j_width, j_height, j_after) result(this)
    character(len=*), intent(in) :: j_before
    character(len=*), intent(in) :: j_width
    character(len=*), intent(in) :: j_height
    character(len=*), intent(in) :: j_after
    class(HtmlCell), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'HtmlCell'
    this%f_END = ''
    this%f_START = ''
    this%f_ENDTAG = ''
    this%f_HEIGHT_u6 = ''
    this%f_WIDTH_u5 = ''
    this%f_height_u0 = ''
    this%f_width_u0 = ''
    this%f_before = ''
    this%f_body = ''
    this%f_after = ''
    this%f_END = '>'
    this%f_START = '<td '
    this%f_ENDTAG = '</td>'
    this%f_HEIGHT_u6 = 'height'
    this%f_WIDTH_u5 = 'width'
    
    
    
    
    
        this%f_before = j_before
        this%f_after = j_after
        this%f_height_u0 = j_height
        this%f_width_u0 = j_width
        call this%jm_addAttribute_2(this%f_HEIGHT_u6, this%f_height_u0)
        call this%jm_addAttribute_2(this%f_WIDTH_u5, this%f_width_u0)
  end function

  recursive subroutine HtmlCell_jm_addText_1(this, j_body)
    class(HtmlCell), target :: this
    character(len=*), intent(in) :: j_body
        this%f_body = j_body
  end subroutine

  recursive function HtmlCell_jm_toString_0(this) result(jresult)
    class(HtmlCell), target :: this
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: j_stringUtil
    character(len=:), allocatable :: j_result
    type(JRef), allocatable :: j_attributeKeys(:)
    integer(4) :: j_attributeSize
    character(len=:), allocatable :: j_key
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    class(JObject), pointer :: jtemp1
    logical :: jsc_N67450
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_result = j_stringUtil%f_EMPTY_STRING
        jtemp1 => this%f_otherAttributes%jm_keySet_0()
        j_attributeKeys = jtemp1%jm_toArray_0()
        j_attributeSize = size(j_attributeKeys, 1)
        j_result = this%f_before
        j_result = j_result // this%f_START
        j_result = j_result // ' '
        j_i = 0
        do while ((j_i < j_attributeSize))
            j_key = JR_toString(j_attributeKeys((j_i) + 1)%v)
            j_value = JR_toString(this%f_otherAttributes%jm_get_1(j_key))
            jsc_N67450 = .true.
            if (jsc_N67450) then
                jsc_N67450 = (JR_compareTo(j_value, j_stringUtil%f_EMPTY_STRING) /= 0)
            end if
            if (jsc_N67450) then
                j_result = j_result // j_key
                j_result = j_result // JR_unescape('=\"')
                j_result = j_result // j_value
                j_result = j_result // JR_unescape('\" ')
            end if
            j_i = j_i + 1
        end do
        j_result = j_result // this%f_END
        j_result = j_result // this%f_body
        j_result = j_result // this%f_ENDTAG
        j_result = j_result // this%f_after
        jresult = j_result
        return
  end function
end module HtmlCell_m

function HtmlCell_jnew_4_jext(p1, p2, p3, p4) result(this)
  use HtmlCell_m, only: JObject, HtmlCell_jnew_4
  implicit none
      character(len=*), intent(in) :: p1
      character(len=*), intent(in) :: p2
      character(len=*), intent(in) :: p3
      character(len=*), intent(in) :: p4
  class(JObject), pointer :: this
  this => HtmlCell_jnew_4(p1, p2, p3, p4)
end function

