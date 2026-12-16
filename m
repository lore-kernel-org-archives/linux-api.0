Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438476;
	b=3SWO3pt/ig9HWAiks3RyYotyPPMXwn6XSFZ6a3LYv0M8YHzLgcZixOjAISjEhUxWxbOA
	 yg2yA3WA61+AsBT7BjEDc3ffzvvROLO06ZEHH9lnpbEnmKFB01vvazfbZHJHBFIxOMPzC
	 Suk2OHEdRczJrleExmuy4lN3+dqciqb5g5fooLqFaML2jqCrkPjmdH3I44BLWZu3y6uFD
	 xL+GA6b2S++BiPpH1wz7hXUxeOmkWqKGKipRsC/fwbzYrWZlu9DF/ePohc6z1jvsocOnI
	 VpYN9LnwQoztZq6DZnajc8RbLWE50TSxgYqnU6gNo/CCBCAy41F8GXKnJCJ0f2/f0Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438476;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wvLG7X+S285FyU2up/ZyoRmFBz9EWh8qRCy8sjcr3DY=;
	b=sKqM1gnjm/1FqsfRVTIXIUQvk7gZtElsp3TExInSgHmQ55QQYD1akZCKg04svRODf5zU
	 Imu673shuL8Urf5golZJR/wC4sbvY5QtJQt3A54Jm6ORtywgR19oTg4UEXNImDggml8bW
	 i0RW5pyrC8O5EVD6KObuHi2NJLdUjM56sg6TDVWboWU9GijueQFBGHpb0DKwPfxLcjrL6
	 q/UaEuHiD3jhGtUSR0O0kTmMR+G3vZDWOSWBgLAlOMg2pRdxXCnB40JkaGUzYtRy6bmIK
	 kNa5YPeaVV9rTsu+pgIpHAds2kcIfAHRmKdwURu+g7yt1TTl95nEzMrEF/sdLZ4ifqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pFSQ5cd9;
	arc=none smtp.remote-ip=95.215.58.134
Received: from mta1.migadu.com (out-134.mta1.migadu.com [95.215.58.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4D8606A31D
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 16:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF4D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pFSQ5cd9
X-Envelope-To: linux-api@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DGNs1XhM8VJgl6yfRQkwCdYpUocHnegIqq4eYp64alE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797438473; v=1; x=1798043273;
 b=pFSQ5cd9yQYB4qncxaH/LH4XXPtkfLCyXRiwO4lCHtmiVA9i+0Hj27/n2SN6zTv1v/tsG521
 YWBGQgPprIYJU8MbtQc4wyG+u96AFtEB6kKF6CPclexK4y4XqRESK3dDxaS0ALtykBfM9Ufllgu
 4T0mkAC6PXmzDLEfbXxJZCdk=
X-Envelope-To: linux-api@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6bfc7d440e7724c7;
	Wed, 16 Dec 2026 16:27:53 +0000
X-Mizu-Trace-ID: 6bfc7d440e7724c7
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 16:27:52 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Mateusz Guzik <mjguzik@gmail.com>, Christian Brauner <brauner@kernel.org>
CC: Jens Axboe <axboe@kernel.dk>, linux-api@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 oleg@redhat.com
Subject: =?US-ASCII?Q?Re=3A_=5BRFC_PATCH_0/8=5D_exit=3A_Add_NANA_-_Not?=
 =?US-ASCII?Q?ification_Aggregator_for_Nested_Activity?=
In-Reply-To: <g7juigdr42bkw26hlrybt3lu5tnz5zi2v4os2gv6epg3wqxhsv@pk3o6go2ziyf>
References: <20261211192621.1056520-1-bradley.morgan@linux.dev> <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk> <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev> <20261215-eiern-banken-stark-433308821f35@brauner> <g7juigdr42bkw26hlrybt3lu5tnz5zi2v4os2gv6epg3wqxhsv@pk3o6go2ziyf>
Message-ID: <74F753E6-1169-408F-94FF-6A3C36A6DF5F@linux.dev>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 16 December 2026 14:48:41 GMT, Mateusz Guzik <mjguzik@gmail.com> wrote:
>On Tue, Dec 15, 2026 at 08:18:34PM +0100, Christian Brauner wrote:
>> On Tue, Dec 15, 2026 at 10:19:52AM +0000, Bradley Morgan wrote:
>> > On 15 December 2026 01:49:47 GMT, Jens Axboe <axboe@kernel.dk> wrote:
>> > >So yes, I do think io_uring is the right interface for this, and your
>> > >refactoring is certainly useful for the last few io_uring
>optimizations.
>> > >Not strictly needed, but they do get us further.
>> 
>> I don't think it has to be one or the other. Multishot waitid makes a
>> lot of sense for anything that already runs a ring.
>> 
>> So I'm fine with having both. Both can easily sit on top of the same
>> code and report the same thing. IOW, the claim/finish split goes in once
>> and the system call and multishot waitid are just two ways to get at it.
>> That's how sys_waitid() and IORING_OP_WAITID work today.
>> 
>> > Thank you, so so so sooo much for trying my series and deciding
>io_uring
>> > should be the home, I have one short question tho, what about rusage?
>Have
>> > you tested/accounted for that? Since it seems you've got a better
>rig(s)
>> > then me :)
>> 
>> waitid_batch() always collects rusage for every child and there's no way
>> to turn it off. Rusage needs to be opt-in in both.
>> 
>> For the system call it can just follow the model where the array size is
>> determined by userspace and we have a reasonable cap in the kernel.
>
>I don't know if there are real programs where this helps and I'm not
>going to argue otherwise.
>
>I'm going to argue that the first order of business is removal of read
>locking in the waitpid path and whatever further work should build on
>top of it. Note this would also help the new machinery. Worst case,
>whatever new code must make sure to not get in the way of removing said
>lock acquire.
>
>Everyone's favourite workload of building stuff does have the following
>characteristic: first call to waitid & co after fork finds there is
>nothing to reap. If the call is blocking, the wakeup finds someone to
>reap. This can happen on all CPUs in parallel leading to quite a bit of
>contention on tasklist_lock when paired with fork and exit paths.
>
>The first iteration which typically does not find eligible processes
>justifies taking tasklist_lock for reading. Even then, actual reaping
>requires a write lock.
>
>While the fact that the lock is global puts a ceiling in scalability,
>the read -> write usage pattern exacerbates the problem.
>
>I have not seriously looked into this in the Linux kernel and it may be
>there is nasty stuff making it complicated.
>
>However, chances are decent this is solvable with a per-process (not
>task!) sequence counter updated on every reaping, reparenting and
>whatnot in lists the caller would look at. The fast path should be able
>to reliably walk the list and "consider" all threads without resorting
>to taking the tasklist_lock at all as long as the counter did not
>change.
>
>This is my $0,03. I am not signing up to doing any work here.
>

I dont think this series gets in the way of that tho. Claim
and finish are split out, so a sequence counter fast path
would replace how claim finds children, finish stays as is.
Batch also takes the read lock once per call instead of once
per child, so it cuts acquisitions today rather than adding
new ones.

The empty first call still takes it, same as waitid today.
If the counter idea works that path gets fixed for both.

Is your objection to the syscall itself, or just that the
locking work should come first?

--- Thanks!
