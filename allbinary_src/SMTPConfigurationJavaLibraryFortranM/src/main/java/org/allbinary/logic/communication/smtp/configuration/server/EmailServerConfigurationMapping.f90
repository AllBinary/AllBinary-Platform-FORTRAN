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
! package org.allbinary.logic.communication.smtp.configuration.server
module EmailServerConfigurationMapping_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use TableMappingInterface_m
  use StdUtil_m
  use EmailServerConfigurationInterface_m
  use EmailServerConfigurationData_m
  implicit none

  type, extends(TableMappingInterface) :: EmailServerConfigurationMapping
    class(EmailServerConfigurationInterface), pointer :: f_emailServerConfigurationInterface => null()
  contains
    procedure :: jm_toHashMap_0 => EmailServerConfigurationMapping_jm_toHashMap_0
    procedure :: jm_getKey_0 => EmailServerConfigurationMapping_jm_getKey_0
    procedure :: jm_toVector_0 => EmailServerConfigurationMapping_jm_toVector_0
  end type


contains

  function EmailServerConfigurationMapping_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EmailServerConfigurationMapping), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EmailServerConfigurationMapping)
      jresult => object
    end select
  end function

  recursive function EmailServerConfigurationMapping_jnew_1(j_emailServerConfigurationInterface) result(this)
    class(EmailServerConfigurationInterface), target, optional :: j_emailServerConfigurationInterface
    class(EmailServerConfigurationMapping), pointer :: this
    allocate(this)
    this%jclass = 'EmailServerConfigurationMapping'
    
        this%f_emailServerConfigurationInterface => j_emailServerConfigurationInterface
  end function

  recursive function EmailServerConfigurationMapping_jm_toHashMap_0(this) result(jresult)
    class(EmailServerConfigurationMapping), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp1%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2(EmailServerConfigurationData_jstatic_SERVER(), this%f_emailServerConfigurationInterface%jm_getSmtpServer_0())
        jdiscardRef => j_hashMap%jm_put_2(EmailServerConfigurationData_jstatic_ACCOUNT(), this%f_emailServerConfigurationInterface%jm_getAccountName_0())
        jdiscardRef => j_hashMap%jm_put_2(EmailServerConfigurationData_jstatic_PASSWORD(), this%f_emailServerConfigurationInterface%jm_getPassword_0())
        jresult => j_hashMap
        return
  end function

  recursive function EmailServerConfigurationMapping_jm_getKey_0(this) result(jresult)
    class(EmailServerConfigurationMapping), target :: this
    class(JObject), pointer :: jresult
        jresult => JR_boxString(EmailServerConfigurationData_jstatic_NAME())
        return
  end function

  recursive function EmailServerConfigurationMapping_jm_toVector_0(this) result(jresult)
    class(EmailServerConfigurationMapping), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_vector
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_emailServerConfigurationInterface%jm_getSmtpServer_0()))
        jresult => j_vector
        return
  end function
end module EmailServerConfigurationMapping_m

