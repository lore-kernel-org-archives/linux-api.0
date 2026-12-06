Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796529968;
	b=d3Vx3/qGsbbbtXL7JaFCUZ5HV2nlzRHvjbJ/MgMQYmnz4icsyn/G06I43jVJeJu+4xs+
	 o74NCl3DAyrXgMeIE21vGmVjx1G+a6+8BzlD4dj9uYlLYTCJgZOgPlLoUSpkDTYQkFOyl
	 uzd6kBprmo988Ov7Zi2qWNUp4crb9K96j+2Oybd/fToEXse2P0D6PjmKY6gQqejbLSY/g
	 1TsYY/KE0c4I9m/0AJkMZqwqRu1A/76WThmNK9S0j38/5KZl3RoJ6uyc+iIzKocJFJnHC
	 w4U+Zvf1Nd8+dM21JSYEnqTqD7asxOglTYkHmrXespOwjX01juxjTP1aGx48udDV7dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796529968;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=CwUqvb0J5Myl4+ChZo270NWWxRXWCOrkBKLlfW30KZc=;
	b=bJwvj+V5UHR7ayHYUZaSh9nkJ8TvTVHB5dV9wUGnQENCQAYO25EzrWPb4/tGr+h/xSh5
	 fLpNFq/5YKwCb0cpWUbWwScKCOu+xtgdr8lKAXLWQ35JDpTdwgMnkKsZcyAsI8PFDcvTC
	 afeLfmDwsrfV4EFekmBmFSS9qkZQZWGQvJ81zFgyoy1e4Juv6qLpIIg8YC8m55KW5OS2G
	 7PY3ADmSKPAEFC/ULiPzseAmbiQ0nFU4/pol6yjarAVrATvfoedqcAuItWJoFdS3QsBEN
	 /UUYeEYOh3lpfuwGK9xa22hQk1INAWltrGbwg/0Qv4T0eNCRD3Tn7ShY3qCZgbSHCFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bJ9pCD+E;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5DB606A31F;
	Sun,  6 Dec 2026 04:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F5DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bJ9pCD+E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796529966; x=1828065966;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=CwUqvb0J5Myl4+ChZo270NWWxRXWCOrkBKLlfW30KZc=;
  b=bJ9pCD+E0CpKYseQdX25xjV5kJiKQdwrShx3ENOGZ1NEquwZOxDdunB9
   tz7aBTZ7BPH4hZ7m6M/G+K5Gi7NHv/qDYZFjOENfkjmbh2s3nPNRfaDrG
   PJVjL1f2EGXVKvkSSitoN8e96vePVpuDB6RV6cyzAcz46A1SC+VpTCeCe
   4xcZcQwj5Y8a7yxYfhoNEeg/wwxlIoAmh3YCzO0gCnERzy4zbkPix59bO
   VlsXpmr/+3r7/kqt/afw3dGWsxgg0Yzw270eipZtMpThbC1jWF57wC9Wq
   DyDhRvX13E2Xijw0cV7FHKDEH0VyNNZYSYkneyS2H9daQUdbDmZJTAdfh
   Q==;
X-CSE-ConnectionGUID: RVecKybLSBCrz2TFUjaFMg==
X-CSE-MsgGUID: Hw1RLDI7RTadBHllwaDY8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5484560"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5484560"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 20:06:05 -0800
X-CSE-ConnectionGUID: aymvd9KIQfORtTTPUj+t9w==
X-CSE-MsgGUID: 2hb4uQWXRrG2wYfwtY2yDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14630307"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa003.fm.intel.com with ESMTP; 05 Dec 2026 20:05:59 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xa3Vc-00000001nOX-1aCv;
	Sun, 06 Dec 2026 04:05:56 +0000
Date: Sun, 6 Dec 2026 12:05:40 +0800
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
Subject: Re: [PATCH v9 6/7] prctl: Add support for long user thread names
Message-ID: <20261206115743.H5syVLf6-lkp@intel.com>
References: <20261205-tonyk-long_name-v9-6-98244983d8b3@igalia.com>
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
In-Reply-To: <20261205-tonyk-long_name-v9-6-98244983d8b3@igalia.com>

Hi André,

kernel test robot noticed the following build errors:

[auto build test ERROR on 1f9c740f15dae336d5dea23faf51e451e7e9f55b]

url:    https://github.com/intel-lab-lkp/linux/commits/Andr-Almeida/treewide-Get-rid-of-get_task_comm/20261205-223915
base:   1f9c740f15dae336d5dea23faf51e451e7e9f55b
patch link:    https://lore.kernel.org/r/20261205-tonyk-long_name-v9-6-98244983d8b3%40igalia.com
patch subject: [PATCH v9 6/7] prctl: Add support for long user thread names
config: arm64-randconfig-1001-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206115743.H5syVLf6-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206115743.H5syVLf6-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206115743.H5syVLf6-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/arm64/include/asm/pointer_auth.h:6,
                    from arch/arm64/include/asm/processor.h:45,
                    from include/linux/processor.h:6,
                    from include/linux/interrupt_rc.h:17,
                    from include/linux/spinlock.h:60,
                    from include/linux/mmzone.h:8,
                    from include/linux/gfp.h:7,
                    from include/linux/slab.h:17,
                    from include/linux/resource_ext.h:11,
                    from include/linux/acpi.h:14,
                    from include/acpi/apei.h:9,
                    from include/acpi/ghes.h:5,
                    from include/linux/arm_sdei.h:8,
                    from arch/arm64/kernel/asm-offsets.c:11:
>> include/uapi/linux/prctl.h:62:27: error: expected identifier before numeric constant
      62 | #define TASK_COMM_EXT_LEN 64
         |                           ^~
   include/linux/sched.h:326:9: note: in expansion of macro 'TASK_COMM_EXT_LEN'
     326 |         TASK_COMM_EXT_LEN = 64,
         |         ^~~~~~~~~~~~~~~~~
   make[3]: *** [scripts/Makefile.build:185: arch/arm64/kernel/asm-offsets.s] Error 1 shuffle=1059348822
   make[3]: Target 'prepare' not remade because of errors.
   make[2]: *** [Makefile:1417: prepare0] Error 2 shuffle=1059348822
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2 shuffle=1059348822
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2 shuffle=1059348822
   make: Target 'prepare' not remade because of errors.


vim +62 include/uapi/linux/prctl.h

    61	
  > 62	#define TASK_COMM_EXT_LEN 64
    63	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
