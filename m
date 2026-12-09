Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785112;
	b=ww4pHcikYE50y/oXNa9ZccBq/Qz2DW2MaCn3noVyDKMU49tp1KSZEtHX97Mi5mc5brNF
	 BuMHCfxcSpdwVIevh4pIaqEeNkwSMTnL1yY3Wvy3GtYE1pOtXcHx92jdxGDxQc6+pdwKJ
	 ZST55/gSrpimHhIBTPWk+QO1QiJ58EMQ5ZBeTpnOr1lDTNxF62NYJgB5oX5Zh9XHhyIKS
	 ryVU/cqtX8Ib2AnbdvLcxdaEOKLTJcrWBNGa7SiW9aUfx2+PPv7w+Chm3XSYa52Ql2n4n
	 u512f6QyzHhDSY6ofTHoaikdIF+sF0xzPioXrsRx5PHIh1OsgKdhoEO7iwpruSUPLqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785112;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sSC8ci+rnSftdsqBcG7sbOgiB2zyePuhjwDAriBiJbs=;
	b=VfGjd8XxjdDGKdeW8Ju/fZiT0UpT28U2bB0B571B2szHbLN0vqAlR3DTWingY/oWZ2eE
	 izWM68NafBkfMhuOtSlyxY0yWDA9mCC24MhpJxmKO/gR+astSDzoGQPPlmGKHHPSSP6J1
	 rbofH2Dp5poiaPXBb8FNoK3+pmuoSnEg87rkSN2hMyMszZV/SZpoDe1Dz2wtYxkdMnvvn
	 NANh4YA4amBq8r+v9sqojHdiiB5Iv2Kocuib66D8NV35MZFVlCpOmRc/V2ou3E3JQSlMT
	 j5BqHgxavj6s62SAa1o9Fu+t28NYXC9c3an51MtsO/D9NZylDq+GVg/c+0VXFKTzVtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdwOwgJg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D26A606A31D;
	Wed,  9 Dec 2026 02:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdwOwgJg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B96A71F0092B;
	Wed,  9 Dec 2026 02:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796785112;
	bh=sSC8ci+rnSftdsqBcG7sbOgiB2zyePuhjwDAriBiJbs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JdwOwgJgF1e1YKwGl37yoim/IHw/OAQ3cnEBEdfYtctLFIiDV5S4V6CL/yGynoxyL
	 w5t3Tj4AMJgMX6MwvPhEPnlWUe2PVlOvAto1SLW72Otafqy6sdml4k8b5dL3TVRVvk
	 yqJFoTd6y/pVddc6BwvMsqe2Ke4ANZV6m1l8yHr/ueRBOwWw4wjiCuzNEXcGEC2hXx
	 5mts2ItmPWSqC5qkrsxb1KX4U324Gv2OCNV7m6bTm2bH9eL/6UHN5bYStG/cAHNyR0
	 N9Zbrl9vzdWS+60jwagHzjy+LgeQvit3KWqaSIcnqEjBkx98agHHk0Wumt2G0/ZfJB
	 +lXHJ3aeNgYrA==
Date: Tue, 8 Dec 2026 18:58:29 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz,
	mcgrof@kernel.org, petr.pavlu@suse.com, da.gomez@kernel.org,
	samitolvanen@google.com, atomlin@atomlin.com,
	akpm@linux-foundation.org, wufan@kernel.org, paul@paul-moore.com,
	jmorris@namei.org, serge@hallyn.com, stephen.smalley.work@gmail.com,
	omosnacek@gmail.com, mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org, linux-modules@vger.kernel.org,
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org,
	linux-kselftest@vger.kernel.org, bpf@vger.kernel.org,
	zohar@linux.ibm.com, dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com, linux-integrity@vger.kernel.org,
	pbrobinson@gmail.com, zbyszek@in.waw.pl, hch@lst.de,
	mjg59@srcf.ucam.org, pmatilai@redhat.com, jannh@google.com,
	dhowells@redhat.com, jikos@kernel.org, mkoutny@suse.com,
	petr.vorel@gmail.com, lennart@poettering.net, kgold@linux.ibm.com,
	linux@weissschuh.net, Roberto Sassu <roberto.sassu@huawei.com>
Subject: Re: [PATCH v7 01/20] lib: Add TLV parser
Message-ID: <20261209025829.GB2380@sol>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207144609.401439-2-roberto.sassu@huaweicloud.com>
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
In-Reply-To: <20261207144609.401439-2-roberto.sassu@huaweicloud.com>

On Mon, Dec 07, 2026 at 03:45:41PM +0100, Roberto Sassu wrote:
> From: Roberto Sassu <roberto.sassu@huawei.com>
> 
> Add a parser of a generic Type-Length-Value (TLV) format:

Will this be another case like lib/digsig.c where something pretends to
be generic library code when it's actually specific to IMA / EVM?

The format also doesn't seem like a good choice for a security critical
digest list.  A simple flat format would likely be much better.

- Eric
