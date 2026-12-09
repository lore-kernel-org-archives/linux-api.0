Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810020;
	b=PPPMMbtq4Fw7mnSAjE33dL47dQ1PEbDshBZtjIuhgOeVqF9D921dOuSSrp7t9XT3whss
	 y6cOBja2Dm1KTcVfI9rjL1r+YGoGiD/ZthgAUM85PbpTNMS5ZovR5+9wdGH9+dyE+7Uh2
	 q21cwonseAwYZnOhKY43fztgAzJA/NdSfwuyJxswPh1erHhwUlLSiJ1kA2Efx8Gr8yxNW
	 SpQZVghHqe3i8m6A9VKaEm+EcEZlE520hNViRve7nHTfZN0CZxeJfuWYdTFkP3HZ1d6u6
	 yXVcS3lfMBPlL5At4Zr/6gwbRgaUt2QuyEDFCDmB6n6GNTG/7YM+nXvLff7sA8SdmHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=sNhbCkOxMhXH2VG0JSKwR94T8YPHSy3GFAa/MPepI3I=;
	b=1vxD08O+ZCbVENwjLPUqYNeFVlQQBcw9Q6r97YiFTXNVxTueUegEyxg9Xpzs8DQ80vXf
	 0k9AmasdejaDzg8tB4MdatcdfkT7caJO1MY1YnaqfEDJJJ7Jb+hEFojAvPjp0rXGrgIJv
	 dkGlDHEcJ+vBAilgTnfkXOTM979EAyVuXXMeOIiPbS5kV2XQZWOt9I0XaGV2PedzJOKlR
	 x+UTQCRi80StVg1fz52FzRW7Vnde+bTjm0rqY0QGqgd352V7hUG0UFl4HzaHtF5BRuiJb
	 ENz1hdp2NI33aWacQYO3ZUFcvgyARyrqLcnIOi3z78QoBad5whI7o8GGIPMTschDxGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EAqwKyXg;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBF1606A32F
	for <linux-api@vger.kernel.org>; Wed,  9 Dec 2026 09:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FBF1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EAqwKyXg
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e011829easo358355f8f.3
        for <linux-api@vger.kernel.org>; Wed, 09 Dec 2026 01:53:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796810018; x=1797414818; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sNhbCkOxMhXH2VG0JSKwR94T8YPHSy3GFAa/MPepI3I=;
        b=EAqwKyXgRiPJtmog70ZZ8LdggflZFZGmvZL8JkJcn5vlKMfLY3a5UKH0BDIGIXcTgR
         7siO+xtOAWnqC6/rDaGVI7ue5N3lN+aTIN5GbYsnma3y2Ed4Uwl6PJnwPOnyPJfhMmED
         F9u3jVqc8tyIOOuVXne/MGTv5L4R1ZW2ifsTb9XwQQ3JbcpMIxppNt1fNXQtt8BOrg9Q
         U9/mXDHQY9KH/E5Z/EDB8SXxl7rrM5A8yE/U38AWsXYxnLovL4HT3s9VKS7QQwf+7Juf
         TAiF+6FXHQB8/2ex+o7S7NZ9b0tg0dCFLCQtwh3cXQUXa8enWct44RaPhEHERgD18MGi
         Ghkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810018; x=1797414818;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNhbCkOxMhXH2VG0JSKwR94T8YPHSy3GFAa/MPepI3I=;
        b=Ws+S2x1LF1j40qBTWxJPmxLV7/ylg4TMupja+SUDdkflddTsTeC/o0Ti9UkfMbIYKk
         lfV/XxmAQ6HEIuXlf0lQ/diUTQwW0SfQbFP1LusP2f50ztn9UD0xX1N4FhulmRnh1tVL
         K4m4sjM5sxfCSMui9kbJdcNYB9oQnDl7mHkuIs3+rqgPH4B7HXxFYdMt3ol4ePZihXvb
         RYOHrP0TO4umU1oko3i9hFLNG4D7Xl9pWsBl//1hIwoPzPx9HKWk/2D0X0m9bwJg1VXT
         TrA3sy3OQRH0JA41JhkHCuit/JdzNCWHRhzEzcjcjW5rfrCe2zsyax/T1FrWIodUZlMK
         So1w==
X-Forwarded-Encrypted: i=1; AL+hErG8JXSpPUf3MtDdcJXmrlstODbp4tWj8mCrD0tQcKxO0r46LAKxWerkVKy74BdJZpkIpVrWY4qjP4c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DDVylndKCZ4ce7ZmkK/O0cDrbsm66cHw80tl2qT5jKV0uw1eA
	6IFDq3zuHn4SQPoHoQUmBdAMvLn02Rd6wqy11o6wWC3uKgbDEGeD/80a1EJEH2A/tme3GHMokYU
	IBw3vWVwinJImg9V0hA==
