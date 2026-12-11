Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992075;
	b=S9+4/DTXUsC+XMJ6JkMsDzwtk2JDMQpTllXx5/mCimxzDLqlymQf+VToSbbywoVSCBOl
	 qfdkakGZGTlqACAUhBHrxz46SRu0cxHCFmtdkysHA31eHaUP542/sP6aS5qJYwZPhjWiy
	 LvfcRDnG9G7vseGjCu70oT5Cw90ektmhk6L57jm89yBWsZDbkIrd3vcAmsDqGJ1I1SPNK
	 RJmCvSweMgNEGlxB03W+ZW+0ACenkI+z0bt8qV+LkkrGpTYfP5K8FqEPNf5OjVLwHu97J
	 nzHR0pdEJ4+0h2cjpUH1QxmfHXv2H0/T8nv8SnO8GoWSIbJ2x/LD4G0KVR8FO4RqpKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992075;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=zptM4bkD7/jRnh5Oo44NV4CQ3zT6FLQDuMPAkSDOGwk=;
	b=i0Uzstquo0GgkmcwR8BLU1CfTh2xtM93QCPZxLv8m+ZA3t/Raq8BFPyMoQ7UM8P0BY+7
	 k9zL1noTAcEpgF28u8Fr5umnbPdz3OjRdroYuqjPB3RZe5L8ur4sawbHiL1Ntw+2oB3zQ
	 Zza+Mhe0CkaayJfarphkEIt0JRFI+GYx9+RRx1TfxL4u4o9C6lZhP4zBkTrlQkTzv5Lg8
	 GT+9i3EicuDJQ2dSsAFipizicEXfK9W479Scln4FWMV0QX2SrpbdYkFXp4O6BQ1vf/wvt
	 mkB4xqaeERcn4d6lAcdLcDxDpoKUmYJax7HfoZ473Ey3onxJIO7OSKpnqatxQKodarQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=RY4SNnth;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A68606A31A;
	Fri, 11 Dec 2026 12:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=RY4SNnth
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-Id:Date:Subject:From:From:Reply-To;
	bh=zptM4bkD7/jRnh5Oo44NV4CQ3zT6FLQDuMPAkSDOGwk=; t=1796992073; x=2112352073; 
	b=RY4SNnth5I6U+LtI1smWbE9GHIvZjvQjqRoikRUisi4G9g9nMdyCE2oCh0bowad84g9vhuy3YEb
	PW89RBQ3v9jlL99vzVfvWR8tSoqzgHbTXBQ0J6zZ8n35ciCEO3DGTMLxAM9DDUaiZK5xSyX1rz1+5
	NYen5fZZvvoTJLixRtn0JzySG8dvykKsBJAoPARd3B3ZA64uuHdOSA9TGiduE6AIDXpNWg/bdxQOr
	pOEybkJMLQUI8job3cvpnX0YqxgDyjTXwexJcyvtkjykcsOMQd9KCFq/ptNhl3LKWnIhiG1RnHa+G
	oazV64hX+2qDjIQoD+w6Au02rvupNbrsnrKA==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xbzj3-00000004qwG-221H;
	Fri, 11 Dec 2026 13:27:49 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Subject: [PATCH v10 00/14] futex: Create {set,get}_robust_list2() syscalls
Date: Fri, 11 Dec 2026 09:27:51 -0300
Message-Id: <20261211-tonyk-robust_futex-v10-0-b67ace9ff926@igalia.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23Q3WrDMAwF4Fcpvp6H/CPH3tXeY4zhxHJrtsYjS
 UNLybvP6VjLiC/PQfoEurKRhkQje9ld2UBzGlPuSxDwtGPdwfd74imUgkmQCFIin3J/+eRDbk/
 j9BFPE525AR+Igu+MQ1YWvweK6XxT395LPqRxysPldmTWa/vLoYQaN2sOXAipwClCF+g17f1X8
 s9dPrLVm/FhGGmqBq5G44TToQ1k48Ywd6OcklXDFAMwkgdADzFsjObPMODqr5mbYgQBDp0TAmW
 3MezdEGWgathieB1JN0opL+3GcA9Dgq4arhiNVsHYoK1t8Z+xLMsP9DE9BgoCAAA=
