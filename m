Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796537239;
	b=I0htEXqlG7mes8EVXJUQEha9+4c+feSjoeGt4SreW5He8K4OJbCfubYG8WWTxkLzQEBX
	 Ukuv3f19y3cf5r1Pg76riFUw9V774tjr8Fx+fWhs28h/PUBqHo6aNRx/nFinHlG0/+1IR
	 FrtZ/LA3xJqOrWFSWPgTDdiipd4JnL8g6XwRHDzlD0D5ojTGo+67OnGReKFFb20s56jlq
	 qSaymV4hq7pUXJQuvOxwKqtJpzEw3T613yCj91f54r7PfTcHtpysgttubwQ2hYacs4tj4
	 idNWFIvYH0yuPO1Qf2m4liIFL55qkiE0qUw+ZiGsIwyxD4WtToIypRzkLHZfN0NGXhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796537239;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=o0nneX+GqSPiachJ6bk3FLpyDkWwA1BgtBwbvPSy2XQ=;
	b=wnmg71ZAe3V1AufORSMKyU/alBDILcqFp+ZmXi8bxIBfAg9hBYy++lI0DcXTOk9Tm99e
	 iDA7jhZwb2GA6NVrGo8F3cKRC0HqYuq10faWZuw6iLLuohqatr4TIjUXJkQnZrHBtrw4W
	 n+JWNukFATcAnR/SPtnKyuT1OxSr9sBiDXyxnIw4hbEt2q2BCJ0miMDdXvQABVDqsZlBq
	 NtKD5Bp/dy8KOOmCSWzGJoMyr+DtspRx/jgJEgBB1LqKT3590fLJAAJK+CY78AsUirifG
	 3zfYk7CCWdgWo8DyfwPRw6HoqC5YnVssqPqBlDqVAKnxq80uzup6qHyKKvrgpVBVvww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OpiymL2F;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66668606A321;
	Sun,  6 Dec 2026 06:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66668606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OpiymL2F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796537239; x=1828073239;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=o0nneX+GqSPiachJ6bk3FLpyDkWwA1BgtBwbvPSy2XQ=;
  b=OpiymL2FojinpPy0uZ8nZwSxI09KQx9fvHJmBz8A6rRpzpPxoWKI62Z4
   EhCsUNuIkk+3OBWFDOAUQXR+NpznaDrITj3KzqHqmi+PwxB8RknePaSsP
   QUUGmGk1dYNFzirhUknMUC61BLqL0f4AXKwVn8JZoI8Pj4sYGdteuJQs7
   Lf5QhXQGQsEeapzbLZRGyYlB9+zBMHsDTSWbBWteaomJj4zQ467vJe0IP
   bKylxg+mcYIUQdn/f6ttE94dPD+SvMXuzeXQ8OC//AU+HgKpfZNRuEAUM
   xLazsewoTAq59x8Ger4tVGzzp/D8N9yg2z69Q1zI3XQPsQGUw7J15qXOL
   w==;
X-CSE-ConnectionGUID: HZW241o/TESMYwbq/sFxJA==
X-CSE-MsgGUID: sm9MXvg0RbeDeXq5NDzeww==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5355635"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5355635"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 22:07:17 -0800
X-CSE-ConnectionGUID: RnJFcp1YRMmmQH7qE2R8+Q==
X-CSE-MsgGUID: WipZ19e4TPmrs9mAJyx0kw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14202357"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 05 Dec 2026 22:07:13 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xa5Ov-00000001nTr-2Iwm;
	Sun, 06 Dec 2026 06:07:09 +0000
Date: Sun, 6 Dec 2026 14:06:54 +0800
From: kernel test robot <lkp@intel.com>
To: =?iso-8859-1?Q?Andr=E9?= Almeida <andrealmeid@igalia.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, willy@infradead.org,
	mathieu.desnoyers@efficios.com,
	David Laight <david.laight.linux@gmail.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	akpm@linux-foundation.org, Yafang Shao <laoar.shao@gmail.com>,
	andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com,
	Petr Mladek <pmladek@suse.com>
Cc: oe-kbuild-all@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>,
	kernel-dev@igalia.com, linux-mm@kvack.org,
	linux-api@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	=?iso-8859-1?Q?Andr=E9?= Almeida <andrealmeid@igalia.com>
Subject: Re: [PATCH v9 3/7] treewide: Prepare for expanding comm length
Message-ID: <20261206140116.zrAx71sd-lkp@intel.com>
References: <20261205-tonyk-long_name-v9-3-98244983d8b3@igalia.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261205-tonyk-long_name-v9-3-98244983d8b3@igalia.com>

Hi André,

kernel test robot noticed the following build errors:

[auto build test ERROR on 1f9c740f15dae336d5dea23faf51e451e7e9f55b]