X-Received: from wmwb7-n1.prod.google.com ([2002:a05:600d:4447:10b0:4a1:d0e3:1e1c])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:8b6b:b0:4bc:aa2:3088 with SMTP id 5b1f17b1804b1-4bc0ecc4d49mr44469345e9.3.1796810017736;
 Wed, 09 Dec 2026 01:53:37 -0800 (PST)
Date: Wed, 9 Dec 2026 09:53:36 +0000
In-Reply-To: <20261204-rust-binder-thread-spindown-v1-2-8702c42d4437@google.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>
 <20261204-rust-binder-thread-spindown-v1-2-8702c42d4437@google.com>
Message-ID: <axklILy-7-_gYMGc@google.com>
Subject: Re: [PATCH 2/4] rust_binder: add support for thread timeout
From: Alice Ryhl <aliceryhl@google.com>
To: Nicholas Giunta <grahalt@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Carlos Llamas <cmllamas@google.com>, 
	"Arve =?utf-8?B?SGrDuG5uZXbDpWc=?=" <arve@android.com>, Todd Kjos <tkjos@android.com>, 
	Christian Brauner <brauner@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	Miguel Ojeda <ojeda@kernel.org>, Shuah Khan <shuah@kernel.org>, Lyude Paul <lyude@redhat.com>, 
	Daniel Almeida <daniel.almeida@collabora.com>, 
	"Onur =?utf-8?B?w5Z6a2Fu?=" <work@onurozkan.dev>, 
	"=?utf-8?B?QmrDtnJu?= Roy Baron" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-api@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Fri, Dec 04, 2026 at 12:32:47AM +0000, Nicholas Giunta wrote:
> Allow idle registered binder looper threads to be terminated and have
> their resources reclaimed using the existing BINDER_SET_IDLE_TIMEOUT
> ioctl and BR_FINISHED return command, and document their semantics
> (including runtime reconfiguration) in
> include/uapi/linux/android/binder.h. Android's libbinder
> (IPCThreadState::joinThreadPool()) already consumes BR_FINISHED by
> breaking out of its looper loop and issuing BC_EXIT_LOOPER followed by
> BINDER_THREAD_EXIT.
> 
> Per-process idle timeout defaults to disabled (Delta::ZERO) and can be
> configured in milliseconds via BINDER_SET_IDLE_TIMEOUT (rejecting
> negative values with EINVAL). Only registered looper threads spawned via
> BR_SPAWN_LOOPER are eligible to time out; main threads registered with
> BC_ENTER_LOOPER and polling threads remain exempt.
> 
> When a thread's idle timeout expires while it is the sole thread in
> ready_threads, retain it with a deferred timeout flag
> (InnerThread::deferred_timeout / ProcessInner::has_deferred_timeout) so
> at least one ready thread remains warm for incoming work; once a peer
> joins ready_threads, notify the deferred thread to exit with BR_FINISHED
> (or deliver incoming work if a transaction arrives first). Resetting
> BINDER_SET_IDLE_TIMEOUT to 0 clears any active deferred timeout and
> prevents waiting threads from spinning down.
> 
> Also suppress BR_SPAWN_LOOPER on timeout returns, guard
> BC_REGISTER_LOOPER's register_thread() with !inner.is_looper() under
> Process::inner -> Thread::inner while recording LooperFlag::Started, and
> decrement started_thread_count in Process::remove_thread() only for
> started loopers so spun-down threads can be respawned without leaking or
> double-counting under duplicate or mixed looper commands.
> 
> Assisted-by: Gemini
> Signed-off-by: Nicholas Giunta <grahalt@google.com>

Some general feedback on the behavior. First, I'm thinking that we
should consider prioritization of BC_ENTER_LOOPER threads over
BC_REGISTER_LOOPER threads. This way, we would always preferentially use
the threads that can't time out. This should avoid a scenario where a
BC_REGISTER_LOOPER thread stays alive due to incoming work, while
another BC_ENTER_LOOPER thread is idle but unable to exit (because it's
not a BC_REGISTER_LOOPER thread).

We could do that by storing two lists of threads instead of just one.


It looks like the current logic always starts out by sleeping with a
timeout when a thread is a BC_REGISTER_LOOPER thread. When it wakes up
then it will use an unbounded sleep if it's the only thread. But I
think we can go into unbounded sleep right away in that scenario,
instead of having one round of wakeup.


Also, if a thread in ready_threads has any pending work due to
TF_DEFER_COMPLETE, then I think we always want to timeout so we avoid
hanging on to deferred work indefinitely, even if the thread is the only
registered thread, or if it's a BC_ENTER_LOOPER thread. (Mostly because
it lets us clean up a bit of memory usage.)

Alice
