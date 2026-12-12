Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797108089;
	b=yX9KzhrpZI4OwNPF6qK2pQVvW4i6QicDJVAglar0zjru4UyJfdtP0TDeoUs0JCsA1NQ8
	 VAtdzNERwgr0oocAXDQhP//07NVmXtl6G5fxsO8Ag6qxaWvmXonMp6rJNzFtA0PecHWoE
	 p7tqWckCjD16vIUW29rP1J/Fup36+DTcb80EmDsnm96vLaJPcUnOpDZ90lSVAP+R8eN4i
	 TuArRNWeHJRhdvWgSACjJglWBsVRnUQsvD66Su4Hrc8W+MLV4Yvprm7hOxOF20aFOQbKP
	 J/kKVAvRAXu7/bqlRuWce3Y/gu8+KLt4MPRsV2+dFe2ZHO+asCg6dZYg5qkPXwle1fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6OV8KKEJXAUskN4J8gSBtoZyOatBRaIdNNIZOV8Kdv8=;
	b=CxsvNIaxze25yHDhemUhJ71Dt1PS1Xy6KbN3VGDK6hezCj42VZqtfswLiYmDqzuLToEN
	 9eWutZhd+kh7N6RXHwTH0r8WIasyfKGuCg61iTpM3PNWv10m90FF4Hb0NIFrDRytqLg55
	 3EGv1yBBBGiHn9jt7RegksPwF0sbCkCfqFhD1Yimhi4UDibZ8alP9I74zWwUZq/rwWRXq
	 CI7vH7oNIc9IXab+U/ATbi9oPdvufzPqAV4LYwpgs9JqTJ9jNrbgr9/cRGg83oOkhIerd
	 uvSvBKduRXSHWQwW4saVenkFt+zs9bEAMKSJ0IJd6Pzf09RWStw8DM1KLDxOKf6uLXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POVclECD;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE1D606A336
	for <linux-api@vger.kernel.org>; Sat, 12 Dec 2026 20:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE1D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POVclECD
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1088008f8f.2
        for <linux-api@vger.kernel.org>; Sat, 12 Dec 2026 12:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797108087; x=1797712887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6OV8KKEJXAUskN4J8gSBtoZyOatBRaIdNNIZOV8Kdv8=;
        b=POVclECDu2E1frhVwNwnipNlle5McY5YiK8xq7brXfLXXkQvTQNwi4+eEtjH8BPR0C
         8b/+Neyv3pF3c7ZZAFd1nLY/UDbv7gWNErnJapa04SmofxSfIs/odW4aLSIrQKK2/JF5
         WuDLfjBSk4Q0z5EKFcYmcyvS+v9buiu8vOaqVlJG7M4fG0OOYhTY5j5iYv83leoMTynG
         NJQlZthUkUIyRi60wMFV3G9oQTSmmo44KXsWWGDZrXXjU/q5nNpR4QinHwN865LWqFzA
         f6dzXOjeTNAGLqbsi0eNZRojpILPZIgmBwdCZX/2vrSiBn6pkw8w+Y5ZKCuJf9ZW0OJv
         oUyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797108087; x=1797712887;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6OV8KKEJXAUskN4J8gSBtoZyOatBRaIdNNIZOV8Kdv8=;
        b=TwIa27GcgYVyBmIU1Q4UuS0O5eQftZRRf1Cb4ibFh82Ww2425lFTBIBfoIJ27gTujn
         PP9mrbRMtrpd4mGQvl3yVy22k8H40YdyK6ACdivZOh37otoJ9TnfqO8gZ/zrvCe1LrAS
         9FE5uBkEBm3e0j9YuYOa/ZwRATJ4gvRTsLkeVrV3NqpdL26emJ8PoqyU91janEs2OtHU
         mkQiU7uyTYHgHreZk0WTCaK+HxwS/E2qiHYqBqSk5t51vIZEmd4LDclv0BWkYGEH+bgt
         XLXuSBvcYAfvqZNHLR5GALHN8gH+49uLhaMLkS3PuDAbJfP7nZRXXRo/qF/oR4S7aMdq
         NANQ==
X-Forwarded-Encrypted: i=1; AL+hErGhpdxbK1JAkGqfRXvT2+1NyEnjRCVXzmaACtqyHkmsCpuQo3YbU+nDVqP2XkVX/C6A2NSFt3Eqf1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDjcEO/ryKtDHI9zVWYFnyv6KiGLsrcNkv8tSlJfw5ZPxWsBAC
	qIO9HknpcH0S+Dv4ow20ZX6H0Qk2idVDPWf7c2pE7CZxWikocJNzzork