url:    https://github.com/intel-lab-lkp/linux/commits/Andr-Almeida/treewide-Get-rid-of-get_task_comm/20261205-223915
base:   1f9c740f15dae336d5dea23faf51e451e7e9f55b
patch link:    https://lore.kernel.org/r/20261205-tonyk-long_name-v9-3-98244983d8b3%40igalia.com
patch subject: [PATCH v9 3/7] treewide: Prepare for expanding comm length
config: csky-randconfig-1001-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206140116.zrAx71sd-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206140116.zrAx71sd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206140116.zrAx71sd-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/bitmap.h:13,
                    from include/linux/cpumask.h:11,
                    from include/linux/smp.h:13,
                    from include/linux/interrupt_rc.h:18,
                    from include/linux/spinlock.h:60,
                    from include/linux/sched.h:38,
                    from include/linux/ratelimit.h:6,
                    from include/linux/dev_printk.h:16,
                    from include/linux/device.h:15,
                    from include/linux/pm_runtime.h:11,
                    from drivers/hwtracing/stm/core.c:10:
   drivers/hwtracing/stm/core.c: In function 'stm_char_write':
>> include/linux/string.h:115:29: error: initialization of 'const char *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
     115 |         const char *__src = (src);                                      \
         |                             ^
   include/linux/string.h:83:9: note: in expansion of macro 'sized_strscpy_pad'
      83 |         sized_strscpy_pad(dst, src, sizeof(dst) + __must_be_array(dst) +        \
         |         ^~~~~~~~~~~~~~~~~
   include/linux/args.h:25:24: note: in expansion of macro '__strscpy_pad0'
      25 | #define __CONCAT(a, b) a ## b
         |                        ^
   include/linux/args.h:26:27: note: in expansion of macro '__CONCAT'
      26 | #define CONCATENATE(a, b) __CONCAT(a, b)
         |                           ^~~~~~~~
   include/linux/string.h:146:9: note: in expansion of macro 'CONCATENATE'
     146 |         CONCATENATE(__strscpy_pad, COUNT_ARGS(__VA_ARGS__))(dst, src, __VA_ARGS__)
         |         ^~~~~~~~~~~
   drivers/hwtracing/stm/core.c:637:17: note: in expansion of macro 'strscpy_pad'
     637 |                 strscpy_pad(comm, TASK_COMM_LEN);
         |                 ^~~~~~~~~~~
--
   In file included from include/linux/bitmap.h:13,
                    from include/linux/cpumask.h:11,
                    from include/linux/smp.h:13,
                    from include/linux/interrupt_rc.h:18,
                    from include/linux/spinlock.h:60,
                    from include/linux/sched.h:38,
                    from include/linux/ratelimit.h:6,
                    from include/linux/dev_printk.h:16,
                    from include/linux/device.h:15,
                    from include/linux/pm_runtime.h:11,
                    from core.c:10:
   core.c: In function 'stm_char_write':
>> include/linux/string.h:115:29: error: initialization of 'const char *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
     115 |         const char *__src = (src);                                      \
         |                             ^
   include/linux/string.h:83:9: note: in expansion of macro 'sized_strscpy_pad'
      83 |         sized_strscpy_pad(dst, src, sizeof(dst) + __must_be_array(dst) +        \
         |         ^~~~~~~~~~~~~~~~~
   include/linux/args.h:25:24: note: in expansion of macro '__strscpy_pad0'
      25 | #define __CONCAT(a, b) a ## b
         |                        ^
   include/linux/args.h:26:27: note: in expansion of macro '__CONCAT'
      26 | #define CONCATENATE(a, b) __CONCAT(a, b)
         |                           ^~~~~~~~
   include/linux/string.h:146:9: note: in expansion of macro 'CONCATENATE'
     146 |         CONCATENATE(__strscpy_pad, COUNT_ARGS(__VA_ARGS__))(dst, src, __VA_ARGS__)
         |         ^~~~~~~~~~~
   core.c:637:17: note: in expansion of macro 'strscpy_pad'
     637 |                 strscpy_pad(comm, TASK_COMM_LEN);
         |                 ^~~~~~~~~~~


vim +115 include/linux/string.h

e6584c3964f2ff Kees Cook        2023-09-20   71  
e6584c3964f2ff Kees Cook        2023-09-20   72  /*
e6584c3964f2ff Kees Cook        2023-09-20   73   * The 2 argument style can only be used when dst is an array with a
e6584c3964f2ff Kees Cook        2023-09-20   74   * known size.
e6584c3964f2ff Kees Cook        2023-09-20   75   */
e6584c3964f2ff Kees Cook        2023-09-20   76  #define __strscpy0(dst, src, ...)	\
559048d156ff33 Kees Cook        2024-08-05   77  	sized_strscpy(dst, src, sizeof(dst) + __must_be_array(dst) +	\
559048d156ff33 Kees Cook        2024-08-05   78  				__must_be_cstr(dst) + __must_be_cstr(src))
559048d156ff33 Kees Cook        2024-08-05   79  #define __strscpy1(dst, src, size)	\
559048d156ff33 Kees Cook        2024-08-05   80  	sized_strscpy(dst, src, size + __must_be_cstr(dst) + __must_be_cstr(src))
e6584c3964f2ff Kees Cook        2023-09-20   81  
8366d124ec937c Kees Cook        2024-02-02   82  #define __strscpy_pad0(dst, src, ...)	\
559048d156ff33 Kees Cook        2024-08-05   83  	sized_strscpy_pad(dst, src, sizeof(dst) + __must_be_array(dst) +	\
559048d156ff33 Kees Cook        2024-08-05   84  				    __must_be_cstr(dst) + __must_be_cstr(src))
559048d156ff33 Kees Cook        2024-08-05   85  #define __strscpy_pad1(dst, src, size)	\
559048d156ff33 Kees Cook        2024-08-05   86  	sized_strscpy_pad(dst, src, size + __must_be_cstr(dst) + __must_be_cstr(src))
458a3bf82df4fe Tobin C. Harding 2019-04-05   87  
e6584c3964f2ff Kees Cook        2023-09-20   88  /**
e6584c3964f2ff Kees Cook        2023-09-20   89   * strscpy - Copy a C-string into a sized buffer
e6584c3964f2ff Kees Cook        2023-09-20   90   * @dst: Where to copy the string to
e6584c3964f2ff Kees Cook        2023-09-20   91   * @src: Where to copy the string from
e6584c3964f2ff Kees Cook        2023-09-20   92   * @...: Size of destination buffer (optional)
e6584c3964f2ff Kees Cook        2023-09-20   93   *
e6584c3964f2ff Kees Cook        2023-09-20   94   * Copy the source string @src, or as much of it as fits, into the
e6584c3964f2ff Kees Cook        2023-09-20   95   * destination @dst buffer. The behavior is undefined if the string
e6584c3964f2ff Kees Cook        2023-09-20   96   * buffers overlap. The destination @dst buffer is always NUL terminated,
e6584c3964f2ff Kees Cook        2023-09-20   97   * unless it's zero-sized.
e6584c3964f2ff Kees Cook        2023-09-20   98   *
e6584c3964f2ff Kees Cook        2023-09-20   99   * The size argument @... is only required when @dst is not an array, or
e6584c3964f2ff Kees Cook        2023-09-20  100   * when the copy needs to be smaller than sizeof(@dst).
e6584c3964f2ff Kees Cook        2023-09-20  101   *
e6584c3964f2ff Kees Cook        2023-09-20  102   * Preferred to strncpy() since it always returns a valid string, and
e6584c3964f2ff Kees Cook        2023-09-20  103   * doesn't unnecessarily force the tail of the destination buffer to be
e6584c3964f2ff Kees Cook        2023-09-20  104   * zero padded. If padding is desired please use strscpy_pad().
e6584c3964f2ff Kees Cook        2023-09-20  105   *
e6584c3964f2ff Kees Cook        2023-09-20  106   * Returns the number of characters copied in @dst (not including the
e6584c3964f2ff Kees Cook        2023-09-20  107   * trailing %NUL) or -E2BIG if @size is 0 or the copy from @src was
e6584c3964f2ff Kees Cook        2023-09-20  108   * truncated.
e6584c3964f2ff Kees Cook        2023-09-20  109   */
e6584c3964f2ff Kees Cook        2023-09-20  110  #define strscpy(dst, src, ...)	\
e6584c3964f2ff Kees Cook        2023-09-20  111  	CONCATENATE(__strscpy, COUNT_ARGS(__VA_ARGS__))(dst, src, __VA_ARGS__)
458a3bf82df4fe Tobin C. Harding 2019-04-05  112  
8366d124ec937c Kees Cook        2024-02-02  113  #define sized_strscpy_pad(dest, src, count)	({			\
8366d124ec937c Kees Cook        2024-02-02  114  	char *__dst = (dest);						\
8366d124ec937c Kees Cook        2024-02-02 @115  	const char *__src = (src);					\
8366d124ec937c Kees Cook        2024-02-02  116  	const size_t __count = (count);					\
8366d124ec937c Kees Cook        2024-02-02  117  	ssize_t __wrote;						\
8366d124ec937c Kees Cook        2024-02-02  118  									\
8366d124ec937c Kees Cook        2024-02-02  119  	__wrote = sized_strscpy(__dst, __src, __count);			\
8366d124ec937c Kees Cook        2024-02-02  120  	if (__wrote >= 0 && __wrote < __count)				\
8366d124ec937c Kees Cook        2024-02-02  121  		memset(__dst + __wrote + 1, 0, __count - __wrote - 1);	\
8366d124ec937c Kees Cook        2024-02-02  122  	__wrote;							\
8366d124ec937c Kees Cook        2024-02-02  123  })
8366d124ec937c Kees Cook        2024-02-02  124  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
