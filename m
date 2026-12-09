Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841173;
	b=gag7MNGC28iYxK9NdcTATGk1zF8SRU88dIUvn3Az/fVHEyl0H4nyav5g5kAdntbgKihh
	 4vNvA7Ag15dCTyUMwnuTY4DbU1N54sRPWVvM8R9GITVHA0joSJVMQf8w46MCq4BIzvEPy
	 2Z7rpmv8NEhjchxXUzLSgr13CM4wZ+2zNZbD3Nzms8o5Wx1VzFNlki7BLwd6twK16xBbR
	 9s6fBbrZLN0p6RD7SofUwt3Xk7IVFkikXQ4syBzmDA8tba7QXzGI25yvFBEp8WyWvOsIa
	 u5QW1ug0/UrtTKG3K0Jgq5tsHRMyXMphkwTMk9mMPQCBD7CkxPDrTrDVzE4dgWyEsjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841173;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9TYNdQ3QQ2B69/4hHV0iPBYdrmwTR4+ACI2CqgYKD5E=;
	b=gRm5Zkvu6FlXgQgl62lGZnObr1T9Fv5yyPyqu256FVsvObQsX+bZyTNz8DoXJfuYmuty
	 3ZocR5ShmOF8o0QrwxG8ReUP803t5EnEmr/8DU29q7hRTQQwQQDzAXs4aVxPHHAfmlpNL
	 R7C1/DWjM28g686M1oarHwhHSegAxtIgYH0mbVTUNkNXDtwPI7YgodY5MavT7mfThfGyK
	 9ZHITmbGQLrJ1cv3ZkzwQ4p45wi9BKRgpDEiBQ/WRwICPdMNNnjcWNKMMHnEoR2pxA3Vr
	 Lz4/jjm+LeLOj+8aZ5mmsHIRmbrql5DLxOugiRjIbAUjcrnAgw5q/cpmjlgRmV9iZxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YtRlTjZi;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82147606A31D;
	Wed,  9 Dec 2026 18:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82147606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YtRlTjZi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=9TYNdQ3QQ2B69/4hHV0iPBYdrmwTR4+ACI2CqgYKD5E=; b=YtRlTjZiABibCzMkgXD2YsmNDz
	jHFg+ucGiF1ASu4E4n6SY2NmaWvwijRUr2qSgsFUxTzPn3P/5iufIeS7hW/cxnVVLRa/ynK4Ahekh
	dWle7wPFU0ti5/ArLtUzQBNeSXNgVMbnnLr8DDmiS85GYSgK8DzCGXGjb3dbS971wkIjrgDunyGye
	ufoIpv05eVXfa1Mqi4aAnT6pUtod78+b/seQGnbP+C6CCGrqzadLrZcRYWOOEkrXK/rFfPFxy/ije
	BIpp1CA/G6FMZV5cCB6bbeLzrZjzdNvzPeKfOw8IzJYfoXA1zJOHi0EcSqGh6nN1pz43DE2VH2j0z
	I9U4DcYA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMT9-0000000CyIe-1rvH;
	Wed, 09 Dec 2026 18:32:47 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Hirotaka Yamagata <hiro@pisnp.net>
Cc: ljs@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	linux-api@vger.kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	arnd@arndb.de,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeel.butt@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	cgroups@vger.kernel.org,
	jstultz@google.com,
	minchan@kernel.org,
	raging@google.com,
	ishitatsuyuki@google.com,
	"Liam R. Howlett (Google)" <liam@infradead.org>
Subject: [RFC PATCH 0/5] mm/madvise: add MADV_UNFREE
Date: Wed,  9 Dec 2026 13:32:23 -0500
Message-ID: <20261209183228.1312235-1-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The volatile ranges RFC [1] wants a cache to be able to give buffers up
to reclaim and take them back before use.  The replies pointed to
MAP_DROPPABLE, userfaultfd and MADV_FREE, but the only way to undo
MADV_FREE today is to write to every page.

This series adds MADV_UNFREE to keep whatever MADV_FREE has not freed
yet.  It marks the folios dirty, which reclaim already checks, so there
is no vma flag, no vma split or merge, no TLB flush and no change to
reclaim.  Pages that are already gone can be found with userfaultfd
missing faults.

Patch 4 keeps the per-vma lock for MADV_FREE and MADV_UNFREE on a
userfaultfd range, unless UFFD_FEATURE_EVENT_REMOVE is in use.

Patch 5 is an optimisation to skip the folio lock in MADV_FREE for
exclusive folios.  The race with reclaim needs a close look.

Without tests, this is 199 lines added across 9 files.  Volatile ranges
is 550 lines across 23 files.

Time in ns to give up and take back a buffer, with both in one kernel
(v7.3-rc1) on a 4 CPU VM, median of 3 runs:

                                 folios   volatile   MADV_UNFREE
  64K                                16       1035        481
  16M                              4096      18288      61266
  16M on 64K pages                  256          *      17139
  16M on 2M pages                     8          *        550
  64K, 3 threads in mmap/munmap      16      11981       1001
  same, userfaultfd registered       16      13211       1007

  * - not supported, volatile ranges only reclaims order-0 folios

Volatile ranges splits and merges the vma on each call and walks every
pte to take the buffer back.  MADV_UNFREE does work on the folios so
there is a per-folio cost, which is faster for small buffers, when the
mmap lock is contended, and on large folios.  It does not operate as
well on many small folios.

Reclaim and the fault path were not benchmarked.  Tested on x86_64.

madvise(2) still needs an entry.

[1] https://lore.kernel.org/linux-mm/20261130083407.2669584-1-hiro@pisnp.net/

Liam R. Howlett (Google) (5):
  mm/madvise: add MADV_UNFREE to keep what is left after MADV_FREE
  selftests/mm: add a test for MADV_UNFREE
  docs/proc: say what MADV_UNFREE does to LazyFree in smaps
  mm/madvise: keep the vma lock for MADV_FREE and MADV_UNFREE under
    userfaultfd
  mm/madvise: skip the folio lock for exclusive folios in MADV_FREE

 Documentation/filesystems/proc.rst            |   4 +-
 arch/alpha/include/uapi/asm/mman.h            |   1 +
 arch/mips/include/uapi/asm/mman.h             |   1 +
 arch/parisc/include/uapi/asm/mman.h           |   1 +
 arch/xtensa/include/uapi/asm/mman.h           |   1 +
 include/linux/userfaultfd_k.h                 |  18 ++
 include/uapi/asm-generic/mman-common.h        |   1 +
 mm/madvise.c                                  | 175 +++++++++-
 tools/include/uapi/asm-generic/mman-common.h  |   1 +
 tools/testing/selftests/mm/Makefile           |   2 +
 .../testing/selftests/mm/ksft_madv_unfree.sh  |   4 +
 tools/testing/selftests/mm/madv_unfree.c      | 303 ++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh     |   5 +
 13 files changed, 513 insertions(+), 4 deletions(-)
 create mode 100755 tools/testing/selftests/mm/ksft_madv_unfree.sh
 create mode 100644 tools/testing/selftests/mm/madv_unfree.c


base-commit: e685fdf67323bade713c5f81015eda5094b3261b
-- 
2.47.3

