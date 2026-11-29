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
! package org.allbinary.business.context
module AbContext_m
  use JR_m
  use HashMap_m
  use WeblisketSession_m
  use WeblisketSessionInterface_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: AbContext
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(HashMap), pointer :: f_propertiesHashMap => null()
    class(PageContext), pointer :: f_pageContext => null()
  contains
    procedure :: jm_getWeblisketSession_0 => AbContext_jm_getWeblisketSession_0
    procedure :: jm_getPageContext_0 => AbContext_jm_getPageContext_0
    procedure :: jm_getPropertiesHashMap_0 => AbContext_jm_getPropertiesHashMap_0
  end type


contains

  function AbContext_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbContext), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbContext)
      jresult => object
    end select
  end function

  recursive function AbContext_jnew_2(j_propertiesHashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(AbContext), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AbContext'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
    
        associate (jstatic_N69014 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N69014%jm_contains_1(jtemp1%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Properties HashMap: ' // j_propertiesHashMap%jm_toString_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        this%f_propertiesHashMap => j_propertiesHashMap
        this%f_pageContext => j_pageContext
  end function

  recursive function AbContext_jm_getWeblisketSession_0(this) result(jresult)
    class(AbContext), target :: this
    class(WeblisketSessionInterface), pointer :: jresult
        jresult => WeblisketSession_jnew_2(this%f_propertiesHashMap, this%f_pageContext)
        return
  end function

  recursive function AbContext_jm_getPageContext_0(this) result(jresult)
    class(AbContext), target :: this
    class(PageContext), pointer :: jresult
        jresult => this%f_pageContext
        return
  end function

  recursive function AbContext_jm_getPropertiesHashMap_0(this) result(jresult)
    class(AbContext), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_propertiesHashMap
        return
  end function
end module AbContext_m

