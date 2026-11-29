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
! package org.allbinary.logic.communication.ftp.configuration
module FtpConfigurationMapping_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use TableMappingInterface_m
  use StdUtil_m
  use FtpConfigurationInterface_m
  use FtpConfigurationData_m
  implicit none

  type, extends(TableMappingInterface) :: FtpConfigurationMapping
    class(FtpConfigurationInterface), pointer :: f_ftpConfigurationInterface => null()
  contains
    procedure :: jm_toHashMap_0 => FtpConfigurationMapping_jm_toHashMap_0
    procedure :: jm_getKey_0 => FtpConfigurationMapping_jm_getKey_0
    procedure :: jm_toVector_0 => FtpConfigurationMapping_jm_toVector_0
  end type


contains

  function FtpConfigurationMapping_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FtpConfigurationMapping), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FtpConfigurationMapping)
      jresult => object
    end select
  end function

  recursive function FtpConfigurationMapping_jnew_1(j_ftpConfigurationInterface) result(this)
    class(FtpConfigurationInterface), target, optional :: j_ftpConfigurationInterface
    class(FtpConfigurationMapping), pointer :: this
    allocate(this)
    this%jclass = 'FtpConfigurationMapping'
    
        this%f_ftpConfigurationInterface => j_ftpConfigurationInterface
  end function

  recursive function FtpConfigurationMapping_jm_toHashMap_0(this) result(jresult)
    class(FtpConfigurationMapping), target :: this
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
        jdiscardRef => j_hashMap%jm_put_2(FtpConfigurationData_jstatic_SERVER(), this%f_ftpConfigurationInterface%jm_getServer_0())
        jdiscardRef => j_hashMap%jm_put_2(FtpConfigurationData_jstatic_USERNAME(), this%f_ftpConfigurationInterface%jm_getUserName_0())
        jdiscardRef => j_hashMap%jm_put_2(FtpConfigurationData_jstatic_PASSWORD(), this%f_ftpConfigurationInterface%jm_getPassword_0())
        jdiscardRef => j_hashMap%jm_put_2(FtpConfigurationData_jstatic_PATH(), this%f_ftpConfigurationInterface%jm_getPath_0())
        jresult => j_hashMap
        return
  end function

  recursive function FtpConfigurationMapping_jm_getKey_0(this) result(jresult)
    class(FtpConfigurationMapping), target :: this
    class(JObject), pointer :: jresult
        jresult => JR_boxString(FtpConfigurationData_jstatic_NAME())
        return
  end function

  recursive function FtpConfigurationMapping_jm_toVector_0(this) result(jresult)
    class(FtpConfigurationMapping), target :: this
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
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_ftpConfigurationInterface%jm_getServer_0()))
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_ftpConfigurationInterface%jm_getUserName_0()))
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_ftpConfigurationInterface%jm_getPassword_0()))
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(this%f_ftpConfigurationInterface%jm_getPath_0()))
        jresult => j_vector
        return
  end function
end module FtpConfigurationMapping_m

