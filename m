Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914264;
	b=4x/yFZcQuOUpM1Ym/bFK6WraFODakQh8sXgCgUQCZZcj5QL52J4Uohyq1xruFMKjd6bb
	 ICAaIEG5/IgHc1gyaJ7UUSOkcd7RyNrV3nQ56kXe833j69e25qdcI791teamyRwyy/61o
	 QWT30h/hMB4thIqR57ARulrWCJGLs4QHe4xtcA3UWbxAROKkq7b+Ni/6obV7tbQh+DOuO
	 TVV7WydqV8cQLSSpCuH8qgI2OU+FjLsiIEtvx2EkCNhyVJwjMm97aTDYWbUCOo4ZJmlyy
	 HejGuEutoM7+vfqF5YvslHMqd6TEKve6zcB6klcfXWqguvV1JmUYNY2cG/3buqzp8sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914264;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=GxLP3+Zla5mA7vuF6iGJnS8qHuAW2LLwEbDee1qfjrQ=;
	b=OTPQ40/kq3a5U1zt/fbQXbUVWqKc9RRxROT1WZctYFsumn2SZ/9tbCTZ51T3s+qeySMH
	 plc+TtIwRkoyxN9B4cfuNtqcgaDRmBGqX0nwPlNclS1EyZNn1rgp9wG+8C9YIQAIs9Xrn
	 yubivIYn1E/Mb8G4rySEj5EBUsmy7kM+2j1CJ/sz2J4HT/0FugxkN/dEYyDKS3eH8YfyC
	 fQFoHkuakZZvJpf+7tsawuY7CEVZMcR6z3xdTQ1uEqUnInpte/c1sfJOfAby17I4MgHQS
	 OeDViUuTB5glWXv1kUeCi2R8J+SJ+j00OhIgm5q5Fm+YvQo1sYlDrUmKNveGN3aMntA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Y6YiZRx;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA263606A31A;
	Thu, 10 Dec 2026 14:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA263606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Y6YiZRx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Transfer-Encoding
	:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=GxLP3+Zla5mA7vuF6iGJnS8qHuAW2LLwEbDee1qfjrQ=; b=0Y6YiZRxVgo5iUYYMzo56udQXv
	ZQs7F8780LnWIQzFBp6CNXYQpc3FE1QQLeuBeIdwZhsAGy7/10R1X4ns5OwjimKVYobLls75VOWBK
	sprdDIxTr619NSJSNoGupUA04PGw9l/BozUvuEIKLJG0jxJ55/oXmDvSzvbkUEDZPKmlx9mr5fV9Z
	LwxVnDz4Z4qFtmIpKL3lnB8iaiwGZGvsB7x3W6NAPDLHLdz6bf78G2Qr4gOl5MPo3dUcQnvFxWJ8Y
	EJB9z0Pnh9lEJvxCZylfucVwvAOHtuQW4q6XlTqxJS6AAzkY0FyHDvjidTzQTTI2JIydIfiTjE/vn
	s4S66+9w==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfTz-0000000Fai3-3y2S;
	Thu, 10 Dec 2026 14:50:56 +0000
Date: Thu, 10 Dec 2026 09:50:53 -0500
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: John Stultz <jstultz@google.com>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, ljs@kernel.org, david@kernel.org, 
	akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org, kasong@tencent.com, 
	rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, hannes@cmpxchg.org, 
	mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org, cgroups@vger.kernel.org, 
	minchan@kernel.org, raging@google.com, ishitatsuyuki@google.com
Subject: Re: [RFC PATCH 0/5] mm/madvise: add MADV_UNFREE
Message-ID: <ap45rgsbojf3e7hh5lb3bdjnfn6j6b5svz3fxc6pxkvq6ctmde@qnl3qykjs56k>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <CANDhNCqPNt9bYZeOOu5TLQn1Xjxa8TQ08P3_E8jdqt1EGcS9qw@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CANDhNCqPNt9bYZeOOu5TLQn1Xjxa8TQ08P3_E8jdqt1EGcS9qw@mail.gmail.com>

On 26/12/09 12:56PM, John Stultz wrote:
> On Wed, Dec 9, 2026 at 10:32 AM Liam R. Howlett (Google)
> <liam@infradead.org> wrote:
> >
> > The volatile ranges RFC [1] wants a cache to be able to give buffers up
> > to reclaim and take them back before use.  The replies pointed to
> > MAP_DROPPABLE, userfaultfd and MADV_FREE, but the only way to undo
> > MADV_FREE today is to write to every page.
> >
> > This series adds MADV_UNFREE to keep whatever MADV_FREE has not freed
> 
> Very cool!
> 
> > yet.  It marks the folios dirty, which reclaim already checks, so there
> > is no vma flag, no vma split or merge, no TLB flush and no change to
> > reclaim.  Pages that are already gone can be found with userfaultfd
> > missing faults.
> 
> So, my involvement with volatile ranges was about a decade ago, and
> the userfaultd work was just landing back then, so forgive some of my
> ignorance!

Thank you very much for taking the time to chime back in and
provide a summary of your proposal outcome.

> 
> I suspect it might be worth adding some extra explanation here on
> expected usage with userfaultd, since a source of contention with the
> old volatile range series was around the different semantic modes it
> might provide so that userland could know if it needed to re-generate
> data.
> 
> Initially it was just a binary return value when the range was marked
> non-volatile (UNFREE here) if the entirety of the range was in-tact or
> not. So applications knew if they needed to re-fill the buffer before
> they used it - lets call this the "simple" method..
> 
> Then folks proposed an optional "lazy" method where you didn't
> necessarily need to mark a volatile marked range as  non-volatile, you
> just used the range and we'd hit the task with SIGBUS if it traversed
> a discarded page. From there in the signal handler the application
> could mark the range non-volatile (which still would return that pages
> were discarded) and re-fill.  This method seemed very useful, but also
> was also pretty complex to explain and seemed to give reviewers the
> most pause.
> 
> It looks with this series, working with userfaultd would require the
> common usage be closer to the second lazy method, as (if I'm reading
> it right) the UNFREE doesn't seem to return any detail as if a page in
> the range was discarded.
> 
> This may be a little more complex for applications to utilize. As it
> seems to require them to always have an async design around the task
> being stopped on a fault (potentially even after UNFREE was called)
> and having the userfautltd thread to id the buffer and do the re-fill
> (or I guess have SIGBUS handler with UFFD_FEATURE_SIGBUS?).
> 
> So I wonder if it might still be useful to have some return value from
> MADV_UNFREE to signal pages had been discarded?

I don't think this is too difficult to add.

...but the migration of entires will delay the call return.

And never written pages would be reported as a lost page (does it
matter?)

> 
> That might widen its use for folks who are more comfortable with the
> "simple" method managing things on a per-buffer basis rather than the
> more complex page granular "lazy" method.
> 
> Though, I may be just reading this wrong, so apologies for jumping in
> with a very out-dated and foggy memory!  Either way, I'm excited to
> see efforts on this sort of feature continue and very happy to see
> others make progress where I couldn't.

No apologies at all.  Thanks for chiming in!

Cheers,
Liam
