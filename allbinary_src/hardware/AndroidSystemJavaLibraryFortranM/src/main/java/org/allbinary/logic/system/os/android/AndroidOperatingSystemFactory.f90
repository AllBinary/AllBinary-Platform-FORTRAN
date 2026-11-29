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
! package org.allbinary.logic.system.os.android
module AndroidOperatingSystemFactory_m
  use JR_m
  use TsUtil_m
  use LogUtil_m
  use GenericOperatingSystem_m
  use NoOperatingSystem_m
  use OperatingSystems_m
  use SystemProperties_m
  use CommonStrings_m
  use AndroidOS_m
  implicit none

  type, extends(JObject) :: AndroidOperatingSystemFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(TsUtil), pointer :: f_tsUtil => null()
  contains
    procedure :: jm_getOperatingSystemInstance_0 => AndroidOperatingSystemFactory_jm_getOperatingSystemInstance_0
  end type

  class(AndroidOperatingSystemFactory), pointer, save :: AndroidOperatingSystemFactory_jcell_instance => null()
  logical, save :: AndroidOperatingSystemFactory_jset_instance = .false.

contains

  function AndroidOperatingSystemFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidOperatingSystemFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidOperatingSystemFactory)
      jresult => object
    end select
  end function

  function AndroidOperatingSystemFactory_jstatic_instance() result(jresult)
    class(AndroidOperatingSystemFactory), pointer :: jresult
    if (.not. AndroidOperatingSystemFactory_jset_instance) then
      AndroidOperatingSystemFactory_jset_instance = .true.
      AndroidOperatingSystemFactory_jcell_instance => AndroidOperatingSystemFactory_jnew_0()
    end if
    jresult => AndroidOperatingSystemFactory_jcell_instance
  end function

  subroutine AndroidOperatingSystemFactory_jsetstatic_instance(jvalue)
    class(AndroidOperatingSystemFactory), target, optional :: jvalue
    AndroidOperatingSystemFactory_jset_instance = .true.
    if (present(jvalue)) then
      AndroidOperatingSystemFactory_jcell_instance => jvalue
    else
      AndroidOperatingSystemFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function AndroidOperatingSystemFactory_jnew_0() result(this)
    class(AndroidOperatingSystemFactory), pointer :: this
    allocate(this)
    this%jclass = 'AndroidOperatingSystemFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_tsUtil => TsUtil_jm_getInstance_0()
        continue
  end function

  recursive function AndroidOperatingSystemFactory_jm_getInstance_0() result(jresult)
    class(AndroidOperatingSystemFactory), pointer :: jresult
        jresult => AndroidOperatingSystemFactory_jstatic_instance()
        return
  end function

  recursive function AndroidOperatingSystemFactory_jm_getOperatingSystemInstance_0(this) result(jresult)
    class(AndroidOperatingSystemFactory), target :: this
    class(GenericOperatingSystem), pointer :: jresult
    class(GenericOperatingSystem), pointer :: j_GenericOperatingSystem
    class(SystemProperties), pointer :: j_systemProperties
    character(len=:), allocatable :: j_osName
    class(CommonStrings), pointer :: j_commonStrings
    class(OperatingSystems), pointer :: jtemp1
    class(OperatingSystems), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            continue
            j_systemProperties => SystemProperties_jm_getInstance_0()
            j_osName = j_systemProperties%jm_getName_0()
            jtemp1 => OperatingSystems_jm_getInstance_0()
            if ((this%f_tsUtil%jm_compareTo_2(j_osName, jtemp1%f_ANDROID) == 0)) then
                j_GenericOperatingSystem => AndroidOS_jnew_0()
            else
                jtemp2 => OperatingSystems_jm_getInstance_0()
                if (jtemp2%jm_isUnknownSpecificOSAllowed_0()) then
                    j_GenericOperatingSystem => AndroidOS_jnew_0()
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
            end if
            jresult => j_GenericOperatingSystem
            return
  end function
end module AndroidOperatingSystemFactory_m

