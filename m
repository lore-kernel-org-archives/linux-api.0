Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797521705;
	b=opZppwOFgRXicNQ1EfxSFLUuLq1ZFiLwKJWXo/dwl4iRxNf+v6DkoapjsTm7dJye7RTw
	 GdiWb6149z3CGUj6b8CYUPHeHL9xwJ/uHiDq1aCVeCzgBbmXD0XzffrvdOkZHY7NwI8OF
	 pk8p447xj8FUj4oxmb2FvfJ57aqFCfcF1Gr56y/FcV9Raui9MqMzXJv7yyhFt+hwq3WAG
	 godVXcERIrOSSF8YyWuJoxX5E2uhnlAQ9tNnpHem5jkLRClqJ2Yv2wHwu+kPeIzsea0Eq
	 ngOyHilip54qy6HArnSF81ZsKEc2wDtPnuMXtlNUtfk86NFSPmecxIZtV9WZudqxiUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MgevWiSSe/fxxqoHgezHpGi+z6y6mH/ypOGsOpL0hBs=;
	b=cCkhBKZ325qb85RgUasupJPG0LDuOEc/3PWy8bJKz5MgUr298cREnIDE4tWG/cS3yImf
	 0U/vvXq3BCJgRYA80s3lX5d5bcmTmZ5Onx88S6YUhQuRE4bxFlwnATzjv7oJv3XT2lYOK
	 nra9Z/JWv9EBrU5OxH/ak+lTzO38qYK8DgwQKuvLLTJ/ns4Jludmi3D5rBWlwbjvJ8os/
	 88g8MepDR2Sw+GvtmLk4yInhTwkH+OE0oh1PPdAcWpF7jRObQvVNFMDTHGPJPTcxFxgLM
	 rtIS8HlVc/xx9PE8T7IT4xTudkZPrtVhcMVfVFtTvGJjKn5zFr4pHp7kmtuQ14ZF/Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxRkSajr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C3B606A32C
	for <linux-api@vger.kernel.org>; Thu, 17 Dec 2026 15:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C3B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxRkSajr
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b6202bd026so510746c88.0
        for <linux-api@vger.kernel.org>; Thu, 17 Dec 2026 07:35:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797521705; cv=none;
        d=google.com; s=arc-20260327;
        b=qu5NsdYr1qX+CP7MMCXGIV+pFbfmSfNKt07/o1MjFaVJfK7aXr6NgP3wLjl9jDHBDd
         AIEw8Anu4l7sIg1JORspOzviximVU2JauJ4Ri2oXLU1cH62NTtHiwH7YYclPC0F/0odW
         e0c1ia0T/8hV92pbPnkNZ9EOQ1+1xAzO/CJCxQbVqeWaABaCxjaRqWgR0/Q9ujwAgLDv
         fF0hbm81OHhfH8EyDntEQqzChleWlPXo/vrvC1v8iF9dgb/HykhhKFpgzaQoDItfwNoq
         RcuxDZsw5F0+aKJDqNtO8VqFJLPThPAfbM38Jx7BjSLYQ4V455FpSrVQdFOewqK1fDys
         Xxnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MgevWiSSe/fxxqoHgezHpGi+z6y6mH/ypOGsOpL0hBs=;
        fh=YTbGdGMGvLR7qgTOe+zGk82W31txs6u4TF8GxtZWHS8=;
        b=Hyo6KfdTefVqdT6j4mgPNAV0w+O2ImfM4utfCCwKJnguSKgL1Ja5iHuAiuyXGF1981
         r5U2jrprfkhVqhnyYfVSkjVRy4Lj08alDJ+4sgGPdaP4IGCTFBPGK2N4aH3fW86JY9w4
         Qzk8P1yIuIIFeDf17Y6OFlRXEv/cKuOu5AgJqtaee/BP0lVCfOxR+VKptxC+VJj0shig
         wBM3z/j1ulcJBjBV6lza1WulUGZLTXvBqLgf4kF2xmiAtzMn7fdOoNY0Q2DB8DXOOO3F
         lSvM2aEtskUOfCT70r9DjzFYv9T/G6qJOKBxuoql2QPmxzGt/jGll12h0znux7e04J+b
         cRJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521705; x=1798126505; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MgevWiSSe/fxxqoHgezHpGi+z6y6mH/ypOGsOpL0hBs=;
        b=IxRkSajrLxpfL8ubJP7fnP2X4l8nJvYdOWfJ3r/lo0O5eUaLzRflHO/FSGtXDiFWYH
         wIwyh+bdsrkSrPKjpyDlz5J15THrDLaWCpkGtxZjP5ro/2pCFiYSZ8pv27ayATRUoBZr
         yQJJH1OCPF+psO/nVAkftL2+Xb8xmKo5b5xbxlavS+r15pw9XDmZFYejuHGDtfOqGrku
         Sfnv33cBBi/0clygMve2J+OzC0DpuIclE14GtY0AnEUkdHuceJE2XcRi2tTTQ/xBNHW+
         VsIRP/vaf1c8W29D3+gf4FjPly5viMZsCCGMaWcXDgqsSfH/GxYeFz4YxTJqtZQpdvQZ
         EhFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521705; x=1798126505;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MgevWiSSe/fxxqoHgezHpGi+z6y6mH/ypOGsOpL0hBs=;
        b=2RDxjC97CyG7S+44iBqf1V3J3DJuBMsg66VQPgKw4ythutlS/xhBShP0lUMByqwpBQ
         3dyD4bUHEK/FRCt4Z8GUnngqkBJc4jApUA9fawLTY1bQU08EGAfpuSUI8KDUOtlSZ1qb
         R5U1eCz+XG/rpv0/4VTetUc5jI5bKwrH43JVLr+Y+Y92q/LLDDorXwjrKDAq9wDbLaAn
         J84iWkyZWYC834LTw/E8VZ0O4G2hfp/be6z14HwBpNfvO7GOaQc+9FAz8fBT4v0Fw8Cg
         +t9jalre/vJOXydPFKpduKREMFizwtjIaccuG8DeuoDB9LXyuWikwyNreFoja0grYog9
         nr6w==
