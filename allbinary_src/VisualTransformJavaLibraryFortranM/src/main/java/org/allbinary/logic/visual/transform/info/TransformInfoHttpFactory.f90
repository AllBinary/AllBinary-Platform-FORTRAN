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
! package org.allbinary.logic.visual.transform.info
module TransformInfoHttpFactory_m
  use JR_m
  use HashMap_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use WeblisketSession_m
  use LogUtil_m
  use StringValidationUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoHttpContext_m
  use TransformInfoInterface_m
  use TransformInfoHttpStore_m
  implicit none

  type, extends(JObject) :: TransformInfoHttpFactory
  end type


contains

  function TransformInfoHttpFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoHttpFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoHttpFactory)
      jresult => object
    end select
  end function

  recursive function TransformInfoHttpFactory_jnew_0() result(this)
    class(TransformInfoHttpFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoHttpFactory'
        continue
  end function

  recursive function TransformInfoHttpFactory_jm_getInstance_2(j_propertiesHashMap, j_pageContext) result(jresult)
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInfoInterface), pointer :: jresult
    class(LogUtil), pointer :: j_logUtil
    class(WeblisketSession), pointer :: j_weblisketSession
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    class(CommonStrings), pointer :: j_commonStrings
    class(StringValidationUtil), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        continue ! try
            j_weblisketSession => WeblisketSession_jnew_2(j_propertiesHashMap, j_pageContext)
            jtemp1 => StringValidationUtil_jm_getInstance_0()
            if ((.not. jtemp1%jm_isEmpty_1(j_weblisketSession%jm_getStoreName_0()))) then
                j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(j_weblisketSession%jm_getStoreName_0())
                if (associated(j_storeFrontInterface)) then
                    jresult => TransformInfoInterface_jcast(TransformInfoHttpStore_jnew_3(j_storeFrontInterface, j_propertiesHashMap, j_pageContext))
                    return
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
            else
                jresult => TransformInfoInterface_jcast(TransformInfoHttpContext_jnew_2(j_propertiesHashMap, j_pageContext))
                return
            end if
  end function
end module TransformInfoHttpFactory_m

