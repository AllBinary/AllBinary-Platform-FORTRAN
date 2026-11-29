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
! package org.allbinary.input.automation.osgi
module InputAutomationServiceFactory_m
  use JR_m
  use Bundle_m
  use ServiceFactory_m
  use ServiceRegistration_m
  use InputAutomationJFrame_m
  use LogUtil_m
  use CommonStrings_m
  implicit none

  type, extends(ServiceFactory) :: InputAutomationServiceFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_getService_2 => InputAutomationServiceFactory_jm_getService_2
    procedure :: jm_ungetService_3 => InputAutomationServiceFactory_jm_ungetService_3
  end type

  class(InputAutomationServiceFactory), pointer, save :: InputAutomationServiceFactory_jcell_inputAutomationSer_a06b3eda => null()
  logical, save :: InputAutomationServiceFactory_jset_inputAutomationServ_f61992b8 = .false.

contains

  function InputAutomationServiceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationServiceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationServiceFactory)
      jresult => object
    end select
  end function

  function InputAutomationServiceFactory_jstatic_inputAutomationS_50f5caa6() result(jresult)
    class(InputAutomationServiceFactory), pointer :: jresult
    if (.not. InputAutomationServiceFactory_jset_inputAutomationServ_f61992b8) then
      InputAutomationServiceFactory_jset_inputAutomationServ_f61992b8 = .true.
      InputAutomationServiceFactory_jcell_inputAutomationSer_a06b3eda => InputAutomationServiceFactory_jnew_0()
    end if
    jresult => InputAutomationServiceFactory_jcell_inputAutomationSer_a06b3eda
  end function

  subroutine InputAutomationServiceFactory_jsetstatic_inputAutomati_931db7e6(jvalue)
    class(InputAutomationServiceFactory), target, optional :: jvalue
    InputAutomationServiceFactory_jset_inputAutomationServ_f61992b8 = .true.
    if (present(jvalue)) then
      InputAutomationServiceFactory_jcell_inputAutomationSer_a06b3eda => jvalue
    else
      InputAutomationServiceFactory_jcell_inputAutomationSer_a06b3eda => null()
    end if
  end subroutine

  recursive function InputAutomationServiceFactory_jnew_0() result(this)
    class(InputAutomationServiceFactory), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationServiceFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        continue
  end function

  recursive function InputAutomationServiceFactory_jm_getInstance_0() result(jresult)
    class(InputAutomationServiceFactory), pointer :: jresult
        jresult => InputAutomationServiceFactory_jstatic_inputAutomationS_50f5caa6()
        return
  end function

  recursive function InputAutomationServiceFactory_jm_getService_2(this, j_bundle, j_registration) result(jresult)
    class(InputAutomationServiceFactory), target :: this
    class(Bundle), target, optional :: j_bundle
    class(ServiceRegistration), target, optional :: j_registration
    class(JObject), pointer :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'getService')
        jresult => InputAutomationJFrame_jm_getInstance_0()
        return
  end function

  recursive subroutine InputAutomationServiceFactory_jm_ungetService_3(this, j_bundle, j_registration, j_service)
    class(InputAutomationServiceFactory), target :: this
    class(Bundle), target, optional :: j_bundle
    class(ServiceRegistration), target, optional :: j_registration
    class(JObject), target, optional :: j_service
    continue
  end subroutine
end module InputAutomationServiceFactory_m

