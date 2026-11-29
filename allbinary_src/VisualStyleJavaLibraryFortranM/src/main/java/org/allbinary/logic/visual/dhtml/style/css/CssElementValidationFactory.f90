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
! package org.allbinary.logic.visual.dhtml.style.css
module CssElementValidationFactory_m
  use JR_m
  use ValidationInterface_m
  use Node_m
  use CssElementValidation_m
  implicit none

  type, extends(JObject) :: CssElementValidationFactory
  end type


contains

  function CssElementValidationFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CssElementValidationFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CssElementValidationFactory)
      jresult => object
    end select
  end function

  recursive function CssElementValidationFactory_jnew_0() result(this)
    class(CssElementValidationFactory), pointer :: this
    allocate(this)
    this%jclass = 'CssElementValidationFactory'
        continue
  end function

  recursive function CssElementValidationFactory_jm_getInstance_1(j_node) result(jresult)
    class(Node), target, optional :: j_node
    class(ValidationInterface), pointer :: jresult
        jresult => ValidationInterface_jcast(CssElementValidation_jnew_1(j_node))
        return
  end function
end module CssElementValidationFactory_m

