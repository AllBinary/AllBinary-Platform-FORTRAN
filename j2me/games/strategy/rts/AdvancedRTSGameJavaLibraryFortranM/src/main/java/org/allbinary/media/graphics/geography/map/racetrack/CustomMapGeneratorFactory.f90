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
module CustomMapGeneratorFactory_m
  use JR_m
  use CustomMapGeneratorBaseFactory_m
  use CustomMapGenerator_m
  use CustomMapGeneratorBase_m
  use RaceTrackGeographicMap_m
  implicit none

  type, extends(CustomMapGeneratorBaseFactory) :: CustomMapGeneratorFactory
  contains
    procedure :: jm_create_1 => CustomMapGeneratorFactory_jm_create_1
  end type


contains

  function CustomMapGeneratorFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomMapGeneratorFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomMapGeneratorFactory)
      jresult => object
    end select
  end function

  function CustomMapGeneratorFactory_jnew_0() result(this)
    class(CustomMapGeneratorFactory), pointer :: this
    allocate(this)
    this%jclass = 'CustomMapGeneratorFactory'
  end function

  recursive function CustomMapGeneratorFactory_jm_create_1(this, j_raceTrackGeographicMap) result(jresult)
    class(CustomMapGeneratorFactory), target :: this
    class(RaceTrackGeographicMap), target, optional :: j_raceTrackGeographicMap
    class(CustomMapGeneratorBase), pointer :: jresult
        jresult => CustomMapGenerator_jnew_1(j_raceTrackGeographicMap)
        return
  end function
end module CustomMapGeneratorFactory_m

function CustomMapGeneratorFactory_jnew_0_jext() result(this)
  use CustomMapGeneratorFactory_m, only: JObject, CustomMapGeneratorFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => CustomMapGeneratorFactory_jnew_0()
end function

