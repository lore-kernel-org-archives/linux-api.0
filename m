Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262033;
	b=4uBijxaFd7tZ2y7sA25k2oXic7pJAADYGGdVDWsZPlugrxaIpaODnJ1ru9dQhoYVjLeV
	 Dvlh3HZ5pVOJAGeznq/TOKlA13EI7gyZHWRxfMMc58nwWfw3F8pS3N0G8k36kkChN8fdf
	 TPGBELSm2K7vKZL/R1xFsTtc8DMJYOGna/BhaCXU6JxRN3N6H4pmNMGkQy8kLapqREtob
	 b0tgswI4hXWJHaBDpOQIZkO4/P3EKeIc6vIRMs1IAqBBS7gcD4vOnZWojnB955Cd7hOxu
	 2HaHW2Cq6/d71bzH9FMmwC/safiMqhfFWERVgNQvk7C/3ocKJoO5WIX0+KMELtgkiCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262033;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hKnXIsZi+j+WqXn3jbbaBJGKMd4jPCVz5pOrSAfz7zk=;
	b=MTo8/nkcjPpzOjFd1OPL8McurupEUAOIcjStc5f4ATX+9f7lWe6XJU0E5ScyWfjXiiKM
	 WqFOND3fkxVHWItogjTNH0VjW2hqwDgJ9n3Hqht36nv2axBOJdYR3s055kSaogwRXmjDa
	 5vlAEETKREOl3NuV4t+63YwTmz2xUb1qECK5Kb3WXqR8j3HCKXopfCwgmTZZnTsKjXSxi
	 4MXr1JuGpKc6hzJn1desLorAr+il9WiHRfaAUZrPhlaI2PA3+p5EvcViObqYEixxedDJ8
	 bc8sB1HuP7c5dRSsjH9/oW3/uHTXPhdlNV5/9YX7zMeB0iHF49Mau57irxbA6tLNYIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XaJBdlki;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C85606A31D;
	Mon, 14 Dec 2026 15:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XaJBdlki
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A66481F01564;
	Mon, 14 Dec 2026 15:27:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262033;
	bh=hKnXIsZi+j+WqXn3jbbaBJGKMd4jPCVz5pOrSAfz7zk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XaJBdlki6QaBcdjF1OG0hCMXEbx/0dA2IpxfxW4th34eDMjS6BzWLDP5HGIfELQiJ
	 5JWbuTb0ryHnE/fBmwDOU7dDWjd3NrxoU20/tNoKKh9l93e6W68Oix5J1eLxmcHz6g
	 ItEfyZbhz5FEsIkBYLKHEviLGFmPCj52OrSeGmo5D6w5tAAue0kNNQ7biwLtGOBWHc
	 Qh93SOldTxw33G9D4TO0mp6EWh4CF+VOfdSBf+ETzSYimPooSwNRbSEwRraRrJMjAM
	 Dxeu8dKKm90tinOIeSI5KSbwFEpDnXbEoaX4ipgD31Jcpp2IPTmBAVe4X9F9elbhoB
	 PohDkrBklzvSg==
Date: Mon, 14 Dec 2026 15:27:06 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, david@kernel.org, 
	akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org, kasong@tencent.com, 
	rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, hannes@cmpxchg.org, 
	mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org, cgroups@vger.kernel.org, 
	jstultz@google.com, minchan@kernel.org, raging@google.com, ishitatsuyuki@google.com
Subject: Re: [RFC PATCH 0/5] mm/madvise: add MADV_UNFREE
Message-ID: <ayAGSYq74ol43VN9@gremlin>
References: <20261209183228.1312235-1-liam@infradead.org>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209183228.1312235-1-liam@infradead.org>

On Wed, Dec 09, 2026 at 01:32:23PM -0500, Liam R. Howlett (Google) wrote:
> The volatile ranges RFC [1] wants a cache to be able to give buffers up
> to reclaim and take them back before use.  The replies pointed to
> MAP_DROPPABLE, userfaultfd and MADV_FREE, but the only way to undo
> MADV_FREE today is to write to every page.
>
> This series adds MADV_UNFREE to keep whatever MADV_FREE has not freed
> yet.  It marks the folios dirty, which reclaim already checks, so there
> is no vma flag, no vma split or merge, no TLB flush and no change to
> reclaim.  Pages that are already gone can be found with userfaultfd
> missing faults.

