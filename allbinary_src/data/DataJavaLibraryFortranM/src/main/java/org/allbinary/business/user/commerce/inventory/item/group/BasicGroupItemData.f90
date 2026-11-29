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
! package org.allbinary.business.user.commerce.inventory.item.group
module BasicGroupItemData_m
  use JR_m
  implicit none

  type, extends(JObject) :: BasicGroupItemData
  end type

  character(len=:), allocatable, save :: BasicGroupItemData_jcell_ITEM_ONE
  logical, save :: BasicGroupItemData_jset_ITEM_ONE = .false.
  character(len=:), allocatable, save :: BasicGroupItemData_jcell_ITEM_TWO
  logical, save :: BasicGroupItemData_jset_ITEM_TWO = .false.
  character(len=:), allocatable, save :: BasicGroupItemData_jcell_ITEM_THREE
  logical, save :: BasicGroupItemData_jset_ITEM_THREE = .false.
  character(len=:), allocatable, save :: BasicGroupItemData_jcell_ITEM_FOUR
  logical, save :: BasicGroupItemData_jset_ITEM_FOUR = .false.
  character(len=:), allocatable, save :: BasicGroupItemData_jcell_ITEM_FIVE
  logical, save :: BasicGroupItemData_jset_ITEM_FIVE = .false.
  character(len=:), allocatable, save :: BasicGroupItemData_jcell_ITEM_SIX
  logical, save :: BasicGroupItemData_jset_ITEM_SIX = .false.
  character(len=:), allocatable, save :: BasicGroupItemData_jcell_ITEM_SEVEN
  logical, save :: BasicGroupItemData_jset_ITEM_SEVEN = .false.
  character(len=:), allocatable, save :: BasicGroupItemData_jcell_ITEM_EIGHT
  logical, save :: BasicGroupItemData_jset_ITEM_EIGHT = .false.
  character(len=:), allocatable, save :: BasicGroupItemData_jcell_ITEM_NINE
  logical, save :: BasicGroupItemData_jset_ITEM_NINE = .false.
  character(len=:), allocatable, save :: BasicGroupItemData_jcell_ITEM_TEN
  logical, save :: BasicGroupItemData_jset_ITEM_TEN = .false.

