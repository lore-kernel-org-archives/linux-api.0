Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402048;
	b=O5NdDuI9pICcdXYUx9Dv25xI61e58gW14+OYv/egS6+GzOqVofkjM6h1eK7cWJ3GTcZ4
	 mTMp8jrWfw13m6j5hWJwMa+rDqd5j+52SslwBx2oPB9g78+6Mm6IN55FnI0tclyRhCjeQ
	 GbUqbJrIYOB9cWK3iF9Q40EfJWYsCoDuUpRoP+VWubLohh67hwWgxORUJ0+bEeQPrtAjE
	 ibf38kpDZ4KQHV42b2n9gSPSBLe/oZA62VrqiI/Zz3wQ5ttaQRFXnF5qFWR6MRb1FGDBU
	 htGtndn6Wtnkjy9cS0EjEje69XCUx85pJFc/oirAv1d9o9+w969gC+6cYXj/SaKbElw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402048;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=mdCfyIubi4D+/BYKEEasZ5ZEgobHPimeItOMJM9CKfw=;
	b=hab8C02yG7OdH0B7NZSkWbHwwQNL7VrtoavHXP3c2h+OlFsWywX27uAE+h2u3msqp2Ta
	 1ox9i+r4Cp4TAnPboLg8Jl7T7nH3XBHs/TZol4LLzukchxZFsZcSIbUeYvFiBFV28+0ZF
	 zmkZXUhniiUCNggaxFX8wp/ZskZxVBjeis4UA6FBV9n8ZZgPAcDsYm67YgZuSSNdxY69l
	 bkP9jQyqnD6YN5dSVnNIJWCBFofIQmk/AsnLeFyiP4jsudeftlEWYNTtwGAXF6yu66pj+
	 D+JiuDr3SJWrfOj/AcrWo8D9jnAAmt7tq61gi6/y9+9xCI+dTCaEgCeFhn+1V2hktWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=emOpRYAw;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F49606A32D;
	Fri,  4 Dec 2026 16:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F49606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=emOpRYAw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=mdCfyIubi4D+/BYKEEasZ5ZEgobHPimeItOMJM9CKfw=; b=emOpRYAwM5aVWJakj6gKE+W8XY
	6yZB9vUHu9cONMp2I5Ppk70MlfJE3w1f1kQpeEkMDa3df/+4D74xB9blrzDggPx5EN5NYeNfMTuDu
	EpfRoY0wabUaPGdJ7cfredBSIprL/xo3ny+4m7onWIVpz0RiMUAORqkNWw5l0ko2kcAVDWg0xhF1a
	3MnfLKsw8MdYhheKwrPOWQu94fQdZgxmsq0tJ7xq2GgdKxK1p2tkHm28sM/jgx9b5Ma90HGEn1zyr
	pOuFMoi+EnE+gRmB2HQWS1ixsI/ViMo9tdxKm6MV1B0nllgXxRphgBGKyH9FFMmYsknv9CqxuPBFN
	1izGlObA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWEQ-00000000wbR-0Ohf;
	Fri, 04 Dec 2026 16:34:03 +0000
Date: Fri, 4 Dec 2026 11:33:53 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Hirotaka Yamagata <hiro@pisnp.net>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-api@vger.kernel.org, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
	cgroups@vger.kernel.org, John Stultz <jstultz@google.com>, 
	Minchan Kim <minchan@kernel.org>, Alexandre Marciano Gimenez <raging@google.com>, 
	Tatsuyuki Ishi <ishitatsuyuki@google.com>
Subject: Re: [RFC PATCH v1 0/4] mm: port MADV_VOLATILE and MADV_NONVOLATILE
 to v7.3-rc1
Message-ID: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
References: <20261130083407.2669584-1-hiro@pisnp.net>
 <fe03a116-276d-4871-9a0e-fa4e47f4ff53@kernel.org>
 <aw2h55kj_h0uC7UA@gremlin>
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
In-Reply-To: <aw2h55kj_h0uC7UA@gremlin>

