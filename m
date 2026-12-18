Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797603732;
	b=WtHEd6MqPmB4wf0Ng+k0YpTrGcDr0TUvJS2Mws3d5VkTvMP3aw0wNVAvF3Z6PI2Zxu7d
	 1qSpwyNgTRh0aM0OrRKqpWbx9FBA2ZjtBtj01nlNGm+ylXqQZfWGljgBt4nIPWT97N+E3
	 NELwAtiBX4qB6glI5YTez8VVmChQYGV/rGTdf9piMr1v3mN3VPwiFwVx2Ld4L8f0nRr2U
	 ZOsNcZD88R2V2pumPNg8PbhLOYJqLbq5RFPxIbGSvJzHRTBVIKMyaXlLtUZV1ZBrlSOKm
	 5RMIB1WJfv8LF7clpO5TL/01TnqHOmFTAY/MKZLV+3N/rnPMSH0DQNYbb5zyLOEtmAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+pMXGZBH/wG6QsmK2SR9aeYQ+XpITBN0oHSA6ePP6xQ=;
	b=XtfUO+0rqnwyn3AhTftt4pxSehPFwZVFAMOb9mC2rxdRtXkxbkWC66rsgnAFiBltlLQJ
	 AnT4fVqnzoIOV1SYgxsLhJ6MgO4AHrXDbNFb1H7StVfUrq9+o55YMtqWrhmOivXRG+J7E
	 Usm9lqsCioKieWX88/ibIzVNFXfy3i9F3snCDemxtRLowJVJ/Qzg5cudTXB9a0BiTkcUg
	 eRsqWco6wjiJU6dEpla7v4QTzS4GJab5EX2alX9KshRhC3ogrxx70/4J3yc1ki+OD+w08
	 4Do/Ree5Lsqb2stOwqn27pCzNIfs5k6FLACq2n0KOK7Y3xrqsEyk2zlAmYrxk/SKCRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHw9DvOj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12B4606A32F
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 14:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A12B4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHw9DvOj
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5cd9b3131so216455c88.1
        for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 06:22:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797603731; cv=none;
        d=google.com; s=arc-20260327;
        b=lPMzAfLG9lwrDmvfrP7Tq1uFdxAG9VUcZe8dLGdzVyZGez9q2K8zZjG+tyHXSWgJvD
         fN1a37nG0xxurf5/yZjcpVIVXn4tjpaIOLD4AzZrEhiNsD1sMrliSCOgwPTcQG2xkAIe
         Goz5QA2wzsVSAJz6rOMwcYkUPVnaPONvuQi26j8JFDdiJTVyczqb93Qdada8rjwwM9Yv
         Uei8Y44sXvCeuGEMe/YyMYmo13BUntcDuIkDeEmsIOBOcIR863FlAfi1GlW9fQNtojb9
         l0wCVyoniZW+1kAmplNzC2c9uL8HGZR2iqFmJTfXCRM2sxDvI25/htkZ4sr2Vlscmjl9
         /d7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+pMXGZBH/wG6QsmK2SR9aeYQ+XpITBN0oHSA6ePP6xQ=;
        fh=xNV/gekb/cy0DZPXUJWwhrjV9j8Ij/UH7VvYN3RgImw=;
        b=sZoJXRZTCP/Eep2Gkmk7I2/NOqmr/jFu87zqZLXfm/a9MHrDh/3L9O7XiIKYxEayTl
         aRYPEc0GQ/lE7E8bii4wSy4wQgEALZ1lVKfAsfzPuwE92Qwi4rJhwDVDkGzkZaBNrpwQ
         ZJ5TjiiSbRdU1GRfvJvRzI87XkwL0O9Un5/VZO/563EqNWx38nxLUMDqarDHJG+G/2Tw
         ydKiGxOalTA4bRJr8n+ZE3sPqjWWgNKL3sUoswlWqyVAoWItEMKx7Wq7p/5tkbuf9SGL
         3WXGPsyqo1ONbaGz3btOpvVI97JJFqv+AIj/1w75ovfqLI7pEF1M63EFvpjRZP87L6eP
         JmWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797603731; x=1798208531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+pMXGZBH/wG6QsmK2SR9aeYQ+XpITBN0oHSA6ePP6xQ=;
        b=sHw9DvOjgnE8kRWMyXGbSwUhe1Bzvp0Db5iHt5wE+CZM+ZaH9jifuRx5hpp0LUCDk4
         XIF4KI8gNsZ+Ny3Xhx+OKpML3HTnAbLw5wYfFRAG8DBvhe+dJaoCSFuT16fQkXhNbN0g
         C9f+qxvP8A64cIqeubvCZoAShDWLi/ccKX5P1JRF+Zucva4LrtQAjwmBPFFqfqZDs4Oq
         n2QVMf71TPEnAEqpI5ZiRnyU80hohUJV3aQrFRbEJq8L9kH5vOciL8zTeGWzBAfIpDIL
         LyDzb6gZUr1Nwa4GI4cq5PzMzfBP/VSlXhwNIJCBp3D59Frn4qrv6tO0+R4RPp+C0Ldb
         P9Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603731; x=1798208531;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+pMXGZBH/wG6QsmK2SR9aeYQ+XpITBN0oHSA6ePP6xQ=;
        b=EtjlxUtFefzTrnlwJDDckGKFLnbug07ZXF6tKS283KU9BZBHS07Y78CyloGGhA1gOX
         4Mh9Cp0x2RFITm6T3nub9CRDj4yvqGkzk6uMN30Q6jP8cHKov3Mt/MIS1mFnY7Ysh2FZ
         QJx9E/G6G3la2KUJJMbYwp/sXz7JaM4db7USqRbCSMwlr5zyq8A5GzaozUMX5v2QpMaI
         rpTUdsT2KuflUs7CurHht16ftwh4He+FUtT/ZSkkLiDxXf4x7o/WA/DwBqc/HoJKXCpc
         1nzz5s5xQ4g2tJKnxnq5tewv1AFcLH/32L8YJsNK63VnxBjB9WTgkhEz7JwfmjDqr8WS
         BqMA==