X-Forwarded-Encrypted: i=1; AL+hErGBBhdVBxhzHZonMCz3YKy9nfDashBG+a1kysJUyl3ENpb/x+i6OxuML893WMn98mV6MDupgavm7Rs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTQASsxIzIAhLw8dhLjWDoiUfJ90eFqKRpWHl+atwn3Rrryq20
	mGCdNl0Fyqjkr8u1ydVVp5Gd/LQpZdmAIWO7VzAGB/i8lgLnz005tpsl6BC7CK8zQmjvzgIYV/j
	NNOMAgZxkd9KSnoHecos50VaN0ZCVh+I=
X-Gm-Gg: AZFdTZcYZ5BIJmfPBqXB9RZinGVfrrinJzy7AJofA6leFQKksHhzOaKWEGMYu9fbypJ
	aIYj4rwLQAap/j9vjEWtV0Ntz/DyemaxFlNfahCJRF8NhunC0CRhaoeCUrakkmOFpolgaovkh8H
	4SQpdg8syJrhBJjvl6qJ46zktPV6kBcTR1jY2hpa3WoVEBE7+2UxoP5nUDG+Ob9nqRT81GjSR+p
	KEaoPZl0L6e4Ib8HesWz5M0L3mlAVZf6XXNTwSYqppskKE0zLPaUsfaR/a9EaLr5JcgfcWJyE/K
	ml5x9oNsT/ZKT+pHJfdmjzAb1UfWq1Av9+WXUvlw9lHljYlgdWlmQPxtwpr0cGl1Jr5lRBkxhQd
	FLOx40WDHJ0KHzMJwWsHy3H6jAt/gCcfe2KB2LQ0vIiQ9tKuv6GbxGwSk8EyJJ40LGf5gNklJax
	nk5iwSpCG2c4xpjNjd/eU1rK2ZDZtqhFZdC4A1LTiJAgcikTJRSUxXyQptp4dnoqIV1dLbNJA=
X-Received: by 2002:a05:701b:4518:10b0:1b2:6d4d:9d8a with SMTP id
 a92af1059eb24-1bacae93399mr3490074c88.2.1797521700012; Thu, 17 Dec 2026
 07:35:00 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk> <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
 <20261215-eiern-banken-stark-433308821f35@brauner> <g7juigdr42bkw26hlrybt3lu5tnz5zi2v4os2gv6epg3wqxhsv@pk3o6go2ziyf>
 <74F753E6-1169-408F-94FF-6A3C36A6DF5F@linux.dev>
