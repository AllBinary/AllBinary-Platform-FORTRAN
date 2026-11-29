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
! package org.allbinary.business.init.db
module InitDbHelperFactory_m
  use JR_m
  use AbeFactory_m
  use AbeClientInformationInterface_m
  use LicensingException_m
  use DatabaseConnectionInfoInterface_m
  implicit none

  type, extends(JObject) :: InitDbHelperFactory
  end type

  character(len=:), allocatable, save :: InitDbHelperFactory_jcell_CLASSNAME
  logical, save :: InitDbHelperFactory_jset_CLASSNAME = .false.

contains

  function InitDbHelperFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InitDbHelperFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InitDbHelperFactory)
      jresult => object
    end select
  end function

  function InitDbHelperFactory_jstatic_CLASSNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InitDbHelperFactory_jset_CLASSNAME) then
      InitDbHelperFactory_jset_CLASSNAME = .true.
      InitDbHelperFactory_jcell_CLASSNAME = 'org.allbinary.business.installer.InitDbCrypted'
    end if
    jresult = InitDbHelperFactory_jcell_CLASSNAME
  end function

  subroutine InitDbHelperFactory_jsetstatic_CLASSNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    InitDbHelperFactory_jset_CLASSNAME = .true.
    InitDbHelperFactory_jcell_CLASSNAME = jvalue
  end subroutine

  recursive function InitDbHelperFactory_jnew_0() result(this)
    class(InitDbHelperFactory), pointer :: this
    allocate(this)
    this%jclass = 'InitDbHelperFactory'
        continue
  end function

  recursive function InitDbHelperFactory_jm_getInstance_2(j_abeClientInformation, j_databaseConnectionInfoInterface) result(jresult)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(DatabaseConnectionInfoInterface), target, optional :: j_databaseConnectionInfoInterface
    class(JObject), pointer :: jresult
    type(JRef), allocatable :: j_params(:)
    type(JRef), allocatable :: j_classes(:)
    class(JObject), pointer :: j_anyType
    class(AbeFactory), pointer :: jtemp1
        j_params = JR_newRefArray(1)
        j_classes = JR_newStringArray(1)
        j_classes((0) + 1)%v => 'DatabaseConnectionInfoInterface'
        j_params((0) + 1)%v => j_databaseConnectionInfoInterface
        jtemp1 => AbeFactory_jm_getInstance_0()
        j_anyType => jtemp1%jm_getInstance_4(j_abeClientInformation, InitDbHelperFactory_jstatic_CLASSNAME(), j_classes, j_params)
        jresult => j_anyType
        return
  end function

  recursive function InitDbHelperFactory_jm_getInstance_1(j_abeClientInformation) result(jresult)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(JObject), pointer :: jresult
    class(JObject), pointer :: j_anyType
    class(AbeFactory), pointer :: jtemp2
        jtemp2 => AbeFactory_jm_getInstance_0()
        j_anyType => jtemp2%jm_getInstance_4(j_abeClientInformation, InitDbHelperFactory_jstatic_CLASSNAME(), null(), null())
        jresult => j_anyType
        return
  end function
end module InitDbHelperFactory_m

