Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592339;
	b=C3BEHAbnAFWlk04ehAseFHJLtlE3hj8PPXQhNIejo4V8cGQaj/lHRCtvnjSIwrIuoc3d
	 GcSiamddFXlrcT1ykblKUvpwhqkAj8W/O5s78Lc5TG4QQ5hnBIASDFSDQA5La2X7wDmbh
	 j5cteOVXeg6zlAvBRMIt/ZS8U27jN5qdCTxVqCv9hd94x5kk+qF8h162+VLguluWbOUcm
	 +Pxfp6syq0JxMYnrrP4XNMxo4YMws09xeUNJVYmR8b9iFZYCYeOmMEcNbGnxXH4JXJT6C
	 yZiWZOveIBtDKZenKaohUukfiI88vHPrVdC7pOL6GzWsWE/RkdQFkqwzWRuDfWsvpGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592339;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1FBar36nhfxQ9jWfmwlIjmC7dXZPn/mAbAQqcC2sPGU=;
	b=wRmcBlfPfyEnqUgkt9OXv+FLbfFD0qhQcZ297XPTBWPJ/uQJhmI70T/lmL0l3JKvL56t
	 9bFX56l4/RzCRcYTjOoWiL1FFF++JxZ4MupKTlu3BaCPOx7xfst2uDC+MC5xMhasc0FKb
	 TNnYP/ouz7B6X0pbI3uZSzoHtahbwB03QGYttcOmsTkzfGowWja9bhm4seR/RUZyLgibM
	 yWyOkVlpu8wjf1WLdvWMzdYeWcbrun1XGlGPMp0SO3gL8/vcULhEfXmZss8PsAce2J2Lw
	 6umtVMU8W7acLlTdlZ2AITBxcfxHJ6eHA2/3MOxUuUH9gjiVeuBEtdoX8Frc/uT6vzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="Y/hqysQl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 731EE606A31F;
	Sun,  6 Dec 2026 21:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Y/hqysQl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D6E81F0092B;
	Sun,  6 Dec 2026 21:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796592339;
	bh=1FBar36nhfxQ9jWfmwlIjmC7dXZPn/mAbAQqcC2sPGU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Y/hqysQlalwh6ED8EeceQvd6aybBSR1okQ0T5uoSF0bkeNAr4QsXbBkNPbrkQpv9l
	 EM6yvsEU3uy86ci4XrFqzzDXnk9fC/3OPppUXMVV/+qZaHu5r6pylyD1r7Pb/69561
	 4OHzqCTsZWbuJ0buPQM1tcf2oJyoap5Z/ALh2Zyk=
Date: Sun, 6 Dec 2026 13:25:38 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes
 <ljs@kernel.org>, David Hildenbrand <david@kernel.org>, Shuah Khan
 <shuah@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Jann Horn
 <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, Mike Rapoport
 <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko
 <mhocko@suse.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, ts930@dgu.ac.kr, alx@kernel.org,
 linux-api@vger.kernel.org, linux-man@vger.kernel.org
Subject: Re: [PATCH RESEND 0/3] mm/mlock: make zero length requests a no-op
 and reject wrapping ranges
Message-Id: <20261206132538.f1ff239bcab8e3350ac358e0@linux-foundation.org>
In-Reply-To: <20261102074412.189554-1-azpijr@gmail.com>
References: <20261102074412.189554-1-azpijr@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon,  2 Nov 2026 08:43:58 +0100 "Jose A. Perez de Azpillaga" <azpijr@gmail.com> wrote:

> Follow-up to Park Tae-sun's patch [1], which was dropped. David asked
> which of the cases it raised can actually be triggered, and for selftests
> that show them. Two can.
> 
> Patch 1 makes a zero length mlock()/munlock() a no-op before the address
> is rounded. Today mlock(addr + 5, 0) locks a page and munlock(addr + 5, 0)
> unlocks one.
> 
> Patch 2 rejects ranges where start + len overflows, or where the end
> overflows when rounded to a page. Today these get a silent success, act
> on a single page, or get -ENOMEM/-EINVAL depending on CAP_IPC_LOCK.
> 
> Patch 3 adds both cases to mlock2-tests.
> 
> I could not find the commit that introduced either behaviour in the git
> history. Both are already present in the earliest history I could find,
> so they may predate the imported git history. There is therefore no
> commit to use for a Fixes tag. I have not added Cc: stable since these
> changes intentionally alter UAPI-visible behaviour.
> 
> The mlock-random-test failure CI reported on [1] came from that patch,
> not the test: it assigned 0 to do_mlock()'s error, which has to stay
> -ENOMEM for the over-limit case, so mlock() over RLIMIT_MEMLOCK without
> CAP_IPC_LOCK returned 0 without locking anything. With [1] applied the
> test fails 40 runs out of 40; with error set back to -ENOMEM after the
> check_mlock_range() call it passes all 40, as it does with this series.

