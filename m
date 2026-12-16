Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432529;
	b=NkQjwakzjNglAuD+EWIIuAfI4BEm7j7vhkbMmEvRhmCjP987YC4sWW+ltA9fpskv+2Tk
	 LFuZOqEicQ47fyEAO+z6r6vlOTDUQhf1KDYKAS6aWA3bAth89VedvGvZoQkNQAiC6rDnP
	 fDqdD3bu5xaRph148C8PVKAvk+KI0v6KqSzT8jt4hA60/v/8TLBIax6NlgswuRSFvLwJw
	 fv6u1A4htKXbA2+mBw2e9A9f1cIbvSdwQ2uXvVVVNkKLrc6iN8if7iDKrZWi3zqYF2/cf
	 ZQ+Y+MIMR1IbKUc/sA/Ou3PxqU25tcHoDDEaKyFzIN/zaiIkVS7uD3T54O4sJbWtXHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=K3MlaaOg5/pGZb3MtTyt/5vwpuOGXeQ0fggxBHH8QeM=;
	b=NV5IbFpMAK8l/TiwPleJ4DnrJkQwVeEZzvWWNgzLWelbqwdYDfXXqeEU1l1IOk4UO9RA
	 cuQco/TiC4rIe4PMQz1yRPI0TfdCIkD9ylVpK9MLxaUINALVAU0kszfL0qXpkC+icU1Ue
	 ky7bW/BmamwxnLugo3t0A6NKJGY+B2utMPN1d+LxDns4Dz38V+CG7MzjBlmWy1vEGeBoL
	 dn12qKRMXF7GYvZYafe8RhBCZZx5/K70t/Kygu3VPN/iOY4F+0WUhR7w86qciwv2UzKNE
	 g6Qn3ti8E6ShqtZN5pXoo+NkXOjfm6PFyIDw7hO4MiZ49JS5sprROafVOdhuxOsIh1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSsUUDqF;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E34606A31D
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 14:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSsUUDqF
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo410665f8f.3
        for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 06:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432527; x=1798037327; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K3MlaaOg5/pGZb3MtTyt/5vwpuOGXeQ0fggxBHH8QeM=;
        b=qSsUUDqFlKUeO3QnuxaMTp5MY2YfCDTzgK4Xq9aUlrdlRoGb6ACHoP3J5mBJPAG6XB
         VGVJICHil06uXgP1f9S0IuVif5ztLtrvWsizJhISCSozc/ky3ha3ptOe11jU/wcX3nAN
         TL74ihXaO/rzm2eLX5xnnpIQqBVXJcCNsh/wYzpAjs19pHREwlVQPA6pjz2HflArIDqF
         56Y1LECkjn2NTuO7tx4SY/mZPeL8omIbSjKEv3iMlDFU/LjFvolTj+u7Cldig7a68kpi
         mvmW3AsYMR04q/Q7g5jYp0ZMNeeE2hWcZhgY2xNzRtxOjwwgJQODJDHzbIk1eGALfntg
         YWeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432527; x=1798037327;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K3MlaaOg5/pGZb3MtTyt/5vwpuOGXeQ0fggxBHH8QeM=;
        b=M7L/KDGiUNH1xxPWM/iwtSvEUutz9x5y9o1RaGUKFWxlUvobEkJ2Ifd22IYlx6jyCj
         t0X8YEbf0BX1xc8ZlqFWXDbSVtjEO04Bc2dnGTHcdk7hI2w63Kf5wqzUqUF4CtVES0mo
         fG7VdH5mNeWVsn+U4qINibcpSD6vyylgcXAORG6wylbfwEGIk7NwonfAi8RCP/qtX9FS
         v9D+hejpZdhhzNKYh95QTse7dc8lumjtsF2wSdoRuea/oh7l8ubcDnU0OHzX5yTMK45T
         V3ejGu4N7oUZyBULfdLgra4h3G7yqt/lw04WA8NbeY8/rDChRiO2pwdy72jQQ+Vr9Yk6
         gSyQ==
X-Forwarded-Encrypted: i=1; AL+hErFkpepvmSDDNhlxFfxW6dx1zRAQyp011RAb4NIxqpIk0ApwjHUHcPGnJvKn+icNUZF5Lhk3YMTKFL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHjhAbRUL6Dxyg9V/M1A7cW9K7OOhwG1NVSEX6ALDx4qOQLsY6
	LrXHQ/SkTEgGm4CbdHJ+zwtgpYO3dAcXvrhcop7YriDx4NQp1tvcSviM
