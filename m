Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796571777;
	b=vY/YA5IKouOe8m1+UW3totGKxsnxY+e5wuBXez9mhLS9NAB+fs3iufOu/0XO/hUYAKwW
	 rnXw81+VZuwjMkN06lXDa8Yjrr8FNAtIDgNnX8p0lKyK4nH7RKTpf1wLh1Yd7XFW7bNIl
	 ACUGCJM/6aoGkkXp0jNR+Kbn/Oeih2r4MowcLco45AjkSkmkyauS7QjjaF9ywZL8m+zk0
	 HtzS1PeD3wm4Ilo0tgHaStyP2UaDLrjgMtrBEXGcExfKkWL3aBwNSJXwP/VDGEFjGBDza
	 oy799dV+WjHnD9BR+3ORalKFXWx08iAK68cjA94/rUPHNbZ32Ulmzv7hvCZqx4bd/OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RHLhyR5OZidlIgARCSrDzATiZilOfOMYr1bFaODhGwY=;
	b=H0k+3ucTL+Z3J5ewwZf9egl5nyj1NRGIRqzMfT8MyMtNPMwQZaeUXPABUmmOqAolwp7l
	 pIFJ26ftJyOxtrSjKIyrMNmQ3YWGSyLwCGTW7ij6qkMteU5g6x5IrYAPJM2KdvjhQYMT0
	 OykTVAEsr9X1I3oWDEQIJLx9pt/vsI7vnxO846+fFUr1zeXZE8Yk1sFGNUxaEC1X++ZqC
	 7JcmEdVCNhZV7i/ao545Mr1m+hiuQFac4aHGA/XBQl0eiY0j2DgV+Mz6JJdlxT1oYNYjk
	 zDO8VjEuB8tzvt51k0zGn36rCcoSbmpWEYg6NJeW9oRTkfbqDsyZke2byHyD2k/z/UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivVdfe5A;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D82606A31F
	for <linux-api@vger.kernel.org>; Sun,  6 Dec 2026 15:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39D82606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivVdfe5A
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1059438f8f.1
        for <linux-api@vger.kernel.org>; Sun, 06 Dec 2026 07:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796571776; x=1797176576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RHLhyR5OZidlIgARCSrDzATiZilOfOMYr1bFaODhGwY=;
        b=ivVdfe5AQtbYSGUbBvPSSq/KxwCmlrjaxqKoS4WPA6K+9Vat8+PEwSo3OLDuUtzl1s
         3IsKxlXFR3otIPdlynKtlA0as0PS9+FpUTBKJFnn8O4PIeX60dJg3zSLPJD94VDOCgyQ
         2jpfOpQ2/9pJgogQwTvhba6I4WLVZNiocOfY328+pU2vNH918I4ib3O5IUBF4oMi/hi6
         P07kQBhJm9etIU4JxvIeIulrbK5BgYfQjopT5D5xlTSCwjt7WJAp+a2qjxrx1mrlpJTA
         mqR7EoEnsA4C9+AiYfxUSDGy1OjdHeyjqLixOaVcnOwxWc4zmN/SbwF9a2X3r5twDK8l
         syaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571776; x=1797176576;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RHLhyR5OZidlIgARCSrDzATiZilOfOMYr1bFaODhGwY=;
        b=D2i7FI2J0FTa/hxezxcQ9ZLhB1cRhFcjOv1m7aRpw7RX58ZuYrgj8ojpMYXkuPC28Z
         005HJYiP13r12SQLNlWeKsk7vEXT7hVsGH9dbvjJmAAAYEvX8WaEYjRTf2YF8cA9E2hQ
         FfoC0yskrJo0AXs1sBOyPfA2gVIlvQUGyuiE5lGRnhSY29x4n3RNdcChQcTwrJ0DmBIJ
         GZAfnITImEcz6k1BNjdebhJKD+m0YzlZOA6HiS0LLXci/p1wZtQA1n3469zgWLc5hQ4M
         9Kk2fTVUbQXNq7zkzyy14CD6VScME5WsovXw7ZxeoieVt5S7LfRY3yzSjn7RADvUT6EV
         Yfvg==
X-Forwarded-Encrypted: i=1; AL+hErH+zAr+HnX/TzAfvGyxZ3sBEbzcEfd3nm5cusC65lJ7NtXx/xTVYE7pC/z8w6/QUFBBHs2ku2hdg3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbCvjUdzqGQHioeJJZPXGZ2n+MvOaBG1/4UjAaBJKXiWlDm1Kn
	zW3svfYkrkLSVlORe68cHlNg5XlPU0EoDWBM/S+onuATJK7d0PshaUkK