X-Gm-Gg: AZFdTZehfeb4yI2R0KysqarhPQzSpg7BhJwp9yMaNkavd+8+CUdk3ki2X0q/zi5W13h
	vdM/hCbu7om92HFDMVC1a2MFW4SLulgJS2adxkIuBZbsGWBMc0nF9LBBWO6Zw8mW/r0N+Yoln0N
	vLj8Y2jh68h9W3AgBCY2/e0/7vNW5H1yVhHtyDNjWRL01aJfir7gwEDX/INgMp8n6woA6wVEe9Y
	opwDlXuJJ5dvos2n11pFLGUptkSwqBBczH2488if8+y4RQDtyQ2yQ3LhIoD0sPDQE5wgCWPdW+3
	EtY92J7EijGfsTcTmIjAhIzYN59i3tWECe47ARnAMcqUrN3dFY4vmuL65C/Yq+uCnytI/EPBLf+
	bKXWqQnvRapQ+E9dH2tvmweBIYaJfy0vzJWOo5xfufnvCyKSq/giTTpe32/ZmUzvg2Awwzq5Sa1
	9+dJijhvz4jpGOyIaYXIGnpCwKEeglNZLPfE8NgZrEGTUz9+x+JdAknH74nGHPJrC3oZGKH+P2x
	pkWrWkYUuqFKYwtycxsdTyqUtmfpy5N5X/ujleI6y9kUsi0BHQ5+B2MImQCJ13b0Ny1qcuOXsEr
	oy/eTBG3biIdRfbrJ6jyezkO1O2xF026x5vhvM/QwD6ff2mpZR3G73wN7VLf2LtiORKGGgi54tH
	8F7k=
X-Received: by 2002:a05:6000:2489:b0:4a5:a777:b5df with SMTP id ffacd0b85a97d-4e5525d0677mr2929720f8f.0.1797108087159;
        Sat, 12 Dec 2026 12:41:27 -0800 (PST)
Received: from ?IPV6:2a0d:e487:41cf:3cea:5aaa:2ef9:7aaf:a79f? ([2a0d:e487:41cf:3cea:5aaa:2ef9:7aaf:a79f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61b8ca2a4sm520114f8f.25.2026.12.12.12.41.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 12:41:26 -0800 (PST)
Message-ID: <ee08837a-a1dd-444e-99a2-2766faea7b15@gmail.com>
Date: Sat, 12 Dec 2026 21:41:24 +0100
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
Subject: Re: [PATCH v10 11/14] futex: Wire up set_robust_list2 syscall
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
 <20261211-tonyk-robust_futex-v10-11-b67ace9ff926@igalia.com>
Content-Language: en-US
From: Gabriel Ravier <gabravier@gmail.com>
In-Reply-To: <20261211-tonyk-robust_futex-v10-11-b67ace9ff926@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/11/26 1:28 PM, André Almeida wrote:
> Wire up the new set_robust_list2 syscall in all available architectures.
> 
> Signed-off-by: André Almeida <andrealmeid@igalia.com>
> ---
>   arch/alpha/kernel/syscalls/syscall.tbl      | 1 +
>   arch/arm/tools/syscall.tbl                  | 1 +
>   arch/m68k/kernel/syscalls/syscall.tbl       | 1 +
>   arch/microblaze/kernel/syscalls/syscall.tbl | 1 +
>   arch/mips/kernel/syscalls/syscall_n32.tbl   | 1 +
>   arch/mips/kernel/syscalls/syscall_n64.tbl   | 1 +
>   arch/mips/kernel/syscalls/syscall_o32.tbl   | 1 +
>   arch/parisc/kernel/syscalls/syscall.tbl     | 1 +
>   arch/powerpc/kernel/syscalls/syscall.tbl    | 1 +
>   arch/s390/kernel/syscalls/syscall.tbl       | 1 +
>   arch/sh/kernel/syscalls/syscall.tbl         | 1 +
>   arch/sparc/kernel/syscalls/syscall.tbl      | 1 +
>   arch/x86/entry/syscalls/syscall_32.tbl      | 1 +
>   arch/x86/entry/syscalls/syscall_64.tbl      | 1 +
>   arch/xtensa/kernel/syscalls/syscall.tbl     | 1 +
>   include/uapi/asm-generic/unistd.h           | 5 ++++-
>   scripts/syscall.tbl                         | 1 +
>   17 files changed, 20 insertions(+), 1 deletion(-)

Shouldn't arch/arm64/tools/syscall_32.tbl get an entry too?

> 
> [...]

