Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929908;
	b=qJjTB7Bm/WeXYo90yd6Fq5f9yPsSnstgVqm9HpMDoOGiEjB7+NuSCmVb88irosOtePpA
	 827J6/O2yhSdo9vUdpUcTd9S+RsxxFQgeIPqNsJcWZ1Bz/mQmB+V+Uh/DH1u2jci+0bvE
	 EOLGFkZseFpwr24fLAO4FuFr6pDy+kHtClLEFv3ujYXSpImtsa6vhk9g6wZkVcH9XobW5
	 AECkl5bUCthbT0BqLtkH/Pq/WYert477+jhbSghBuyA+BZniVKDGPNL8XIEZjy+EXEU7r
	 C3/N5CFHqXEf/ut6fMIo7phRRhBtmqPI2hNsSRyW/J0rP4Cg6sdFltYCrGNpA7uYvog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=e83eectt2zxqw4bHGLkp9ryugDQ0Bp6TaBrlx+3g46Y=;
	b=5dyJd7vy3+99X6KEOky++Icu5PKj5qqCnZNTeOT6IMzCjm9RhMNFWOiVkU6hmYcBfPO4
	 K9Bfks+lyxcmeUV0S4teOH24TApnNGVdysI2miINWLZZezZ9cfpdtPIJpcaz/plxfiUAr
	 5Ht4Zo4J/wlnOoglf5t8MF9I8TuBA6LJcxPe06XX3AKFwXxfuM+7romeJ2E+KWd/QqSgP
	 yEXfjzi6kJ6+UZmhfA+6t4RpAQHNs/pb1c+StPcweHl1uZVf7t6eQLvYy/hdoNyuTxGU3
	 oRpitVfg0zZvZhY9YljMCRjQtw2scyORdRNxVM1QCm0OZdTrwzRVPE4qyB3airomsAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X6lQMdZy;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF05606A31D
	for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 19:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X6lQMdZy
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f048bc09d7so7655ad.0
        for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 11:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796929907; x=1797534707; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e83eectt2zxqw4bHGLkp9ryugDQ0Bp6TaBrlx+3g46Y=;
        b=X6lQMdZyhQioNqJ4UZ8JkZ2koVvjlLkSmhXSRB4xWjeTuDtmD5EmoRQQZDNN3YwXnX
         8XgDAj9t/u1U+ioQkvZawb/8xZolw2NVKh7oaIHeXjCrnkTkVjIokOmh4/46e9Wje9uo
         cLLPFQrVqphAEUpbK6o5YZoOGrTnVnh/LNLe9DJDskK2ELtqybnnUNqRvgJoKEKPOrS3
         Nh4rRu7y4mjtzAToY5DoKSDXwnq+bAq57zYD5atT4lkjmr4rgxMVIDPzvwRJym0tvVC8
         dClWEVXGQgQUnPzee8IOeceXgGTN4ywNRBifEBbRe8van+tFZygw97u2k5PuXvWhCT4A
         O9aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929907; x=1797534707;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e83eectt2zxqw4bHGLkp9ryugDQ0Bp6TaBrlx+3g46Y=;
        b=dYwkmAR6n2SJP58uGFk1keFZitg/iuCsGaO3Vohl5Yy2SSOUwmVhBBLQhOf11PR8z7
         zUxhTZLkvGdNyGDeA15b0VfBNvfZODTKZtnfzztNH26HhrJ6p9ItPM/FJigQo+IafQlw
         QGOX+PQTwekuWkGQk4X47ss04eMa7hOoSRU3PeAiRqahKgSPeYQZFvTF6JjQxji2Evt+
         t8/MTl4F6x8nZuciUcmboj/FYkXdNhcRyZNUY+g9hkNUQrISWqB8GkvLlVrC7AheVUD2
         3Nn6deHQX1BGRow2J3ARE9S8BFwb4yp1EFA+ejzlmcSbuUNWiDJdp9BDNChTg5ojYfSF
         6Raw==
X-Forwarded-Encrypted: i=1; AL+hErHZ3g7PT53RrtdI6QyXbcFqGAZoWz5z0hiE25ivuTiWsrHeAnIM4t9cAytQfhvEFuueo6zOBwc8lQ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEvKu4V9QvKU5Y3cy950iUKK8gBI24OWn1AOLCu7HmK8VPb4NB
	0ITTQ4kAGY+hGYgr9i0+/w6vN482DbvvdXIWTEHL5p4u+qVWmSiNnovr0fI5JB2uQw==
