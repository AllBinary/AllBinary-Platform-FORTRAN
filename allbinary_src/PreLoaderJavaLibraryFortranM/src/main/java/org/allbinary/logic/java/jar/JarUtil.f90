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
! package org.allbinary.logic.java.jar
module JarUtil_m
  use JR_m
  use IOException_m
  use URL_m
  use URLConnection_m
  use JarEntry_m
  use JarInputStream_m
  use System_m
  implicit none

  type, extends(JObject) :: JarUtil
    class(URL), pointer :: f_jarURL => null()
  contains
    procedure :: jm_show_0 => JarUtil_jm_show_0
  end type


contains

  function JarUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(JarUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (JarUtil)
      jresult => object
    end select
  end function

  recursive function JarUtil_jnew_1(j_jarURL) result(this)
    class(URL), target, optional :: j_jarURL
    class(JarUtil), pointer :: this
    allocate(this)
    this%jclass = 'JarUtil'
    
        this%f_jarURL => j_jarURL
  end function

  recursive subroutine JarUtil_jm_show_0(this)
    class(JarUtil), target :: this
    integer(4), allocatable :: j_cache(:)
    class(URLConnection), pointer :: j_conn
    class(JarInputStream), pointer :: j_jis
    class(JarEntry), pointer :: j_entry
    integer(4) :: j_offset
    integer(4) :: j_i
    integer(4), allocatable :: j_newcache(:)
    integer(4), allocatable :: j_tmp(:)
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_cache = JR_newIntArray(1024)
        continue ! try
            j_conn => this%f_jarURL%jm_openConnection_0()
            j_jis => JarInputStream_jnew_1(j_conn%jm_getInputStream_0())
            do while (.true.)
                j_entry => j_jis%jm_getNextJarEntry_0()
                if (associated(j_entry)) then
                    if ((.not. j_entry%jm_isDirectory_0())) then
                        j_offset = 0
                        j_i = 0
                        do while (((j_i = j_jis%jm_read_3(j_cache, j_offset, (size(j_cache, 1) - j_offset))) /= (-1)))
                            j_offset = (j_offset + j_i)
                            if ((j_offset >= size(j_cache, 1))) then
                                j_newcache = JR_newIntArray((size(j_cache, 1) + 1024))
                                call JR_arraycopy(JR_boxIntArray(j_cache), 0, JR_boxIntArray(j_newcache), 0, size(j_cache, 1))
                                j_cache = j_newcache
                            end if
                        end do
                        j_tmp = JR_newIntArray(j_offset)
                        call JR_arraycopy(JR_boxIntArray(j_cache), 0, JR_boxIntArray(j_tmp), 0, j_offset)
                        call JR_println(j_entry%jm_getName_0())
                    end if
                else
                    exit
                end if
            end do
  end subroutine

  recursive subroutine JarUtil_jm_main_1(j_args)
    type(JString) :: j_args(:)
    class(JarUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => JarUtil_jnew_1(URL_jnew_1('file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar'))
        call jtemp1%jm_show_0()
  end subroutine
end module JarUtil_m

