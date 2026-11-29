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
! package org.allbinary.logic.visual.theme
module ThemePropertiesView_m
  use JR_m
  use DomNodeInterface_m
  use ModDomHelper_m
  use Document_m
  use Node_m
  use ThemeInterface_m
  use ThemeData_m
  implicit none

  type, extends(DomNodeInterface) :: ThemePropertiesView
    class(ThemeInterface), pointer :: f_themeInterface => null()
  contains
    procedure :: jm_toXmlNode_1 => ThemePropertiesView_jm_toXmlNode_1
  end type


contains

  function ThemePropertiesView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ThemePropertiesView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ThemePropertiesView)
      jresult => object
    end select
  end function

  recursive function ThemePropertiesView_jnew_1(j_themeInterface) result(this)
    class(ThemeInterface), target, optional :: j_themeInterface
    class(ThemePropertiesView), pointer :: this
    allocate(this)
    this%jclass = 'ThemePropertiesView'
    
        this%f_themeInterface => j_themeInterface
  end function

  recursive function ThemePropertiesView_jm_toXmlNode_1(this, j_document) result(jresult)
    class(ThemePropertiesView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(ThemeData), pointer :: jtemp1
        jtemp1 => ThemeData_jm_getInstance_0()
        j_node => ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp1%f_NAME, this%f_themeInterface%jm_toHashMap_0())
        jresult => j_node
        return
  end function
end module ThemePropertiesView_m

