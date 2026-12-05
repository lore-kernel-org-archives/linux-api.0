Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464564;
	b=H2/keuQgxmNZRPStV3vAFcIO93CLOJ2PlYP6tJA1L+Izny2XftipmfSBQur8kNMStA9u
	 /VbfrkGHSXSY1AvfNEjtih6bPlUh5YnZ3wv+Jby8XBbvm84yDB0W3zg4zv0FdQ4vr4S57
	 rcsQpZAqkDb2gjmxYbD7vTSJMeShWWqTOQAeyhpNFzPWq96SRUHIn7J38a/esG31eRLHv
	 UF4O9FxR6ny3n/zT11IkPSkSqfYpyKMduhm0WOab6mF0vtJesRJbgyi76SuUUj34LCnE7
	 M/ksum+aSIyn+Ns3GJIIFFS+rsZWxhkdYz0VZ48vsqe1rULg3HXaeH09Bf8PioHbNfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464564;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=WCtR9D0rTz8iOEUxCbGOqWMz6Bc7CJ4kO+jFKBh067s=;
	b=AccN9Za1YJcQ/GP2T682XMJsI5iWywdtCOdQD7BcOWw5ENMINM6lW3FNtRjvpTmDxX0v
	 ThKHY59syc8Ac1wQO+d51DmXl6olnc7O84mxQyA50t6ccMkYI/ySraWxoY5mGZ3SCnp3+
	 KPJg72TzGuRs4Ku+ii+7K7S0fYYGKXWSs64B1bcyXgJuaTpiPwn68l+YL0aJXvmq364ww
	 pA/QxZ7rrLiXJHLFtjU59iseOAmyCETyrV+E9YtDIykmfSmstNLavIOYhdj9WeiCINdsT
	 btdB9Qz7keT1hvi9UMkt22HM+D5okVTs2rhddCnVoHP83TohkZcHoxJ2GgxuI9XTdoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WIPSYNar;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635E3606A6B6;
	Sat,  5 Dec 2026 09:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 635E3606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WIPSYNar
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464565; x=1828000565;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=WCtR9D0rTz8iOEUxCbGOqWMz6Bc7CJ4kO+jFKBh067s=;
  b=WIPSYNarf4Q//sHZOuiEuJbs20M02jguNjAbgflnRtNHZep0Bf7DttGJ
   R746ygtCtoDn84NwzFmKIrXAJHFhclahZiYcEEV5uyUsLjSjENt0o6XiE
   jAGIUck0bbgRwbvaYTt00wSNzWDKT/9njewGzwS+IzBfxzlaD2Lffm8E5
   6VJNYY0FHvW+1YxgQQF9/5eqI0x1F+3wirNKQV0NTuUhDGqckgUciftli
   z/4GWDE0/SEA0pZQzlmiHdxfZR5mbdYwPqYZ9rvf1BVKOVzkWcMnnYSbA
   1+3MS1iu3N//kjfqWgNLcfNGx21QK9NF8eiQmH7u5GpVk9sh85PClqyOY
   g==;
X-CSE-ConnectionGUID: v0xzvWgsRjiW4F10y0J80Q==
X-CSE-MsgGUID: DHrNCq18SlGA8Lqze9t4yQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5457071"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5457071"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:04 -0800
X-CSE-ConnectionGUID: 6x2kcoHAR6W9mqJo0vK29Q==
X-CSE-MsgGUID: a+JR8PxLQlCpMvNeJBdLWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14169157"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m2h-1Xsb;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:22 +0800
From: kernel test robot <lkp@intel.com>
To: =?iso-8859-1?Q?Andr=E9?= Almeida <andrealmeid@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Darren Hart <dvhart@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>, Arnd Bergmann <arnd@arndb.de>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Waiman Long <longman@redhat.com>,
	Ryan Houdek <Sonicadvance1@gmail.com>,
	Florian Weimer <fweimer@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-api@vger.kernel.org,
	kernel-dev@igalia.com, libc-coord@lists.openwall.com,
	=?iso-8859-1?Q?Andr=E9?= Almeida <andrealmeid@igalia.com>
Subject: Re: [PATCH v9 11/14] futex: Wire up set_robust_list2 syscall
Message-ID: <20261205043715.eAGw5noN-lkp@intel.com>
References: <20261204-tonyk-robust_futex-v9-11-743d68d488b5@igalia.com>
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
In-Reply-To: <20261204-tonyk-robust_futex-v9-11-743d68d488b5@igalia.com>

