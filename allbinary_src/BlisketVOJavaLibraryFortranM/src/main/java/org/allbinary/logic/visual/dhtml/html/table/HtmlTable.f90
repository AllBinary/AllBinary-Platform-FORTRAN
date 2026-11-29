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
module HtmlTable_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StringUtil_m
  use HtmlTag_m
  use CommonPhoneStrings_m
  use HtmlRow_m
  implicit none

  type, extends(HtmlTag) :: HtmlTable
    character(len=:), allocatable :: f_END
    character(len=:), allocatable :: f_START
    character(len=:), allocatable :: f_ENDTAG
    character(len=:), allocatable :: f_CLASS
    character(len=:), allocatable :: f_DIRECTION
    character(len=:), allocatable :: f_ID
    character(len=:), allocatable :: f_LANG
    character(len=:), allocatable :: f_UNITS
    character(len=:), allocatable :: f_BORDER_u6
    character(len=:), allocatable :: f_CELLPADDING_u11
    character(len=:), allocatable :: f_CELLSPACING_u11
    character(len=:), allocatable :: f_COLS
    character(len=:), allocatable :: f_FLOAT
    character(len=:), allocatable :: f_FRAME
    character(len=:), allocatable :: f_RULES
    character(len=:), allocatable :: f_STYLE_u5
    character(len=:), allocatable :: f_BORDERCOLLAPSE
    integer(4) :: f_numberOfColumns = 0
    character(len=:), allocatable :: f_before
    character(len=:), allocatable :: f_border_u0
    character(len=:), allocatable :: f_cellpadding_u0
    character(len=:), allocatable :: f_cellspacing_u0
    character(len=:), allocatable :: f_style_u0
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_after
    class(BasicArrayList), pointer :: f_htmlRowsVector => null()
  contains
    procedure :: jm_addRow_1 => HtmlTable_jm_addRow_1
    procedure :: jm_toString_0 => HtmlTable_jm_toString_0
  end type


