Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669903;
	b=ZPICQs/F/shPaIa+6agFHs+U9xSJZSvgEV+RSb+7n+NgWWyEVrX4r7xmHTvwC6BuCnDC
	 aZX2EhYvh0l9GGdiwNXiaHwGAgLp4n1lWTv8OUGvcif8mBI1+7qmdA2gdWi/hfNxND1ML
	 N0+OojPqYROoSqjjwK6RIk8X1xP06p9GDFgEJnLAc1IQITshbPWpklfhgZRahJXoNy75u
	 WSyNjU8lFYHmVsexRevJm+z6ICzeD4hb8EsFKw8T/3D8IDaBi7HX2qOqZ4HqiPkROIwFh
	 R+46Xd2YERDMjIbazFzUn2DYcezjTWMx477blA9FT9bKT+LM26AAbC8jd87T5gJxOug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669903;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=0rOtRpTMsm4sN99NG54gY7Ry5H8ZgtQzXT1LIH+kqUY=;
	b=WPa9goegUDXOBpVGZzq+PK22mrq8rAgCyQaK59hFZiB0Q0IC1t3ET4Fx+n0bihQ8e7rW
	 fw6uLjR8peYKLw1RF1gZOR/EMzs9PuuMlCVE+7CAOecATRDtl6cv8fn5HalsHPxwVpQoe
	 L8nHUpiuUS4gulMgaFqtL4X8DTr5m82cDgJJmOeCgT8RjV3IY77WOLjABuEybcWYx6jgS
	 3baAY9LCM3DFNRc1bM1J5N/u7wM8sgcOMKEC9ZR/8ZSoJ/FwvAcnOCnitoFMVnst7M5aK
	 9m0T8Sz0usaKaaHbiPzOdH6DKQY/ylgP4dtQCwwZv9ErKlqWr3Y+NhFdhTeb48hngiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b="XR/KoWkv";
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BD7606A31D;
	Mon,  7 Dec 2026 18:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3BD7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=XR/KoWkv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=0rOtRpTMsm4sN99NG54gY7Ry5H8ZgtQzXT1LIH+kqUY=; t=1796669902; x=2112029902; 
	b=XR/KoWkv75lFTKYYmLORwCmwh3e37D3lUbjrqvlaxjInjz+AMRHbpJ9C8vZElkaVTE+C4VZTZWc
	WbzkxsT8MEvXlq8QeFgDF5DC2gKDL4WwmC8dk7oM4jijB9Tetf8tKubMNMYtr8PO1/5Orj+kUnkBB
	JZnl012IjX3JdvMjAQK7A+foAiDWYNgM3AB+focZ72m1YdQTpD28kwSbsGEJ9qbxX7kZZgNBV7LLb
	i90uPc+3eE4Pgsy/8xiZMQyx7uDTGF4ke4+bJDoa06yBv+q4JcFG8h1ukjJefegtx2PJLmAZTwKya
	y+IBy1ZmGi7wEDOygDlza/72ki6Jqq2LnYSA==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xaduh-00000003A0f-2AGR;
	Mon, 07 Dec 2026 19:58:15 +0100
Message-ID: <d2507e25-3d02-448d-8814-69047841e4d3@igalia.com>
Date: Mon, 7 Dec 2026 15:58:22 -0300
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
Subject: Re: [libc-coord] [PATCH v9 06/14] futex: Use the multi-robust list
 infrastructure for current syscalls
To: Gabriel Ravier <gabravier@gmail.com>
Cc: Waiman Long <longman@redhat.com>, Arnd Bergmann <arnd@arndb.de>,
 Darren Hart <dvhart@infradead.org>, Florian Weimer <fweimer@redhat.com>,
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Ryan Houdek <Sonicadvance1@gmail.com>, linux-kernel@vger.kernel.org,
 Davidlohr Bueso <dave@stgolabs.net>, Thomas Gleixner <tglx@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-api@vger.kernel.org,
 kernel-dev@igalia.com, Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 libc-coord@lists.openwall.com
References: <20261204-tonyk-robust_futex-v9-0-743d68d488b5@igalia.com>
 <20261204-tonyk-robust_futex-v9-6-743d68d488b5@igalia.com>
 <e841aa9a-2deb-4904-9bbb-2eadf8636881@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
In-Reply-To: <e841aa9a-2deb-4904-9bbb-2eadf8636881@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Em 06/12/2026 12:18, Gabriel Ravier escreveu:
> On 12/4/26 5:15 PM, André Almeida wrote:
>> Use the multi-robust list infrastructure for the current system calls and
>> drop robust_list and robust_list32 from struct futex_sched_data, relying
>> solely on the robust_lists member. Make use of the reserved array 
>> positions
>> for the current system call and the compat entry point.
>>
>> For the robust_list_clear_pending() functions, walk the array of robust
>> list heads checking which one, if any, matches the pop address.
>>
>> Syscall set_robust_list() now can return -ENOMEM in case the allocation
>> fails.
>>
>> Signed-off-by: André Almeida <andrealmeid@igalia.com>

[...]

>>
> 
> Can't this UAF?
> 
> As in:
> - Reader holds exec_update_lock plus task ref
> - Does rl = p->futex.robust_lists; if (!rl) ...; then references rl[i]
> - In the meantime, the target task does exit/exec and goes to
>    futex_cleanup() (exit never takes exec_update_lock, and exec cleans up
>    in exec_mmap before down_write)
> - Reader now dereferences rl[i] simultaneously to a kfree(rl)
>    (exit_robust_lists in patch 5) -> 8-byte heap info leak to userspace
> 

Again with the help of RCU, rewriting futex_task_robust_list() looks 
like this:

static inline void __user *futex_task_robust_list(struct task_struct *p, 
bool compat)
{
	uintptr_t *rl, head = 0;
	unsigned int idx = FUTEX_ROBUST_LIST2_NATIVE_IDX;

#ifdef CONFIG_COMPAT
	if (compat)
		idx = FUTEX_ROBUST_LIST2_COMPAT_IDX;
#endif

	scoped_guard(rcu) {
		rl = rcu_dereference(p->futex.robust_lists);
		if (!rl)
			return NULL;

		head = READ_ONCE(rl[idx]);
	}

	return (void __user *)((uintptr_t) head & FUTEX_ROBUST_LIST2_ENTRY_MASK);
}

And in the exit_robust_lists() side, to prevent new readers of the list 
after the exit started:

static void exit_robust_lists(struct task_struct *tsk)
{
	uintptr_t *rl = tsk->futex.robust_lists;
	unsigned int idx;

	if (!rl)
		return;

-	tsk->futex.robust_lists = NULL;
+	RCU_INIT_POINTER(curr->futex.robust_lists, NULL);

	[...]

-	kfree(rl);
+	kvfree_rcu(rl);
}

Please let me know if this sounds good.

Thank you very much for having a look Gabriel!

> Patch 5 says robust_lists is always empty, which, sure, at that point, 
> but this patch populates it :)
> (patch 9 makes futex_task_robust_list take an index but the load-then- 
> deref pattern stays the same)

