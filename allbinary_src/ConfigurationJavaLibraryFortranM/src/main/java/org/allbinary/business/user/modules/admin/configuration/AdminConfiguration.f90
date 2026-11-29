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
! package org.allbinary.business.user.modules.admin.configuration
module AdminConfiguration_m
  use JR_m
  use HashMap_m
  use ContextConfiguration_m
  use ContextConfigurationData_m
  use ContextConfigurationDomDocumentMapping_m
  use ContextConfigurationInterface_m
  use ContextConfigurationInterfaceFactory_m
  use ContextConfigurationPathUtil_m
  use RequestParams_m
  use LogUtil_m
  use CryptFileWriter_m
  use CommonStrings_m
  use AdminConfigurationInterface_m
  use AdminConfigurationData_m
  implicit none

  type, extends(AdminConfigurationInterface) :: AdminConfiguration
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(ContextConfigurationInterface), pointer :: f_contextConfigurationInterface => null()
  contains
    procedure :: jm_getFormData_1 => AdminConfiguration_jm_getFormData_1
    procedure :: jm_write_0 => AdminConfiguration_jm_write_0
    procedure :: jm_getContextConfigurationInterface_0 => AdminConfiguration_jm_getContextConfigurationInterface_0
    procedure :: jm_setContextConfigurationInterface_1 => AdminConfiguration_jm_setContextConfigurationInterface_1
  end type


contains

  function AdminConfiguration_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdminConfiguration), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdminConfiguration)
      jresult => object
    end select
  end function

  recursive function AdminConfiguration_jnew_0() result(this)
    class(AdminConfiguration), pointer :: this
    class(ContextConfigurationInterfaceFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AdminConfiguration'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        jtemp1 => ContextConfigurationInterfaceFactory_jm_getInstance_0()
        this%f_contextConfigurationInterface => jtemp1%jm_getInstance_1(AdminConfigurationData_jstatic_CONTEXTNAME())
  end function

  recursive function AdminConfiguration_jnew_1(j_request) result(this)
    class(HttpServletRequest), target, optional :: j_request
    class(AdminConfiguration), pointer :: this
    class(RequestParams), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AdminConfiguration'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        jtemp2 => RequestParams_jnew_1(j_request)
        call this%jm_getFormData_1(jtemp2%jm_toHashMap_0())
  end function

  recursive function AdminConfiguration_jnew_1b(j_storeHashMap) result(this)
    class(HashMap), target, optional :: j_storeHashMap
    class(AdminConfiguration), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AdminConfiguration'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, this%f_commonStrings%f_CONSTRUCTOR)
        call this%jm_getFormData_1(j_storeHashMap)
  end function

  recursive subroutine AdminConfiguration_jm_getFormData_1(this, j_storeHashMap)
    class(AdminConfiguration), target :: this
    class(HashMap), target, optional :: j_storeHashMap
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'getFormData')
        call this%jm_setContextConfigurationInterface_1(ContextConfigurationInterface_jcast(ContextConfiguration_jnew_1(j_storeHashMap)))
  end subroutine

  recursive subroutine AdminConfiguration_jm_write_0(this)
    class(AdminConfiguration), target :: this
    class(ContextConfigurationDomDocumentMapping), pointer :: j_contextConfigurationDomDocumentMapping
    class(CryptFileWriter), pointer :: j_cryptFileWriter
    class(ContextConfigurationData), pointer :: jtemp3
    class(ContextConfigurationData), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_contextConfigurationDomDocumentMapping => ContextConfigurationDomDocumentMapping_jnew_1(this%jm_getContextConfigurationInterface_0())
        jtemp3 => ContextConfigurationData_jm_getInstance_0()
        jtemp4 => ContextConfigurationData_jm_getInstance_0()
        j_cryptFileWriter => CryptFileWriter_jnew_2(jtemp3%f_UNCRYPTED_EXTENSION, jtemp4%f_ENCRYPTED_EXTENSION)
        call j_cryptFileWriter%jm_write_2(ContextConfigurationPathUtil_jm_getAbPath_1(AdminConfigurationData_jstatic_CONTEXTNAME()), j_contextConfigurationDomDocumentMapping%jm_toXmlDoc_0())
  end subroutine

  recursive function AdminConfiguration_jm_getContextConfigurationInterface_0(this) result(jresult)
    class(AdminConfiguration), target :: this
    class(ContextConfigurationInterface), pointer :: jresult
        jresult => this%f_contextConfigurationInterface
        return
  end function

  recursive subroutine AdminConfiguration_jm_setContextConfigurationInterface_1(this, j_contextConfigurationInterface)
    class(AdminConfiguration), target :: this
    class(ContextConfigurationInterface), target, optional :: j_contextConfigurationInterface
        this%f_contextConfigurationInterface => j_contextConfigurationInterface
  end subroutine
end module AdminConfiguration_m

