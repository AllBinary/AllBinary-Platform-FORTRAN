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
! package org.allbinary.input.motion.button
module TouchScreenTypeFactory_m
  use JR_m
  use Activity_m
  use Configuration_m
  use CommonStrings_m
  use PreLogUtil_m
  use TouchScreenFactory_m
  use TouchScreenTypesFactory_m
  implicit none

  type, extends(JObject) :: TouchScreenTypeFactory
  contains
    procedure :: jm_update_1 => TouchScreenTypeFactory_jm_update_1
  end type

  class(TouchScreenTypeFactory), pointer, save :: TouchScreenTypeFactory_jcell_instance => null()
  logical, save :: TouchScreenTypeFactory_jset_instance = .false.

contains

  function TouchScreenTypeFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TouchScreenTypeFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TouchScreenTypeFactory)
      jresult => object
    end select
  end function

  function TouchScreenTypeFactory_jstatic_instance() result(jresult)
    class(TouchScreenTypeFactory), pointer :: jresult
    if (.not. TouchScreenTypeFactory_jset_instance) then
      TouchScreenTypeFactory_jset_instance = .true.
      TouchScreenTypeFactory_jcell_instance => TouchScreenTypeFactory_jnew_0()
    end if
    jresult => TouchScreenTypeFactory_jcell_instance
  end function

  subroutine TouchScreenTypeFactory_jsetstatic_instance(jvalue)
    class(TouchScreenTypeFactory), target, optional :: jvalue
    TouchScreenTypeFactory_jset_instance = .true.
    if (present(jvalue)) then
      TouchScreenTypeFactory_jcell_instance => jvalue
    else
      TouchScreenTypeFactory_jcell_instance => null()
    end if
  end subroutine

  function TouchScreenTypeFactory_jnew_0() result(this)
    class(TouchScreenTypeFactory), pointer :: this
    allocate(this)
    this%jclass = 'TouchScreenTypeFactory'
  end function

  recursive function TouchScreenTypeFactory_jm_getInstance_0() result(jresult)
    class(TouchScreenTypeFactory), pointer :: jresult
        jresult => TouchScreenTypeFactory_jstatic_instance()
        return
  end function

  recursive subroutine TouchScreenTypeFactory_jm_update_1(this, j_activity)
    class(TouchScreenTypeFactory), target :: this
    class(Activity), target, optional :: j_activity
    class(CommonStrings), pointer :: j_commonStrings
    class(TouchScreenFactory), pointer :: j_touchScreenFactory
    class(TouchScreenTypesFactory), pointer :: j_touchScreenTypesFactory
    class(Configuration), pointer :: j_configuration
    integer(4) :: j_touchScreen
    class(JObject), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        j_touchScreenFactory => TouchScreenFactory_jm_getInstance_0()
        j_touchScreenTypesFactory => TouchScreenTypesFactory_jm_getInstance_0()
        jtemp1 => j_activity%jm_getResources_0()
        j_configuration => jtemp1%jm_getConfiguration_0()
        j_touchScreen = j_configuration%f_touchscreen
        if ((j_touchScreen == Configuration_jstatic_TOUCHSCREEN_FINGER())) then
            call j_touchScreenFactory%jm_setTouchScreenType_1(j_touchScreenTypesFactory%f_FINGER)
            if ((.not. j_touchScreenFactory%jm_isTouch_0())) then
                call PreLogUtil_jm_put_3('Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it', this, j_commonStrings%f_PROCESS)
                call j_touchScreenFactory%jm_setTouch_1(.true.)
            end if
        else if ((j_touchScreen == Configuration_jstatic_TOUCHSCREEN_STYLUS())) then
            call j_touchScreenFactory%jm_setTouchScreenType_1(j_touchScreenTypesFactory%f_STYLUS)
            if ((.not. j_touchScreenFactory%jm_isTouch_0())) then
                call PreLogUtil_jm_put_3('Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it', this, j_commonStrings%f_PROCESS)
                call j_touchScreenFactory%jm_setTouch_1(.true.)
            end if
        else if ((j_touchScreen == Configuration_jstatic_TOUCHSCREEN_NOTOUCH())) then
            call j_touchScreenFactory%jm_setTouchScreenType_1(j_touchScreenTypesFactory%f_NOTOUCH)
        else if ((j_touchScreen == Configuration_jstatic_TOUCHSCREEN_UNDEFINED())) then
            call j_touchScreenFactory%jm_setTouchScreenType_1(j_touchScreenTypesFactory%f_UNDEFINED)
        end if
  end subroutine
end module TouchScreenTypeFactory_m

