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
! package org.allbinary.logic.system.security
module AbKeys_m
  use JR_m
  use LogUtil_m
  use AbeClientInformationInterface_m
  use AbeLicenseInterfaceFactory_m
  use LicensingException_m
  use AbeLicenseInterface_m
  implicit none

  type, extends(JObject) :: AbKeys
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getKey_2 => AbKeys_jm_getKey_2
  end type

  class(AbKeys), pointer, save :: AbKeys_jcell_instance => null()
  logical, save :: AbKeys_jset_instance = .false.

contains

  function AbKeys_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbKeys), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbKeys)
      jresult => object
    end select
  end function

  function AbKeys_jstatic_instance() result(jresult)
    class(AbKeys), pointer :: jresult
    if (.not. AbKeys_jset_instance) then
      AbKeys_jset_instance = .true.
      AbKeys_jcell_instance => AbKeys_jnew_0()
    end if
    jresult => AbKeys_jcell_instance
  end function

  subroutine AbKeys_jsetstatic_instance(jvalue)
    class(AbKeys), target, optional :: jvalue
    AbKeys_jset_instance = .true.
    if (present(jvalue)) then
      AbKeys_jcell_instance => jvalue
    else
      AbKeys_jcell_instance => null()
    end if
  end subroutine

  recursive function AbKeys_jnew_0() result(this)
    class(AbKeys), pointer :: this
    allocate(this)
    this%jclass = 'AbKeys'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function AbKeys_jm_getInstance_0() result(jresult)
    class(AbKeys), pointer :: jresult
        jresult => AbKeys_jstatic_instance()
        return
  end function

  recursive function AbKeys_jm_getKey_2(this, j_abeClientInformation, j_keyName) result(jresult)
    class(AbKeys), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    character(len=*), intent(in) :: j_keyName
    character(len=:), allocatable :: jresult
    class(AbeLicenseInterface), pointer :: jtemp1
    class(AbeLicenseInterfaceFactory), pointer :: jtemp2
    logical :: jsc_N68416
    logical :: jsc_N68420
    logical :: jsc_N68424
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(('Getting Key: ' // j_keyName), this, 'getKey')
            jsc_N68424 = (JR_compareTo(j_keyName, 'DirectX 8') == 0)
            if (.not. jsc_N68424) then
                jsc_N68424 = (JR_compareTo(j_keyName, 'DirectX') == 0)
            end if
            jsc_N68420 = jsc_N68424
            if (.not. jsc_N68420) then
                jsc_N68420 = (JR_compareTo(j_keyName, 'Low Level') == 0)
            end if
            jsc_N68416 = jsc_N68420
            if (.not. jsc_N68416) then
                jsc_N68416 = (JR_compareTo(j_keyName, 'System Drivers') == 0)
            end if
            if (jsc_N68416) then
                jresult = 'Temp For Input Library'
                return
            end if
            jtemp2 => AbeLicenseInterfaceFactory_jm_getInstance_0()
            jtemp1 => jtemp2%jm_getLicenseInstance_1(j_abeClientInformation)
            jresult = jtemp1%jm_getKey_1(j_keyName)
            return
  end function
end module AbKeys_m

