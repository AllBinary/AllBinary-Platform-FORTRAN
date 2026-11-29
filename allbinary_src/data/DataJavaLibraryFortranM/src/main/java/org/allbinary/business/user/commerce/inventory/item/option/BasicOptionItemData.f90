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
! package org.allbinary.business.user.commerce.inventory.item.option
module BasicOptionItemData_m
  use JR_m
  implicit none

  type, extends(JObject) :: BasicOptionItemData
  end type

  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_TITLE
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_TITLE = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_DEFAULT_OPTION_ITEM
  logical, save :: BasicOptionItemData_jset_DEFAULT_OPTION_ITEM = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_DEFAULT_OPTION_VALUE
  logical, save :: BasicOptionItemData_jset_DEFAULT_OPTION_VALUE = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_ONE_ITEM
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_ONE_ITEM = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_ONE_VALUE
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_ONE_VALUE = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_TWO_ITEM
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_TWO_ITEM = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_TWO_VALUE
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_TWO_VALUE = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_THREE_ITEM
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_THREE_ITEM = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_THREE_VALUE
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_THREE_VALUE = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_FOUR_ITEM
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_FOUR_ITEM = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_FOUR_VALUE
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_FOUR_VALUE = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_FIVE_ITEM
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_FIVE_ITEM = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_FIVE_VALUE
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_FIVE_VALUE = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_SIX_ITEM
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_SIX_ITEM = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_SIX_VALUE
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_SIX_VALUE = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_SEVEN_ITEM
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_SEVEN_ITEM = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_SEVEN_VALUE
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_SEVEN_VALUE = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_EIGHT_ITEM
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_EIGHT_ITEM = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_EIGHT_VALUE
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_EIGHT_VALUE = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_NINE_ITEM
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_NINE_ITEM = .false.
  character(len=:), allocatable, save :: BasicOptionItemData_jcell_OPTION_ONE_NINE_VALUE
  logical, save :: BasicOptionItemData_jset_OPTION_ONE_NINE_VALUE = .false.

