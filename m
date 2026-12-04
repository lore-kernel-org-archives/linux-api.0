Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400932;
	b=JdoZvJ2VM575bt0ZqrexZanHUMY4AC5ZixCv9ZMxvCCJb/t6YGL3YTm3sPkT6s3npXUj
	 4QAHiycwNQdg8m60oEj9KuTa2zatnLbuSYxr8NyFHmPBdvE+G31Rlj8NslM8WmkVwYJ4I
	 CLhjTCEsQrS9RDhIY6XUmz63FLZTH0ANmfoY8QqDOykKaJKC9fyexFuXgC4kh6FNWivvt
	 f2TsJd14tA4i5SpSfpy0VUiji15gkqFlWMK3z/2bz4jyYuiG8XEUaSgYIehydd+OYzfdf
	 MUoaK0xUnI+ONDyD5aK6a7LXmS21SwvlIqjBQls1zHyuuKF4TGnjWfY9qJ8wJfnRNQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400932;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=KZ4xSDSjlIMWQHICclLrBpr4DpXMp8ppM22mKIaveQo=;
	b=J1bCqbjRZvpTO9yF2uS/tS9x2+1lMTaAH2NQWN8VtAL7KbwBg5mI6bigly39OyRpoDEv
	 bwH29LapBSyMmrxv75Y9fapoBsKmcbIxb50lw2xemLuNu9Ij6anSMDkcmjOkQa3DFjZTY
	 HFdXk70Hd9mdW1oqUo0otC4oCSBIGijVrbf7cymdyk+hfUrE3bke7s+BrmKoFKDMWeIDl
	 7mDtMB33vao/1tW7hqRVJ0RXeqCKgUaCFsQJQrEII0wC3Q45Nv3hSVF3VGF9mG0fqWnO3
	 lH3kwQP5VvqpciA4m0q1nm8E7ueYvDuZ1DwuHzrQADiuQmK1NynCgma8NM0z79CTGSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=mtTTivZc;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B3CE606A32D;
	Fri,  4 Dec 2026 16:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B3CE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=mtTTivZc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-Id:Date:Subject:From:From:Reply-To;
	bh=KZ4xSDSjlIMWQHICclLrBpr4DpXMp8ppM22mKIaveQo=; t=1796400931; x=2111760931; 
	b=mtTTivZc7oshZ3bziD7RbN7nTNMEZEoq5MjoW2XbA2M/qsNfS07FFtKCxphfB9OYhSp7mmzxQno
	pFmFLpfkcLC1E9sH04jfW2rJdWx3wzSeQB9R/SjXOooiFIZqopbubkKEj0mNymhqhCXj2iu+2rq/e
	5KpI9+9t1gp1PrNtYhuJSzHt2SQg2QLBwwJKIs202ECit+i428XHsnrn11332t4oul9zTFWLomrKE
	rnUrLF+IHmVms9Koe5cHy9d9F8sZQiOLkozGpuF15Dh/MlkQ1EXIMrKP+erOdgSklQ60XCyojp07K
	9XmymagKtDILnQe619nCuL7TTuPdAKIBTtEA==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xZVwV-000000029WT-0au3;
	Fri, 04 Dec 2026 17:15:27 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Subject: [PATCH v9 00/14] futex: Create {set,get}_robust_list2() syscalls
Date: Fri, 04 Dec 2026 13:15:16 -0300
Message-Id: <20261204-tonyk-robust_futex-v9-0-743d68d488b5@igalia.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23Q3U7DMAwF4FeZck2Q8+O04Yr3QAhljbNFQIOSL
 to09d1JhxhC7eWx7O9IvrJCOVJhT7sry1RjiWlswT7s2HB044F49C0zCRJBSuRTGi/vPKf9qUx
 v4TTRmRtwnsi7wVhk7fArU4jnG/ry2vIxlinly62j6mX6w6GELa5qDlwIqcAqQuvpOR7cR3SPQ
 /pki1fxzzDSbBq4GJ0VVvu9pz6sDHM3WpXcNEwzAAM5AHQQ/Mrofg0Ddvs1tWuGF2DRWiFQDiu
 jvxuiLWwafTOcDqQ7pZST/T9jnudvvurkN8UBAAA=
X-Change-ID: 20250225-tonyk-robust_futex-60adeedac695
To: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Darren Hart <dvhart@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>, 
 Arnd Bergmann <arnd@arndb.de>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Waiman Long <longman@redhat.com>, Ryan Houdek <Sonicadvance1@gmail.com>, 
 Florian Weimer <fweimer@redhat.com>, Thomas Gleixner <tglx@kernel.org>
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
---
André Almeida (14):
      futex: Use explicit sizes for compat_robust_list structs
      futex: Make exit_robust_list32() unconditionally available for 64-bit kernels
      futex: Give a specific head pointer to exit_robust_list()
      futex: Introduce futex_get_robust_lists() and futex_sched_data::robust_lists
      futex: Create exit_robust_lists() for multi-robust list
      futex: Use the multi-robust list infrastructure for current syscalls
      futex: Expose robust_list2 limits via sysctl
      futex: Create syscall set_robust_list2()
      futex: Make futex_task_robust_list() get list by index
      futex: Create get_robust_list2() syscall
      futex: Wire up set_robust_list2 syscall
      futex: Wire up get_robust_list2 syscall
      selftests/futex: Expand for set_robust_list2()
      selftests/futex: Expand for get_robust_list2()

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
 include/linux/compat.h                             |  13 +-
 include/linux/futex.h                              |   1 +
 include/linux/futex_types.h                        |   9 +-
 include/uapi/asm-generic/unistd.h                  |   7 +-
 include/uapi/linux/futex.h                         |  17 +
 kernel/futex/core.c                                | 193 +++++--
 kernel/futex/futex.h                               |  16 +
 kernel/futex/syscalls.c                            |  91 +++-
 scripts/syscall.tbl                                |   2 +
 .../selftests/futex/functional/robust_list.c       | 594 +++++++++++++++++++--
 25 files changed, 856 insertions(+), 117 deletions(-)
---
base-commit: 39cc4e512ebcd2a6d106d710285040a4e43c2dd9
change-id: 20250225-tonyk-robust_futex-60adeedac695

Best regards,
--  
André Almeida <andrealmeid@igalia.com>

