Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666006;
	b=3w7m9zSDi+diOrHFt7s40oKx+p68ProOabTwZfv70vFQoa4NEuw1p5S09JWNzVL+mhXX
	 7GNXZjI/pel491UUb1HKZpwPF3N5kUacfmCL3Ijcmw5/HM++T6kvhKslp3gwqgxnc+Tv6
	 f8bPQO5g3cpV9BBKgezG4RRcf9PGRlKMSXfwoWNyvKxeSJBLJeZSu93sh+6h/p5xeIDcy
	 VKm94VRCdwELDiJt/TxieYBK3zmyIfXOjhAvspK4BddYR/KhEm1+fIcRsheg5PgXXwMRy
	 X+DN2O0+R6q3KvTJi2SiB+xmA/v2VLjWKoNIF+MpPbMmZ4cXvBvA7mGAgRwBqPBx07w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666006;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=a5Pd1PdGFJSHKjTHv8eQhsxBtgFOB2972ArzsLhr0BU=;
	b=18Aoewd7WfHDu6bBitL5YbjzU2hnEKNAGg+L4OukwYjEk9QwD9Kwe+Ha6HvK4+WzUICe
	 c3hoF/TIP7Nu96wSd5Jmn1AkB2o1QSvEDxEFaK55Ve3LXz5yuwosEtLKmbQm+2two7zdW
	 UouHtdDLKYXEvHy7jnWANqO9SRT34OBxJWN1XofoWULcwrFAf4yeZt8Ad8BjYE4odaOSe
	 Slo/6s+G2EwQPgyqARY4lM1zsMX4vuBq3Lnt0EDdi2mlEbYf6ix938rC/tyzaRH6YxwZP
	 X2UUvq/7vjcFIGe7a5cJa9yThEtNTSWXpcAcfn6K/XfSMfhlszxjIWVCTjAxo1b55mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=PAObU2va;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8381D606A31D;
	Mon,  7 Dec 2026 17:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8381D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=PAObU2va
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=a5Pd1PdGFJSHKjTHv8eQhsxBtgFOB2972ArzsLhr0BU=; t=1796666005; x=2112026005; 
	b=PAObU2vaeABrJdWS4q3p5XOzhQ9uxCtVbSW+ESi3/EBxvkznB6M1Cu4sPPw4Hael9/rQEzrXxr5
	LpHSCXGxZuRPkYpeKLGsAZOKm58aWzOVaMfk5RZtl2cYQXlVU8ge70VPKEfrua0oSUVSIeEYpx6Cs
	ClC0pQWjnQNdef8pt5bBQvRk7R4caX4ww2TAChcp4dK/gQMd5668v2i3uQEsLE6bTIrc2DYbDVfNJ
	BHQxxhfqVkyM815PGliSPHXWdKXxLuEf1cjgMEdUfdW7g6ufNBlPu01Kl9M0mJJaQkE1GDyf95mPL
	N021tkTtGCQpR55+MBG07xYCM8qIpZ0aRXbg==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xactn-000000038YG-30Em;
	Mon, 07 Dec 2026 18:53:15 +0100
Message-ID: <fb2c8692-b7ae-457e-8f6c-4bf8291b4b7d@igalia.com>
Date: Mon, 7 Dec 2026 14:53:21 -0300
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [libc-coord] [PATCH v9 04/14] futex: Introduce
 futex_get_robust_lists() and futex_sched_data::robust_lists
To: Gabriel Ravier <gabravier@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Waiman Long <longman@redhat.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Peter Zijlstra <peterz@infradead.org>, libc-coord@lists.openwall.com,
 Arnd Bergmann <arnd@arndb.de>, Florian Weimer <fweimer@redhat.com>,
 linux-kernel@vger.kernel.org, Ryan Houdek <Sonicadvance1@gmail.com>,
 linux-kselftest@vger.kernel.org, linux-api@vger.kernel.org,
 kernel-dev@igalia.com, Darren Hart <dvhart@infradead.org>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
References: <20261204-tonyk-robust_futex-v9-0-743d68d488b5@igalia.com>
 <20261204-tonyk-robust_futex-v9-4-743d68d488b5@igalia.com>
 <4af6f568-77b5-4c6d-9189-c20871bcaf58@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
In-Reply-To: <4af6f568-77b5-4c6d-9189-c20871bcaf58@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Em 06/12/2026 12:42, Gabriel Ravier escreveu:
> On 12/4/26 5:15 PM, André Almeida wrote:
>> Add a new field robust_lists to struct futex_sched_data. This field 
>> stores
>> a pointer to an array of robust list head pointers, to support multi- 
>> lists
>> per task.
>>
>> Create futex_get_robust_lists() to get the robust_lists pointer. If the
>> list is not yet allocated, try to allocate it. The caller is responsible
>> for checking if the allocation failed and if it's a NULL pointer.
>> Allocation is race free giving that this is a per-task data, allocated 
>> from
> 
> given that :)
> 
>> syscall context.
>>
>> futex_sched_data::robust_lists has two reserved indexes:
>> `FUTEX_ROBUST_LIST2_NATIVE_IDX` to store the robust list head pointer for
>> the current syscall set_robust_list() and `FUTEX_ROBUST_LIST2_COMPAT_IDX`
>> for the compat entry point head pointer. Those elements will be used to
>> replace futex_sched_data::{robust_list, robust_list32}.
>>
>> futex_sched_data::robust_lists will be freed in a following commit.
>>
>> Signed-off-by: André Almeida <andrealmeid@igalia.com>
>> ---
>>   include/linux/futex.h       |  1 +
>>   include/linux/futex_types.h |  2 ++
>>   kernel/futex/core.c         | 12 ++++++++++++
>>   kernel/futex/futex.h        |  8 ++++++++
>>   4 files changed, 23 insertions(+)
>>
>> [...]
>>
>> diff --git a/kernel/futex/core.c b/kernel/futex/core.c
>> index bcfa59168911..dc5b6379060e 100644
>> --- a/kernel/futex/core.c
>> +++ b/kernel/futex/core.c
>> @@ -1124,6 +1124,18 @@ static int handle_futex_death(u32 __user 
>> *uaddr, struct task_struct *curr,
>>       return 0;
>>   }
>> +uintptr_t *futex_get_robust_lists(void)
>> +{
>> +    uintptr_t *rl = current->futex.robust_lists;
>> +
>> +    if (!rl) {
>> +        rl = kcalloc(FUTEX_ROBUST_LIST2_MAX_IDX, sizeof(*rl), 
>> GFP_KERNEL);
>> +        current->futex.robust_lists = rl;
> 
> Weak-ordering architectures like AArch64 or POWER (from another CPU's 
> get_robust_list, starting on patch 6) can see this pointer before the 
> zeroing stores, so thus can leak the stale heap contents (from before 
> kcalloc's stores) straight to userspace.
> 
> 

Right, good catch. Hopefully rcu can help with that:

uintptr_t *futex_get_robust_lists(void)
{
	uintptr_t *rl = current->futex.robust_lists;

	if (rl)
		return rl;

	rl = kcalloc(FUTEX_ROBUST_LIST2_MAX_IDX, sizeof(*rl), GFP_KERNEL);
	if (!rl)
		return NULL;

	rcu_assign_pointer(current->futex.robust_lists, rl);
	return rl;
}

So the assignment happens only when the memory is ready to be read.

>> +    }
>> +
>> +    return rl;
>> +}
>> +
>>   /*
>>    * Fetch a robust-list pointer. Bit 0 signals PI futexes:
>>    */
>>
>> [...]