X-Gm-Gg: AZFdTZcb4MBPCE9xivt4ogXHvLdBAF1VtZ2GlL/mT/iYemXdMoUB7+ATCgADSftFuWM
	jCD4/GSqGOivQ51iUwhXRg7tu0eELCjkGn9BEBrU7naX+EmSSv8q6y1o/KsYnEQgmeIS4snqDiW
	YRqjoxDC5GFB0zXQOIbB2hri9hkf8G4qcgnPrT73Zjp7tX16csFVshzEH1VnwbLmSJM9+REgwER
	hmcN79ejadFe9m083VxOPM1eYUgGqG7y7aDuI2mukcuNdqB+oHPIzh+D1iW2gK7DdFio0mJD8D3
	o8xl7GyfrdRA/94qrUj3aVej21oE9GIsmo8WQxCAkODK8sMtDERF5brqWdf8xvd0Do/lriIijA/
	T1kgakxNDZMf9AQHaYAhHBPBSnSdIJ6nsdMrGtVgTrnD08G2StSZu4zJPknjM7f0IDOveuOfJck
	lmF7EwU4XZtuoK5FjoU4CH1JG5IeQv4Y3/TpivbjV8WnHvpAfLbhO7SbOC1/FQXxg1+X4VkzDjS
	UnBCJRM9YGo4UQV5nAt8R8RXKacvR1GtgbOebT5eILVSX7pfkZy4fy/m69TXZS6j8NdrG8EvanP
	Kp0jrhV/y5zGjxhfGNT0pCXZJAqo9aLSuCBs9c7xqZmznHs1rh1v7Go+pApPBlZ6FV3xoGZqimi
	QPQ19Q0VLXtQOm0phdW4yQy8caa/Bd174PUIK+OEPNI0PX8o6c80Z4a/n+hDYKYffOC7Dk8GDVG
	y/CTe2uvZ5NlVz3iAooBapTQbfhiLjs8giwgjao4XwefUKcIeiR7ZnUbhOmOeO1S16VW3u7hegx
	sH78vwHzpT+nEWVEg==
X-Received: by 2002:a17:902:d552:b0:2f0:a102:c16e with SMTP id d9443c01a7336-2f47cf48bdfmr310405ad.18.1796929906492;
        Thu, 10 Dec 2026 11:11:46 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b957d7f4sm243016a91.14.2026.12.10.11.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:11:45 -0800 (PST)
Date: Thu, 10 Dec 2026 19:11:40 +0000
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
Message-ID: <axr5bEyVO41Yl9Ne@google.com>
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

Please drop patches 3/4. selftests/binderfs is not the place to test
this feature IMO. The amount of refactoring needed also proves this
point. Can we please move these to internal libbinder tests?

> 
> Base and routing:
> This series is based on char-misc-next, commit 86266f137b5c ("rust_binder:
> fix process leak on proc file creation failure"). Patch 1 touches
> rust/kernel/sync/condvar.rs and Patches 3-4 touch
> tools/testing/selftests/filesystems/binderfs/binderfs_test.c; if
> acceptable to the Rust sync and kselftest maintainers, Acked-by tags
> would allow the full series to go through char-misc-next together.
> 
> Testing:
> - scripts/checkpatch.pl --strict (clean except for the expected
>   Assisted-by: tag), make LLVM=1 rustfmtcheck, make LLVM=1 CLIPPY=1,
>   and make LLVM=1 rusttest (6 passed; 0 failed).
> - x86_64 QEMU+KVM with CONFIG_USER_NS=y, lockdep, and KUnit enabled
>   (CONFIG_PROVE_LOCKING=y, CONFIG_DEBUG_ATOMIC_SLEEP=y, CONFIG_FREEZER=y,
>   CONFIG_KUNIT=y, CONFIG_RUST_KUNIT_TESTS=y):
>   - rust_kernel_time KUnit suite passed (2/2, covering
>     Delta::to_jiffies_timeout()).
>   - Full tools/testing/selftests/filesystems/binderfs/binderfs_test
>     (binderfs_stress, binderfs_test_privileged,
>     binderfs_test_unprivileged, and binderfs_idle.*): 3 consecutive root
>     runs (6/6 passed each) and 2 consecutive non-root runs (5/6 passed +
>     1 expected privileged skip each) with zero lockdep or atomic-sleep
>     warnings.
> - Cuttlefish Android GKI runs and Android binder integration test suites
>   (default-disabled regression coverage).
> 
> Tooling disclosure (Documentation/process/generated-content.rst):
> An AI coding assistant (Gemini) was used to help review concurrency edge
> cases (including sole-ready-thread timeout deferral), refactor and write
> the binderfs_test.c selftests, and draft commit messages and this cover
> letter. All code and descriptions were reviewed, built, and verified by
> the submitter.
> 
> Signed-off-by: Nicholas Giunta <grahalt@google.com>
> ---
> Nicholas Giunta (4):
>       rust: sync: condvar: add wait_interruptible_freezable_timeout()
>       rust_binder: add support for thread timeout
>       selftests/binderfs: extract shared namespace and mount helpers
>       selftests/binderfs: add idle timeout tests
> 
>  drivers/android/binder/defs.rs                     |   1 +
>  drivers/android/binder/process.rs                  | 110 ++-
>  drivers/android/binder/thread.rs                   | 117 ++-
>  include/uapi/linux/android/binder.h                |  14 +-
>  rust/kernel/sync/condvar.rs                        |  47 +-
>  .../selftests/filesystems/binderfs/binderfs_test.c | 862 +++++++++++++++------
>  6 files changed, 881 insertions(+), 270 deletions(-)
> ---
> base-commit: 86266f137b5c18d477a2df8168149203852b037d
> change-id: 20261028-rust-binder-thread-spindown-414875686392
> 
> Best regards,
> -- 
> Nicholas Giunta <grahalt@google.com>
> 
