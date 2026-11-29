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
! package org.allbinary.game.displayable.canvas
module PreGameScrollSelectionForm_m
  use JR_m
  use ABCustomItem_m
  use Rectangle_m
  use BasicColor_m
  use FormTypeFactory_m
  use ItemPaintableFactory_m
  use ScrollCurrentSelectionForm_m
  implicit none

  type, extends(ScrollCurrentSelectionForm) :: PreGameScrollSelectionForm
  contains
    procedure :: jm_init_1 => PreGameScrollSelectionForm_jm_init_1
  end type


contains

  function PreGameScrollSelectionForm_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PreGameScrollSelectionForm), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PreGameScrollSelectionForm)
      jresult => object
    end select
  end function

  recursive function PreGameScrollSelectionForm_jnew_5(j_title, j_items, j_formPaintableFactory, j_backgroundBasicColor, j_foregroundBasicColor) result(this)
    character(len=*), intent(in) :: j_title
    type(JRef) :: j_items(:)
    class(ItemPaintableFactory), target, optional :: j_formPaintableFactory
    class(BasicColor), target, optional :: j_backgroundBasicColor
    class(BasicColor), target, optional :: j_foregroundBasicColor
    class(PreGameScrollSelectionForm), pointer :: this
    allocate(this)
    this%jclass = 'PreGameScrollSelectionForm'
        continue ! super()
  end function

  recursive subroutine PreGameScrollSelectionForm_jm_init_1(this, j_rectangle)
    class(PreGameScrollSelectionForm), target :: this
    class(Rectangle), target, optional :: j_rectangle
    class(FormTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => FormTypeFactory_jm_getInstance_0()
        call this%ScrollCurrentSelectionForm%jm_init_2(j_rectangle, jtemp1%f_TEMP_HORIZONTAL_FORM)
  end subroutine
end module PreGameScrollSelectionForm_m

