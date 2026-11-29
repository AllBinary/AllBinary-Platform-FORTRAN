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
! package org.allbinary.logic.visual.transform.template
module TransformTemplateFactory_m
  use JR_m
  use HashMap_m
  use TransformInfoEntity_m
  use TransformInfoEntityBuilder_m
  use LogUtil_m
  use AbeClientInformationInterface_m
  use TransformInfoInterface_m
  use TransformInfoObjectFactory_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformTemplateInterface_m
  implicit none

  type, extends(JObject) :: TransformTemplateFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_4 => TransformTemplateFactory_jm_getInstance_4
  end type

  class(TransformTemplateFactory), pointer, save :: TransformTemplateFactory_jcell_instance => null()
  logical, save :: TransformTemplateFactory_jset_instance = .false.

contains

  function TransformTemplateFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformTemplateFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformTemplateFactory)
      jresult => object
    end select
  end function

  function TransformTemplateFactory_jstatic_instance() result(jresult)
    class(TransformTemplateFactory), pointer :: jresult
    if (.not. TransformTemplateFactory_jset_instance) then
      TransformTemplateFactory_jset_instance = .true.
      TransformTemplateFactory_jcell_instance => TransformTemplateFactory_jnew_0()
    end if
    jresult => TransformTemplateFactory_jcell_instance
  end function

  subroutine TransformTemplateFactory_jsetstatic_instance(jvalue)
    class(TransformTemplateFactory), target, optional :: jvalue
    TransformTemplateFactory_jset_instance = .true.
    if (present(jvalue)) then
      TransformTemplateFactory_jcell_instance => jvalue
    else
      TransformTemplateFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function TransformTemplateFactory_jnew_0() result(this)
    class(TransformTemplateFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransformTemplateFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function TransformTemplateFactory_jm_getInstance_0() result(jresult)
    class(TransformTemplateFactory), pointer :: jresult
        jresult => TransformTemplateFactory_jstatic_instance()
        return
  end function

  recursive function TransformTemplateFactory_jm_getInstance_4(this, j_abeClientInformation, j_templateName, j_propertiesHashMap, j_pageContext) result(jresult)
    class(TransformTemplateFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    character(len=*), intent(in) :: j_templateName
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformTemplateInterface), pointer :: jresult
    class(TransformInfoEntity), pointer :: j_transformInfoEntity
    class(TransformInfoInterface), pointer :: j_transformInfoInterface
    character(len=:), allocatable :: j_error
    class(TransformInfoObjectFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_transformInfoEntity => TransformInfoEntityBuilder_jm_getInstance_0()
            j_transformInfoInterface => j_transformInfoEntity%jm_get_3(j_templateName, j_propertiesHashMap, j_pageContext)
            jtemp1 => TransformInfoObjectFactory_jm_getInstance_0()
            jresult => TransformTemplateInterface_jcast(jtemp1%jm_getInstance_2(j_abeClientInformation, j_transformInfoInterface))
            return
  end function
end module TransformTemplateFactory_m

