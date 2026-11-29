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
! package org.allbinary.logic.communication.log.config.type
module LogConfigTypes_m
  use JR_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use PreLogUtil_m
  use LoggingInitInfo_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypeData_m
  use LogConfigType_m
  use String_m
  implicit none

  type, extends(JObject) :: LogConfigTypes
  end type

  character(len=:), allocatable, save :: LogConfigTypes_jcell_JSP_ERROR_NO_FUNCTION
  logical, save :: LogConfigTypes_jset_JSP_ERROR_NO_FUNCTION = .false.
  class(BasicArrayList), pointer, save :: LogConfigTypes_jcell_LOGGING => null()
  logical, save :: LogConfigTypes_jset_LOGGING = .false.

contains

  function LogConfigTypes_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogConfigTypes), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogConfigTypes)
      jresult => object
    end select
  end function

  function LogConfigTypes_jstatic_JSP_ERROR_NO_FUNCTION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. LogConfigTypes_jset_JSP_ERROR_NO_FUNCTION) then
      LogConfigTypes_jset_JSP_ERROR_NO_FUNCTION = .true.
      LogConfigTypes_jcell_JSP_ERROR_NO_FUNCTION = 'in JSP Not In Function'
    end if
    jresult = LogConfigTypes_jcell_JSP_ERROR_NO_FUNCTION
  end function

  subroutine LogConfigTypes_jsetstatic_JSP_ERROR_NO_FUNCTION(jvalue)
    character(len=*), intent(in) :: jvalue
    LogConfigTypes_jset_JSP_ERROR_NO_FUNCTION = .true.
    LogConfigTypes_jcell_JSP_ERROR_NO_FUNCTION = jvalue
  end subroutine

  function LogConfigTypes_jstatic_LOGGING() result(jresult)
    class(BasicArrayList), pointer :: jresult
    if (.not. LogConfigTypes_jset_LOGGING) then
      LogConfigTypes_jset_LOGGING = .true.
      LogConfigTypes_jcell_LOGGING => BasicArrayListD_jnew_0()
    end if
    jresult => LogConfigTypes_jcell_LOGGING
  end function

  subroutine LogConfigTypes_jsetstatic_LOGGING(jvalue)
    class(BasicArrayList), target, optional :: jvalue
    LogConfigTypes_jset_LOGGING = .true.
    if (present(jvalue)) then
      LogConfigTypes_jcell_LOGGING => jvalue
    else
      LogConfigTypes_jcell_LOGGING => null()
    end if
  end subroutine

  recursive function LogConfigTypes_jnew_0() result(this)
    class(LogConfigTypes), pointer :: this
    allocate(this)
    this%jclass = 'LogConfigTypes'
        continue
  end function

  recursive subroutine LogConfigTypes_jm_init_0()
    class(LoggingInitInfo), pointer :: j_loggingInitInfo
    class(BasicArrayList), pointer :: j_logConfigTypeVector
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call PreLogUtil_jm_put_3('Initialize LogconfigTypes', 'LogConfigTypes', 'init()')
            call LogConfigTypeFactory_jm_getInstance_0()
            j_loggingInitInfo => LoggingInitInfo_jnew_0()
            j_logConfigTypeVector => j_loggingInitInfo%jm_getTypeList_0()
            call PreLogUtil_jm_put_3(('Number Of Log Configs: ' // JR_intString(j_loggingInitInfo%jm_getNumberOfLogConfigs_0())), 'LogConfigTypes', 'init()')
            call PreLogUtil_jm_put_3(('Number Of Log Config Type Names: ' // JR_intString(j_logConfigTypeVector%jm_size_0())), 'LogConfigTypes', 'init()')
            associate (jstatic_N68634 => LogConfigTypes_jstatic_LOGGING())
            jdiscardBoolean = jstatic_N68634%jm_addAllList_1(j_logConfigTypeVector)
            end associate
            associate (jstatic_N68673 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            jdiscardBoolean = jstatic_N68673%jm_add_1(jtemp1%f_NETBEANS_MODULE)
            end associate
  end subroutine

  recursive function LogConfigTypes_jm_getInstance_1(j_node) result(jresult)
    class(Node), target, optional :: j_node
    class(LogConfigType), pointer :: jresult
    class(Node), pointer :: j_nameValueNode
    character(len=:), allocatable :: j_name
    class(Node), pointer :: j_descriptionValueNode
    character(len=:), allocatable :: j_description
    class(BasicArrayList), pointer :: j_availableLogConfigTypes
    integer(4) :: j_size
    class(LogConfigType), pointer :: j_logConfigType
    integer(4) :: j_index
    class(LogConfigTypeData), pointer :: jtemp2
    class(LogConfigTypeData), pointer :: jtemp3
    character(len=:), allocatable :: jtemp4
        jtemp2 => LogConfigTypeData_jm_getInstance_0()
        j_nameValueNode => DomSearchHelper_jm_getNode_2(jtemp2%f_NAME, j_node%jm_getChildNodes_0())
        j_name = DomNodeHelper_jm_getTextNodeValue_1(j_nameValueNode)
        jtemp3 => LogConfigTypeData_jm_getInstance_0()
        j_descriptionValueNode => DomSearchHelper_jm_getNodeNoThrow_2(jtemp3%f_DESCRIPTION, j_node%jm_getChildNodes_0())
        if (associated(j_descriptionValueNode)) then
            j_description = DomNodeHelper_jm_getTextNodeValue_1(j_descriptionValueNode)
        end if
        j_availableLogConfigTypes => LogConfigType_jstatic_availableLogConfigTypes()
        j_size = j_availableLogConfigTypes%jm_size_0()
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_logConfigType => LogConfigType_jcast(j_availableLogConfigTypes%jm_get_1(j_index))
            jtemp4 = j_logConfigType%jm_getName_0()
            if ((JR_compareTo(jtemp4, j_name) == 0)) then
                jresult => j_logConfigType
                return
            end if
            j_index = j_index + 1
        end do
        error stop JR_toString(JR_newJObject('Exception'))
  end function
end module LogConfigTypes_m

