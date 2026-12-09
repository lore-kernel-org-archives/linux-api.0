Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784581;
	b=DUhWXi5/4CTIDt0eFvzzSJl6N9Tt/1EF4kQdel2s8dwKTQ734TfxYe6MG7t7K6mnJZ94
	 Bjua3zatE26mFsiydy6OASjfGqEZ4fyxrbmls3RkPoegS6zhRDhKzyHgsfxR52XEJcvz8
	 aVci0EYmF3tW1cdXJnr4oozN5n+9tM/9lsDx8/ly64NdfPPvvKmL+EmigDiygns0W+WBr
	 1+5XeCKSg6XiPwvNOSE2x4eVAJfUhEccA8mupp4urAgcKK1kEqjtImE1rHYnDOaW/q2Jw
	 pNAi8c1XKwHZ2z9OItIrWX3l0lsssvxTUf7u2Bi7SSdqedhs5dDH32Q1E2AFoz2fBsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784581;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bjolXAFPicVLyLEAdoEJmzAJg0oS46eCnduV6CNLeZ0=;
	b=ehooxiqZ0Ih6hCN/+DsDn6+CsnDHFi8FwAa+JubdZNKkO+cOAD3tFCetBV6uxt2EMR+7
	 Ku3WZwpDmNXKpnd2rZTeMidMCT+rMJu8Z0itZu1OAZBpnf5EP5iLOI98J1bUMdJHH4dnv
	 RroNFNclAUI4J/Un9eFcuxNPKa3QIRGWXIt1F9R1cNq3cFFMbK1Fbh+pdDU/uvEW4nE+3
	 RG4aGePkHbT/WEn5LyIISUJ2JdBEF3OKP6H9SOsb8n5mOqT3E1RUspF7w7wNCINNTiQsc
	 XKwVDFTX4HfmOEuAENaEStncN/G0cZ/MxfbF/TYay0GjWnCWTgXcQpD2achh8vFNQ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7Hg1eyZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F8C606A31D;
	Wed,  9 Dec 2026 02:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7Hg1eyZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E8F51F0092B;
	Wed,  9 Dec 2026 02:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784580;
	bh=bjolXAFPicVLyLEAdoEJmzAJg0oS46eCnduV6CNLeZ0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T7Hg1eyZcFtuk5SiMl4VokjquLtBBxsxVCQdXcmaVEKVmRkZ0tXsOj4T/eS8osh6e
	 PyA000jNm45Q3Bx2DVrfZkMQilHSVuxS4Q+f3BCPcDQ19gk/4sWYVCyc5Hmeii5uah
	 t8bFuE1s1a10InmGPhB0Wu6qBIpED+BBQZrxglz0OmjLlkb21Z2qBHwOzSjKs9JFBZ
	 W7wz4wewZ7sDo32Kukhh5UodalYysESuQk5kmjjoT/+JviOOA1GAa07XmgPla/X5v7
	 Ei1t9ps7dbdGhknU2hX91OimyYZoYtsCfta7WzIr/nxbZlbCee4XwPT54sjQfjQmr2
	 LZ1uiR/6lrX+Q==
Date: Tue, 8 Dec 2026 18:49:37 -0800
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
Subject: Re: [PATCH v7 09/20] digest_cache: Allow registration of digest list
 parsers
Message-ID: <20261209024937.GA2380@sol>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-7-roberto.sassu@huaweicloud.com>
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
In-Reply-To: <20261207145329.405000-7-roberto.sassu@huaweicloud.com>

On Mon, Dec 07, 2026 at 03:53:11PM +0100, Roberto Sassu wrote:
> +/**
> + * load_parser - Load kernel module containing a parser
> + * @name: Name of the parser to load
> + * @name_len: Length of @name
> + *
> + * This function opens a kernel module file in
> + * /lib/modules/<kernel release>/kernel/fs/digest_cache/parsers (tries both
> + * with the compress suffix and without), and executes ksys_finit_module() to
> + * load the kernel module. After kernel module initialization, the parser
> + * should be found in the linked list of parsers.
> + *
> + * Return: Zero if kernel module is loaded, a negative value otherwise.
> + */
> +static int load_parser(const char *name, size_t name_len)

Why does the kernel have any business loading a module this way?

- Eric
