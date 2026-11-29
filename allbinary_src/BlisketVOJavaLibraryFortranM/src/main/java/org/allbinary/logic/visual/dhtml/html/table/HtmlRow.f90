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
module HtmlRow_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StringUtil_m
  use HtmlTag_m
  use HtmlCell_m
  implicit none

  type, extends(HtmlTag) :: HtmlRow
    character(len=:), allocatable :: f_END
    character(len=:), allocatable :: f_START
    character(len=:), allocatable :: f_ENDTAG
    integer(4) :: f_numberOfColumns = 0
    character(len=:), allocatable :: f_before
    character(len=:), allocatable :: f_after
    class(BasicArrayList), pointer :: f_htmlCellsVector => null()
  contains
    procedure :: jm_addCell_1 => HtmlRow_jm_addCell_1
    procedure :: jm_getNumberOfColumns_0 => HtmlRow_jm_getNumberOfColumns_0
    procedure :: jm_toString_0 => HtmlRow_jm_toString_0
  end type


contains

  function HtmlRow_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlRow), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlRow)
      jresult => object
    end select
  end function

  recursive function HtmlRow_jnew_2(j_before, j_after) result(this)
    character(len=*), intent(in) :: j_before
    character(len=*), intent(in) :: j_after
    class(HtmlRow), pointer :: this
    allocate(this)
    this%jclass = 'HtmlRow'
    this%f_END = ''
    this%f_START = ''
    this%f_ENDTAG = ''
    this%f_before = ''
    this%f_after = ''
    this%f_END = '>'
    this%f_START = '<tr '
    this%f_ENDTAG = '</tr>'
    this%f_numberOfColumns = 0
    
    
    
        this%f_before = j_before
        this%f_after = j_after
        this%f_htmlCellsVector => BasicArrayListD_jnew_0()
  end function

  recursive subroutine HtmlRow_jm_addCell_1(this, j_htmlCell)
    class(HtmlRow), target :: this
    class(HtmlCell), target, optional :: j_htmlCell
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_htmlCellsVector%jm_add_1(j_htmlCell)
        this%f_numberOfColumns = this%f_numberOfColumns + 1
  end subroutine

  recursive function HtmlRow_jm_getNumberOfColumns_0(this) result(jresult)
    class(HtmlRow), target :: this
    integer(4) :: jresult
        jresult = this%f_numberOfColumns
        return
  end function

  recursive function HtmlRow_jm_toString_0(this) result(jresult)
    class(HtmlRow), target :: this
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: j_stringUtil
    character(len=:), allocatable :: j_result
    type(JRef), allocatable :: j_attributeKeys(:)
    integer(4) :: j_attributeSize
    integer(4) :: j_cellSize
    character(len=:), allocatable :: j_key
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jtemp2
    logical :: jsc_N68658
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_result = j_stringUtil%f_EMPTY_STRING
        jtemp1 => this%f_otherAttributes%jm_keySet_0()
        j_attributeKeys = jtemp1%jm_toArray_0()
        j_attributeSize = size(j_attributeKeys, 1)
        j_cellSize = this%f_htmlCellsVector%jm_size_0()
        j_result = this%f_before
        j_result = j_result // this%f_START
        j_result = j_result // ' '
        j_i = 0
        do while ((j_i < j_attributeSize))
            j_key = JR_toString(j_attributeKeys((j_i) + 1)%v)
            j_value = JR_toString(this%f_otherAttributes%jm_get_1(j_key))
            jsc_N68658 = .true.
            if (jsc_N68658) then
                jsc_N68658 = (JR_compareTo(j_value, j_stringUtil%f_EMPTY_STRING) /= 0)
            end if
            if (jsc_N68658) then
                j_result = j_result // j_key
                j_result = j_result // JR_unescape('=\"')
                j_result = j_result // j_value
                j_result = j_result // JR_unescape('\" ')
            end if
            j_i = j_i + 1
        end do
        j_result = j_result // this%f_END
        j_i = 0
        do while ((j_i < j_cellSize))
            jtemp2 => this%f_htmlCellsVector%jm_get_1(j_i)
            j_result = j_result // JR_toString(jtemp2)
            j_result = j_result // ' '
            j_i = j_i + 1
        end do
        j_result = j_result // this%f_ENDTAG
        j_result = j_result // this%f_after
        jresult = j_result
        return
  end function
end module HtmlRow_m

function HtmlRow_jnew_2_jext(p1, p2) result(this)
  use HtmlRow_m, only: JObject, HtmlRow_jnew_2
  implicit none
      character(len=*), intent(in) :: p1
      character(len=*), intent(in) :: p2
  class(JObject), pointer :: this
  this => HtmlRow_jnew_2(p1, p2)
end function