Thanks.  A/B tested and all looks good.

: Before the series, unaligned zero-length mlock() and mlock2() locked a
: page, zero-length munlock() unlocked one, and wrapping ranges could
: succeed or affect a page.  With the series applied, zero-length calls
: left VmLck unchanged and wrapping ranges returned EINVAL without
: changing VmLck.  The native mlock2-tests passed 31/31.  Additional
: checks of page boundaries, RLIMIT_MEMLOCK, privileges, overlapping
: mappings, concurrent unmap and replacement, and the new overflow error
: paths found no kernel warning or incorrect locked-page accounting.

I'll append the fixup which we dicussed.

Below that is a fix for another 32-on-64 compat thing I hit.  Please
check.

Seems that 5 or 6 selftests are needing to find out "am I a compat
process".  And a few more should do this but forgot.  So a general
selftest-wide is_compat_task() is needed.  This one which uses
/sys/kernel/address_bits seems a pretty good way of doing that.



From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests-mm-test-mlock-and-munlock-range-normalisation-fix
Date: Wed, 25 Nov 2026 13:05:16 -0800

ULONG_MAX has the test binary's width. A 32-bit
binary on a 64-bit kernel passes 0xffffffff, which does not overflow
the kernel's arithmetic. Requiring EINVAL can therefore fail on a
correct kernel.

Require the calls to fail on a 32-bit binary, while retaining the EINVAL
check on a 64-bit binary.  The mlock tests continue to check that the
failed calls did not change VmLck.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Jose A. Perez de Azpillaga <azpijr@gmail.com>

 tools/testing/selftests/mm/mlock2-tests.c |   19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

--- a/tools/testing/selftests/mm/mlock2-tests.c~selftests-mm-test-mlock-and-munlock-range-normalisation-fix
+++ a/tools/testing/selftests/mm/mlock2-tests.c
@@ -286,6 +286,13 @@ static void test_munlock_zero_length(voi
 	munmap(map, 2 * page_size);
 }
 
