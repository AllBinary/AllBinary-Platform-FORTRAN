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
! package org.allbinary.logic.system.loader
module AbeFactory_m
  use JR_m
  use LogUtil_m
  use ConstructorUtil_m
  use StringMaker_m
  use AbKeys_m
  use AbeClientInformationInterface_m
  use LicensingException_m
  use CommonSeps_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use ClassLoader_m
  use WebappClassLoaderInfo_m
  use AbeClassLoader_m
  use Class_m
  implicit none

  type, extends(JObject) :: AbeFactory
    class(LogUtil), pointer :: f_logUtil => null()
    logical :: f_useCustomLoader = .false.
  contains
    procedure :: jm_getInstance_2 => AbeFactory_jm_getInstance_2
    procedure :: jm_getInstance_4 => AbeFactory_jm_getInstance_4
    procedure :: jm_getClass_2 => AbeFactory_jm_getClass_2
  end type

  class(AbeFactory), pointer, save :: AbeFactory_jcell_instance => null()
  logical, save :: AbeFactory_jset_instance = .false.

contains

  function AbeFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbeFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbeFactory)
      jresult => object
    end select
  end function

  function AbeFactory_jstatic_instance() result(jresult)
    class(AbeFactory), pointer :: jresult
    if (.not. AbeFactory_jset_instance) then
      AbeFactory_jset_instance = .true.
      AbeFactory_jcell_instance => AbeFactory_jnew_0()
    end if
    jresult => AbeFactory_jcell_instance
  end function

  subroutine AbeFactory_jsetstatic_instance(jvalue)
    class(AbeFactory), target, optional :: jvalue
    AbeFactory_jset_instance = .true.
    if (present(jvalue)) then
      AbeFactory_jcell_instance => jvalue
    else
      AbeFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function AbeFactory_jnew_0() result(this)
    class(AbeFactory), pointer :: this
    allocate(this)
    this%jclass = 'AbeFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_useCustomLoader = .false.
        continue
  end function

  recursive function AbeFactory_jm_getInstance_0() result(jresult)
    class(AbeFactory), pointer :: jresult
        jresult => AbeFactory_jstatic_instance()
        return
  end function

  recursive function AbeFactory_jm_getInstance_2(this, j_abeClientInformation, j_className) result(jresult)
    class(AbeFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    character(len=*), intent(in) :: j_className
    class(JObject), pointer :: jresult
    class(String), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => this%jm_getClass_2(j_abeClientInformation, j_className)
            jresult => jtemp1%jm_newInstance_0()
            return
  end function

  recursive function AbeFactory_jm_getInstance_4(this, j_abeClientInformation, j_className, j_classes, j_params) result(jresult)
    class(AbeFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    character(len=*), intent(in) :: j_className
    type(JRef) :: j_classes(:)
    type(JRef) :: j_params(:)
    class(JObject), pointer :: jresult
    class(Constructor), pointer :: j_constructor
    class(ClassLoader), pointer :: j_parent
    character(len=:), allocatable :: j_myClass
    class(ClassLoader), pointer :: j_loader
    class(StringMaker), pointer :: j_stringBuffer
    class(AbKeys), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(CommonSeps), pointer :: jtemp6
    class(CommonSeps), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(CommonSeps), pointer :: jtemp9
    class(CommonSeps), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_constructor => null()
        continue ! try
            j_parent => WebappClassLoaderInfo_jm_getLoader_0()
            if (this%f_useCustomLoader) then
                jtemp4 => AbKeys_jm_getInstance_0()
                j_loader => AbeClassLoader_jnew_2(j_parent, jtemp4%jm_getKey_2(j_abeClientInformation, j_className))
                j_myClass = j_loader%jm_loadClass_1(j_className)
                j_constructor => j_myClass%jm_getConstructor_1(j_classes)
                jresult => j_constructor%jm_newInstance_1(j_params)
                return
            else
                j_myClass = j_parent%jm_loadClass_1(j_className)
                j_constructor => j_myClass%jm_getConstructor_1(j_classes)
                jresult => j_constructor%jm_newInstance_1(j_params)
                return
            end if
  end function

  recursive function AbeFactory_jm_getClass_2(this, j_abeClientInformation, j_className) result(jresult)
    class(AbeFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    character(len=*), intent(in) :: j_className
    character(len=:), allocatable :: jresult
    class(ClassLoader), pointer :: j_parent
    character(len=:), allocatable :: j_c
    class(ClassLoader), pointer :: j_loader
    class(AbKeys), pointer :: jtemp11
    class(LogConfigTypeFactory), pointer :: jtemp12
    class(LogConfigTypeFactory), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_parent => WebappClassLoaderInfo_jm_getLoader_0()
            if (this%f_useCustomLoader) then
                jtemp11 => AbKeys_jm_getInstance_0()
                j_loader => AbeClassLoader_jnew_2(j_parent, jtemp11%jm_getKey_2(j_abeClientInformation, j_className))
                j_c = j_loader%jm_loadClass_1(j_className)
                jresult = j_c
                return
            else
                j_c = j_parent%jm_loadClass_1(j_className)
                jresult = j_c
                return
            end if
  end function
end module AbeFactory_m

