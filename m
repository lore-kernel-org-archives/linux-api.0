Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985393;
	b=PC8jJ26Q9OWxBgSRfwUqwnUS+jEiivN9QmLFSNgrXNg+QN6hCy82mWBZ5+TVLCU3DBm7
	 jmmpyf0VOeaXosQ04BSuok2c15vE4f5wHGVn+LYQLF9WDydxNw5CITQzp5vihr82dzpqX
	 6qSt1vpHNneN8NiDxTOll3VqXoBQCZtoJmVMzOCcFINZumnlJifGVfiU++gpAacUIC3yZ
	 LTbs0SAiu5PB4uzNmYbxV3mMqmHwEO9O82g5ci4tzukPhoQqODM0xPyxMGUe+lIKuCxqA
	 EW9S3z/O92l1jkW2cV3CTufn+izCX2adl02rj6vWPRrqEUIkWbCfv1ZVpI1+eIQ5MDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6RdwV4aJUsoifdtM4BlWzqPUf3h8fhy5TbQcgbtAZoY=;
	b=NkXVO9X2DDBfox557xy6c6Fjd2heaoTE2zw8HCUOqJfMG2xG5iGIKLEvL05BsFahyfBx
	 x7Xdt1FDL7JJgBVS8YODY+Id+8YriOPptA86k8HiediJ/YU95JYqL52/dV8YMnaKcyNb7
	 l2nKqg1nmdt9h2nowL5uucJQgsGQbXS7PhRTCoiNjnXrDBan00evCFjUGvfS92v4ANJDM
	 Fsw+AvSQKdMcbr4Nw+XZw31+gzuqvF204HrjUcDP5t2eO93EKCUAkAVh+Z2t/BQn8TzO0
	 0Qwlt5udK3Y8YXYmPCJvZpyqHGcIfPG1g6BKG9ik2SmP4Pm9oTRe/Op5Hr2hLPQ5WKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=an89HEV7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7DF606A325
	for <linux-api@vger.kernel.org>; Fri, 11 Dec 2026 10:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF7DF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=an89HEV7
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so480957f8f.0
        for <linux-api@vger.kernel.org>; Fri, 11 Dec 2026 02:36:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985391; cv=none;
        d=google.com; s=arc-20260327;
        b=aktp8sJT/2PZ2ipv5r3Z5R2OnLa9GGGth77+z7OXAas2PGyYVDpKXBNU6wtJuf249D
         Q9jS/VsIZr6oQRiaGbKG6WKYG/krQN9EnUKEJB9ZYI6w381YWEtMBJWrkUehdjdCYBkl
         Vs6R8xZPTszCEOsZnHB0W7uhXVLZGEHdmLdM2iNSEi96NjPe40z7/cJhnOL/xO/sDjwT
         U2QybyM9XV3dLwAMFxmkhWnLzqYcqVKbfq8kkocMNEeWR3+K+YoI9Rq/+5n8lt+2ts97
         S3cptJ8ERxybcdWrkUc+rF/bsu+7F3oUW2IsxkzoEMkmg55+EpRIE+pu+m6XWiNZqAph
         RR/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6RdwV4aJUsoifdtM4BlWzqPUf3h8fhy5TbQcgbtAZoY=;
        fh=actmZrrYLgGJkPttcFhAR6nJ+Itc4PksBpkY60URsY8=;
        b=ieQDi2XinW9Lh4rFQSh69rB2cXyXqlt+3t8OkzHxGLiT1zRJQGQg+OE9P48CR39+3N
         +NiDGUUqpaYmAgkA3GitONRmeNpUo4ew2H5VBeaSsxsvEPNXvOLhcztvpo2bhUbjVkwl
         d032DwZZK4dgZDKB/taXiaBAmvbITcb0qx6KuNlYpv9XLMeZj7QZPVFzJGv3+8J78Oo1
         kpymV6MRw6J0Yf2fNyefFo4P4+eG+wYiU1D2vd9IsKM0p8qvcSG3hEuPYY3OWlSjuVKa
         VcenbOrOxgxCGaJoM3Ktn00NdQZRzCCbMrbkqlBPZ9DS7Xwd1ZWjLaH04/CFYHQ3QDnT
         qHwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796985391; x=1797590191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6RdwV4aJUsoifdtM4BlWzqPUf3h8fhy5TbQcgbtAZoY=;
        b=an89HEV7bO1WpUANLLGQ+my1vPVHiO5MvJJrhZfnN/U8w/9lsLJ/85pBRQxtgXpqWJ
         D+rejOiolt85i/nleLGWkl+UetUApR0SiXgR1fNRKclncUtQgzUymWwgraeu3UvV/ZKz
         0NnnuuwjUNSJTSsKUKFbJ24KbVQzhaFuXEdlGmuqvSLyJzF3768WYh6UJ4e2C9zgCRu2
         9HvpetC+2uBBl013UHpmCeY+/YShH55K4R7BWb9ayGQp84mUIhDLaeiOVGxGyw8BKlUh
         7JW+LM9QzQ0QrUkmRmSGCfhLdxR2tm2INGf8rLIc2ebZn+m2A/ceHEK3g6a3zq7zKjDd
         FT2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985391; x=1797590191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6RdwV4aJUsoifdtM4BlWzqPUf3h8fhy5TbQcgbtAZoY=;
        b=SvSUlhEhOuK/HpT2HTnFycIV7q15RCt3wM+Pw/dqQf4UILZwopBkl283l38obYm7ii
         aX1BNhsuKz5cseyhQ+xGvUY3RgZM8Bk5BR7JIG41uihmAZrsnc7Bj0Vx1PuO6u96nan/
         CztfW75+38C7kzc6sLsFDotrNjiYCfoOZhYO68FLrJG5nsc6b/+uq1RUZ1b5rQQG7uIh
         43XaXQTYJGdUWo0oDuFAfiTIIRz4O1/iqjTLxuZeR/KAG1zmafLG7/VioxrqcH3/mSN2
         nosGg9Q26oAddWfa7NrZKFdx8JkmnDN4BwRWl9oUja15cTCPXHFbORO87vahaSmaP9yS
         wvJA==