contains

  function HtmlTable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlTable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlTable)
      jresult => object
    end select
  end function

  recursive function HtmlTable_jnew_4(j_before, j_cellpadding, j_cellspacing, j_after) result(this)
    character(len=*), intent(in) :: j_before
    character(len=*), intent(in) :: j_cellpadding
    character(len=*), intent(in) :: j_cellspacing
    character(len=*), intent(in) :: j_after
    class(HtmlTable), pointer :: this
    class(CommonPhoneStrings), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'HtmlTable'
    this%f_END = ''
    this%f_START = ''
    this%f_ENDTAG = ''
    this%f_CLASS = ''
    this%f_DIRECTION = ''
    this%f_ID = ''
    this%f_LANG = ''
    this%f_UNITS = ''
    this%f_BORDER_u6 = ''
    this%f_CELLPADDING_u11 = ''
    this%f_CELLSPACING_u11 = ''
    this%f_COLS = ''
    this%f_FLOAT = ''
    this%f_FRAME = ''
    this%f_RULES = ''
    this%f_STYLE_u5 = ''
    this%f_BORDERCOLLAPSE = ''
    this%f_before = ''
    this%f_border_u0 = ''
    this%f_cellpadding_u0 = ''
    this%f_cellspacing_u0 = ''
    this%f_style_u0 = ''
    this%f_name = ''
    this%f_after = ''
    this%f_END = '>'
    this%f_START = '<table '
    this%f_ENDTAG = '</table>'
    this%f_CLASS = 'class'
    this%f_DIRECTION = 'dir'
    this%f_ID = 'id'
    this%f_LANG = 'lang'
    this%f_UNITS = 'units'
    this%f_BORDER_u6 = 'border'
    this%f_CELLPADDING_u11 = 'cellpadding'
    this%f_CELLSPACING_u11 = 'cellspacing'
    this%f_COLS = 'cols'
    this%f_FLOAT = 'float'
    this%f_FRAME = 'frame'
    this%f_RULES = 'rules'
    this%f_STYLE_u5 = 'style'
    this%f_BORDERCOLLAPSE = 'border-collapse: collapse'
    this%f_numberOfColumns = 0
    
    
    
    
    
    
    
    
        this%f_before = j_before
        this%f_cellpadding_u0 = j_cellpadding
        this%f_cellspacing_u0 = j_cellspacing
        this%f_after = j_after
        this%f_htmlRowsVector => BasicArrayListD_jnew_0()
        jtemp1 => CommonPhoneStrings_jm_getInstance_0()
        call this%jm_addAttribute_2(this%f_BORDER_u6, jtemp1%f_ZERO)
        call this%jm_addAttribute_2(this%f_CELLPADDING_u11, this%f_cellpadding_u0)
        call this%jm_addAttribute_2(this%f_CELLSPACING_u11, this%f_cellspacing_u0)
        call this%jm_addAttribute_2(this%f_STYLE_u5, this%f_BORDERCOLLAPSE)
  end function

  recursive subroutine HtmlTable_jm_addRow_1(this, j_htmlRow)
    class(HtmlTable), target :: this
    class(HtmlRow), target, optional :: j_htmlRow
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((this%f_numberOfColumns < j_htmlRow%jm_getNumberOfColumns_0())) then
            this%f_numberOfColumns = j_htmlRow%jm_getNumberOfColumns_0()
        end if
        jdiscardBoolean = this%f_htmlRowsVector%jm_add_1(j_htmlRow)
  end subroutine

  recursive function HtmlTable_jm_toString_0(this) result(jresult)
    class(HtmlTable), target :: this
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: j_stringUtil
    character(len=:), allocatable :: j_result
    type(JRef), allocatable :: j_attributeKeys(:)
    character(len=:), allocatable :: j_key
    character(len=:), allocatable :: j_value
    integer(4) :: j_i
    integer(4) :: j_size
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jtemp3
    logical :: jsc_N69708
        j_stringUtil => StringUtil_jm_getInstance_0()
        j_result = j_stringUtil%f_EMPTY_STRING
        jtemp2 => this%f_otherAttributes%jm_keySet_0()
        j_attributeKeys = jtemp2%jm_toArray_0()
        j_result = this%f_before
        j_result = j_result // this%f_START
        j_result = j_result // ' '
        j_i = 0
        do while ((j_i < size(j_attributeKeys, 1)))
            j_key = JR_toString(j_attributeKeys((j_i) + 1)%v)
            j_value = JR_toString(this%f_otherAttributes%jm_get_1(j_key))
            jsc_N69708 = .true.
            if (jsc_N69708) then
                jsc_N69708 = (JR_compareTo(j_value, j_stringUtil%f_EMPTY_STRING) /= 0)
            end if
            if (jsc_N69708) then
                j_result = j_result // j_key
                j_result = j_result // JR_unescape('=\"')
                j_result = j_result // j_value
                j_result = j_result // JR_unescape('\" ')
            end if
            j_i = j_i + 1
        end do
        j_result = j_result // this%f_END
        j_size = this%f_htmlRowsVector%jm_size_0()
        j_i = 0
        do while ((j_i < j_size))
            jtemp3 => this%f_htmlRowsVector%jm_get_1(j_i)
            j_result = j_result // JR_toString(jtemp3)
            j_result = j_result // ' '
            j_i = j_i + 1
        end do
        j_result = j_result // this%f_ENDTAG
        j_result = j_result // this%f_after
        jresult = j_result
        return
  end function
end module HtmlTable_m

function HtmlTable_jnew_4_jext(p1, p2, p3, p4) result(this)
  use HtmlTable_m, only: JObject, HtmlTable_jnew_4
  implicit none
      character(len=*), intent(in) :: p1
      character(len=*), intent(in) :: p2
      character(len=*), intent(in) :: p3
      character(len=*), intent(in) :: p4
  class(JObject), pointer :: this
  this => HtmlTable_jnew_4(p1, p2, p3, p4)
end function

