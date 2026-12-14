Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262948;
	b=AoH1WqUgoFZs05MUQ7Jg6ZXFkFrR4ak/pDRPaCNzDb+EJpIbrS3XemNUccEy2kT8+Dcd
	 c1Ml5LgYXU0j5KcC3O2CRNmnCzSehYz0g+DC/1BghWtTWiug8wCMZMnEtuln9hfg2J6pt
	 sVBI3TJ57epvsMLw+6le6TRBuJ6CzgegKLzrS5/tTf0gZEky9Ohx2qdTYaD3aAM03oXrB
	 sl7E2GP2XF6MCfj6ltBakFMz0zsDpGlmP3gk6vNmvFzCTNoj1Pa5gpOpUmUQELel+4yBi
	 8R7viqM9tnR4i3m52jLfid0WLDikqMiHLyvLoyE2L1Jv6Jjk1vHZA6dztU5QMQUaLfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262948;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uLcvJHIAJTXxUtM7fTbMY1FoxxWIrRwptmx6J3/7GEg=;
	b=aQGlpl8FPWWK1FiWYYuKn7o0fJ42A44LNzq0TO7/s0HD0P//bfiJ/TUasXmIRXYNdCkS
	 +u2933ghdtp42RejtnWShYuhz/eUZ6wVUN2Dbkhe2P21japWknbSbiob007dwTrMYlFu2
	 RN+3xEfnLBeQiGRX3TT9g8AEsO2wqJi4rM6VNGUEaqFKROjGLG3nLxYZ+Hj4//D4UiJHV
	 bA1n0+s9NOZ2xqeb83rP1PRqeUc7oGNegj55Jor8/NfciVIvtApIKyUVAQ0K0LNzKeSso
	 rbXZjO6+0VANgLfQ6SQgSu9lyWVtV6ZQejXev6faxtEBkLJEcMtYTGW+XEJhMEMFYrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4dRZuHn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C4F4606A329;
	Mon, 14 Dec 2026 15:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4dRZuHn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1AD01F01564;
	Mon, 14 Dec 2026 15:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262948;
	bh=uLcvJHIAJTXxUtM7fTbMY1FoxxWIrRwptmx6J3/7GEg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k4dRZuHnlp0HjPu+/u9iCtyxnJSRSSvcNLYdFpt3eKMkoqee977B1f0NOUHB8jvn+
	 1rgqj/suyN8EvvnluuCzQ1z57MVDTAlCKtD8nYlKorWCHedkg/0g3sDhtiUNAZK4Cb
	 kFZ/kzkC3nVmMqMFbRHLKppE5iJ127Mfln4wBeJzUhZF5z4pLt9XGzioAyQZwKjay6
	 Yn/QnHIkSJdbiGtXggaGnSHdMAS9d215x1DsKZ2y5VeURAoCjWFwdonX30HfLL31/0
	 9GNpZpFi1OOrxMp3FtZR7bx4cjbuL5+zSOQM1TYL582VnGJLTe7tFlX7t8bKq6lkFK
	 MnDMv0QMEv2PA==
Date: Mon, 14 Dec 2026 15:42:20 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>, 
	Hirotaka Yamagata <hiro@pisnp.net>, akpm@linux-foundation.org, linux-api@vger.kernel.org, 
	chrisl@kernel.org, kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, 
	arnd@arndb.de, hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
	cgroups@vger.kernel.org, jstultz@google.com, minchan@kernel.org, raging@google.com, 
	ishitatsuyuki@google.com
Subject: Re: [RFC PATCH 1/5] mm/madvise: add MADV_UNFREE to keep what is left
 after MADV_FREE
Message-ID: <ayAK8nY1eVuuVirb@gremlin>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-2-liam@infradead.org>
 <11f63899-4729-43ee-b0c6-d6eeb605a1fa@kernel.org>
 <m3dcg36gq3dlnehkypdng66znrxkvqmtgy54ofwdjiemn4wvzc@uxqsptkwnb6l>
 <839efdca-ba0f-42de-8256-231e682c4a23@kernel.org>
 <xqkqu3f5bmi3y22qmeoa3skp276qume5xv2tyjgtf6idoii5fe@ygzofdf7f4uz>
 <fdfc40cc-236b-480c-83bd-6696e7447e58@kernel.org>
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
In-Reply-To: <fdfc40cc-236b-480c-83bd-6696e7447e58@kernel.org>

On Sat, Dec 12, 2026 at 04:55:20PM +0100, David Hildenbrand (Arm) wrote:
> On 12/11/26 21:10, Liam R. Howlett (Google) wrote:
> > On 26/12/10 05:58PM, David Hildenbrand (Arm) wrote:
> >> On 12/10/26 15:38, Liam R. Howlett (Google) wrote:
> >>>
> >>> It is, sometimes, but not with threads.  As ASCII tables are awesome, I
> >>> will now use one.
> >>>
> >>>                                pte dirty   folio dirty   folio dirty
> >>>                                                           + patch 5
> >>>     64K                              922           683           490
> >>>     1M                              2902          6493          4089
> >>>     16M                            38996        102127         62346
> >>>     64K, 3 other threads           10303          1377          1003
> >>>     1M,  3 other threads           12191         11341          7440
> >>>     16M, 3 other threads           65322        139170         87777
> >>>
> >>>
> >>>
> >>> The pte is cheaper for a large buffer in a single threaded task, but it
> >>> costs a TLB flush on the next MADV_FREE.
> >>
> >> You'd assume that if you unfree that you actually want to use it and write to it? :)
> >
> > I guess if you want to use it instead of make better numbers for ASCII
> > tables.. ;)
>
> ;)

Yeah I think this is best overall, both ways get the lazyfree'd range to be
not-freed, but khugepaged will collapse a pte_dirty()'d range (not dirty folio
range if pte clean), and NUMA balancing will also not skip if pte_dirty().

So get some 'bonus' properties too that way.

And yeah, the flush might be pricey but obviously as David says you would expect
somebody to be wanting to write to that range afterwards.

I guess there's also a bit of a philosophical problem here  - if I may (sorry
:P) - presumably MADV_UNFREE has no way or rather doesn't at least see value in
failing if it encounters already-freed parts of the range.

So what does it mean if a tree fal... err, a range is 'un' freed having been
freed?

I guess as long as you manage expectations - if there's stuff still there it
saves it from lazyfree, if it was already freed tough luck right?

But the invariant being that after you've done it, nothing more in that range
will be lazyfreed.

Actually, how does it work in terms of ranges that are currently non-present,
e.g. undergoing migration?

Because if it skips those, then that invariant doesn't hold, so I think the
series really should be clear about establishing that invariant.

For me I'd find it very confusing if I marked a range as 'unfreed' only to find
that some of it got migrated, retaining lazyfree, then got freed later.

I think that would have to definitely be locked down right?

--
Cheers, Lorenzo