Hmm interesting approach.

I do find the whole lazyfree 'mark it once and hey maybe you get to reuse
it again maybe not who knows bye' thing a bit weird, so having some means
of undoing it isn't too crazy.

>
> Patch 4 keeps the per-vma lock for MADV_FREE and MADV_UNFREE on a
> userfaultfd range, unless UFFD_FEATURE_EVENT_REMOVE is in use.
>
> Patch 5 is an optimisation to skip the folio lock in MADV_FREE for
> exclusive folios.  The race with reclaim needs a close look.
>
> Without tests, this is 199 lines added across 9 files.  Volatile ranges
> is 550 lines across 23 files.

Nice :)

>
> Time in ns to give up and take back a buffer, with both in one kernel
> (v7.3-rc1) on a 4 CPU VM, median of 3 runs:
>
>                                  folios   volatile   MADV_UNFREE
>   64K                                16       1035        481
>   16M                              4096      18288      61266
>   16M on 64K pages                  256          *      17139
>   16M on 2M pages                     8          *        550
>   64K, 3 threads in mmap/munmap      16      11981       1001
>   same, userfaultfd registered       16      13211       1007
>
>   * - not supported, volatile ranges only reclaims order-0 folios

Also nice!

>
> Volatile ranges splits and merges the vma on each call and walks every
> pte to take the buffer back.  MADV_UNFREE does work on the folios so
> there is a per-folio cost, which is faster for small buffers, when the
> mmap lock is contended, and on large folios.  It does not operate as
> well on many small folios.
>
> Reclaim and the fault path were not benchmarked.  Tested on x86_64.
>
> madvise(2) still needs an entry.

Yup, the perennial follow-up... :)

>
> [1] https://lore.kernel.org/linux-mm/20261130083407.2669584-1-hiro@pisnp.net/
>
> Liam R. Howlett (Google) (5):
>   mm/madvise: add MADV_UNFREE to keep what is left after MADV_FREE
>   selftests/mm: add a test for MADV_UNFREE
>   docs/proc: say what MADV_UNFREE does to LazyFree in smaps
>   mm/madvise: keep the vma lock for MADV_FREE and MADV_UNFREE under
>     userfaultfd
>   mm/madvise: skip the folio lock for exclusive folios in MADV_FREE
>
>  Documentation/filesystems/proc.rst            |   4 +-
>  arch/alpha/include/uapi/asm/mman.h            |   1 +
>  arch/mips/include/uapi/asm/mman.h             |   1 +
>  arch/parisc/include/uapi/asm/mman.h           |   1 +
>  arch/xtensa/include/uapi/asm/mman.h           |   1 +
>  include/linux/userfaultfd_k.h                 |  18 ++
>  include/uapi/asm-generic/mman-common.h        |   1 +
>  mm/madvise.c                                  | 175 +++++++++-
>  tools/include/uapi/asm-generic/mman-common.h  |   1 +
>  tools/testing/selftests/mm/Makefile           |   2 +
>  .../testing/selftests/mm/ksft_madv_unfree.sh  |   4 +
>  tools/testing/selftests/mm/madv_unfree.c      | 303 ++++++++++++++++++
>  tools/testing/selftests/mm/run_vmtests.sh     |   5 +
>  13 files changed, 513 insertions(+), 4 deletions(-)
>  create mode 100755 tools/testing/selftests/mm/ksft_madv_unfree.sh
>  create mode 100644 tools/testing/selftests/mm/madv_unfree.c
>
>
> base-commit: e685fdf67323bade713c5f81015eda5094b3261b
> --
> 2.47.3
>

(Also I'd be inconsistent if I didn't ask for a new series to be sent as a
separate mail :P replying in-thread kinda breaks b4 and other tooling +
makes it easier to miss)

--
Cheers, Lorenzo