+/* A 32-bit request may not wrap in a 64-bit kernel. */
+static bool overflow_rejected(int ret)
+{
+	return ret == -1 &&
+		(sizeof(unsigned long) == 4 || errno == EINVAL);
+}
+
 static void test_mlock_length_wrap(void)
 {
 	unsigned long page_size = getpagesize();
@@ -301,7 +308,7 @@ static void test_mlock_length_wrap(void)
 	vmlck_before = get_vmlck();
 	errno = 0;
 	ret = mlock(map, ULONG_MAX);
-	ksft_test_result(ret == -1 && errno == EINVAL,
+	ksft_test_result(overflow_rejected(ret),
 			 "%s: mlock() with a wrapping length is rejected\n",
 			 __func__);
 
@@ -313,7 +320,7 @@ static void test_mlock_length_wrap(void)
 	vmlck_before = get_vmlck();
 	errno = 0;
 	ret = mlock(map + 5, ULONG_MAX);
-	ksft_test_result(ret == -1 && errno == EINVAL,
+	ksft_test_result(overflow_rejected(ret),
 			 "%s: unaligned mlock() with a wrapping length is rejected\n",
 			 __func__);
 
@@ -345,7 +352,7 @@ static void test_mlock_addr_overflow(voi
 	vmlck_before = get_vmlck();
 	errno = 0;
 	ret = mlock(map, len);
-	ksft_test_result(ret == -1 && errno == EINVAL,
+	ksft_test_result(overflow_rejected(ret),
 			 "%s: mlock() with an overflowing addr + len is rejected\n",
 			 __func__);
 
@@ -369,18 +376,18 @@ static void test_munlock_range_overflow(
 		ksft_exit_fail_msg("mmap error: %s\n", strerror(errno));
 
 	errno = 0;
-	ksft_test_result(munlock(map, ULONG_MAX) == -1 && errno == EINVAL,
+	ksft_test_result(overflow_rejected(munlock(map, ULONG_MAX)),
 			 "%s: munlock() with a wrapping length is rejected\n",
 			 __func__);
 
 	errno = 0;
-	ksft_test_result(munlock(map + 5, ULONG_MAX) == -1 && errno == EINVAL,
+	ksft_test_result(overflow_rejected(munlock(map + 5, ULONG_MAX)),
 			 "%s: unaligned munlock() with a wrapping length is rejected\n",
 			 __func__);
 
 	len = (size_t)(0UL - (unsigned long)map);
 	errno = 0;
-	ksft_test_result(munlock(map, len) == -1 && errno == EINVAL,
+	ksft_test_result(overflow_rejected(munlock(map, len)),
 			 "%s: munlock() with an overflowing addr + len is rejected\n",
 			 __func__);
 
_


From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests/mm/mlock2-tests: skip overflow tests in 32-on-64 compat mode
Date: Wed, 25 Nov 2026 13:05:16 -0800

The range overflow tests fail on a correct 64-bit kernel when mlock2-tests
is built as a 32-bit program.  The largest length which such a program can
pass is 0xffffffff, and that does not wrap in a 64-bit kernel.  The kernel
sees an ordinary 4GB request and returns -ENOMEM.  With CAP_IPC_LOCK,
mlock() first locks every mapping from the address up to the first hole,
so VmLck changes as well.

A 32-bit program cannot pass a 64-bit kernel a range which wraps, so there
is nothing to test.  Report the nine range overflow results as skipped.

/sys/kernel/address_bits has the kernel's address size in bits so use
that.

A 64-bit program, and a 32-bit program on a 32-bit kernel, must still get
-EINVAL and an unchanged VmLck.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Alejandro Colomar <alx@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Park Tae-sun <ts930@dgu.ac.kr>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>

 tools/testing/selftests/mm/mlock2-tests.c |   43 ++++++++++++++++++++
 1 file changed, 43 insertions(+)

--- a/tools/testing/selftests/mm/mlock2-tests.c~selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode
+++ a/tools/testing/selftests/mm/mlock2-tests.c
@@ -293,6 +293,40 @@ static bool overflow_rejected(int ret)
 		(sizeof(unsigned long) == 4 || errno == EINVAL);
 }
 
+/*
+ * Return true for a 32-bit program on a 64-bit kernel.
+ * /sys/kernel/address_bits is the size of a kernel pointer in bits.
+ */
+static bool is_compat_task(void)
+{
+	unsigned int bits = 0;
+	FILE *file;
+
+	file = fopen("/sys/kernel/address_bits", "r");
+	if (file) {
+		if (fscanf(file, "%u", &bits) != 1)
+			bits = 0;
+		fclose(file);
+	}
+
+	return bits > 8 * sizeof(long);
+}
+
+/*
+ * A 32-bit program cannot pass a 64-bit kernel a range which wraps.
+ * In that case report the test's results as skipped and return true.
+ */
+static bool skip_overflow_test(const char *test, int nr_results)
+{
+	if (!is_compat_task())
+		return false;
+
+	while (nr_results--)
+		ksft_test_result_skip("%s: 32-bit program on a 64-bit kernel\n", test);
+
+	return true;
+}
+
 static void test_mlock_length_wrap(void)
 {
 	unsigned long page_size = getpagesize();
@@ -300,6 +334,9 @@ static void test_mlock_length_wrap(void)
 	char *map;
 	int ret;
 
+	if (skip_overflow_test(__func__, 4))
+		return;
+
 	map = mmap(NULL, 2 * page_size, PROT_READ | PROT_WRITE,
 		   MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
 	if (map == MAP_FAILED)
@@ -340,6 +377,9 @@ static void test_mlock_addr_overflow(voi
 	char *map;
 	int ret;
 
+	if (skip_overflow_test(__func__, 2))
+		return;
+
 	map = mmap(NULL, 2 * page_size, PROT_READ | PROT_WRITE,
 		   MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
 	if (map == MAP_FAILED)
@@ -370,6 +410,9 @@ static void test_munlock_range_overflow(
 	size_t len;
 	char *map;
 
+	if (skip_overflow_test(__func__, 3))
+		return;
+
 	map = mmap(NULL, 2 * page_size, PROT_READ | PROT_WRITE,
 		   MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
 	if (map == MAP_FAILED)
_

