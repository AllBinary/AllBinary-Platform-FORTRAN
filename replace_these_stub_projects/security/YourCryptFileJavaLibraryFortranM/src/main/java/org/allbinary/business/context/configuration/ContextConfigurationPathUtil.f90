! Generated Code Do Not Modify
! package org.allbinary.business.context.configuration
module ContextConfigurationPathUtil_m
  use JR_m
  use AbFile_m
  use AbPath_m
  implicit none

  type, extends(JObject) :: ContextConfigurationPathUtil
  end type


contains

  function ContextConfigurationPathUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ContextConfigurationPathUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ContextConfigurationPathUtil)
      jresult => object
    end select
  end function

  function ContextConfigurationPathUtil_jnew_0() result(this)
    class(ContextConfigurationPathUtil), pointer :: this
    allocate(this)
    this%jclass = 'ContextConfigurationPathUtil'
  end function

  recursive function ContextConfigurationPathUtil_jm_getAbFile_1(j_contextName) result(jresult)
    character(len=*), intent(in) :: j_contextName
    class(AbFile), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function ContextConfigurationPathUtil_jm_getAbPath_1(j_contextName) result(jresult)
    character(len=*), intent(in) :: j_contextName
    class(AbPath), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function ContextConfigurationPathUtil_jm_getPath_0() result(jresult)
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function

  recursive function ContextConfigurationPathUtil_jm_getFileName_1(j_contextName) result(jresult)
    character(len=*), intent(in) :: j_contextName
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function
end module ContextConfigurationPathUtil_m

