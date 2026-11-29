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
module HtmlTableData_m
  use JR_m
  use CommonStrings_m
  implicit none

  type, extends(JObject) :: HtmlTableData
    character(len=:), allocatable :: f_LEFT
    character(len=:), allocatable :: f_RIGHT
    character(len=:), allocatable :: f_NONE
    character(len=:), allocatable :: f_TOP
    character(len=:), allocatable :: f_BOTTOM
    character(len=:), allocatable :: f_TOPBOT
    character(len=:), allocatable :: f_SIDES
    character(len=:), allocatable :: f_ALL
    character(len=:), allocatable :: f_BORDERED
    character(len=:), allocatable :: f_BASIC
    character(len=:), allocatable :: f_ROWS
    type(JString), allocatable :: f_FRAMES(:)
  end type

  class(HtmlTableData), pointer, save :: HtmlTableData_jcell_instance => null()
  logical, save :: HtmlTableData_jset_instance = .false.

contains

  function HtmlTableData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HtmlTableData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HtmlTableData)
      jresult => object
    end select
  end function

  function HtmlTableData_jstatic_instance() result(jresult)
    class(HtmlTableData), pointer :: jresult
    if (.not. HtmlTableData_jset_instance) then
      HtmlTableData_jset_instance = .true.
      HtmlTableData_jcell_instance => HtmlTableData_jnew_0()
    end if
    jresult => HtmlTableData_jcell_instance
  end function

  subroutine HtmlTableData_jsetstatic_instance(jvalue)
    class(HtmlTableData), target, optional :: jvalue
    HtmlTableData_jset_instance = .true.
    if (present(jvalue)) then
      HtmlTableData_jcell_instance => jvalue
    else
      HtmlTableData_jcell_instance => null()
    end if
  end subroutine

  function HtmlTableData_jnew_0() result(this)
    class(HtmlTableData), pointer :: this
    class(CommonStrings), pointer :: jtemp1
    class(CommonStrings), pointer :: jtemp2
    allocate(this)
    this%jclass = 'HtmlTableData'
    this%f_LEFT = ''
    this%f_RIGHT = ''
    this%f_NONE = ''
    this%f_TOP = ''
    this%f_BOTTOM = ''
    this%f_TOPBOT = ''
    this%f_SIDES = ''
    this%f_ALL = ''
    this%f_BORDERED = ''
    this%f_BASIC = ''
    this%f_ROWS = ''
    jtemp1 => CommonStrings_jm_getInstance_0()
    this%f_LEFT = jtemp1%f_LEFT
    jtemp2 => CommonStrings_jm_getInstance_0()
    this%f_RIGHT = jtemp2%f_RIGHT
    this%f_NONE = 'none'
    this%f_TOP = 'top'
    this%f_BOTTOM = 'bottom'
    this%f_TOPBOT = 'topbot'
    this%f_SIDES = 'sides'
    this%f_ALL = 'all'
    this%f_BORDERED = 'border'
    this%f_BASIC = 'basic'
    this%f_ROWS = 'rows'
    this%f_FRAMES = [JString :: JString(this%f_NONE), JString(this%f_TOP), JString(this%f_BOTTOM), JString(this%f_TOPBOT), JString(this%f_SIDES), JString(this%f_ALL), JString(this%f_BORDERED)]
  end function

  recursive function HtmlTableData_jm_getInstance_0() result(jresult)
    class(HtmlTableData), pointer :: jresult
        jresult => HtmlTableData_jstatic_instance()
        return
  end function
end module HtmlTableData_m

