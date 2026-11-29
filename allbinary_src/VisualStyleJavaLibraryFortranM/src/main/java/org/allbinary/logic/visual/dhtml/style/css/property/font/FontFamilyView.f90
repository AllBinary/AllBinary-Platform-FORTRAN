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
! package org.allbinary.logic.visual.dhtml.style.css.property.font
module FontFamilyView_m
  use JR_m
  use CssProperty_m
  use CssPropertyView_m
  use Node_m
  use FontFamilyData_m
  implicit none

  type, extends(CssPropertyView) :: FontFamilyView
  end type


contains

  function FontFamilyView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FontFamilyView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FontFamilyView)
      jresult => object
    end select
  end function

  recursive function FontFamilyView_jnew_0() result(this)
    class(FontFamilyView), pointer :: this
    class(FontFamilyData), pointer :: jtemp1
    allocate(this)
    this%jclass = 'FontFamilyView'
        jtemp1 => FontFamilyData_jm_getInstance_0()
        continue ! super()
  end function

  recursive function FontFamilyView_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(FontFamilyView), pointer :: this
    allocate(this)
    this%jclass = 'FontFamilyView'
        continue ! super()
  end function
end module FontFamilyView_m

function FontFamilyView_jnew_0_jext() result(this)
  use FontFamilyView_m, only: JObject, FontFamilyView_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => FontFamilyView_jnew_0()
end function

