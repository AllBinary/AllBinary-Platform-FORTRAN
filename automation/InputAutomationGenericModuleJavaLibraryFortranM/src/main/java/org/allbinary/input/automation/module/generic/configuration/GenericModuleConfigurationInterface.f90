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
! package org.allbinary.input.automation.module.generic.configuration
module GenericModuleConfigurationInterface_m
  use JR_m
  use GenericProfile_m
  implicit none

  type, extends(JObject) :: GenericModuleConfigurationInterface
  contains
    procedure :: jm_getSelectedGenericProfile_0 => GenericModuleConfigurationInterface_jm_getSelectedGene_731353d1
    procedure :: jm_setSelectedGenericProfile_1 => GenericModuleConfigurationInterface_jm_setSelectedGene_22e01cde
  end type


contains

  function GenericModuleConfigurationInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericModuleConfigurationInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericModuleConfigurationInterface)
      jresult => object
    end select
  end function

  function GenericModuleConfigurationInterface_jnew_0() result(this)
    class(GenericModuleConfigurationInterface), pointer :: this
    allocate(this)
    this%jclass = 'GenericModuleConfigurationInterface'
  end function

  recursive function GenericModuleConfigurationInterface_jm_getSelectedGene_731353d1(this) result(jresult)
    class(GenericModuleConfigurationInterface), target :: this
    class(GenericProfile), pointer :: jresult
    error stop 'AbstractMethodError: GenericModuleConfigurationInterface.getSelectedGenericProfile'
  end function

  recursive subroutine GenericModuleConfigurationInterface_jm_setSelectedGene_22e01cde(this, j_selectedGenericProfile)
    class(GenericModuleConfigurationInterface), target :: this
    class(GenericProfile), target, optional :: j_selectedGenericProfile
    error stop 'AbstractMethodError: GenericModuleConfigurationInterface.setSelectedGenericProfile'
  end subroutine
end module GenericModuleConfigurationInterface_m

