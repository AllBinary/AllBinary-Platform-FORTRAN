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
! package org.allbinary.business.installer
module DynamicInitDb_m
  use JR_m
  use DatabaseConnectionInfoInterface_m
  use InitDbHelperFactory_m
  use AbeClientInformationInterface_m
  use LicensingException_m
  use InitDb_m
  implicit none

  type, extends(InitDb) :: DynamicInitDb
  end type


contains

  function DynamicInitDb_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DynamicInitDb), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DynamicInitDb)
      jresult => object
    end select
  end function

  recursive function DynamicInitDb_jnew_1(j_abeClientInformation) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(DynamicInitDb), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'DynamicInitDb'
        call this%jm_setHelper_1(InitDbHelperFactory_jm_getInstance_1(j_abeClientInformation))
  end function

  recursive function DynamicInitDb_jnew_2(j_abeClientInformation, j_databaseConnectionInfoInterface) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(DatabaseConnectionInfoInterface), target, optional :: j_databaseConnectionInfoInterface
    class(DynamicInitDb), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'DynamicInitDb'
        call this%jm_setHelper_1(InitDbHelperFactory_jm_getInstance_2(j_abeClientInformation, j_databaseConnectionInfoInterface))
  end function
end module DynamicInitDb_m

