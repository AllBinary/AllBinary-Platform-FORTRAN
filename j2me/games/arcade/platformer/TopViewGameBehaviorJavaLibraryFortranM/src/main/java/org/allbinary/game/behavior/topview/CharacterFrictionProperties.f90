! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
! package org.allbinary.game.behavior.topview
module CharacterFrictionProperties_m
  use JR_m
  use FrictionProperties_m
  use FrictionData_m
  implicit none

  type, extends(FrictionProperties) :: CharacterFrictionProperties
    integer(4) :: f_WATER_FRICTION_NOMINATOR = 0
    integer(4) :: f_AIR_FRICTION_NOMINATOR = 0
    integer(4) :: f_COLLISION_FRICTION_NOMINATOR = 0
  contains
    procedure :: jm_getWATER_FRICTION_NOMINATOR_0 => CharacterFrictionProperties_jm_getWATER_FRICTION_NOMINATOR_0
    procedure :: jm_getAIR_FRICTION_NOMINATOR_0 => CharacterFrictionProperties_jm_getAIR_FRICTION_NOMINATOR_0
    procedure :: jm_getCOLLISION_FRICTION_NOMINATOR_0 => CharacterFrictionProperties_jm_getCOLLISION_FRICTION_N_bb0d95a3
  end type


contains

  function CharacterFrictionProperties_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CharacterFrictionProperties), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CharacterFrictionProperties)
      jresult => object
    end select
  end function

  recursive function CharacterFrictionProperties_jnew_3(j_airFriction, j_waterFriction, j_collisionFriction) result(this)
    integer(4), value :: j_airFriction
    integer(4), value :: j_waterFriction
    integer(4), value :: j_collisionFriction
    class(CharacterFrictionProperties), pointer :: this
    allocate(this)
    this%jclass = 'CharacterFrictionProperties'
    
    
    
        this%f_AIR_FRICTION_NOMINATOR = (FrictionData_jm_getFrictionDenominator_0() - j_airFriction)
        this%f_COLLISION_FRICTION_NOMINATOR = (FrictionData_jm_getFrictionDenominator_0() - j_collisionFriction)
        this%f_WATER_FRICTION_NOMINATOR = (FrictionData_jm_getFrictionDenominator_0() - j_waterFriction)
  end function

  recursive function CharacterFrictionProperties_jm_getWATER_FRICTION_NOMINATOR_0(this) result(jresult)
    class(CharacterFrictionProperties), target :: this
    integer(4) :: jresult
        jresult = this%f_WATER_FRICTION_NOMINATOR
        return
  end function

  recursive function CharacterFrictionProperties_jm_getAIR_FRICTION_NOMINATOR_0(this) result(jresult)
    class(CharacterFrictionProperties), target :: this
    integer(4) :: jresult
        jresult = this%f_AIR_FRICTION_NOMINATOR
        return
  end function

  recursive function CharacterFrictionProperties_jm_getCOLLISION_FRICTION_N_bb0d95a3(this) result(jresult)
    class(CharacterFrictionProperties), target :: this
    integer(4) :: jresult
        jresult = this%f_COLLISION_FRICTION_NOMINATOR
        return
  end function
end module CharacterFrictionProperties_m

function CharacterFrictionProperties_jnew_3_jext(p1, p2, p3) result(this)
  use CharacterFrictionProperties_m, only: JObject, CharacterFrictionProperties_jnew_3
  implicit none
      integer(4), value :: p1
      integer(4), value :: p2
      integer(4), value :: p3
  class(JObject), pointer :: this
  this => CharacterFrictionProperties_jnew_3(p1, p2, p3)
end function

