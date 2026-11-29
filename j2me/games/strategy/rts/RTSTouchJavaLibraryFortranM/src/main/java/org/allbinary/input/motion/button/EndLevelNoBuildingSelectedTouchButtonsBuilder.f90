! 
! AllBinary Open License Version 1 
! Copyright (c) 2007 AllBinary 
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
! package org.allbinary.input.motion.button
module EndLevelNoBuildingSelectedTouchButtonsBuilder_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use BasicArrayListUtil_m
  use LogUtil_m
  use TouchButtonsListBuilder_m
  use BasicTouchButtonsBuilder_m
  use BuildingScrollTouchButtonsBuilder_m
  implicit none

  type, extends(TouchButtonsListBuilder) :: EndLevelNoBuildingSelectedTouchButtonsBuilder
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getList_0 => EndLevelNoBuildingSelectedTouchButtonsBuilder_jm_getList_0
  end type


contains

  function EndLevelNoBuildingSelectedTouchButtonsBuilder_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EndLevelNoBuildingSelectedTouchButtonsBuilder), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EndLevelNoBuildingSelectedTouchButtonsBuilder)
      jresult => object
    end select
  end function

  function EndLevelNoBuildingSelectedTouchButtonsBuilder_jnew_0() result(this)
    class(EndLevelNoBuildingSelectedTouchButtonsBuilder), pointer :: this
    allocate(this)
    this%jclass = 'EndLevelNoBuildingSelectedTouchButtonsBuilder'
    this%f_logUtil => LogUtil_jm_getInstance_0()
  end function

  recursive function EndLevelNoBuildingSelectedTouchButtonsBuilder_jm_getList_0(this) result(jresult)
    class(EndLevelNoBuildingSelectedTouchButtonsBuilder), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_list
    class(BasicTouchButtonsBuilder), pointer :: jtemp1
    class(BuildingScrollTouchButtonsBuilder), pointer :: jtemp2
    class(BasicArrayListUtil), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
            j_list => BasicArrayListD_jnew_0()
            jtemp1 => BasicTouchButtonsBuilder_jnew_0()
            jdiscardBoolean = j_list%jm_addAllList_1(jtemp1%jm_getList_0())
            jtemp2 => BuildingScrollTouchButtonsBuilder_jnew_0()
            jdiscardBoolean = j_list%jm_addAllList_1(jtemp2%jm_getList_0())
            call this%jm_addList_1(j_list)
            jresult => j_list
            return
  end function
end module EndLevelNoBuildingSelectedTouchButtonsBuilder_m

function EndLevelNoBuildingSelectedTouchButtonsBuilder_jnew_0_jext() result(this)
  use EndLevelNoBuildingSelectedTouchButtonsBuilder_m, only: JObject, EndLevelNoBuildingSelectedTouchButtonsBuilder_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => EndLevelNoBuildingSelectedTouchButtonsBuilder_jnew_0()
end function

