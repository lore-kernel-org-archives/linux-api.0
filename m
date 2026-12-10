Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930638;
	b=dL3OwZoUSkbqi5DlC7AcK5HVDHTDa9/Wp5ueBrf3McNiMhIFeKr9Ziutl3Bps7ew1Zrn
	 paOuvGr8XOsAf0/fJYE/iLsg8l8+me8o9f2xqzrhIYORnfUK7W+kHzP2huibbu4848mNd
	 LC/r6VUqeDXpWIKxOg4wrIEfCaCYxDGySFRuLsKMlDi2J8HsIwx2Mc9dGDPW/igCIjD8G
	 N920BeXso/EP6gn60hSa2Qg04Z10XxR9jMoL67IL3Sx4gJERJurBeuk08rUQKaOtAzzpE
	 lK53aVSSIXEOXggB1eNSyQaZ+Dwp5UAGpReuaXttK6SshPFyl49kpfe8E5U7XnCgmBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1xUNr3YA5kkxq8wBqH/E5+c3fNzLktFTeyGQdmPyvmg=;
	b=GPtXEtfi+Dlf5iwYgjND44Ybu5yNL7KkLMiU31wcWEAv9HfIrBPZYF2/No+ees+7+jqM
	 wfgZsZS85ysIlGDXw8MoxYGTL1d4myW12CCGzWqRYhDRTPtxKAnHbk1qh7whuI5TDJ6Uk
	 OPSKyhJ7vhIyoX3roWqNDBrtJTgMhMTBHlAwb1qACErNFWJiCRYhsTOgc/qYljcICX0XU
	 MwRSIRYVQfcB9RpmzNG2kaA+vbwISnUBSRMikomQv6l5q3TLDDQCMgyXJcHUDzg0zwCRT
	 X0AjofaYu0y75f3VrpSV5EfjzNsiDh1iJu7DnfcF8/l3ZC44qFCEuOjj2gtXxwqk6IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HlxDcbfO;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F04BE606A325
	for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 19:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F04BE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HlxDcbfO
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so7585ad.1
        for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 11:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796930637; x=1797535437; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1xUNr3YA5kkxq8wBqH/E5+c3fNzLktFTeyGQdmPyvmg=;
        b=HlxDcbfOQIl03ETK8/AR3CulJTuYdNAhSvZqoiI6f7X+BD8lOy19ybfk2jlDg7Hn+p
         ksPpv6jaOVDJjmxVbTrORU14caLLnpxnJ50kxlThBOPtG/ENilEp/hHUgnTV8d9QZNyy
         yRXn/Zvx5pz1N2sr68zokA0hkhGF7raop2JRkd5v8b2+qrsg8AF834kUh0y6vmD2Tfke
         cXU+Lmuzcqw8fFImigs8SQL9sh/Tnc6eHqWC+2Xb9Ym5SFbh+5lOgvuoQ6LpOcC5VGUZ
         UcwUF3al9KpagiJ0y+CZ9eJ8RBlm9cVZwIiA7BJe250TDyMVN1baYs5AUi/qYF1VKT6E
         g/7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930637; x=1797535437;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1xUNr3YA5kkxq8wBqH/E5+c3fNzLktFTeyGQdmPyvmg=;
        b=likDn/H5oj3sbegYCymzMrtoBBbWttpsxZtBLKUGslFNSDUfn3CESBM+iuOp/RdF1Z
         dcDmTOaXl2uJcexxrwzuBTt/3crSdV91UctKh/DnL7QWKtjd80ydDbdrcpVEoHaiJMi+
         vsexbd8Qt5ZYLt/6k8te9t8UN7TQwBARZzu59P9Va8mecNWdivLnTlaxJDW0jhbwsXQg
         KgUWZkENPVXV6/v8folyfYocpPRVm1JXrZdrsQD8g19Mq8BgOv0cnqvxTMsyo16BOG9+
         D5K2V6wcLp/RMaLvYfRryup82QN56lEqv4Zx4VlJiMg/FZBwdbBjA9L1DvywubO4SAle
         6McA==
X-Forwarded-Encrypted: i=1; AL+hErFj+3658IR+fUum0S2YTpETIXnfbFQxZ4b/eSoECNXzCCc9JlxuxJ+5EKS4zp4b95EFdI2S3NgUP1g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzNgF7ZLDb/jXU9uUOZ/pVikuI+cljUziV52o/AHPfRB+SAo+x
	pMJOSkcFWTFZkTmnDH1By+fUp3ejj+kWfiXDLlrHStIMFO7NcUzRJ/DsDTTuUjyOZQ==