X-Gm-Gg: AZFdTZdaUAQcQg5utW4064vX3G3IhgI3wv0jyzsHcwImnkOn1hJKwMIQ95+StLM9B6t
	384Oc9E/MIdkU+c60+G/qYMHgIUtYAcZxYY18fB5CSbVcrPdc30J1bR9l1zcvCZ6tD/M1fnsowD
	zVEiAZ15IZvCo4uTPD7dfBnUjoq4BSZEA0mYode30M78Y5pkkjQ6fEwU8XHsqsqD0Soo7vGikiB
	EwyQK7VIKj7JHR+naO238qUHlwnYoTApWWG9iyvNBuo2y4LiU7XISzfN93Q19qkS1vO9OhokZFJ
	5xeJaJv2rG9XhVScMxkfIxsk8tTimzRL2pfT2ZPr0XWA4ONWvstvEAFOzwq9Jd+2/vXPPVXmJEV
	GbfzAzzOXW8hd3KB5UcudbakJ7QNhyiHKeatdafbDjy6KAe9qL1ITAZNnygS5iS0e6RG5ke5QCb
	oEv0PyKXGNrOJAZEJTaWmu6O/HiTgv7wUPtxJNiaZnxFNpSbcGURVnG4UOvxQoWlTeMha+dpHbz
	U/TVxDamrbuTgYBlbxx2M7PmLAI5f/0h8Pg3lDfPW3dxO2aEhmlOeyYa1XEmqwzLsBb/SgxZtYk
	UcWMAy8m4NTDC7sY5/R/ZZaca4xVJAqi31OktNSwGfJz2kO6e352HLcT2Vlegql0mv6FHH/T8W8
	4CdJ4NOdtsC1Gqu8ieFBh
X-Received: by 2002:a05:6000:18a4:b0:48f:bcbf:26fc with SMTP id ffacd0b85a97d-4d1ecced498mr15892358f8f.53.1796571775580;
        Sun, 06 Dec 2026 07:42:55 -0800 (PST)
Received: from ?IPV6:2a0d:e487:419d:c934:db1f:58a0:980:8f76? ([2a0d:e487:419d:c934:db1f:58a0:980:8f76])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm18256768f8f.52.2026.12.06.07.42.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 07:42:55 -0800 (PST)
Message-ID: <4af6f568-77b5-4c6d-9189-c20871bcaf58@gmail.com>
Date: Sun, 6 Dec 2026 16:42:52 +0100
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
To: libc-coord@lists.openwall.com, =?UTF-8?Q?Andr=C3=A9_Almeida?=
 <andrealmeid@igalia.com>, Ingo Molnar <mingo@redhat.com>,
 Peter Zijlstra <peterz@infradead.org>, Darren Hart <dvhart@infradead.org>,
 Davidlohr Bueso <dave@stgolabs.net>, Arnd Bergmann <arnd@arndb.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Waiman Long <longman@redhat.com>, Ryan Houdek <Sonicadvance1@gmail.com>,
 Florian Weimer <fweimer@redhat.com>, Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-api@vger.kernel.org, kernel-dev@igalia.com
References: <20261204-tonyk-robust_futex-v9-0-743d68d488b5@igalia.com>
 <20261204-tonyk-robust_futex-v9-4-743d68d488b5@igalia.com>
Content-Language: en-US
From: Gabriel Ravier <gabravier@gmail.com>
In-Reply-To: <20261204-tonyk-robust_futex-v9-4-743d68d488b5@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/4/26 5:15 PM, André Almeida wrote:
> Add a new field robust_lists to struct futex_sched_data. This field stores
> a pointer to an array of robust list head pointers, to support multi-lists
> per task.
> 
> Create futex_get_robust_lists() to get the robust_lists pointer. If the
> list is not yet allocated, try to allocate it. The caller is responsible
> for checking if the allocation failed and if it's a NULL pointer.
> Allocation is race free giving that this is a per-task data, allocated from

given that :)

> syscall context.
> 
> futex_sched_data::robust_lists has two reserved indexes:
> `FUTEX_ROBUST_LIST2_NATIVE_IDX` to store the robust list head pointer for
> the current syscall set_robust_list() and `FUTEX_ROBUST_LIST2_COMPAT_IDX`
> for the compat entry point head pointer. Those elements will be used to
> replace futex_sched_data::{robust_list, robust_list32}.
> 
> futex_sched_data::robust_lists will be freed in a following commit.
> 
> Signed-off-by: André Almeida <andrealmeid@igalia.com>
> ---
>   include/linux/futex.h       |  1 +
>   include/linux/futex_types.h |  2 ++
>   kernel/futex/core.c         | 12 ++++++++++++
>   kernel/futex/futex.h        |  8 ++++++++
>   4 files changed, 23 insertions(+)
> 
> [...]
> 
> diff --git a/kernel/futex/core.c b/kernel/futex/core.c
> index bcfa59168911..dc5b6379060e 100644
> --- a/kernel/futex/core.c
> +++ b/kernel/futex/core.c
> @@ -1124,6 +1124,18 @@ static int handle_futex_death(u32 __user *uaddr, struct task_struct *curr,
>   	return 0;
>   }
>   
> +uintptr_t *futex_get_robust_lists(void)
> +{
> +	uintptr_t *rl = current->futex.robust_lists;
> +
> +	if (!rl) {
> +		rl = kcalloc(FUTEX_ROBUST_LIST2_MAX_IDX, sizeof(*rl), GFP_KERNEL);
> +		current->futex.robust_lists = rl;

Weak-ordering architectures like AArch64 or POWER (from another CPU's 
get_robust_list, starting on patch 6) can see this pointer before the 
zeroing stores, so thus can leak the stale heap contents (from before 
kcalloc's stores) straight to userspace.


> +	}
> +
> +	return rl;
> +}
> +
>   /*
>    * Fetch a robust-list pointer. Bit 0 signals PI futexes:
>    */
> 
> [...]
