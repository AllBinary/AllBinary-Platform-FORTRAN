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
! package admin.taghelpers
module HelperFactory_m
  use JR_m
  use HashMap_m
  use LogUtil_m
  use AbeFactory_m
  use AbeClientInformationInterface_m
  use LicensingException_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(JObject) :: HelperFactory
    class(LogUtil), pointer :: f_logUtil => null()
  end type


contains

  function HelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HelperFactory)
      jresult => object
    end select
  end function

  recursive function HelperFactory_jnew_0() result(this)
    class(HelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'HelperFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function HelperFactory_jm_getInstance_5(j_abeClientInformation, j_factoryName, j_className, j_hashMap, j_httpServletRequest) result(jresult)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    character(len=*), intent(in) :: j_factoryName
    character(len=*), intent(in) :: j_className
    class(HashMap), target, optional :: j_hashMap
    class(HttpServletRequest), target, optional :: j_httpServletRequest
    class(JObject), pointer :: jresult
    class(LogUtil), pointer :: j_logUtil
    type(JRef), allocatable :: j_params(:)
    type(JRef), allocatable :: j_classes(:)
    class(AbeFactory), pointer :: j_abeFactory
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_error
    class(LogConfigTypeFactory), pointer :: jtemp1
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
            j_params = JR_newRefArray(2)
            j_classes = JR_newStringArray(2)
            j_abeFactory => AbeFactory_jm_getInstance_0()
            j_classes((0) + 1)%v => JR_className(j_hashMap)
            j_classes((1) + 1)%v => j_abeFactory%jm_getClass_2(j_abeClientInformation, 'javax.servlet.http.HttpServletRequest')
            j_params((0) + 1)%v => j_hashMap
            j_params((1) + 1)%v => j_httpServletRequest
            j_anyType => j_abeFactory%jm_getInstance_4(j_abeClientInformation, j_className, j_classes, j_params)
            jresult => j_anyType
            return
  end function

  recursive function HelperFactory_jm_getInstance_5b(j_abeClientInformation, j_factoryName, j_className, j_hashMap, j_pageContext) result(jresult)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    character(len=*), intent(in) :: j_factoryName
    character(len=*), intent(in) :: j_className
    class(HashMap), target, optional :: j_hashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
    class(LogUtil), pointer :: j_logUtil
    type(JRef), allocatable :: j_params(:)
    type(JRef), allocatable :: j_classes(:)
    class(AbeFactory), pointer :: j_abeFactory
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_error
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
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
            j_params = JR_newRefArray(2)
            j_classes = JR_newStringArray(2)
            j_abeFactory => AbeFactory_jm_getInstance_0()
            j_classes((0) + 1)%v => JR_className(j_hashMap)
            j_classes((1) + 1)%v => j_abeFactory%jm_getClass_2(j_abeClientInformation, 'javax.servlet.jsp.PageContext')
            j_params((0) + 1)%v => j_hashMap
            j_params((1) + 1)%v => j_pageContext
            j_anyType => j_abeFactory%jm_getInstance_4(j_abeClientInformation, j_className, j_classes, j_params)
            jresult => j_anyType
            return
  end function

  recursive function HelperFactory_jm_getInstance_6(j_abeClientInformation, j_factoryName, j_className, j_hashMap, j_specialhashMap, j_pageContext) result(jresult)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    character(len=*), intent(in) :: j_factoryName
    character(len=*), intent(in) :: j_className
    class(HashMap), target, optional :: j_hashMap
    class(HashMap), target, optional :: j_specialhashMap
    class(PageContext), target, optional :: j_pageContext
    class(JObject), pointer :: jresult
    class(LogUtil), pointer :: j_logUtil
    type(JRef), allocatable :: j_params(:)
    type(JRef), allocatable :: j_classes(:)
    class(AbeFactory), pointer :: j_abeFactory
    class(JObject), pointer :: j_anyType
    character(len=:), allocatable :: j_error
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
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
            j_params = JR_newRefArray(3)
            j_classes = JR_newStringArray(3)
            j_abeFactory => AbeFactory_jm_getInstance_0()
            j_classes((0) + 1)%v => JR_className(j_hashMap)
            j_classes((1) + 1)%v => JR_className(j_specialhashMap)
            j_classes((2) + 1)%v => j_abeFactory%jm_getClass_2(j_abeClientInformation, 'javax.servlet.jsp.PageContext')
            j_params((0) + 1)%v => j_hashMap
            j_params((1) + 1)%v => j_specialhashMap
            j_params((2) + 1)%v => j_pageContext
            j_anyType => j_abeFactory%jm_getInstance_4(j_abeClientInformation, j_className, j_classes, j_params)
            jresult => j_anyType
            return
  end function

  recursive function HelperFactory_jm_getInstance_3(j_abeClientInformation, j_factoryName, j_className) result(jresult)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    character(len=*), intent(in) :: j_factoryName
    character(len=*), intent(in) :: j_className
    class(JObject), pointer :: jresult
    class(LogUtil), pointer :: j_logUtil
    class(JObject), pointer :: j_anyType
    class(CommonStrings), pointer :: j_commonStrings
    class(AbeFactory), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(LogConfigTypeFactory), pointer :: jtemp9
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
            jtemp7 => AbeFactory_jm_getInstance_0()
            j_anyType => jtemp7%jm_getInstance_2(j_abeClientInformation, j_className)
            jresult => j_anyType
            return
  end function
end module HelperFactory_m