X-Gm-Gg: AZFdTZe2qQyMiX5t1HUeN1qZyDZP9KOR1V5tr2N4JeV2WZzYzAVrKIPtiG3PqWru2gS
	X7QiCRkJSjvOQjPGOibKw12nXvsih9X/vqlHImI6FYwRyIWTPRN1ODgeF9o457EnabQtHCbiQSU
	KTRkqiXySBVQF5QPFE1ZLb8zgfAj/AYAHxWwoXrZIu8GHxedj0l4nW9ByUNBiF2smjyMSj2F4Yv
	3cBoLnPZaS2pu+/qE+7tUhHb4D6bSFI6F61PokGQDgSWjfkevQQJ7KICo9qaMUi2xSuDpGJG35r
	PGVEF7DUYg+jRv9dKrXAt5N3moJ7w37TU9vOTxOH/n3c5Ci3kmru93FMKX3zKUDOig5xelKULoz
	xlaXSwsH3iJ5i97H8FpgwXJ2AKOVJbN1w2ipb7eTz1r02HajR3/5MxNIkq5FUmrkuEBM+gb4iJ/
	gwUuHjbpE2FwYhPedrPANDswG0EJUO8a1EFNvX/3fPpImArx7n2YW8I84z4s5mV4YoROi1+blXB
	5gQrlmNB21BLIkbdtRvKgoyeUNT/DBo2zv3uhVW2VkJID24pi3CHZeqHojVnETUayRh03yN4Wba
	W3jp7GGZszdNVzAJzr6KxqoGyORlWYsnvwSjeZcc4IKrVcpewr96GDU8bwCuhV2g+4toaoq0QqQ
	PfaKWdjDoL+w+WPBn8qHbJwgl5+W8qTy4tprzHikuMcmsUDbeAKWUnHTT0STb9dVmXrslugco8+
	8C
X-Received: by 2002:a05:6000:4b15:b0:48c:4a62:9af7 with SMTP id ffacd0b85a97d-4ea7f94d1e6mr5083205f8f.28.1797432527069;
        Wed, 16 Dec 2026 06:48:47 -0800 (PST)
Received: from f (cst-prg-84-54.cust.vodafone.cz. [46.135.84.54])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm6159793f8f.30.2026.12.16.06.48.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:48:45 -0800 (PST)
Date: Wed, 16 Dec 2026 15:48:41 +0100
From: Mateusz Guzik <mjguzik@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Bradley Morgan <bradley.morgan@linux.dev>, 
	Jens Axboe <axboe@kernel.dk>, linux-api@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, oleg@redhat.com
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
Message-ID: <g7juigdr42bkw26hlrybt3lu5tnz5zi2v4os2gv6epg3wqxhsv@pk3o6go2ziyf>
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk>
 <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
 <20261215-eiern-banken-stark-433308821f35@brauner>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215-eiern-banken-stark-433308821f35@brauner>

On Tue, Dec 15, 2026 at 08:18:34PM +0100, Christian Brauner wrote:
> On Tue, Dec 15, 2026 at 10:19:52AM +0000, Bradley Morgan wrote:
> > On 15 December 2026 01:49:47 GMT, Jens Axboe <axboe@kernel.dk> wrote:
> > >So yes, I do think io_uring is the right interface for this, and your
> > >refactoring is certainly useful for the last few io_uring optimizations.
> > >Not strictly needed, but they do get us further.
> 
> I don't think it has to be one or the other. Multishot waitid makes a
> lot of sense for anything that already runs a ring.
> 
> So I'm fine with having both. Both can easily sit on top of the same
> code and report the same thing. IOW, the claim/finish split goes in once
> and the system call and multishot waitid are just two ways to get at it.
> That's how sys_waitid() and IORING_OP_WAITID work today.
> 
> > Thank you, so so so sooo much for trying my series and deciding io_uring
> > should be the home, I have one short question tho, what about rusage? Have
> > you tested/accounted for that? Since it seems you've got a better rig(s)
> > then me :)
> 
> waitid_batch() always collects rusage for every child and there's no way
> to turn it off. Rusage needs to be opt-in in both.
> 
> For the system call it can just follow the model where the array size is
> determined by userspace and we have a reasonable cap in the kernel.

I don't know if there are real programs where this helps and I'm not
going to argue otherwise.

I'm going to argue that the first order of business is removal of read
locking in the waitpid path and whatever further work should build on
top of it. Note this would also help the new machinery. Worst case,
whatever new code must make sure to not get in the way of removing said
lock acquire.

Everyone's favourite workload of building stuff does have the following
characteristic: first call to waitid & co after fork finds there is
nothing to reap. If the call is blocking, the wakeup finds someone to
reap. This can happen on all CPUs in parallel leading to quite a bit of
contention on tasklist_lock when paired with fork and exit paths.

The first iteration which typically does not find eligible processes
justifies taking tasklist_lock for reading. Even then, actual reaping
requires a write lock.

While the fact that the lock is global puts a ceiling in scalability,
the read -> write usage pattern exacerbates the problem.

I have not seriously looked into this in the Linux kernel and it may be
there is nasty stuff making it complicated.

However, chances are decent this is solvable with a per-process (not
task!) sequence counter updated on every reaping, reparenting and
whatnot in lists the caller would look at. The fast path should be able
to reliably walk the list and "consider" all threads without resorting
to taking the tasklist_lock at all as long as the counter did not
change.

This is my $0,03. I am not signing up to doing any work here.
