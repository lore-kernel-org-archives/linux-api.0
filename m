Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107949;
	b=zL9C0hDWdLynxqT1Q5IPeeiA8XjYwz6YUylxvb4X9TDowoYoPQ7Sos9h/cHUFSWbH36b
	 VKk/NwrWivCFLD1qZF+CVyGpElJ0rCI8/+G6fO07u+nSjaBOl2YgrkhNX7+/YaX7mpu6s
	 YECN2rZA1VZQoMe7bPLlEea1Le2CWFRaiKl+WY2uhY2MgnD8RQquWgddYsJsVw9ut/7Jb
	 lhcZmGaVcodGe4Xt5r7KthJIrl5btb/g/NRyCAKbYKyXufDhIqTiL+ya0RBeU7vpopdP2
	 gOy8UQjFvWuI9kTUyPNfOrGKWO9QIUQ3mSeWpZH4bGjKi/ZFh7BlLjadKGfy3A+NZnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rQhHprD3BDs/8VNTlybbyQTGxQoz3MJEMFHw32Bd6GU=;
	b=e3jeZqatXfnxtfE2uE1f8ZMzHXGMulT9qwaisabhs4JQxvbJbrfG4yU32j+DMs4lKkNt
	 tYdkzizUdpftHhDtjhHSgUp7If9oA/SWXpbiwhwRBoCcK63sZ6OW8g3EV3IcucdRRFKmK
	 tBz1tjPhYPAC7cwFBj9pfdbKehfbppottPKOmIzL5i3LqQnEXQN8oV6Fb9Niot0Hi1H8j
	 MxMOaVIhsSIlmeJNm+WL5cKwQr39bAHUt7o96rPOIjDB3KVoRtHI1allLA0V0ZvedpMed
	 8fre7k2aVUCFzyS0B7pE7qYKymnODXBJ5DnMzNnmwuokqpXumwctCoIz4oYxsfLpZVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCppa3Rf;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D669606A327
	for <linux-api@vger.kernel.org>; Sat, 12 Dec 2026 20:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D669606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCppa3Rf
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1291580f8f.0
        for <linux-api@vger.kernel.org>; Sat, 12 Dec 2026 12:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797107947; x=1797712747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rQhHprD3BDs/8VNTlybbyQTGxQoz3MJEMFHw32Bd6GU=;
        b=vCppa3Rfsi1XZn5vH/SRCG0Dkd1GQ9NnReUbbWH0eQfyQHYrIyrbHK8v6eEM/Q0a7k
         VUx/9+ZGIhvKo+VBlh/jo41aKTy+gkmMCWammp7b495e8qR4afaOh9uLCVlldZa8mo8e
         6SoLmQY0ORsZRDUKMgqr4DY+2MZTgb1fckRRQHNCSCbf5MdzeERPGR63FKMxryghQhO4
         5MRwdpZGRIeJEZMPTC+w1LZnvRkNCE5A+PQ0Ng0Uzmy+S1YBWUX9Jqr3MJGDTdV0O8Wj
         GBpDSo+oHUbm/wjBLFHxH7jnmgWTvwaxNDQnvWL18HGvZ3FmYBdnvj0eed/oWicKxG5q
         brzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797107947; x=1797712747;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rQhHprD3BDs/8VNTlybbyQTGxQoz3MJEMFHw32Bd6GU=;
        b=OSNSYmgg9QQPMznF5vDT7fhZMHWzV+9m/K8aCPc9aHda6PVBKRKt637B6yH9dLR33A
         EWiNjo+5ZOb0OQ2vAHt5xU1Ep3db6+/JspsXl/6HEQ53jNgcSnhg5iaQ9omOqJNvS070
         cCunYWN5zt9LxGrMNr2MtTjuPDGR1+UaO17EHgP4j94OMK4o1aaLy0aetRO5QPveT9go
         n5iVtSKex7dM3w8/KZ7ck3psm8zoG62gUY3rdhaC56PXGLJE1tPVXTg1Q43lKRnXvieJ
         gP+OYouzvhGrG2K2IxdSn9vHso4Lh1xmEabYPHI/ZZcE9o36olJooOcldJvWuHCVEyWG
         3ayQ==
X-Forwarded-Encrypted: i=1; AL+hErEU0neBlNO0OWEzsKvhtPfszNBYdLaGxW0X3KXMhsNXfOas6+Pjw6dzeOmmypTNgHzIjLm229OYc/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNLT+izXgEz7DdC7ZcEYXAgFdnZLnwb0aNk2BTS7TW6dL7eZ3X
	yL80Wb1SHNrNlxOe7Vm7VrtX6BV+5OzYnu7qYGKyVQkUYAxQ6sygTCej
