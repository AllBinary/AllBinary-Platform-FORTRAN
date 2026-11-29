! 
! AllBinary Open License Version 1 
! Copyright (c) 2025 AllBinary 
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
! package org.allbinary.graphics.opengles.shader
module LoadedShaderManager_m
  use JR_m
  use ShaderManager_m
  implicit none

  type, extends(JObject) :: LoadedShaderManager
  end type

  class(ShaderManager), pointer, save :: LoadedShaderManager_jcell_instance => null()
  logical, save :: LoadedShaderManager_jset_instance = .false.

contains

  function LoadedShaderManager_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LoadedShaderManager), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LoadedShaderManager)
      jresult => object
    end select
  end function

  function LoadedShaderManager_jstatic_instance() result(jresult)
    class(ShaderManager), pointer :: jresult
    if (.not. LoadedShaderManager_jset_instance) then
      LoadedShaderManager_jset_instance = .true.
      LoadedShaderManager_jcell_instance => ShaderManager_jnew_2((-1), (-1))
    end if
    jresult => LoadedShaderManager_jcell_instance
  end function

  subroutine LoadedShaderManager_jsetstatic_instance(jvalue)
    class(ShaderManager), target, optional :: jvalue
    LoadedShaderManager_jset_instance = .true.
    if (present(jvalue)) then
      LoadedShaderManager_jcell_instance => jvalue
    else
      LoadedShaderManager_jcell_instance => null()
    end if
  end subroutine

  function LoadedShaderManager_jnew_0() result(this)
    class(LoadedShaderManager), pointer :: this
    allocate(this)
    this%jclass = 'LoadedShaderManager'
  end function

  recursive function LoadedShaderManager_jm_getInstance_0() result(jresult)
    class(ShaderManager), pointer :: jresult
        jresult => LoadedShaderManager_jstatic_instance()
        return
  end function
end module LoadedShaderManager_m