X-Change-ID: 20250225-tonyk-robust_futex-60adeedac695
To: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Darren Hart <dvhart@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>, 
 Arnd Bergmann <arnd@arndb.de>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Waiman Long <longman@redhat.com>, Ryan Houdek <Sonicadvance1@gmail.com>, 
 Florian Weimer <fweimer@redhat.com>, Gabriel Ravier <gabravier@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-api@vger.kernel.org, kernel-dev@igalia.com, 
 libc-coord@lists.openwall.com, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
X-Mailer: b4 0.15.2

This patchset creates two new syscalls {set,get}_robust_list2(), that allows for
setting multiple lists per task and using 32-bit lists on 64-bit kernels.

 * Use case

The use-case for the new syscalls is detailed in the last patch version:

  https://lore.kernel.org/lkml/20250626-tonyk-robust_futex-v5-0-179194dbde8f@igalia.com

 * The syscall interface

Userspace have access to two sysctl to get the list limits:
 - futex.robust_list2_list_limit: the number of robust_list heads per task
 - futex.robust_list2_elements_per_list: for every list, how many elements can
 it handle

After that, userspace can set a robust list like:

  idx = set_robust_list2(head, 0, FUTEX_ROBUST_LIST2_FLAG_NEW_ENTRY);

On success, idx gives the index on the robust lists array that where head was
set.

Getting the list head for this index:

  get_robust_list2(0, &head, idx, 0);

To clean such index later, userspace can use:

  set_robust_list2(NULL, idx, 0);

The kernel guarantees that an index returned by NEW_ENTRY is an empty element.
Userspace is the responsible for not messing up with the list.

The commit message that introduces each syscall has the detailed information
about the interface.

 * Testing

I expanded the current robust list selftest to use the new interface,
and also ported the original syscall to use the new syscall internals,
and everything survived the tests. Tested on both x86 and arm64.

Also tested with glibc's tests nptl/tst-robust* and nptl/tst-mutex*.

 * Changelog

Changes from v9:
- Use RCU to protect uintptr_t *robust_list from race conditions
- Added READ_ONCE/WRITE_ONCE() to list index access
- Fixed selftests issues, like out of bounds array usage
- Added COND_SYSCALL() stubs 
- Legacy syscalls can accept unaligned addresses, so don't use bit flags in the
  pointer values
- Refactored alignment check for set_robust_list2()
- Fixed build for 32-bit kernel
- Link to v9: https://patch.msgid.link/20261204-tonyk-robust_futex-v9-0-743d68d488b5@igalia.com

Changes from v8:
- Simplified the syscall interface. No more CREATE/MODIFY flags.
- The code itself got much simpler as well, without the switch case multiplexing
- User can modify any index at any giving time. To create, a flag
  FUTEX_ROBUST_LIST2_FLAG_NEW_ENTRY returns an unused index
- Reordered the preparatory patches
- Link to v8: https://patch.msgid.link/20261115-tonyk-robust_futex-v8-0-a4fe47333a28@igalia.com

Changes from v7:
- Expanded the selftest for more corner cases and error handling
- Fix a lot of Sashiko findings, including:
- Refactor handling of 32-bit lists in get_robust_list2 
- Fix legacy 32-bit list creation overwritting 64-bit list
- Fix 32-bit list never getting cleared
- Fix corrupting error code
- Fix logic for modifying list elements
- Link to v7: https://patch.msgid.link/20260925-tonyk-robust_futex-v7-0-d1095991152c@igalia.com