Hi André,

kernel test robot noticed the following build errors:

[auto build test ERROR on 39cc4e512ebcd2a6d106d710285040a4e43c2dd9]

url:    https://github.com/intel-lab-lkp/linux/commits/Andr-Almeida/futex-Use-explicit-sizes-for-compat_robust_list-structs/20261204-131517
base:   39cc4e512ebcd2a6d106d710285040a4e43c2dd9
patch link:    https://lore.kernel.org/r/20261204-tonyk-robust_futex-v9-11-743d68d488b5%40igalia.com
patch subject: [PATCH v9 11/14] futex: Wire up set_robust_list2 syscall
config: csky-defconfig (https://download.01.org/0day-ci/archive/20261205/20261205043715.eAGw5noN-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205043715.eAGw5noN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205043715.eAGw5noN-lkp@intel.com/

All errors (new ones prefixed by >>):

   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:464:1: note: in expansion of macro '__SYSCALL'
     464 | __SYSCALL(463, sys_setxattrat)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[463]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:464:1: note: in expansion of macro '__SYSCALL'
     464 | __SYSCALL(463, sys_setxattrat)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:465:1: note: in expansion of macro '__SYSCALL'
     465 | __SYSCALL(464, sys_getxattrat)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[464]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:465:1: note: in expansion of macro '__SYSCALL'
     465 | __SYSCALL(464, sys_getxattrat)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:466:1: note: in expansion of macro '__SYSCALL'
     466 | __SYSCALL(465, sys_listxattrat)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[465]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:466:1: note: in expansion of macro '__SYSCALL'
     466 | __SYSCALL(465, sys_listxattrat)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:467:1: note: in expansion of macro '__SYSCALL'
     467 | __SYSCALL(466, sys_removexattrat)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[466]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:467:1: note: in expansion of macro '__SYSCALL'
     467 | __SYSCALL(466, sys_removexattrat)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:468:1: note: in expansion of macro '__SYSCALL'
     468 | __SYSCALL(467, sys_open_tree_attr)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[467]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:468:1: note: in expansion of macro '__SYSCALL'
     468 | __SYSCALL(467, sys_open_tree_attr)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:469:1: note: in expansion of macro '__SYSCALL'
     469 | __SYSCALL(468, sys_file_getattr)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[468]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:469:1: note: in expansion of macro '__SYSCALL'
     469 | __SYSCALL(468, sys_file_getattr)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:470:1: note: in expansion of macro '__SYSCALL'
     470 | __SYSCALL(469, sys_file_setattr)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[469]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:470:1: note: in expansion of macro '__SYSCALL'
     470 | __SYSCALL(469, sys_file_setattr)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:471:1: note: in expansion of macro '__SYSCALL'
     471 | __SYSCALL(470, sys_listns)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[470]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:471:1: note: in expansion of macro '__SYSCALL'
     471 | __SYSCALL(470, sys_listns)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:472:1: note: in expansion of macro '__SYSCALL'
     472 | __SYSCALL(471, sys_rseq_slice_yield)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[471]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:472:1: note: in expansion of macro '__SYSCALL'
     472 | __SYSCALL(471, sys_rseq_slice_yield)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: warning: initialized field overwritten [-Woverride-init]
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                   ^
   ./arch/csky/include/generated/asm/syscall_table_32.h:473:1: note: in expansion of macro '__SYSCALL'
     473 | __SYSCALL(472, sys_fchroot)
         | ^~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:35: note: (near initialization for 'sys_call_table[472]')
   ./arch/csky/include/generated/asm/syscall_table_32.h:473:1: note: in expansion of macro '__SYSCALL'
     473 | __SYSCALL(472, sys_fchroot)
         | ^~~~~~~~~
>> ./arch/csky/include/generated/asm/syscall_table_32.h:474:16: error: 'sys_set_robust_list2' undeclared here (not in a function); did you mean 'sys_set_robust_list'?
     474 | __SYSCALL(473, sys_set_robust_list2)
         |                ^~~~~~~~~~~~~~~~~~~~
   arch/csky/kernel/syscall_table.c:8:36: note: in definition of macro '__SYSCALL'
       8 | #define __SYSCALL(nr, call)[nr] = (call),
         |                                    ^~~~

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
