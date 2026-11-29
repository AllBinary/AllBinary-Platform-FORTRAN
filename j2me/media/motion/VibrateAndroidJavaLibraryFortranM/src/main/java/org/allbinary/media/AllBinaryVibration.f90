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
! package org.allbinary.media
module AllBinaryVibration_m
  use JR_m
  use Context_m
  use Vibrator_m
  use ResourceUtil_m
  use GameConfigurationCentral_m
  use AllBinaryVibrationME_m
  use AllBinaryNoVibration_m
  use Integer_m
  implicit none

  type, extends(AllBinaryVibrationME) :: AllBinaryVibration
    class(Vibrator), pointer :: f_vibrator => null()
  contains
    procedure :: jm_vibrate_3 => AllBinaryVibration_jm_vibrate_3
  end type

  class(AllBinaryVibrationME), pointer, save :: AllBinaryVibration_jcell_VIBRATION => null()
  logical, save :: AllBinaryVibration_jset_VIBRATION = .false.

contains

  function AllBinaryVibration_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryVibration), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryVibration)
      jresult => object
    end select
  end function

  function AllBinaryVibration_jstatic_VIBRATION() result(jresult)
    class(AllBinaryVibrationME), pointer :: jresult
    if (.not. AllBinaryVibration_jset_VIBRATION) then
      AllBinaryVibration_jset_VIBRATION = .true.
      AllBinaryVibration_jcell_VIBRATION => AllBinaryNoVibration_jstatic_NO_VIBRATION()
    end if
    jresult => AllBinaryVibration_jcell_VIBRATION
  end function

  subroutine AllBinaryVibration_jsetstatic_VIBRATION(jvalue)
    class(AllBinaryVibrationME), target, optional :: jvalue
    AllBinaryVibration_jset_VIBRATION = .true.
    if (present(jvalue)) then
      AllBinaryVibration_jcell_VIBRATION => jvalue
    else
      AllBinaryVibration_jcell_VIBRATION => null()
    end if
  end subroutine

  recursive function AllBinaryVibration_jnew_0() result(this)
    class(AllBinaryVibration), pointer :: this
    class(Context), pointer :: jtemp1
    class(ResourceUtil), pointer :: jtemp2
    allocate(this)
    this%jclass = 'AllBinaryVibration'
    jtemp2 => ResourceUtil_jm_getInstance_0()
    jtemp1 => jtemp2%jm_getContext_0()
    this%f_vibrator => Vibrator_jcast(jtemp1%jm_getSystemService_1(Context_jstatic_VIBRATOR_SERVICE()))
        continue
  end function

  recursive function AllBinaryVibration_jm_getInstance_0() result(jresult)
    class(AllBinaryVibrationME), pointer :: jresult
        jresult => AllBinaryVibration_jstatic_VIBRATION()
        return
  end function

  recursive subroutine AllBinaryVibration_jm_init_0()
    integer(4) :: jtemp3
    class(GameConfigurationCentral), pointer :: jtemp4
        jtemp4 => GameConfigurationCentral_jm_getInstance_0()
        jtemp3 = jtemp4%f_VIBRATION%jm_getValue_0()
        if ((int(jtemp3, 4) == 0)) then
            call AllBinaryVibration_jsetstatic_VIBRATION(AllBinaryNoVibration_jstatic_NO_VIBRATION())
        else
            call AllBinaryVibration_jsetstatic_VIBRATION(AllBinaryVibration_jnew_0())
        end if
  end subroutine

  recursive subroutine AllBinaryVibration_jm_vibrate_3(this, j_duration, j_type, j_volume)
    class(AllBinaryVibration), target :: this
    integer(4), value :: j_duration
    integer(4), value :: j_type
    integer(4), value :: j_volume
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_vibrator%jm_vibrate_1(int(j_duration, 8))
  end subroutine
end module AllBinaryVibration_m

function AllBinaryVibration_jnew_0_jext() result(this)
  use AllBinaryVibration_m, only: JObject, AllBinaryVibration_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AllBinaryVibration_jnew_0()
end function