X-Gm-Gg: AZFdTZfHFhscpALZJTTW1HfBLA012pOvK/VYw7f8Q3Qvbr8xfzbtEku1ZHcsWk3ImvZ
	NCHjkvJ1BpDLBKiBDSLocAjR3JgXsOkgPQUqXXBUCajkEmwn27LHaRZiQI5UWniU+n16HrxuTPK
	Kt9wwLhKPB6xyaKKi6ueX7TzY6U2tVaYgsgIbnS9WySt/mu1l2oPe2XlPy28/FrrJlknz4IJ4Aa
	XXivg1+XM54/gQJ6QcYrMdzVk+PG5m3Hcq0rBh8kD3vAOls5vANaaCgJk6HFTTlFDVowP9epqCP
	viNf/YFDxTlgXVnvjZyffNyqD+JnLFWYmkyUz4pkPR79KU55HrVGtuf1+Ns3725UP6X25sKTYmd
	liEo54I9cTx/E11b/T9CwPIRNW+9t6le67EG0+TA1MunUETP8dhprq6Shvd+C5f/kZbg1aYWprv
	+VEXinVpawLzMJyc64WOXZm8xtmx8n6OhocZZeY8F77O7OIrE2wR+JYVHAleReTJ/mZPXXUqzW/
	5e8JvQsRozS4lzaRl/2Vubsjqa6ggm/5va7dUJZtMtbDtOLOi08zj+jXKU/bwYTMatmYIQMCsw1
	AbfUsn/7VT4OQr8aLBAo2ad/wmLsq1IpvuCYJiwQLEsQfb05fEvbOnf51Bjbt3zbHpIInLK10vZ
	sMCI=
X-Received: by 2002:a05:6000:2c05:b0:4bf:2f54:9818 with SMTP id ffacd0b85a97d-4e558613f58mr3002703f8f.34.1797107946696;
        Sat, 12 Dec 2026 12:39:06 -0800 (PST)
Received: from ?IPV6:2a0d:e487:41cf:3cea:5aaa:2ef9:7aaf:a79f? ([2a0d:e487:41cf:3cea:5aaa:2ef9:7aaf:a79f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61b8ca232sm496762f8f.27.2026.12.12.12.39.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 12:39:06 -0800 (PST)
Message-ID: <34b69462-9c71-4c7b-96c6-e975b2faa2ae@gmail.com>
Date: Sat, 12 Dec 2026 21:39:01 +0100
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
Subject: Re: [PATCH v10 02/14] futex: Make exit_robust_list32()
 unconditionally available for 64-bit kernels
To: =?UTF-8?Q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>,
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Darren Hart <dvhart@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>,
 Arnd Bergmann <arnd@arndb.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Waiman Long <longman@redhat.com>, Ryan Houdek <Sonicadvance1@gmail.com>,
 Florian Weimer <fweimer@redhat.com>, Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-api@vger.kernel.org, kernel-dev@igalia.com,
 libc-coord@lists.openwall.com
References: <20261211-tonyk-robust_futex-v10-0-b67ace9ff926@igalia.com>
 <20261211-tonyk-robust_futex-v10-2-b67ace9ff926@igalia.com>
Content-Language: en-US
From: Gabriel Ravier <gabravier@gmail.com>
In-Reply-To: <20261211-tonyk-robust_futex-v10-2-b67ace9ff926@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/11/26 1:27 PM, André Almeida wrote:
> The new syscall set_robust_list2() needs to handle both 64-bit and
> 32-bit robust lists, but not every 64-bit platform have compat entry
> points. Make exit_robust_list32() unconditionally available for 64-bit
> kernels regardless of having a compat configuration.
> 
> Signed-off-by: André Almeida <andrealmeid@igalia.com>
> ---
>   include/linux/futex_types.h | 2 +-
>   kernel/futex/core.c         | 6 ++++--
>   2 files changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/include/linux/futex_types.h b/include/linux/futex_types.h
> index f58616d7e20b..c2fff39d4072 100644
> --- a/include/linux/futex_types.h
> +++ b/include/linux/futex_types.h
> @@ -21,7 +21,7 @@ struct robust_list_head;
>    */
>   struct futex_sched_data {
>   	struct robust_list_head __user		*robust_list;
> -#ifdef CONFIG_COMPAT
> +#ifdef CONFIG_64BIT
>   	struct robust_list_head32 __user *robust_list32;
>   #endif
>   	struct list_head			pi_state_list;
> diff --git a/kernel/futex/core.c b/kernel/futex/core.c
> index 05eb4155ca18..077c9d302e7b 100644
> --- a/kernel/futex/core.c
> +++ b/kernel/futex/core.c
> @@ -1230,7 +1230,7 @@ static bool robust_list_clear_pending(unsigned long __user *pop)
>   	return false;
>   }
>   
> -#ifdef CONFIG_COMPAT
> +#ifdef CONFIG_64BIT
>   static void __user *futex_uaddr(struct robust_list __user *entry,
>   				s32 futex_offset)
>   {
> @@ -1341,6 +1341,8 @@ static bool robust_list_clear_pending32(u32 __user *pop)
>   	return false;
>   }
>   #else
> +static void exit_robust_list32(struct task_struct *curr,
> +			       struct robust_list_head32 __user *head) {}

Breaks i386 CONFIG_WERROR=y build because the function is not used 
(patch 2, 3 and 4 fail, 5 and onwards succeeds).

>   static bool robust_list_clear_pending32(u32 __user *pop_addr) { return false; }
>   #endif
>   
> @@ -1472,7 +1474,7 @@ static void futex_cleanup(struct task_struct *tsk)
>   		tsk->futex.robust_list = NULL;
>   	}
>   
> -#ifdef CONFIG_COMPAT
> +#ifdef CONFIG_64BIT
>   	if (unlikely(tsk->futex.robust_list32)) {
>   		exit_robust_list32(tsk);
>   		tsk->futex.robust_list32 = NULL;
> 