X-Forwarded-Encrypted: i=1; AL+hErEJ3XnNdVUXotQjlfYdiXhRb0lCfoMaUq/BBc8VoT7/owx/vf4v5fE+kAn/zfYEPsRU2rUry5VlLSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE18ZEUudDdIPpXZlxovFaI2tzQT2t/GgGZ0NFjUFDvwkDK5B6J
	gQB9TENHKZVGTRgpoxe3NUmCCtOrcaBiXh9AdeD8YAhnQ3BYTgv+EFMHon7xaIlN9ia/Q5KZwCl
	BJ/tcEeVzmYsSmwBfQ2jIXUl2WRqRx0y/B+TrqzQl
X-Gm-Gg: AZFdTZdvRHAV3WlX58qXbhXKDsmjNP5hWBYbp3Nh5ea++0dUsFf8UHnPrjjauHHaZRE
	8vbsEH/iSpj8KHrEofeVJSLeoHrdFlRLepjGwlOJ/ioUxNz34k5uffvWydtSrwtzEu7Xrthx0kN
	/HpqSXaK+WguSiVXd6xbEQ9cJaPRhKqBScVN+ODPfmHD4CBSz5aDVxrkWN4ocXG+9LLrFxIi3u9
	XnFphIN91qT7s6a4rv1yruCWvu32o3TuN4g9XlwDMY+cIjYhI+okxh2F6z4X2pDtEo65xYyGZtp
	ifg00VeQDZ8TbAaTxiZBCKwv+Gj9XBEM7P6HvK3WrKVue9MxVYOvD1ZZYJyyNfd+vhs8pswEQFY
	sUYUzPJPTfRweH+0tegICr7E2Q0Ek5NnqzgiluusXYoUoAo21rrXhnPC5YLKmgaidmHPkN+phb1
	VBS0d+fwVA7rvpOLrzjFcouvS9d+1phqtJxZDD78apySV7tlGTYShVCB4RXVvxAQAb3g==
X-Received: by 2002:a05:6000:2287:b0:4d3:3bd9:9b4c with SMTP id
 ffacd0b85a97d-4e33fcb958emr3647911f8f.30.1796985390318; Fri, 11 Dec 2026
 02:36:30 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>
 <axr8R-G6JCn_eRkg@google.com>