X-Forwarded-Encrypted: i=1; AL+hErHDluh9pa7OPzrNBGjnkMDzAflmgUHJxSZNJBzg+PvaM1ugQyyGQUejE49BJIKXn7+FVRbfs02faK8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyn5Zb0b5gJsx21bm+m4l9Yi9WwAEB+sYSKxccmMFVgSAvIijH
	TTXTaeYl+vfFDoFNM6wYfB+Li9S3/mtX3VLeGplUaoRs8/x+ooBSvyZLsAO0ioAn3XjKX27DNQo
	OU401w00raFHB82YGEZWh5ubtzXsABQI=
X-Gm-Gg: AZFdTZcoiqP8QOFfJBBK3EUeQhN24RpKDX34MjuIDOIn3iMPkUTLzv2MRO4fDC7zNgm
	C1G3TdtablNYtylUGNSQMC9WoDaMbobhDaR+Ia30k1Zvjh3Sjcy2ordeCHvj37xEIRiIVG2P81L
	8CofKLrEggm2PzRnze+A5taoJmrbaB32gUK08n1ajkXO2qvvzd3WDMLzFLi+7emNziwPeMuICHu
	apAfGQufsdxe82khL31SGfxn+0DrvTSGDkS9f7DL97m8sGo/lygumlEKFuACbpXRl5I52TpYXIF
	G1XvoYhN+mOLs6GnGJVzVD1hosRYsYycPCBZ4jnSauP6olkHq8QMhF3fd0NAxBETtRiB+e9C6VN
	bo0GqeTtRnXuZUFfFbaDwbzXydefyGzEQnNpqGoymnJIIbkQM/OPqZsjuuLMWBC0TQhYtjYr464
	UCS5wbfZZn1c0mZ5dXuEcWdJKfyUTHfSs7w1RS/Ccv7FL+HQqwPw==
