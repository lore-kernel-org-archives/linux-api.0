Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913504;
	b=Pz9Ws5B5rDxnWovabYZERORqvWB8TkBrT7vHCkJMGR/pA/Jypm/V/UE2qbTVgkYgXJ+M
	 nPtC00W9GyHpIOt/i7L3ZChB7Wd5HvXBUEcsrUjsRdFuAJ10q5lUUjXN3JmSeTf/+gV0V
	 kA+qrjvltfDdCwD516urZV9GuwcD3Z7ls79zZMG8S8SV2+5Jk+b9oE7WNO88/NDMVDIMu
	 tP7PTOh9yAskywp6m2uME0rRuqZXgIVSxUjSu0GvXnCKJaKMFnChvtCVucvv5uOwXJewr
	 Af5W94EmUbVgo0QqDMrbOVTUqYU5BaYrxQiAlBfesYE2fRjdxsmlERhBrGzjxVMitXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913504;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=uZFUsa1N1Se48pOh4QtCY7T0NR7VahQaZdk1T+4Rlo4=;
	b=NVdlBZQ/eqJQ/Eqb2visU1BOtqaGBkw7AGBUZXkqojTDyVyuJT9fTgPQ0fZd61b0w/GS
	 2PZGL4Rgd2TWddNrsQZLIEvXr12/5Nom1OKtyq4uN+XSReFHPqtBCRZXuaVZOL8VQ23QD
	 sK8O0Z5iGGWHVWCEH/sppam+eZzTcL7aRhaRrhbVXqAcsPmfdiLkReGMYtdDO8+eGqZFa
	 T9nJBv2EX3plTRHWgdhirQcgGYnx90sVCtITMKUdwIehUj0TazsR0BohcLezU+DgW5U+L
	 4VvXrsjRJYdRjaYBn2XjUD4ye+VIspXRGbUvjbTFyAmoqXySfluQm/k73mXWd8yasGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="z12B/pnh";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32419606A31A;
	Thu, 10 Dec 2026 14:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32419606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z12B/pnh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=uZFUsa1N1Se48pOh4QtCY7T0NR7VahQaZdk1T+4Rlo4=; b=z12B/pnhuQ1w8KjE56psJyma32
	TeTU4lsMCWoqRWkYJyEpOxWIGS8fXhcOvEADp5GtLJ2zn5fI8qsfkcIzJ+DNbBPzhgbLg9ldDAs60
	mODC+SSZqO9vFC6ECsEh4r74JFyC+GYdMkzA5yKLyj08VeurrwyXg6XuzyOZHaDn6rON14iaRzjm3
	H23KRm9XJ/CLM+udS+USI515hb8wCo3tm0t0C/bT0wcZ5gdmtD7gt6pbqv/h/c2Dw9WY4bPAeZBMq
	tRv4p7jNs10DYDFbjIsP0T3z4qitocLATheWZEFo9kMj4f+YB1nVRHLhZ8esMQQxBC0hYaL7YnbrX
	4HBHhdUg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfHk-0000000FYEk-2f9I;
	Thu, 10 Dec 2026 14:38:16 +0000
Date: Thu, 10 Dec 2026 09:38:10 -0500
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, ljs@kernel.org, 
	akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org, kasong@tencent.com, 
	rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, hannes@cmpxchg.org, 
	mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org, cgroups@vger.kernel.org, 
	jstultz@google.com, minchan@kernel.org, raging@google.com, ishitatsuyuki@google.com
Subject: Re: [RFC PATCH 1/5] mm/madvise: add MADV_UNFREE to keep what is left
 after MADV_FREE
Message-ID: <m3dcg36gq3dlnehkypdng66znrxkvqmtgy54ofwdjiemn4wvzc@uxqsptkwnb6l>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-2-liam@infradead.org>
 <11f63899-4729-43ee-b0c6-d6eeb605a1fa@kernel.org>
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
In-Reply-To: <11f63899-4729-43ee-b0c6-d6eeb605a1fa@kernel.org>

On 26/12/10 01:02PM, David Hildenbrand (Arm) wrote:
> > index 66600e82605c2..35f2c7f2693c6 100644> --- a/mm/madvise.c
> > +++ b/mm/madvise.c
> > @@ -985,6 +985,105 @@ static long madvise_dontneed_free(struct madvise_behavior *madv_behavior)
> >  		return -EINVAL;
> >  }
> >  
> > +/*
> > + * madvise_unfree_folio() - Mark an anonymous folio dirty so reclaim keeps it.
> > + * @folio: The folio
> > + *
> > + * Note: MADV_FREE may still have the folio in a per-CPU batch, so it is
> > + * marked even if it is not lazyfree yet.
> > + */
> > +static void madvise_unfree_folio(struct folio *folio)
> > +{
> > +	if (!folio_test_anon(folio))
> > +		return;
> > +
> > +	if (!folio_test_dirty(folio))
> > +		folio_mark_dirty(folio);
> 
> Marking the PTE dirty might be cheaper. Any reason we go straight to the folio?
> 

It is, sometimes, but not with threads.  As ASCII tables are awesome, I
will now use one.

                               pte dirty   folio dirty   folio dirty
                                                          + patch 5
    64K                              922           683           490
    1M                              2902          6493          4089
    16M                            38996        102127         62346
    64K, 3 other threads           10303          1377          1003
    1M,  3 other threads           12191         11341          7440
    16M, 3 other threads           65322        139170         87777



The pte is cheaper for a large buffer in a single threaded task, but it
costs a TLB flush on the next MADV_FREE.  With other threads running
that is ~9us per call regardless of size, so 64K goes from 1.0us to
10.3us.  The use case in the volatile ranges cover letter is many small
buffers in a threaded process, so folios seemed to fit better.

I don't have a user for this myself.  Hirotaka, John, does this work for
what you need?

Faster chromium wbn.. less vma code to do it would also be nice.

Thanks,
Liam