In-Reply-To: <74F753E6-1169-408F-94FF-6A3C36A6DF5F@linux.dev>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Thu, 17 Dec 2026 16:34:47 +0100
X-Gm-Features: Aa3M54rg06Jkswx75vnZ9Xt6Cf2ZzY-c3ULOwkqjpCpkJQ0jy3F9_xRIGbNoOLc
Message-ID: <CAGudoHHpO9N9UyX54sZq0B7qdreOLLm08kwHdPgonBU8x+f8zw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Christian Brauner <brauner@kernel.org>, Jens Axboe <axboe@kernel.dk>, linux-api@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	oleg@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:27=E2=80=AFPM Bradley Morgan <bradley.morgan@linu=
x.dev> wrote:
>
> On 16 December 2026 14:48:41 GMT, Mateusz Guzik <mjguzik@gmail.com> wrote=
:
> >On Tue, Dec 15, 2026 at 08:18:34PM +0100, Christian Brauner wrote:
> >> On Tue, Dec 15, 2026 at 10:19:52AM +0000, Bradley Morgan wrote:
> >> > On 15 December 2026 01:49:47 GMT, Jens Axboe <axboe@kernel.dk> wrote=
:
> >> > >So yes, I do think io_uring is the right interface for this, and yo=
ur
> >> > >refactoring is certainly useful for the last few io_uring
> >optimizations.
> >> > >Not strictly needed, but they do get us further.
> >>
> >> I don't think it has to be one or the other. Multishot waitid makes a
> >> lot of sense for anything that already runs a ring.
> >>
> >> So I'm fine with having both. Both can easily sit on top of the same
> >> code and report the same thing. IOW, the claim/finish split goes in on=
ce
> >> and the system call and multishot waitid are just two ways to get at i=
t.
> >> That's how sys_waitid() and IORING_OP_WAITID work today.
> >>
> >> > Thank you, so so so sooo much for trying my series and deciding
> >io_uring
> >> > should be the home, I have one short question tho, what about rusage=
?
> >Have
> >> > you tested/accounted for that? Since it seems you've got a better
> >rig(s)
> >> > then me :)
> >>
> >> waitid_batch() always collects rusage for every child and there's no w=
ay
> >> to turn it off. Rusage needs to be opt-in in both.
> >>
> >> For the system call it can just follow the model where the array size =
is
> >> determined by userspace and we have a reasonable cap in the kernel.
> >
> >I don't know if there are real programs where this helps and I'm not
> >going to argue otherwise.
> >
> >I'm going to argue that the first order of business is removal of read
> >locking in the waitpid path and whatever further work should build on
> >top of it. Note this would also help the new machinery. Worst case,
> >whatever new code must make sure to not get in the way of removing said
> >lock acquire.
> >
> >Everyone's favourite workload of building stuff does have the following
> >characteristic: first call to waitid & co after fork finds there is
> >nothing to reap. If the call is blocking, the wakeup finds someone to
> >reap. This can happen on all CPUs in parallel leading to quite a bit of
> >contention on tasklist_lock when paired with fork and exit paths.
> >
> >The first iteration which typically does not find eligible processes
> >justifies taking tasklist_lock for reading. Even then, actual reaping
> >requires a write lock.
> >
> >While the fact that the lock is global puts a ceiling in scalability,
> >the read -> write usage pattern exacerbates the problem.
> >
> >I have not seriously looked into this in the Linux kernel and it may be
> >there is nasty stuff making it complicated.
> >
> >However, chances are decent this is solvable with a per-process (not
> >task!) sequence counter updated on every reaping, reparenting and
> >whatnot in lists the caller would look at. The fast path should be able
> >to reliably walk the list and "consider" all threads without resorting
> >to taking the tasklist_lock at all as long as the counter did not
> >change.
> >
> >This is my $0,03. I am not signing up to doing any work here.
> >
>
> I dont think this series gets in the way of that tho. Claim
> and finish are split out, so a sequence counter fast path
> would replace how claim finds children, finish stays as is.
> Batch also takes the read lock once per call instead of once
> per child, so it cuts acquisitions today rather than adding
> new ones.
>
> The empty first call still takes it, same as waitid today.
> If the counter idea works that path gets fixed for both.
>
> Is your objection to the syscall itself, or just that the
> locking work should come first?
>

I explicitly said getting rid of read locking is of known real-world
benefit and should be done first. While I question whether the
proposed mechanism is all that useful, I was not protesting it.