contains

  function BasicOptionItemData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicOptionItemData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicOptionItemData)
      jresult => object
    end select
  end function

  function BasicOptionItemData_jstatic_OPTION_ONE_TITLE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_TITLE) then
      BasicOptionItemData_jset_OPTION_ONE_TITLE = .true.
      BasicOptionItemData_jcell_OPTION_ONE_TITLE = 'BASICOPTIONITEM_OPTION_ONE_TITLE'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_TITLE
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_TITLE(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_TITLE = .true.
    BasicOptionItemData_jcell_OPTION_ONE_TITLE = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_DEFAULT_OPTION_ITEM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_DEFAULT_OPTION_ITEM) then
      BasicOptionItemData_jset_DEFAULT_OPTION_ITEM = .true.
      BasicOptionItemData_jcell_DEFAULT_OPTION_ITEM = 'BASICOPTIONITEM_DEFAULT_OPTION_ITEM'
    end if
    jresult = BasicOptionItemData_jcell_DEFAULT_OPTION_ITEM
  end function

  subroutine BasicOptionItemData_jsetstatic_DEFAULT_OPTION_ITEM(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_DEFAULT_OPTION_ITEM = .true.
    BasicOptionItemData_jcell_DEFAULT_OPTION_ITEM = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_DEFAULT_OPTION_VALUE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_DEFAULT_OPTION_VALUE) then
      BasicOptionItemData_jset_DEFAULT_OPTION_VALUE = .true.
      BasicOptionItemData_jcell_DEFAULT_OPTION_VALUE = 'BASICOPTIONITEM_DEFAULT_OPTION_VALUE'
    end if
    jresult = BasicOptionItemData_jcell_DEFAULT_OPTION_VALUE
  end function

  subroutine BasicOptionItemData_jsetstatic_DEFAULT_OPTION_VALUE(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_DEFAULT_OPTION_VALUE = .true.
    BasicOptionItemData_jcell_DEFAULT_OPTION_VALUE = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_OPTION_ONE_ONE_ITEM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_ONE_ITEM) then
      BasicOptionItemData_jset_OPTION_ONE_ONE_ITEM = .true.
      BasicOptionItemData_jcell_OPTION_ONE_ONE_ITEM = 'BASICOPTIONITEM_OPTION_ONE_ONE_ITEM'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_ONE_ITEM
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_ONE_ITEM(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_ONE_ITEM = .true.
    BasicOptionItemData_jcell_OPTION_ONE_ONE_ITEM = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_OPTION_ONE_ONE_VALUE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_ONE_VALUE) then
      BasicOptionItemData_jset_OPTION_ONE_ONE_VALUE = .true.
      BasicOptionItemData_jcell_OPTION_ONE_ONE_VALUE = 'BASICOPTIONITEM_OPTION_ONE_ONE_VALUE'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_ONE_VALUE
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_ONE_VALUE(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_ONE_VALUE = .true.
    BasicOptionItemData_jcell_OPTION_ONE_ONE_VALUE = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_OPTION_ONE_TWO_ITEM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_TWO_ITEM) then
      BasicOptionItemData_jset_OPTION_ONE_TWO_ITEM = .true.
      BasicOptionItemData_jcell_OPTION_ONE_TWO_ITEM = 'BASICOPTIONITEM_OPTION_ONE_TWO_ITEM'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_TWO_ITEM
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_TWO_ITEM(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_TWO_ITEM = .true.
    BasicOptionItemData_jcell_OPTION_ONE_TWO_ITEM = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_OPTION_ONE_TWO_VALUE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_TWO_VALUE) then
      BasicOptionItemData_jset_OPTION_ONE_TWO_VALUE = .true.
      BasicOptionItemData_jcell_OPTION_ONE_TWO_VALUE = 'BASICOPTIONITEM_OPTION_ONE_TWO_VALUE'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_TWO_VALUE
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_TWO_VALUE(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_TWO_VALUE = .true.
    BasicOptionItemData_jcell_OPTION_ONE_TWO_VALUE = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_OPTION_ONE_THREE_ITEM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_THREE_ITEM) then
      BasicOptionItemData_jset_OPTION_ONE_THREE_ITEM = .true.
      BasicOptionItemData_jcell_OPTION_ONE_THREE_ITEM = 'BASICOPTIONITEM_OPTION_ONE_THREE_ITEM'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_THREE_ITEM
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_THREE_ITEM(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_THREE_ITEM = .true.
    BasicOptionItemData_jcell_OPTION_ONE_THREE_ITEM = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_OPTION_ONE_THREE_VALUE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_THREE_VALUE) then
      BasicOptionItemData_jset_OPTION_ONE_THREE_VALUE = .true.
      BasicOptionItemData_jcell_OPTION_ONE_THREE_VALUE = 'BASICOPTIONITEM_OPTION_ONE_THREE_VALUE'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_THREE_VALUE
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_THREE_VALUE(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_THREE_VALUE = .true.
    BasicOptionItemData_jcell_OPTION_ONE_THREE_VALUE = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_OPTION_ONE_FOUR_ITEM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_FOUR_ITEM) then
      BasicOptionItemData_jset_OPTION_ONE_FOUR_ITEM = .true.
      BasicOptionItemData_jcell_OPTION_ONE_FOUR_ITEM = 'BASICOPTIONITEM_OPTION_ONE_FOUR_ITEM'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_FOUR_ITEM
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_FOUR_ITEM(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_FOUR_ITEM = .true.
    BasicOptionItemData_jcell_OPTION_ONE_FOUR_ITEM = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_OPTION_ONE_FOUR_VALUE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_FOUR_VALUE) then
      BasicOptionItemData_jset_OPTION_ONE_FOUR_VALUE = .true.
      BasicOptionItemData_jcell_OPTION_ONE_FOUR_VALUE = 'BASICOPTIONITEM_OPTION_ONE_FOUR_VALUE'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_FOUR_VALUE
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_FOUR_VALUE(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_FOUR_VALUE = .true.
    BasicOptionItemData_jcell_OPTION_ONE_FOUR_VALUE = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_OPTION_ONE_FIVE_ITEM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_FIVE_ITEM) then
      BasicOptionItemData_jset_OPTION_ONE_FIVE_ITEM = .true.
      BasicOptionItemData_jcell_OPTION_ONE_FIVE_ITEM = 'BASICOPTIONITEM_OPTION_ONE_FIVE_ITEM'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_FIVE_ITEM
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_FIVE_ITEM(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_FIVE_ITEM = .true.
    BasicOptionItemData_jcell_OPTION_ONE_FIVE_ITEM = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_OPTION_ONE_FIVE_VALUE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_FIVE_VALUE) then
      BasicOptionItemData_jset_OPTION_ONE_FIVE_VALUE = .true.
      BasicOptionItemData_jcell_OPTION_ONE_FIVE_VALUE = 'BASICOPTIONITEM_OPTION_ONE_FIVE_VALUE'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_FIVE_VALUE
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_FIVE_VALUE(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_FIVE_VALUE = .true.
    BasicOptionItemData_jcell_OPTION_ONE_FIVE_VALUE = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_OPTION_ONE_SIX_ITEM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_SIX_ITEM) then
      BasicOptionItemData_jset_OPTION_ONE_SIX_ITEM = .true.
      BasicOptionItemData_jcell_OPTION_ONE_SIX_ITEM = 'BASICOPTIONITEM_OPTION_ONE_SIX_ITEM'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_SIX_ITEM
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_SIX_ITEM(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_SIX_ITEM = .true.
    BasicOptionItemData_jcell_OPTION_ONE_SIX_ITEM = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_OPTION_ONE_SIX_VALUE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_SIX_VALUE) then
      BasicOptionItemData_jset_OPTION_ONE_SIX_VALUE = .true.
      BasicOptionItemData_jcell_OPTION_ONE_SIX_VALUE = 'BASICOPTIONITEM_OPTION_ONE_SIX_VALUE'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_SIX_VALUE
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_SIX_VALUE(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_SIX_VALUE = .true.
    BasicOptionItemData_jcell_OPTION_ONE_SIX_VALUE = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_OPTION_ONE_SEVEN_ITEM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_SEVEN_ITEM) then
      BasicOptionItemData_jset_OPTION_ONE_SEVEN_ITEM = .true.
      BasicOptionItemData_jcell_OPTION_ONE_SEVEN_ITEM = 'BASICOPTIONITEM_OPTION_ONE_SEVEN_ITEM'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_SEVEN_ITEM
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_SEVEN_ITEM(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_SEVEN_ITEM = .true.
    BasicOptionItemData_jcell_OPTION_ONE_SEVEN_ITEM = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_OPTION_ONE_SEVEN_VALUE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_SEVEN_VALUE) then
      BasicOptionItemData_jset_OPTION_ONE_SEVEN_VALUE = .true.
      BasicOptionItemData_jcell_OPTION_ONE_SEVEN_VALUE = 'BASICOPTIONITEM_OPTION_ONE_SEVEN_VALUE'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_SEVEN_VALUE
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_SEVEN_VALUE(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_SEVEN_VALUE = .true.
    BasicOptionItemData_jcell_OPTION_ONE_SEVEN_VALUE = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_OPTION_ONE_EIGHT_ITEM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_EIGHT_ITEM) then
      BasicOptionItemData_jset_OPTION_ONE_EIGHT_ITEM = .true.
      BasicOptionItemData_jcell_OPTION_ONE_EIGHT_ITEM = 'BASICOPTIONITEM_OPTION_ONE_EIGHT_ITEM'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_EIGHT_ITEM
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_EIGHT_ITEM(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_EIGHT_ITEM = .true.
    BasicOptionItemData_jcell_OPTION_ONE_EIGHT_ITEM = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_OPTION_ONE_EIGHT_VALUE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_EIGHT_VALUE) then
      BasicOptionItemData_jset_OPTION_ONE_EIGHT_VALUE = .true.
      BasicOptionItemData_jcell_OPTION_ONE_EIGHT_VALUE = 'BASICOPTIONITEM_OPTION_ONE_EIGHT_VALUE'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_EIGHT_VALUE
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_EIGHT_VALUE(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_EIGHT_VALUE = .true.
    BasicOptionItemData_jcell_OPTION_ONE_EIGHT_VALUE = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_OPTION_ONE_NINE_ITEM() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_NINE_ITEM) then
      BasicOptionItemData_jset_OPTION_ONE_NINE_ITEM = .true.
      BasicOptionItemData_jcell_OPTION_ONE_NINE_ITEM = 'BASICOPTIONITEM_OPTION_ONE_NINE_ITEM'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_NINE_ITEM
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_NINE_ITEM(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_NINE_ITEM = .true.
    BasicOptionItemData_jcell_OPTION_ONE_NINE_ITEM = jvalue
  end subroutine

  function BasicOptionItemData_jstatic_OPTION_ONE_NINE_VALUE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. BasicOptionItemData_jset_OPTION_ONE_NINE_VALUE) then
      BasicOptionItemData_jset_OPTION_ONE_NINE_VALUE = .true.
      BasicOptionItemData_jcell_OPTION_ONE_NINE_VALUE = 'BASICOPTIONITEM_OPTION_ONE_NINE_VALUE'
    end if
    jresult = BasicOptionItemData_jcell_OPTION_ONE_NINE_VALUE
  end function

  subroutine BasicOptionItemData_jsetstatic_OPTION_ONE_NINE_VALUE(jvalue)
    character(len=*), intent(in) :: jvalue
    BasicOptionItemData_jset_OPTION_ONE_NINE_VALUE = .true.
    BasicOptionItemData_jcell_OPTION_ONE_NINE_VALUE = jvalue
  end subroutine

  function BasicOptionItemData_jnew_0() result(this)
    class(BasicOptionItemData), pointer :: this
    allocate(this)
    this%jclass = 'BasicOptionItemData'
  end function
end module BasicOptionItemData_m

