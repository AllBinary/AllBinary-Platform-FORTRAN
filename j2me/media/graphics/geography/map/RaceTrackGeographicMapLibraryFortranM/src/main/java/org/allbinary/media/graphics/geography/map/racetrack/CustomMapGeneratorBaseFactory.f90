! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
! package org.allbinary.media.graphics.geography.map.racetrack
module CustomMapGeneratorBaseFactory_m
  use JR_m
  use CustomMapGeneratorBase_m
  use RaceTrackGeographicMap_m
  implicit none

  type, extends(JObject) :: CustomMapGeneratorBaseFactory
  contains
    procedure :: jm_create_1 => CustomMapGeneratorBaseFactory_jm_create_1
  end type

  class(CustomMapGeneratorBaseFactory), pointer, save :: CustomMapGeneratorBaseFactory_jcell_instance => null()
  logical, save :: CustomMapGeneratorBaseFactory_jset_instance = .false.

contains

  function CustomMapGeneratorBaseFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomMapGeneratorBaseFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomMapGeneratorBaseFactory)
      jresult => object
    end select
  end function

  function CustomMapGeneratorBaseFactory_jstatic_instance() result(jresult)
    class(CustomMapGeneratorBaseFactory), pointer :: jresult
    if (.not. CustomMapGeneratorBaseFactory_jset_instance) then
      CustomMapGeneratorBaseFactory_jset_instance = .true.
      CustomMapGeneratorBaseFactory_jcell_instance => CustomMapGeneratorBaseFactory_jnew_0()
    end if
    jresult => CustomMapGeneratorBaseFactory_jcell_instance
  end function

  subroutine CustomMapGeneratorBaseFactory_jsetstatic_instance(jvalue)
    class(CustomMapGeneratorBaseFactory), target, optional :: jvalue
    CustomMapGeneratorBaseFactory_jset_instance = .true.
    if (present(jvalue)) then
      CustomMapGeneratorBaseFactory_jcell_instance => jvalue
    else
      CustomMapGeneratorBaseFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function CustomMapGeneratorBaseFactory_jnew_0() result(this)
    class(CustomMapGeneratorBaseFactory), pointer :: this
    allocate(this)
    this%jclass = 'CustomMapGeneratorBaseFactory'
        continue
  end function

  recursive function CustomMapGeneratorBaseFactory_jm_getInstance_0() result(jresult)
    class(CustomMapGeneratorBaseFactory), pointer :: jresult
        jresult => CustomMapGeneratorBaseFactory_jstatic_instance()
        return
  end function

  recursive function CustomMapGeneratorBaseFactory_jm_create_1(this, j_raceTrackGeographicMap) result(jresult)
    class(CustomMapGeneratorBaseFactory), target :: this
    class(RaceTrackGeographicMap), target, optional :: j_raceTrackGeographicMap
    class(CustomMapGeneratorBase), pointer :: jresult
        jresult => CustomMapGeneratorBase_jnew_0()
        return
  end function
end module CustomMapGeneratorBaseFactory_m