X-Received: by 2002:a05:7023:c9db:20b0:1b6:f9b:bdf9 with SMTP id
 a92af1059eb24-1c0731d28bbmr20037c88.11.1797603730476; Fri, 18 Dec 2026
 06:22:10 -0800 (PST)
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
 <fdb86316-28a0-4be9-a92f-20b75eaad1d1@kernel.dk> <ead78f46-f868-4d1c-8f07-ec8060c3e400@kernel.dk>
 <CAGudoHFf5ed7R=t7XR1-BLB0DUYkv5d4_Hj=DFRxTWz7S9nj7A@mail.gmail.com> <ab266018-f1ff-4a13-8dda-b52a214f2526@kernel.dk>
In-Reply-To: <ab266018-f1ff-4a13-8dda-b52a214f2526@kernel.dk>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Fri, 18 Dec 2026 15:21:58 +0100
X-Gm-Features: Aa3M54q4-XJorMw3JhlCNhZANNFk3zUz4QUtDtp5OS7uFZpya292q2CYhKEjlMM
Message-ID: <CAGudoHFsQgyw=_o8pgm7PgW9d7Gx-5S05LYyWZVZmPNdOm5gNQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
To: Jens Axboe <axboe@kernel.dk>
Cc: Christian Brauner <brauner@kernel.org>, Bradley Morgan <bradley.morgan@linux.dev>, 
	linux-api@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, oleg@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 3:10=E2=80=AFPM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/18/26 6:59 AM, Mateusz Guzik wrote:
> >>> Promising idea imho, I'll take a look at that.
> >>
> >> OK, so I did that, and ran some testing too. One interesting fallout i=
s
> >> that the mutex of the percpu allocator in mm_init() is the limiting
> >> factor for a plain fork(). That's kind of sad, honestly. Taking a look
> >> at that separately, not included in the below, just worked around it
> >> with vfork()/exec
> >>
> >
> > That's a known problem I ranted about at length. It has some
> > experimental solutions, but the work has stalled.
> >
> > See https://lore.kernel.org/all/CAGudoHHeqvtK83ub1FPuc4JYk4XMxPM+Es=3DP=
p3V0Zq-EKGBs5A@mail.gmail.com/
> >
> > You can probably add this to get rid of the bottleneck for the
> > benchmark purposes.
>
> Didn't care too much about it, just worked around it with vfork()
> instead. Separate topic, and didn't want to nerd snipe myself on that
> front.
>
> >> Find the mix of patches here:
> >>
> >> https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git/log/?h=
=3Dio_uring-waitid-ms
> >>
> >> A wait takes tasklist_lock for reading to look at its children. Each
> >> fork, exit and reap takes it for writing. With many CPUs, a workload
> >> that makes and reaps tasks spends most of its time on that one lock.
> >>
> >> This series has two parts. The first part removes tasklist_lock from
> >> the wait path. The second part lets io_uring reap many children at a
> >> time.
> >>
> >
> > The seqcount idea did not work out?
>
> It did, but it only helps to answer the "is there anything to report"
> side of it, reaping still needs the lock. Did try it and tested it,
> didn't gain anything on top for my testing. Hence I didn't include it in
> the series.
>
> If we want to reap without the tasklist_lock we'd need to exclude the
> write sections that do a basic EXIT_ZOMBIE check followed by an
> EXIT_DEAD store (eg reparent_leader(), __ptrace_detach(), the leader zap
> in release_task(), de_thread()) to avoid a  double release_task().
> That'd either be a cmpxcgh swap of all of those, or a lock. And the per
> process lock was a much smaller change.
>
> With that lock in place, the seqcount look on top of it benchmarkred the
> same here. In a 128 cpu vm, vfork+waitpid at 128 procs runs at 289k/sec
> on master, 379k with the series referenced above, and 378k with the
> seqcount added. With the per-process lock, it's entirely uncontended and
> hence there's nothing that the lockless path saves on top of that.
>

Oh, ok. you went further than I thought. I was merely eye-ing getting
rid of read locking in the scan thing and still needing the write lock
for reaping.

Not going to protest that. :)