On 26/11/30 06:18PM, Lorenzo Stoakes (ARM) wrote:
> On Mon, Nov 30, 2026 at 11:39:45AM +0100, David Hildenbrand (Arm) wrote:
> > On 11/30/26 09:34, Hirotaka Yamagata wrote:
> >
> > Hi,
> >
> > > This RFC series revives and modernizes the volatile ranges patchset
> > > originally proposed by John Stultz and Minchan Kim [1].
> > >
> > > Volatile ranges allow userspace caches holding regenerable data (such as
> > > decoded image bitmaps or other private caches) to mark private anonymous
> > > memory as safe for the kernel to discard under memory pressure,
> > > bypassing swap. Such ranges are marked via madvise(MADV_VOLATILE).
> > > Before reusing the buffer, userspace calls madvise(MADV_NONVOLATILE),
> > > which unmarks the range and returns 1 if any pages in the range were
> > > purged while volatile (or 0 if all pages remained intact).
> >
> > We have MAP_DROPPABLE nowadays, I don't think we want more of that.
> 
> Yes exactly.

MAP_DROPPABLE is fundamentally different than what they are trying to
accomplish.  They want to be able to mark something as recoverable from
the userspaces side of things after the mapping exists.

MAP_DROPPABLE is permanent for the whole vma with no notification to the
userspace application that it happened, MADV_VOLATILE would be for a
section at any time.  On reading it sees zeros vs a SIGBUS.

> 
> And also absolutely no to this pattern of:
> 
> 1. Create an unnecessary new file for something
> 2. Redirect an MADV_xxx to that file, maybe some hooks
> 3. ???
> 4. the control of what the MADV_xxx does sits outside of madvise now.
> 

yes to all of that, plus..

There's a race as noted by the bot.

It holds the anon_vma interval tree lock which would be a problem
for forked processes (affecting COW users too, I think?)

Checks up front, but not all of them?

> >
> > >
> > > Unlike MADV_FREE, which silently zero-fills dropped pages on re-access,
> > > calling MADV_NONVOLATILE before reuse gives userspace deterministic
> > > notification of whether cached data was lost without having to touch
> > > every page.
> >
> > We do have userfaultfd missing faults + rwp (read-write-protection). Can't we
> > build something based on that instead?
> >
> > We currently disable uffd with MAP_DROPPABLE, but maybe there could be a use
> > case for it. Of course, you can also build it based on MADV_FREE instead.
> 
> Well we'd need to have a compelling reason to combine the two I think :P
> 
> But in general agree with - check to see what tooling there is already before
> making a big, invasive change to mm.

This would work, probably.  Since this is the second time this has been
suggested, it seems like a pattern to spend some time on.

MADV_FREE will allow you to see either someone trying to write to the
area or faulting it in, which seems to fit the usecase.  The only
missing piece is that uffd can notify you that you have lost data that
you are in the process of using - That data that you just reconstructed?
We wiped that.

That is, MADV_UNFREE does not exist - You cannot say that you're not
done with something that you thought you were done with.

You might be able to do it this way:
register uffd for missing faults
MADV_FREE
before use MADV_POPULATE_WRITE (-efault == reconstruct it)
UFFDIO_COPY and populate.

This does work, but it's not ideal.  Really, I think to use this
meaningfully how they intend, we need an MADV_UNFREE mirror call.  You
call MADV_UNFREE to set the mappings as stable, then check your local
tracking if you have to recover what was wiped.  Local side is kept up
to date by UFFD.

The dropping will probably happen faster than what they wanted here but
it's a lot less complex.  I'm not really sure how this would benchmark
compared to the scheme they're proposing.

If performance is important (when isn't it?), then you may want to
concentrate you efforts at the code paths of uffd and falling back to
the mmap read lock vs the per-vma locking.  It has been a while, but not
long enough, since I ventured into uffd.

Thanks,
Liam
