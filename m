Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019824;
	b=07FPPPORzfIt4G7402/nxl5VndelGcZIB0y6E/fapaykZUqy8/SbFXI+my8B9jK87o1T
	 C3UvtC+cvNG2ZxTeNA7Aseve4P6+2wLk+bm5JoiF/Hwvx+ZIEFhsG2EfyWQgwVWxrCTjl
	 olGLcYQtiTHF3Ny4Qm6LtcEu6ho8WVgFkWMm8ncAJvvEuZ4oZvcbePZrHeM0Ssu4VgaGv
	 6sps5GeowMmS4LIDdKxDRI7URIlqBbi+89cEGfOb4RKemp1b/HHZ565BSLGYEMzIyv6Ne
	 EFbxudJvgfiqLm3IzbtkixLMscMm4+TNKl5ctmKgxnNTYu2V5tEjtusPI1iH/4/x4jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019824;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=hwoLTWWFPSEGtQJ4lANJOPBYIinDEVb83tvMhbVPW+U=;
	b=47iotum4QeVUYIeJAtGIx7kYgoDyAB/TpVmJddyInAUkChcsf1CH/h2m70reQBdeVgeF
	 NlOCetcwOtAKWu/F46DI3QjwfXTa6LIv1ubD+VVZGJul5P3HJLgl5Oq12rMBZCwaxi9sw
	 qGHSQVnOgedwJ16wmY6kLILc44X/WsaWog70AyzioXxmL/haRVmvcYqu4RrQDcp5++NIs
	 NijjkNy/uoZoAWumhgove2w//TP7ul1NTkQOnEqVM/s1oej4tLeZsIgHd4/OTpSJYJs2c
	 dbB7j+vI1fV4PyFwSdcgquO8Ln5rQ53a2IFqjsSIHv+W94D0iiZ6Sif7AXTKwIzrhFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uziN462L;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D8B606A31A;
	Fri, 11 Dec 2026 20:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uziN462L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=hwoLTWWFPSEGtQJ4lANJOPBYIinDEVb83tvMhbVPW+U=; b=uziN462LwJIPTyZuZcnxF2c2+f
	d8xBpxsTn2Gb4iM4KCsoDYytmZ/aJiOZmSe/enZs/dJmEhm8C4yR4iLddtEDr+87MCKXxejWL0b+B
	TAmVjbVskpi7CO6AzxVoqXvggSZOPoS44F9lus6pC8g/nURQVMPnVXFwiGSzb2klJM8CW58TdJSrH
	yKRliD5DGB4IRf7umSZ8AXQTBeWMMZWjXwZjjY7yzuohUlUmceesRIRWibzqC4gc48YZASMbbmaoG
	k0N2RWOVO0sFjhEZU8up+pcg4fCwquNl/rHrk3YMoxKGf2vSu1M/zqR0C3DQ0PAlyJZaeflZlO7pd
	5MqEp2Ow==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6wc-00000001syk-2koZ;
	Fri, 11 Dec 2026 20:10:18 +0000
Date: Fri, 11 Dec 2026 15:10:14 -0500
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
Message-ID: <xqkqu3f5bmi3y22qmeoa3skp276qume5xv2tyjgtf6idoii5fe@ygzofdf7f4uz>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-2-liam@infradead.org>
 <11f63899-4729-43ee-b0c6-d6eeb605a1fa@kernel.org>
 <m3dcg36gq3dlnehkypdng66znrxkvqmtgy54ofwdjiemn4wvzc@uxqsptkwnb6l>
 <839efdca-ba0f-42de-8256-231e682c4a23@kernel.org>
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
In-Reply-To: <839efdca-ba0f-42de-8256-231e682c4a23@kernel.org>

On 26/12/10 05:58PM, David Hildenbrand (Arm) wrote:
> On 12/10/26 15:38, Liam R. Howlett (Google) wrote:
> > On 26/12/10 01:02PM, David Hildenbrand (Arm) wrote:
> >>> index 66600e82605c2..35f2c7f2693c6 100644> --- a/mm/madvise.c
> >>> +++ b/mm/madvise.c
> >>> @@ -985,6 +985,105 @@ static long madvise_dontneed_free(struct madvise_behavior *madv_behavior)
> >>>  		return -EINVAL;
> >>>  }
> >>>  
> >>> +/*
> >>> + * madvise_unfree_folio() - Mark an anonymous folio dirty so reclaim keeps it.
> >>> + * @folio: The folio
> >>> + *
> >>> + * Note: MADV_FREE may still have the folio in a per-CPU batch, so it is
> >>> + * marked even if it is not lazyfree yet.
> >>> + */
> >>> +static void madvise_unfree_folio(struct folio *folio)
> >>> +{
> >>> +	if (!folio_test_anon(folio))
> >>> +		return;
> >>> +
> >>> +	if (!folio_test_dirty(folio))
> >>> +		folio_mark_dirty(folio);
> >>
> >> Marking the PTE dirty might be cheaper. Any reason we go straight to the folio?
> >>
> > 
> > It is, sometimes, but not with threads.  As ASCII tables are awesome, I
> > will now use one.
> > 
> >                                pte dirty   folio dirty   folio dirty
> >                                                           + patch 5
> >     64K                              922           683           490
> >     1M                              2902          6493          4089
> >     16M                            38996        102127         62346
> >     64K, 3 other threads           10303          1377          1003
> >     1M,  3 other threads           12191         11341          7440
> >     16M, 3 other threads           65322        139170         87777
> > 
> > 
> > 
> > The pte is cheaper for a large buffer in a single threaded task, but it
> > costs a TLB flush on the next MADV_FREE. 
> 
> You'd assume that if you unfree that you actually want to use it and write to it? :)

I guess if you want to use it instead of make better numbers for ASCII
tables.. ;)

Thanks!
