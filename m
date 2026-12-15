Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355214;
	b=gDMQixVqASy+QpEpGp0xX9uiqNHJnl5zkZ3uf17qTvdngXLI/352WxnD6LfNZwSVw1rc
	 RZdl9nCsOiVQ7xYlOHeawpdEvOK6YGTEZCf7vVzK8sliwIDAw/PHn3nCA1vEs2rTaDHmd
	 0a61vhL9jzflKWH6vcop0vOm3gF2WupNLBEPALs+6300BWp1iLTy0zJqevYq1wAmkkQdb
	 G9PDAe2TZaoNOO/N2YyTgf93l1u2o/lnyd2rhoR0QqMgMH+GPCPARxaqs+9NGok+GzYDQ
	 869IdsiA6+CnZeuPZHBZ/cpkAVx/pemiWfYgcdK3bFi2zwOeQs280GIjZ+wiZ9jtKBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355214;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=EcC08TyvqnuHng//pGCLh/b6WVNfQatnddg0kCeGf14=;
	b=VXAouxsM0qSZv1kV02OsB627UW/eAVcdLKnvM5mzudWbETXpaZzIeEC5NC1GD0OQeD3F
	 YjoObbiEi56Td9FfwjzYTnX7+ggXopw23J3/3fxVa213kj3pBBt9YPHs7L7wB1HIHZkaa
	 KFJbUGVrLK4sB+aXL7/IRCQFx2MbJQtls7Js+k0fNB1p8zLBFaxgQXeF4bXsfya0o4pgB
	 RGgEf70l8ErgEqrZJAO6jr8+DPga8S77ftgaw0Y/M9a9y/FMAQyaGkq4Q/sptXQI8Pnuw
	 WNzLFF+e/8v41zjmGBFScdGX1ODFUzz2/YXE3Lyaghm7j/LBy/JmckbJHKnnnfhpyuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="lWJ1XU/8";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301CA606A321;
	Tue, 15 Dec 2026 17:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 301CA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lWJ1XU/8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=EcC08TyvqnuHng//pGCLh/b6WVNfQatnddg0kCeGf14=; b=lWJ1XU/8DIgJhSXi+wHG/OmNRc
	vQBiyfoYoDUc4pZVvYZ5rGWLolAIuYCFXwumDMoWT8l8vEyU2Av8ZN0epPJnC59N6xi5MzU6atuM8
	ngiThl2bWqSOfCAGzbudvinpE36aXWXPLxGaNyLKGd3MWBBEImuwKELBZIlnvYKreH9zSKifhpl8k
	YJfp/ls/0Zdu3aU3m44eSsvExWc9DZqHXcpYJqOqOBj7s/RJRYrbDNb6yg5LMk3VH79GxRwNjC5KP
	LayuVWLHs3b1iVa532NCSnwlsvac8Ctp9xGmpCEGiC51yiIml9zIF7kkHAr+9x9MgVhE7SdyITyoK
	07yyuz8Q==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWC7-0000000BG0I-0RUT;
	Tue, 15 Dec 2026 17:20:07 +0000
Date: Tue, 15 Dec 2026 12:20:02 -0500
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Hirotaka Yamagata <hiro@pisnp.net>, akpm@linux-foundation.org, linux-api@vger.kernel.org, 
	chrisl@kernel.org, kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, 
	arnd@arndb.de, hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
	cgroups@vger.kernel.org, jstultz@google.com, minchan@kernel.org, raging@google.com, 
	ishitatsuyuki@google.com
Subject: Re: [RFC PATCH 1/5] mm/madvise: add MADV_UNFREE to keep what is left
 after MADV_FREE
Message-ID: <vjmebl6dtxlgwhv3thvuxy2pdbkn5gj2464u2yjhnasznvozul@z4wbsgvmmhcn>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-2-liam@infradead.org>
 <11f63899-4729-43ee-b0c6-d6eeb605a1fa@kernel.org>
 <m3dcg36gq3dlnehkypdng66znrxkvqmtgy54ofwdjiemn4wvzc@uxqsptkwnb6l>
 <839efdca-ba0f-42de-8256-231e682c4a23@kernel.org>
 <xqkqu3f5bmi3y22qmeoa3skp276qume5xv2tyjgtf6idoii5fe@ygzofdf7f4uz>
 <fdfc40cc-236b-480c-83bd-6696e7447e58@kernel.org>
 <ayAK8nY1eVuuVirb@gremlin>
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
In-Reply-To: <ayAK8nY1eVuuVirb@gremlin>

On 26/12/14 03:42PM, Lorenzo Stoakes (ARM) wrote:
> On Sat, Dec 12, 2026 at 04:55:20PM +0100, David Hildenbrand (Arm) wrote:
> > On 12/11/26 21:10, Liam R. Howlett (Google) wrote:
> > > On 26/12/10 05:58PM, David Hildenbrand (Arm) wrote:
> > >> On 12/10/26 15:38, Liam R. Howlett (Google) wrote:
> > >>>
> > >>> It is, sometimes, but not with threads.  As ASCII tables are awesome, I
> > >>> will now use one.
> > >>>
> > >>>                                pte dirty   folio dirty   folio dirty
> > >>>                                                           + patch 5
> > >>>     64K                              922           683           490
> > >>>     1M                              2902          6493          4089
> > >>>     16M                            38996        102127         62346
> > >>>     64K, 3 other threads           10303          1377          1003
> > >>>     1M,  3 other threads           12191         11341          7440
> > >>>     16M, 3 other threads           65322        139170         87777
> > >>>
> > >>>
> > >>>
> > >>> The pte is cheaper for a large buffer in a single threaded task, but it
> > >>> costs a TLB flush on the next MADV_FREE.
> > >>
> > >> You'd assume that if you unfree that you actually want to use it and write to it? :)
> > >
> > > I guess if you want to use it instead of make better numbers for ASCII
> > > tables.. ;)
> >
> > ;)
> 
> Yeah I think this is best overall, both ways get the lazyfree'd range to be
> not-freed, but khugepaged will collapse a pte_dirty()'d range (not dirty folio
> range if pte clean), and NUMA balancing will also not skip if pte_dirty().
> 
> So get some 'bonus' properties too that way.

That'll be addressed in v2, it marks the ptes as dirty.

> 
> And yeah, the flush might be pricey but obviously as David says you would expect
> somebody to be wanting to write to that range afterwards.
> 
> I guess there's also a bit of a philosophical problem here  - if I may (sorry
> :P) - presumably MADV_UNFREE has no way or rather doesn't at least see value in
> failing if it encounters already-freed parts of the range.
> 
> So what does it mean if a tree fal... err, a range is 'un' freed having been
> freed?

In v2 it will return 1 to let you know, or you use the uffd to keep
track yourself.  The return of 1 seems to be a good 'simple' use.

> 
> I guess as long as you manage expectations - if there's stuff still there it
> saves it from lazyfree, if it was already freed tough luck right?
> 
> But the invariant being that after you've done it, nothing more in that range
> will be lazyfreed.
> 
> Actually, how does it work in terms of ranges that are currently non-present,
> e.g. undergoing migration?

v2 will wait for migrations to finish, it was a bug here.

> 
> Because if it skips those, then that invariant doesn't hold, so I think the
> series really should be clear about establishing that invariant.
> 
> For me I'd find it very confusing if I marked a range as 'unfreed' only to find
> that some of it got migrated, retaining lazyfree, then got freed later.
> 
> I think that would have to definitely be locked down right?

Yes, that has to hold.  When you say you need the data it cannot
disappear because you said you can live without it sometime in the past.

Thanks for looking at this,
Liam


