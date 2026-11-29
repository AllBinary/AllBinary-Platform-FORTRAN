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
! package org.allbinary.logic.visual.dhtml.style.css.property
module CssPropertyView_m
  use JR_m
  use DomNodeInterface_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use CssProperty_m
  implicit none

  type, extends(DomNodeInterface) :: CssPropertyView
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(CssProperty), pointer :: f_cssProperty => null()
  contains
    procedure :: jm_getProperty_0 => CssPropertyView_jm_getProperty_0
    procedure :: jm_toXmlNode_1 => CssPropertyView_jm_toXmlNode_1
  end type


contains

  function CssPropertyView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CssPropertyView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CssPropertyView)
      jresult => object
    end select
  end function

  recursive function CssPropertyView_jnew_1(j_name) result(this)
    character(len=*), intent(in) :: j_name
    class(CssPropertyView), pointer :: this
    allocate(this)
    this%jclass = 'CssPropertyView'
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        this%f_cssProperty => CssProperty_jnew_1(j_name)
  end function

  recursive function CssPropertyView_jnew_1b(j_node) result(this)
    class(Node), target, optional :: j_node
    class(CssPropertyView), pointer :: this
    allocate(this)
    this%jclass = 'CssPropertyView'
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        this%f_cssProperty => CssProperty_jnew_1(j_node)
  end function

  recursive function CssPropertyView_jnew_1c(j_cssProperty) result(this)
    class(CssProperty), target, optional :: j_cssProperty
    class(CssPropertyView), pointer :: this
    allocate(this)
    this%jclass = 'CssPropertyView'
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    
        this%f_cssProperty => j_cssProperty
  end function

  recursive function CssPropertyView_jm_getProperty_0(this) result(jresult)
    class(CssPropertyView), target :: this
    class(CssProperty), pointer :: jresult
        jresult => this%f_cssProperty
        return
  end function

  recursive function CssPropertyView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(CssPropertyView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => this%f_cssProperty%jm_toXmlNode_1(j_document)
        return
  end function
end module CssPropertyView_m

