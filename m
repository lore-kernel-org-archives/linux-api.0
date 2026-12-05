Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464565;
	b=f8KtHoLeG39xStPKUokd+vZ2Vru/Ft4YfmJDS1pSf7vnuVdUGmWVzJumR9HZXvihagpi
	 +IwKRMa9ylh7qo4HASaM055vcxcKDVYu8H1IiOj4Tbwz9HYhyBTkUWiP7DMk7oHHN+eIQ
	 5evrV1GQD2fHy/E3ilOzMvnsx9nAU8P21UrkNLulg+1SxvwetZhK7nURaU2Hy1DXO4raQ
	 9crjdANIpaQAbzokZpiRDj/tEjjDNLFaN2DylL9nSxpgTRCIvdKCEnJfpgqO95dttbWI8
	 iODDSIhJidE1U/KezO8bm7Hu0EQdV24mnnyBbB5bHHIAiBHugjUa2Mumd+UhbMDxxsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464565;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=yPOM8WWr+SsDb8vYp+AtSVg2VvUrB/Z6f3NMhnqokiM=;
	b=uAGOGGmHYArqDmQ0u5XpYLHh5uk69060xX8l+n3RUD41oHhX+FT+l3AdHiva8rVhU+71
	 qATic4/tgweLV+syAYFmZPMWfFsEcxxz0KFhWaLHL/v9mVj7v36AhOprxz0ALdbWzMkQx
	 gzE59RkuHipLx5zmtIrgDFzhgaqY4ZM59Wyf4RlbF16IR9TX+2Yv7FuEhdudWxfUxGMU9
	 cgJf8tnu3ioCCf6tJnGjNnL9kve76Zy89CdoY0D/AGrB5AwLPQL7mFk+C0/6Ro60F5t/5
	 ZJuTxirKy5B7U8CeWet/FljbVQ2jqQEeZAVz9CuuhGkfWo8gN27kTzodO/ZAlzOa2Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YZ9eLLhS;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 031F060A2608;
	Sat,  5 Dec 2026 09:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 031F060A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YZ9eLLhS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464565; x=1828000565;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=yPOM8WWr+SsDb8vYp+AtSVg2VvUrB/Z6f3NMhnqokiM=;
  b=YZ9eLLhSfB9I/1Wacm0TPRFOvoIBNDn2p0xXE60uLUDBHxlCBPOoa9mf
   Ff8F8tyUrBTzyCuKgrTDJIs2f8uEEIbRXsskfCXwW4cTWWLRyboZHy/av
   Uiv5pNHXKPF7TfDeS2s5g3ynjFtV8trmroK1LFHELpqg/Qkio/bGte+57
   Rif/fE4g1rcOKp5Pjbfwe5WYzG+B2vasvYwMiZ+hm0dMaAlojIBfPyhZX
   N+bw/iUu31ABeuAiTFD8zjy/7pHrRcnE+hyrVyycPtL9CUa2It18Jyt26
   +W3G7hqIFk0jprNS3vmC1VnHvkBkXtoxsSHVp15D0YEROiUpy80gWpE6i
   g==;
X-CSE-ConnectionGUID: U+TE6pYvQ+6U1pTqGEN95w==
X-CSE-MsgGUID: 09ByGgFITwC810SOSeLbiw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442144"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442144"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:04 -0800
X-CSE-ConnectionGUID: Pd1/jrpPQxq3cLaO6AozZA==
X-CSE-MsgGUID: QCfagSfQQUem3EIXvIvX7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292195"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUn-00000001m2V-14Ne;
	Sat, 05 Dec 2026 09:55:57 +0000
Date: Sat, 5 Dec 2026 17:55:20 +0800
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
Subject: Re: [PATCH v9 05/14] futex: Create exit_robust_lists() for
 multi-robust list
Message-ID: <20261205041736.L8DSYdGV-lkp@intel.com>
References: <20261204-tonyk-robust_futex-v9-5-743d68d488b5@igalia.com>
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
In-Reply-To: <20261204-tonyk-robust_futex-v9-5-743d68d488b5@igalia.com>

Hi André,

kernel test robot noticed the following build errors:

[auto build test ERROR on 39cc4e512ebcd2a6d106d710285040a4e43c2dd9]

url:    https://github.com/intel-lab-lkp/linux/commits/Andr-Almeida/futex-Use-explicit-sizes-for-compat_robust_list-structs/20261204-131517
base:   39cc4e512ebcd2a6d106d710285040a4e43c2dd9
patch link:    https://lore.kernel.org/r/20261204-tonyk-robust_futex-v9-5-743d68d488b5%40igalia.com
patch subject: [PATCH v9 05/14] futex: Create exit_robust_lists() for multi-robust list
config: openrisc-defconfig (https://download.01.org/0day-ci/archive/20261205/20261205041736.L8DSYdGV-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205041736.L8DSYdGV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205041736.L8DSYdGV-lkp@intel.com/

All errors (new ones prefixed by >>):

   kernel/futex/core.c: In function 'exit_robust_lists':
>> kernel/futex/core.c:1500:25: error: implicit declaration of function 'exit_robust_list32'; did you mean 'exit_robust_lists'? [-Wimplicit-function-declaration]
    1500 |                         exit_robust_list32(tsk, head);
         |                         ^~~~~~~~~~~~~~~~~~
         |                         exit_robust_lists


vim +1500 kernel/futex/core.c

  1479	
  1480	static void exit_robust_lists(struct task_struct *tsk)
  1481	{
  1482		uintptr_t *rl = tsk->futex.robust_lists;
  1483		unsigned int idx;
  1484	
  1485		if (!rl)
  1486			return;
  1487	
  1488		tsk->futex.robust_lists = NULL;
  1489	
  1490		for (idx = 0; idx < FUTEX_ROBUST_LIST2_MAX_IDX; idx++) {
  1491			uintptr_t entry = rl[idx] & FUTEX_ROBUST_LIST2_ENTRY_MASK;
  1492	
  1493			if (!entry)
  1494				continue;
  1495	
  1496			if (IS_ENABLED(CONFIG_64BIT) && (rl[idx] & FUTEX_ROBUST_LIST2_ENTRY_32BIT)) {
  1497				struct robust_list_head32 __user *head;
  1498	
  1499				head = (__force struct robust_list_head32 __user *)entry;
> 1500				exit_robust_list32(tsk, head);
  1501			} else {
  1502				struct robust_list_head __user *head;
  1503	
  1504				head = (__force struct robust_list_head __user *)entry;
  1505				exit_robust_list(tsk, head);
  1506			}
  1507		}
  1508	
  1509		kfree(rl);
  1510	}
  1511	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
