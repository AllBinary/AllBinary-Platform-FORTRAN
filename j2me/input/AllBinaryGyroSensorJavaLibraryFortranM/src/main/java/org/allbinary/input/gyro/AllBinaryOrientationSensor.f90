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
! package org.allbinary.input.gyro
module AllBinaryOrientationSensor_m
  use JR_m
  use CompleteMotionGestureInputEventListenerInterface_m
  use NoCompleteMotionGestureInputEventListener_m
  use AllBinarySensor_m
  use Orientation_m
  use PrimitiveFloatUtil_m
  implicit none

  type, extends(AllBinarySensor) :: AllBinaryOrientationSensor
    real(4), allocatable :: f_sensorDataFloatArray(:)
    class(CompleteMotionGestureInputEventListenerInterface), pointer :: f_listener => null()
  contains
    procedure :: jm_setCompleteMotionGestureInputEventListener_1 => AllBinaryOrientationSensor_jm_setCompleteMotionGesture_8f012173
    procedure :: jm_getOrientation_0 => AllBinaryOrientationSensor_jm_getOrientation_0
  end type

  class(AllBinaryOrientationSensor), pointer, save :: AllBinaryOrientationSensor_jcell_NULL_ALLBINARY_ORIENT_f8cee074 => null()
  logical, save :: AllBinaryOrientationSensor_jset_NULL_ALLBINARY_ORIENTA_6f8633ee = .false.

contains

  function AllBinaryOrientationSensor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryOrientationSensor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryOrientationSensor)
      jresult => object
    end select
  end function

  function AllBinaryOrientationSensor_jstatic_NULL_ALLBINARY_ORIE_842009c0() result(jresult)
    class(AllBinaryOrientationSensor), pointer :: jresult
    if (.not. AllBinaryOrientationSensor_jset_NULL_ALLBINARY_ORIENTA_6f8633ee) then
      AllBinaryOrientationSensor_jset_NULL_ALLBINARY_ORIENTA_6f8633ee = .true.
      AllBinaryOrientationSensor_jcell_NULL_ALLBINARY_ORIENT_f8cee074 => AllBinaryOrientationSensor_jnew_0()
    end if
    jresult => AllBinaryOrientationSensor_jcell_NULL_ALLBINARY_ORIENT_f8cee074
  end function

  subroutine AllBinaryOrientationSensor_jsetstatic_NULL_ALLBINARY_O_da69379c(jvalue)
    class(AllBinaryOrientationSensor), target, optional :: jvalue
    AllBinaryOrientationSensor_jset_NULL_ALLBINARY_ORIENTA_6f8633ee = .true.
    if (present(jvalue)) then
      AllBinaryOrientationSensor_jcell_NULL_ALLBINARY_ORIENT_f8cee074 => jvalue
    else
      AllBinaryOrientationSensor_jcell_NULL_ALLBINARY_ORIENT_f8cee074 => null()
    end if
  end subroutine

  recursive function AllBinaryOrientationSensor_jnew_0() result(this)
    class(AllBinaryOrientationSensor), pointer :: this
    allocate(this)
    this%jclass = 'AllBinaryOrientationSensor'
    this%f_sensorDataFloatArray = PrimitiveFloatUtil_jm_getArrayInstance_0()
    this%f_listener => NoCompleteMotionGestureInputEventListener_jm_getInstance_0()
        continue
  end function

  recursive subroutine AllBinaryOrientationSensor_jm_setCompleteMotionGesture_8f012173(this, j_completeMotionGestureInputEventListenerInterface)
    class(AllBinaryOrientationSensor), target :: this
    class(CompleteMotionGestureInputEventListenerInterface), target, optional :: j_completeMotionGestureInputEventListenerInterface
        this%f_listener => j_completeMotionGestureInputEventListenerInterface
  end subroutine

  recursive function AllBinaryOrientationSensor_jm_getOrientation_0(this) result(jresult)
    class(AllBinaryOrientationSensor), target :: this
    class(Orientation), pointer :: jresult
        error stop JR_toString(JR_newJObject('Exception'))
  end function
end module AllBinaryOrientationSensor_m

function AllBinaryOrientationSensor_jnew_0_jext() result(this)
  use AllBinaryOrientationSensor_m, only: JObject, AllBinaryOrientationSensor_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AllBinaryOrientationSensor_jnew_0()
end function