X-Gm-Gg: AZFdTZfIA9NKDW4+R1QCMhP8k6FoDe6g0MBPT8iBxd1cVKGwu0IFyd7e9Ti2jk+uF6O
	k1b9wqYKiymO0AU4VtpCmAY6/0vVmPePfe2eSCbrMKnlDYbWNkbu/rTuWji0KPgjQB+XY5qKtoH
	gB5GrOZ5uzZxk0Q1qD/6rXgxsyD8RCVx/AxRDNQBrm6civxncsYdVmujUQAHajxGUBtCQUvrPRT
	TEFFcBLSoImQvzHz4IzL9YVN0jvR5CCWDHC4iZkzp0y+/OI9Ojrki+5/LaXWM337C+BHr2i8SXI
	Zt1okC4Vm/um6dMGmDj07N0q+hjSkmJE4IZyim5vHHqwzLq8dzC7DF7B29ffuLIvN/DRuUYY6UE
	DhvgzPQXxf92r/+bnMBwYZaRtBBzR17eG391r13JVL8DQ3ttISzN3XL03GM9bslWBovXESAPOZT
	9tjWaqFAvRF5RMdC0FBVsi06gIcdwWLx3Cm4w8C6qAd5Ygyr2VneQhEiCryTeLPniALT1pSgDOq
	iNBK60I+EnJ9DRyprKs7QZEH8Pputmv2CdUqo+mbvM+fB6kO8OLmB6ffRJRMvvx7jQTzvedt4Yp
	mo7h+eNZXcsXEno7VdDBaVlG8gJqKKGKbwXKFbtfhTz9/UpLcPjLJ+HzYxxov9satYZEMvHJuAP
	tsoMb0rNx7j2zm9By8GEes1e2kiZhNSZvLkqifk4jXuVF9vmSCpzPMgtyYX5qRln/Z365mzayY4
	sTrJQzcNzjJ5/CF2uryoo7xKeb3BnfErGGMbSvPz2ZsiKrQ3wCZrkhF2oHKKLawDZL61gbKwaVj
	Eqrx7XM6IBTyz2y8A==
X-Received: by 2002:a17:903:2410:b0:2f1:b8a0:2238 with SMTP id d9443c01a7336-2f45bd0e838mr3426095ad.36.1796930636905;
        Thu, 10 Dec 2026 11:23:56 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b9382a6bsm338291a91.2.2026.12.10.11.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:23:56 -0800 (PST)
Date: Thu, 10 Dec 2026 19:23:51 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Nicholas Giunta <grahalt@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	Miguel Ojeda <ojeda@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Lyude Paul <lyude@redhat.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-api@vger.kernel.org
Subject: Re: [PATCH 0/4] rust_binder: add support for idle thread timeout
Message-ID: <axr8R-G6JCn_eRkg@google.com>
References: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>

On Fri, Dec 04, 2026 at 12:32:45AM +0000, Nicholas Giunta wrote:
> This series adds opt-in per-process idle thread timeout support to the
> Rust Binder driver using the existing BINDER_SET_IDLE_TIMEOUT ioctl and
> BR_FINISHED return command, along with kselftest coverage in
> binderfs_test.
> 
> Today, extra binder looper threads spawned via BR_SPAWN_LOOPER remain
> blocked waiting for work indefinitely even after bursts of IPC traffic
> subside, preventing userspace from terminating idle threads and
> reclaiming their resources. With Android's libbinder default of 15 max
> threads, this can leave up to 15 extra threads per process parked in the
> binder driver.
> 
> With this series, a process can opt into idle thread spin-down by
> configuring a millisecond timeout via BINDER_SET_IDLE_TIMEOUT (defaulting
> to disabled, Delta::ZERO). Only registered looper threads spawned via
> BR_SPAWN_LOOPER are eligible to time out; main threads registered with
> BC_ENTER_LOOPER and polling threads remain exempt. To keep at least one
> ready thread warm for incoming work, a thread whose timeout expires while
> it is the sole entry in ready_threads defers its timeout until either a
> peer joins ready_threads (waking it via notify_if_deferred_timeout() so
> it exits with BR_FINISHED, unless timeout was disabled at runtime) or
> incoming work arrives (waking it via push_work_inner() to deliver the
> transaction instead). On timeout returns, BR_SPAWN_LOOPER is suppressed,
> and Process::remove_thread() decrements started_thread_count on
> BINDER_THREAD_EXIT so threads can be respawned when demand returns.
> 
> Series overview:
>   1. rust: sync: condvar: add wait_interruptible_freezable_timeout()
>      Adds a freezable interruptible condvar wait with timeout so Rust
>      Binder threads can time out while still allowing process freeze.
>   2. rust_binder: add support for thread timeout
>      Implements BINDER_SET_IDLE_TIMEOUT, BR_FINISHED spin-down,
>      sole-ready-thread timeout deferral, started_thread_count accounting
>      on BC_REGISTER_LOOPER / BINDER_THREAD_EXIT, and UAPI docs in
>      include/uapi/linux/android/binder.h.
>   3. selftests/binderfs: extract shared namespace and mount helpers
>      Factors out duplicated userns, binderfs mount/unmount, and
>      binder-control device allocation helpers across existing tests.
>   4. selftests/binderfs: add idle timeout tests
>      Adds FIXTURE(binderfs_idle) tests covering default-disabled
>      behavior, ioctl validation and runtime reset, spin-down/respawn
>      cycles, BC_ENTER_LOOPER immunity, and sole-ready-thread retention
>      (with automatic SKIP on kernels without idle timeout support).

BTW, I'm not sure if this has been discussed but do we need an
/dev/binderfs/features/idle_timeout entry for userspace to determine if
the feature is present on the kernel? Or simply failing
BINDER_SET_IDLE_TIMEOUT ioctl would be enough?

--
Carlos Llamas