In-Reply-To: <axr8R-G6JCn_eRkg@google.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Fri, 11 Dec 2026 11:36:18 +0100
X-Gm-Features: Aa3M54o6H_BGQlvMkXpugs2iAQ-0rS-F935GwFUtZK4EdCUsCcdvgFOeSGW5fJs
Message-ID: <CAH5fLgjkO5s5-zXG-3M5RYg+C8+3ixtsOXno9TFwsZBhx=p4gQ@mail.gmail.com>
Subject: Re: [PATCH 0/4] rust_binder: add support for idle thread timeout
To: Carlos Llamas <cmllamas@google.com>
Cc: Nicholas Giunta <grahalt@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, Miguel Ojeda <ojeda@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Lyude Paul <lyude@redhat.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-api@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:23=E2=80=AFPM Carlos Llamas <cmllamas@google.com>=
 wrote:
>
> On Fri, Dec 04, 2026 at 12:32:45AM +0000, Nicholas Giunta wrote:
> > This series adds opt-in per-process idle thread timeout support to the
> > Rust Binder driver using the existing BINDER_SET_IDLE_TIMEOUT ioctl and
> > BR_FINISHED return command, along with kselftest coverage in
> > binderfs_test.
> >
> > Today, extra binder looper threads spawned via BR_SPAWN_LOOPER remain
> > blocked waiting for work indefinitely even after bursts of IPC traffic
> > subside, preventing userspace from terminating idle threads and
> > reclaiming their resources. With Android's libbinder default of 15 max
> > threads, this can leave up to 15 extra threads per process parked in th=
e
> > binder driver.
> >
> > With this series, a process can opt into idle thread spin-down by
> > configuring a millisecond timeout via BINDER_SET_IDLE_TIMEOUT (defaulti=
ng
> > to disabled, Delta::ZERO). Only registered looper threads spawned via
> > BR_SPAWN_LOOPER are eligible to time out; main threads registered with
> > BC_ENTER_LOOPER and polling threads remain exempt. To keep at least one
> > ready thread warm for incoming work, a thread whose timeout expires whi=
le
> > it is the sole entry in ready_threads defers its timeout until either a
> > peer joins ready_threads (waking it via notify_if_deferred_timeout() so
> > it exits with BR_FINISHED, unless timeout was disabled at runtime) or
> > incoming work arrives (waking it via push_work_inner() to deliver the
> > transaction instead). On timeout returns, BR_SPAWN_LOOPER is suppressed=
,
> > and Process::remove_thread() decrements started_thread_count on
> > BINDER_THREAD_EXIT so threads can be respawned when demand returns.
> >
> > Series overview:
> >   1. rust: sync: condvar: add wait_interruptible_freezable_timeout()
> >      Adds a freezable interruptible condvar wait with timeout so Rust
> >      Binder threads can time out while still allowing process freeze.
> >   2. rust_binder: add support for thread timeout
> >      Implements BINDER_SET_IDLE_TIMEOUT, BR_FINISHED spin-down,
> >      sole-ready-thread timeout deferral, started_thread_count accountin=
g
> >      on BC_REGISTER_LOOPER / BINDER_THREAD_EXIT, and UAPI docs in
> >      include/uapi/linux/android/binder.h.
> >   3. selftests/binderfs: extract shared namespace and mount helpers
> >      Factors out duplicated userns, binderfs mount/unmount, and
> >      binder-control device allocation helpers across existing tests.
> >   4. selftests/binderfs: add idle timeout tests
> >      Adds FIXTURE(binderfs_idle) tests covering default-disabled
> >      behavior, ioctl validation and runtime reset, spin-down/respawn
> >      cycles, BC_ENTER_LOOPER immunity, and sole-ready-thread retention
> >      (with automatic SKIP on kernels without idle timeout support).
>
> BTW, I'm not sure if this has been discussed but do we need an
> /dev/binderfs/features/idle_timeout entry for userspace to determine if
> the feature is present on the kernel? Or simply failing
> BINDER_SET_IDLE_TIMEOUT ioctl would be enough?

I think we should add the file.

Alice
