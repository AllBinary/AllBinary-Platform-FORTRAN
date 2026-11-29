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
! package org.allbinary.logic.system.os
module OperatingSystemFactory_m
  use JR_m
  use AndroidOperatingSystemFactory_m
  use LogUtil_m
  use StringMaker_m
  use CommonStrings_m
  use NoOperatingSystem_m
  use GenericOperatingSystem_m
  use SystemProperties_m
  use OperatingSystems_m
  implicit none

  type, extends(JObject) :: OperatingSystemFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(GenericOperatingSystem), pointer :: f_genericOperatingSystem => null()
    logical :: f_hasDetected = .false.
  contains
    procedure :: jm_getOperatingSystemInstance_0 => OperatingSystemFactory_jm_getOperatingSystemInstance_0
  end type

  class(OperatingSystemFactory), pointer, save :: OperatingSystemFactory_jcell_instance => null()
  logical, save :: OperatingSystemFactory_jset_instance = .false.

contains

  function OperatingSystemFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OperatingSystemFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OperatingSystemFactory)
      jresult => object
    end select
  end function

  function OperatingSystemFactory_jstatic_instance() result(jresult)
    class(OperatingSystemFactory), pointer :: jresult
    if (.not. OperatingSystemFactory_jset_instance) then
      OperatingSystemFactory_jset_instance = .true.
      OperatingSystemFactory_jcell_instance => OperatingSystemFactory_jnew_0()
    end if
    jresult => OperatingSystemFactory_jcell_instance
  end function

  subroutine OperatingSystemFactory_jsetstatic_instance(jvalue)
    class(OperatingSystemFactory), target, optional :: jvalue
    OperatingSystemFactory_jset_instance = .true.
    if (present(jvalue)) then
      OperatingSystemFactory_jcell_instance => jvalue
    else
      OperatingSystemFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function OperatingSystemFactory_jnew_0() result(this)
    class(OperatingSystemFactory), pointer :: this
    allocate(this)
    this%jclass = 'OperatingSystemFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_genericOperatingSystem => NoOperatingSystem_jstatic_NO_OPERATING_SYSTEM()
    this%f_hasDetected = .false.
        continue
  end function

  recursive function OperatingSystemFactory_jm_getInstance_0() result(jresult)
    class(OperatingSystemFactory), pointer :: jresult
        jresult => OperatingSystemFactory_jstatic_instance()
        return
  end function

  recursive function OperatingSystemFactory_jm_getOperatingSystemInstance_0(this) result(jresult)
    class(OperatingSystemFactory), target :: this
    class(GenericOperatingSystem), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(SystemProperties), pointer :: j_systemProperties
    character(len=:), allocatable :: j_osName
    class(OperatingSystems), pointer :: jtemp1
    class(OperatingSystems), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(AndroidOperatingSystemFactory), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(AndroidOperatingSystemFactory), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        continue ! try
            j_systemProperties => SystemProperties_jm_getInstance_0()
            j_osName = j_systemProperties%jm_getName_0()
            if ((.not. this%f_hasDetected)) then
                this%f_hasDetected = .true.
                jtemp1 => OperatingSystems_jm_getInstance_0()
                if ((JR_indexOf(j_osName, jtemp1%f_ANDROID) >= 0)) then
                    call this%f_logUtil%jm_putF_3('Found a Android OS', this, j_commonStrings%f_GET_INSTANCE)
                    jtemp10 => AndroidOperatingSystemFactory_jm_getInstance_0()
                    this%f_genericOperatingSystem => jtemp10%jm_getOperatingSystemInstance_0()
                    jtemp13 => StringMaker_jnew_0()
                    jtemp12 => jtemp13%jm_append_1('Operating System Info: ')
                    jtemp11 => jtemp12%jm_append_1(this%f_genericOperatingSystem%jm_toString_0())
                    call this%f_logUtil%jm_putF_3(jtemp11%jm_toString_0(), this, j_commonStrings%f_GET_INSTANCE)
                else
                    jtemp2 => OperatingSystems_jm_getInstance_0()
                if ((JR_indexOf(j_osName, jtemp2%f_HARMONY) >= 0)) then
                    call this%f_logUtil%jm_putF_3('Found a Harmony OS', this, j_commonStrings%f_GET_INSTANCE)
                    jtemp6 => AndroidOperatingSystemFactory_jm_getInstance_0()
                    this%f_genericOperatingSystem => jtemp6%jm_getOperatingSystemInstance_0()
                    jtemp9 => StringMaker_jnew_0()
                    jtemp8 => jtemp9%jm_append_1('Operating System Info: ')
                    jtemp7 => jtemp8%jm_append_1(this%f_genericOperatingSystem%jm_toString_0())
                    call this%f_logUtil%jm_putF_3(jtemp7%jm_toString_0(), this, j_commonStrings%f_GET_INSTANCE)
                else
                    jtemp5 => StringMaker_jnew_0()
                    jtemp4 => jtemp5%jm_append_1('OS Not Supported: ')
                    jtemp3 => jtemp4%jm_append_1(j_osName)
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                end if
            end if
        jresult => this%f_genericOperatingSystem
        return
  end function
end module OperatingSystemFactory_m

