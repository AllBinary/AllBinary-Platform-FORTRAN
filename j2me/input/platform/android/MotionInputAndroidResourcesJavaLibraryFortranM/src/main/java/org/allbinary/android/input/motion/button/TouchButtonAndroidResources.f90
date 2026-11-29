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
! package org.allbinary.android.input.motion.button
module TouchButtonAndroidResources_m
  use JR_m
  use AndroidResources_m
  use ResourceUtil_m
  use Init_m
  use CommonButtons_m
  use TouchButtonBlankResource_m
  use TouchButtonDownResource_m
  use TouchButtonGenericActionResource_m
  use TouchButtonResource_m
  use TouchButtonStartResource_m
  use TouchButtonStrafeLeftResource_m
  use TouchButtonStrafeRightResource_m
  use TouchButtonTurnLeftResource_m
  use TouchButtonTurnRightResource_m
  use TouchButtonUpResource_m
  use OperatingSystemFactory_m
  use Integer_m
  use GenericOperatingSystem_m
  implicit none

  type, extends(Init) :: TouchButtonAndroidResources
  contains
    procedure :: jm_init_0 => TouchButtonAndroidResources_jm_init_0
  end type


contains

  function TouchButtonAndroidResources_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TouchButtonAndroidResources), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TouchButtonAndroidResources)
      jresult => object
    end select
  end function

  function TouchButtonAndroidResources_jnew_0() result(this)
    class(TouchButtonAndroidResources), pointer :: this
    allocate(this)
    this%jclass = 'TouchButtonAndroidResources'
  end function

  recursive subroutine TouchButtonAndroidResources_jm_init_0(this)
    class(TouchButtonAndroidResources), target :: this
    class(ResourceUtil), pointer :: j_resourceUtil
    class(AndroidResources), pointer :: j_androidResources
    type(JRef), allocatable :: j_RESOURCE_STRING_ARRAY(:)
    integer(4), allocatable :: j_RESOURCE_ARRAY(:)
    integer(4) :: j_index
    class(CommonButtons), pointer :: jtemp1
    class(GenericOperatingSystem), pointer :: jtemp2
    class(OperatingSystemFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_resourceUtil => ResourceUtil_jm_getInstance_0()
        j_androidResources => AndroidResources_jm_getInstance_0()
        j_RESOURCE_STRING_ARRAY = [JRef :: JRef(TouchButtonBlankResource_jm_getInstance_0()), JRef(TouchButtonGenericActionResource_jm_getInstance_0()), JRef(TouchButtonStartResource_jm_getInstance_0()), JRef(TouchButtonUpResource_jm_getInstance_0()), JRef(TouchButtonDownResource_jm_getInstance_0()), JRef(TouchButtonTurnLeftResource_jm_getInstance_0()), JRef(TouchButtonTurnRightResource_jm_getInstance_0()), JRef(TouchButtonStrafeLeftResource_jm_getInstance_0()), JRef(TouchButtonStrafeRightResource_jm_getInstance_0())]
        j_RESOURCE_ARRAY = JR_newIntArray(size(j_RESOURCE_STRING_ARRAY, 1))
        jtemp1 => CommonButtons_jm_getInstance_0()
        if ((jtemp1%f_STANDARD_BUTTON_SIZE == 128)) then
            j_RESOURCE_ARRAY((0) + 1) = j_androidResources%f_raw%f_touch_button_128_by_128
            j_RESOURCE_ARRAY((1) + 1) = j_androidResources%f_raw%f_touch_button_generic_action_128_by_128
            j_RESOURCE_ARRAY((2) + 1) = j_androidResources%f_raw%f_touch_button_start_128_by_128
            j_RESOURCE_ARRAY((3) + 1) = j_androidResources%f_raw%f_touch_button_up_arrow_128_by_128
            j_RESOURCE_ARRAY((4) + 1) = j_androidResources%f_raw%f_touch_button_down_arrow_128_by_128
            j_RESOURCE_ARRAY((5) + 1) = j_androidResources%f_raw%f_touch_button_turn_left_arrow_128_by_128
            j_RESOURCE_ARRAY((6) + 1) = j_androidResources%f_raw%f_touch_button_turn_right_arrow_128_by_128
            j_RESOURCE_ARRAY((7) + 1) = j_androidResources%f_raw%f_touch_button_strafe_left_arrow_128_by_128
            j_RESOURCE_ARRAY((8) + 1) = j_androidResources%f_raw%f_touch_button_strafe_right_arrow_128_by_128
            jtemp3 => OperatingSystemFactory_jm_getInstance_0()
            jtemp2 => jtemp3%jm_getOperatingSystemInstance_0()
            if (jtemp2%jm_isOverScan_0()) then
                associate (jstaticref1 => TouchButtonResource_jcast(j_RESOURCE_STRING_ARRAY((2) + 1)%v))
                call j_resourceUtil%jm_addResource_2(jstaticref1%f_HINT, JR_intString(j_androidResources%f_raw%f_ouya_o))
                end associate
            end if
        else
            j_RESOURCE_ARRAY((0) + 1) = j_androidResources%f_raw%f_touch_button_64_by_64
            j_RESOURCE_ARRAY((1) + 1) = j_androidResources%f_raw%f_touch_button_generic_action_64_by_64
            j_RESOURCE_ARRAY((2) + 1) = j_androidResources%f_raw%f_touch_button_start_64_by_64
            j_RESOURCE_ARRAY((3) + 1) = j_androidResources%f_raw%f_touch_button_up_arrow_64_by_64
            j_RESOURCE_ARRAY((4) + 1) = j_androidResources%f_raw%f_touch_button_down_arrow_64_by_64
            j_RESOURCE_ARRAY((5) + 1) = j_androidResources%f_raw%f_touch_button_turn_left_arrow_64_by_64
            j_RESOURCE_ARRAY((6) + 1) = j_androidResources%f_raw%f_touch_button_turn_right_arrow_64_by_64
            j_RESOURCE_ARRAY((7) + 1) = j_androidResources%f_raw%f_touch_button_strafe_left_arrow_64_by_64
            j_RESOURCE_ARRAY((8) + 1) = j_androidResources%f_raw%f_touch_button_strafe_right_arrow_64_by_64
        end if
        j_index = 0
        do while ((j_index < size(j_RESOURCE_ARRAY, 1)))
            associate (jstaticref2 => TouchButtonResource_jcast(j_RESOURCE_STRING_ARRAY((j_index) + 1)%v))
            call j_resourceUtil%jm_addResource_2(jstaticref2%f_RESOURCE, JR_intString(j_RESOURCE_ARRAY((j_index) + 1)))
            end associate
            j_index = j_index + 1
        end do
  end subroutine
end module TouchButtonAndroidResources_m

function TouchButtonAndroidResources_jnew_0_jext() result(this)
  use TouchButtonAndroidResources_m, only: JObject, TouchButtonAndroidResources_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TouchButtonAndroidResources_jnew_0()
end function