Changes from v6:
 - Interface now uses CREATE/MODIFY semantics instead of SET. This allows to
 both libc and app to use the lists without conflicts.
 - Rebased on top of mainline, including the new VDSO changes
 - v6: https://lore.kernel.org/r/20251122-tonyk-robust_futex-v6-0-05fea005a0fd@igalia.com

Changes from v5:
 - Complete interface rewrite, there are so many changes but the main
   ones are the following points
 - Array of robust lists now has a static size, allocated once during the
   first usage of the list
 - Now that the list of robust lists have a fixed size, I removed the
   logic of having a command for creating a new index on the list. To
   simplify things for everyone, userspace just need to call
   set_robust_list2(head, 32-bit/64-bit type, index).
 - Created get_robust_list2()
 - The new code can be better integrated with the original interface
 - v5: https://lore.kernel.org/r/20250626-tonyk-robust_futex-v5-0-179194dbde8f@igalia.com

Feedback is very welcomed!

---
André Almeida (14):
      futex: Use explicit sizes for compat_robust_list structs
      futex: Make exit_robust_list32() unconditionally available for 64-bit kernels
      futex: Give a specific head pointer to exit_robust_list()
      futex: Introduce futex_get_robust_lists() and futex_sched_data::robust_lists
      futex: Create exit_robust_lists() for multi-robust list
      futex: Use the multi-robust list infrastructure for current syscalls
      futex: Expose robust_list2 limits via sysctl
      futex: Create set_robust_list2() syscall
      futex: Make futex_task_robust_list() get list by index
      futex: Create get_robust_list2() syscall
      futex: Wire up set_robust_list2 syscall
      futex: Wire up get_robust_list2 syscall
      selftests/futex: Expand for set_robust_list2()
      selftests/futex: Expand for get_robust_list2()

 Documentation/admin-guide/sysctl/kernel.rst        |  13 +
 arch/alpha/kernel/syscalls/syscall.tbl             |   2 +
 arch/arm/tools/syscall.tbl                         |   2 +
 arch/m68k/kernel/syscalls/syscall.tbl              |   2 +
 arch/microblaze/kernel/syscalls/syscall.tbl        |   2 +
 arch/mips/kernel/syscalls/syscall_n32.tbl          |   2 +
 arch/mips/kernel/syscalls/syscall_n64.tbl          |   2 +
 arch/mips/kernel/syscalls/syscall_o32.tbl          |   2 +
 arch/parisc/kernel/syscalls/syscall.tbl            |   2 +
 arch/powerpc/kernel/syscalls/syscall.tbl           |   2 +
 arch/s390/kernel/syscalls/syscall.tbl              |   2 +
 arch/sh/kernel/syscalls/syscall.tbl                |   2 +
 arch/sparc/kernel/syscalls/syscall.tbl             |   2 +
 arch/x86/entry/syscalls/syscall_32.tbl             |   2 +
 arch/x86/entry/syscalls/syscall_64.tbl             |   2 +
 arch/xtensa/kernel/syscalls/syscall.tbl            |   2 +
 include/linux/compat.h                             |  12 +-
 include/linux/futex_types.h                        |   9 +-
 include/linux/syscalls.h                           |   5 +
 include/uapi/asm-generic/unistd.h                  |   7 +-
 include/uapi/linux/futex.h                         |  21 +
 kernel/futex/core.c                                | 214 ++++++--
 kernel/futex/futex.h                               |  16 +
 kernel/futex/syscalls.c                            | 108 +++-
 kernel/sys_ni.c                                    |   2 +
 scripts/syscall.tbl                                |   2 +
 .../selftests/futex/functional/robust_list.c       | 601 +++++++++++++++++++--
 27 files changed, 921 insertions(+), 119 deletions(-)
---
base-commit: 3e9cee9d48f86ed6a7be517bd75d11ac381836fd
change-id: 20250225-tonyk-robust_futex-60adeedac695

Best regards,
--  
André Almeida <andrealmeid@igalia.com>