contains

  function BasicGroupItemData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicGroupItemData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicGroupItemData)
      jresult => object
    end select
  end function

  function BasicGroupItemData_jstatic_ITEM_ONE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicGroupItemData_jset_ITEM_ONE) then
      BasicGroupItemData_jset_ITEM_ONE = .true.
      BasicGroupItemData_jcell_ITEM_ONE = 'BASICGROUPITEM_ONE'
    end if
    jresult = BasicGroupItemData_jcell_ITEM_ONE
  end function

  subroutine BasicGroupItemData_jsetstatic_ITEM_ONE(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicGroupItemData_jset_ITEM_ONE = .true.
    BasicGroupItemData_jcell_ITEM_ONE = jvalue
  end subroutine

  function BasicGroupItemData_jstatic_ITEM_TWO() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicGroupItemData_jset_ITEM_TWO) then
      BasicGroupItemData_jset_ITEM_TWO = .true.
      BasicGroupItemData_jcell_ITEM_TWO = 'BASICGROUPITEM_TWO'
    end if
    jresult = BasicGroupItemData_jcell_ITEM_TWO
  end function

  subroutine BasicGroupItemData_jsetstatic_ITEM_TWO(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicGroupItemData_jset_ITEM_TWO = .true.
    BasicGroupItemData_jcell_ITEM_TWO = jvalue
  end subroutine

  function BasicGroupItemData_jstatic_ITEM_THREE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicGroupItemData_jset_ITEM_THREE) then
      BasicGroupItemData_jset_ITEM_THREE = .true.
      BasicGroupItemData_jcell_ITEM_THREE = 'BASICGROUPITEM_THREE'
    end if
    jresult = BasicGroupItemData_jcell_ITEM_THREE
  end function

  subroutine BasicGroupItemData_jsetstatic_ITEM_THREE(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicGroupItemData_jset_ITEM_THREE = .true.
    BasicGroupItemData_jcell_ITEM_THREE = jvalue
  end subroutine

  function BasicGroupItemData_jstatic_ITEM_FOUR() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicGroupItemData_jset_ITEM_FOUR) then
      BasicGroupItemData_jset_ITEM_FOUR = .true.
      BasicGroupItemData_jcell_ITEM_FOUR = 'BASICGROUPITEM_FOUR'
    end if
    jresult = BasicGroupItemData_jcell_ITEM_FOUR
  end function

  subroutine BasicGroupItemData_jsetstatic_ITEM_FOUR(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicGroupItemData_jset_ITEM_FOUR = .true.
    BasicGroupItemData_jcell_ITEM_FOUR = jvalue
  end subroutine

  function BasicGroupItemData_jstatic_ITEM_FIVE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicGroupItemData_jset_ITEM_FIVE) then
      BasicGroupItemData_jset_ITEM_FIVE = .true.
      BasicGroupItemData_jcell_ITEM_FIVE = 'BASICGROUPITEM_FIVE'
    end if
    jresult = BasicGroupItemData_jcell_ITEM_FIVE
  end function

  subroutine BasicGroupItemData_jsetstatic_ITEM_FIVE(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicGroupItemData_jset_ITEM_FIVE = .true.
    BasicGroupItemData_jcell_ITEM_FIVE = jvalue
  end subroutine

  function BasicGroupItemData_jstatic_ITEM_SIX() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicGroupItemData_jset_ITEM_SIX) then
      BasicGroupItemData_jset_ITEM_SIX = .true.
      BasicGroupItemData_jcell_ITEM_SIX = 'BASICGROUPITEM_SIX'
    end if
    jresult = BasicGroupItemData_jcell_ITEM_SIX
  end function

  subroutine BasicGroupItemData_jsetstatic_ITEM_SIX(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicGroupItemData_jset_ITEM_SIX = .true.
    BasicGroupItemData_jcell_ITEM_SIX = jvalue
  end subroutine

  function BasicGroupItemData_jstatic_ITEM_SEVEN() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicGroupItemData_jset_ITEM_SEVEN) then
      BasicGroupItemData_jset_ITEM_SEVEN = .true.
      BasicGroupItemData_jcell_ITEM_SEVEN = 'BASICGROUPITEM_SEVEN'
    end if
    jresult = BasicGroupItemData_jcell_ITEM_SEVEN
  end function

  subroutine BasicGroupItemData_jsetstatic_ITEM_SEVEN(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicGroupItemData_jset_ITEM_SEVEN = .true.
    BasicGroupItemData_jcell_ITEM_SEVEN = jvalue
  end subroutine

  function BasicGroupItemData_jstatic_ITEM_EIGHT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicGroupItemData_jset_ITEM_EIGHT) then
      BasicGroupItemData_jset_ITEM_EIGHT = .true.
      BasicGroupItemData_jcell_ITEM_EIGHT = 'BASICGROUPITEM_EIGHT'
    end if
    jresult = BasicGroupItemData_jcell_ITEM_EIGHT
  end function

  subroutine BasicGroupItemData_jsetstatic_ITEM_EIGHT(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicGroupItemData_jset_ITEM_EIGHT = .true.
    BasicGroupItemData_jcell_ITEM_EIGHT = jvalue
  end subroutine

  function BasicGroupItemData_jstatic_ITEM_NINE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicGroupItemData_jset_ITEM_NINE) then
      BasicGroupItemData_jset_ITEM_NINE = .true.
      BasicGroupItemData_jcell_ITEM_NINE = 'BASICGROUPITEM_NINE'
    end if
    jresult = BasicGroupItemData_jcell_ITEM_NINE
  end function

  subroutine BasicGroupItemData_jsetstatic_ITEM_NINE(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicGroupItemData_jset_ITEM_NINE = .true.
    BasicGroupItemData_jcell_ITEM_NINE = jvalue
  end subroutine

  function BasicGroupItemData_jstatic_ITEM_TEN() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicGroupItemData_jset_ITEM_TEN) then
      BasicGroupItemData_jset_ITEM_TEN = .true.
      BasicGroupItemData_jcell_ITEM_TEN = 'BASICGROUPITEM_TEN'
    end if
    jresult = BasicGroupItemData_jcell_ITEM_TEN
  end function

  subroutine BasicGroupItemData_jsetstatic_ITEM_TEN(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicGroupItemData_jset_ITEM_TEN = .true.
    BasicGroupItemData_jcell_ITEM_TEN = jvalue
  end subroutine

  function BasicGroupItemData_jnew_0() result(this)
    class(BasicGroupItemData), pointer :: this
    allocate(this)
    this%jclass = 'BasicGroupItemData'
  end function
end module BasicGroupItemData_m

