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
! package org.allbinary.logic.visual.transform.info.objectConfig
module TransformInfoObjectConfigNoManipulationFactory_m
  use JR_m
  use DomDocumentHelper_m
  use LogUtil_m
  use CryptFileReader_m
  use AbPath_m
  use TransformInfoInterface_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoObjectConfigData_m
  use TransformInfoObjectConfig_m
  use TransformInfoObjectConfigInterface_m
  implicit none

  type, extends(JObject) :: TransformInfoObjectConfigNoManipulationFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_2 => TransformInfoObjectConfigNoManipulationFactory_jm_getInstance_2
  end type

  class(TransformInfoObjectConfigNoManipulationFactory), pointer, save :: TransformInfoObjectConfigNoManipulationFactory_jcell_instance => null()
  logical, save :: TransformInfoObjectConfigNoManipulationFactory_jset_instance = .false.

contains

  function TransformInfoObjectConfigNoManipulationFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoObjectConfigNoManipulationFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoObjectConfigNoManipulationFactory)
      jresult => object
    end select
  end function

  function TransformInfoObjectConfigNoManipulationFactory_jstatic_instance() result(jresult)
    class(TransformInfoObjectConfigNoManipulationFactory), pointer :: jresult
    if (.not. TransformInfoObjectConfigNoManipulationFactory_jset_instance) then
      TransformInfoObjectConfigNoManipulationFactory_jset_instance = .true.
      TransformInfoObjectConfigNoManipulationFactory_jcell_instance => TransformInfoObjectConfigNoManipulationFactory_jnew_0()
    end if
    jresult => TransformInfoObjectConfigNoManipulationFactory_jcell_instance
  end function

  subroutine TransformInfoObjectConfigNoManipulationFactory_jsetsta_f74712a0(jvalue)
    class(TransformInfoObjectConfigNoManipulationFactory), target, optional :: jvalue
    TransformInfoObjectConfigNoManipulationFactory_jset_instance = .true.
    if (present(jvalue)) then
      TransformInfoObjectConfigNoManipulationFactory_jcell_instance => jvalue
    else
      TransformInfoObjectConfigNoManipulationFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function TransformInfoObjectConfigNoManipulationFactory_jnew_0() result(this)
    class(TransformInfoObjectConfigNoManipulationFactory), pointer :: this
    allocate(this)
    this%jclass = 'TransformInfoObjectConfigNoManipulationFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function TransformInfoObjectConfigNoManipulationFactory_jm_getInstance_0() result(jresult)
    class(TransformInfoObjectConfigNoManipulationFactory), pointer :: jresult
        jresult => TransformInfoObjectConfigNoManipulationFactory_jstatic_instance()
        return
  end function

  recursive function TransformInfoObjectConfigNoManipulationFactory_jm_getInstance_2(this, j_transformInfoInterface, j_objectConfigFileAbPath) result(jresult)
    class(TransformInfoObjectConfigNoManipulationFactory), target :: this
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(AbPath), target, optional :: j_objectConfigFileAbPath
    class(TransformInfoObjectConfigInterface), pointer :: jresult
    class(TransformInfoObjectConfigData), pointer :: j_transformInfoObjectConfigData
    character(len=:), allocatable :: j_data
    class(CommonStrings), pointer :: j_commonStrings
    class(CryptFileReader), pointer :: jtemp1
    class(transformInfoObjectConfigData), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_transformInfoObjectConfigData => TransformInfoObjectConfigData_jm_getInstance_0()
            jtemp2 => j_transformInfoObjectConfigData%jm_getInstance_0()
            jtemp1 => CryptFileReader_jnew_2(j_transformInfoObjectConfigData%f_UNCRYPTED_EXTENSION, jtemp2%f_ENCRYPTED_EXTENSION)
            j_data = jtemp1%jm_get_1(j_objectConfigFileAbPath)
            jresult => TransformInfoObjectConfig_jnew_2(j_transformInfoInterface, DomDocumentHelper_jm_create_1(j_data))
            return
  end function
end module TransformInfoObjectConfigNoManipulationFactory_m

