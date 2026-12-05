Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464565;
	b=WIqv6pfif1P0ORzaPg+BO9Vn8JPzE9kwFKM/gunAZHH+BFZlfPmNk88pqotqotG1nYj+
	 k9aDMgRBtbduSARwHI+sfrz5KycKvncZD+PF3uda3VP1I6W9nthrBCC5O1rvnphoSgQjz
	 dq5m7+GAm5bKhZBMPusu/ppQFFxOnNhpr5gm3Qr2p97/3zoPaG7TF9RuWPwrpq4HSNHsR
	 O449T6hB4JCqdI5sXLv59zFmKu+PEwt4aXWhBihibtBSMJXhejbizY9KLdoY2PxrvDaRU
	 bbeyXmSnP4HbeTDnKNBPaghVW4jXeezXwB8QK6zevCaavv//RRZmcXjbZnCM0emaxOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464565;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=GRRf2zz0OjAlwAAuUN/GzEHzgW3zwSrn1DNkcKQwxcg=;
	b=1z5eh5YPzL+DwPt7PQYb3Ahep8DW9Yq+akKdSjzEte16WL6A3O/sbSCufZTcWBvmZQ2Q
	 AwZyMV7D06ri8V0/by4vlUJV/rWPNGpMORFzlqOISdWbkmsztIt3KMCYSXZHmllfdvm4d
	 kG7MucEbsm1uPbyakDJ6WSVOelpdbriaR3lvRxZUSf2SVVjNqUv2XVtTemMN0JQNbt3H2
	 2QBAZBO5Xuj5SVjfzlfHO+pWWB0Ob9lDgi6otQ0v2Tl+chEgg2PuvWCPWNB3aUKxltgKj
	 +w9Jj9G7BiBfrNLz7VYe0UeIreBXYfwLf0p0a920zszPM8t3vIbcP17Z1I+npWLKtig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iVN12mzT;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0999560A2609;
	Sat,  5 Dec 2026 09:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0999560A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iVN12mzT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464565; x=1828000565;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=GRRf2zz0OjAlwAAuUN/GzEHzgW3zwSrn1DNkcKQwxcg=;
  b=iVN12mzTOvSuuZg8+VQZfja+Eb1P0PFiTOs9rsQAgNhUQuGQJmcLLQyq
   YTsxAmNZHN7pl8YAN6WZ8/uQmS52mZ72jD2+GzRjlGN8sWEzR8KrTdpSt
   IXeCVJwO/mLn48irZg+g3MKIRjeS9T1ptxA2Js3woYFPrGEbrcft5spbx
   08o/qAvwbp5KFZH0NJ/V/WQjfgSNrgSKTRek3k4dHvXF7Wtj5958YAN4P
   dmHU/Y39YlYNV/V75f8E+IVgx1akEnviWNJiB9xt4XEtj8hjtwr+gX18Z
   hcF7GuqE610Fax1tc0ILMuSXIxUja8E1Op1JUqR7bffyXzFthLpo5nWaU
   A==;
X-CSE-ConnectionGUID: iViuF3i3SuyF9tLV00zK2g==
X-CSE-MsgGUID: XHEMR8c6SHGDTgAhrZxt3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442149"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442149"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:04 -0800
X-CSE-ConnectionGUID: HPL8xXAjSXmtiJc9oUDJfw==
X-CSE-MsgGUID: vMJzPP4ARTSl7JhHN+Nv2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292205"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m2e-1KQ4;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:21 +0800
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
Message-ID: <20261205043229.GW1ixpGT-lkp@intel.com>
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
config: nios2-allnoconfig (https://download.01.org/0day-ci/archive/20261205/20261205043229.GW1ixpGT-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205043229.GW1ixpGT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205043229.GW1ixpGT-lkp@intel.com/

All errors (new ones prefixed by >>):

         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:465:1: note: in expansion of macro '__SYSCALL'
     465 | __SYSCALL(464, sys_getxattrat)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: warning: initialized field overwritten [-Woverride-init]
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:466:1: note: in expansion of macro '__SYSCALL'
     466 | __SYSCALL(465, sys_listxattrat)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: note: (near initialization for 'sys_call_table[465]')
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:466:1: note: in expansion of macro '__SYSCALL'
     466 | __SYSCALL(465, sys_listxattrat)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: warning: initialized field overwritten [-Woverride-init]
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:467:1: note: in expansion of macro '__SYSCALL'
     467 | __SYSCALL(466, sys_removexattrat)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: note: (near initialization for 'sys_call_table[466]')
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:467:1: note: in expansion of macro '__SYSCALL'
     467 | __SYSCALL(466, sys_removexattrat)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: warning: initialized field overwritten [-Woverride-init]
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:468:1: note: in expansion of macro '__SYSCALL'
     468 | __SYSCALL(467, sys_open_tree_attr)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: note: (near initialization for 'sys_call_table[467]')
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:468:1: note: in expansion of macro '__SYSCALL'
     468 | __SYSCALL(467, sys_open_tree_attr)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: warning: initialized field overwritten [-Woverride-init]
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:469:1: note: in expansion of macro '__SYSCALL'
     469 | __SYSCALL(468, sys_file_getattr)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: note: (near initialization for 'sys_call_table[468]')
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:469:1: note: in expansion of macro '__SYSCALL'
     469 | __SYSCALL(468, sys_file_getattr)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: warning: initialized field overwritten [-Woverride-init]
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:470:1: note: in expansion of macro '__SYSCALL'
     470 | __SYSCALL(469, sys_file_setattr)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: note: (near initialization for 'sys_call_table[469]')
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:470:1: note: in expansion of macro '__SYSCALL'
     470 | __SYSCALL(469, sys_file_setattr)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: warning: initialized field overwritten [-Woverride-init]
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:471:1: note: in expansion of macro '__SYSCALL'
     471 | __SYSCALL(470, sys_listns)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: note: (near initialization for 'sys_call_table[470]')
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:471:1: note: in expansion of macro '__SYSCALL'
     471 | __SYSCALL(470, sys_listns)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: warning: initialized field overwritten [-Woverride-init]
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:472:1: note: in expansion of macro '__SYSCALL'
     472 | __SYSCALL(471, sys_rseq_slice_yield)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: note: (near initialization for 'sys_call_table[471]')
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:472:1: note: in expansion of macro '__SYSCALL'
     472 | __SYSCALL(471, sys_rseq_slice_yield)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: warning: initialized field overwritten [-Woverride-init]
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:473:1: note: in expansion of macro '__SYSCALL'
     473 | __SYSCALL(472, sys_fchroot)
         | ^~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:36: note: (near initialization for 'sys_call_table[472]')
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                    ^
   ./arch/nios2/include/generated/asm/syscall_table_32.h:473:1: note: in expansion of macro '__SYSCALL'
     473 | __SYSCALL(472, sys_fchroot)
         | ^~~~~~~~~
>> ./arch/nios2/include/generated/asm/syscall_table_32.h:474:16: error: 'sys_set_robust_list2' undeclared here (not in a function); did you mean 'sys_set_robust_list'?
     474 | __SYSCALL(473, sys_set_robust_list2)
         |                ^~~~~~~~~~~~~~~~~~~~
   arch/nios2/kernel/syscall_table.c:12:37: note: in definition of macro '__SYSCALL'
      12 | #define __SYSCALL(nr, call) [nr] = (call),
         |                                     ^~~~

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
