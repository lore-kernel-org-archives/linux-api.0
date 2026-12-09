Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785747;
	b=pAP7sXIPLI0hFzl1RFQCnFloNZvePwSSstKQLs9RT7bbdRkzJpfX/2NiYHI4B5J9Qii4
	 7FhTenChNHc2ZJKjHyebY1YodGJ0hd3qM2yN8F4PrfSbZsz9S2+0TmTZ9/kh3+elDDsGF
	 Bmnwk+Pas7KkOa72GAetm5ydeDYRqWJryEXeAkdrwlvnDPIeA5VVGNdWHrScw3+CB6rAL
	 vS7c3kJj+aumK9OnPcZ9mRKsVZC5fjUX0kmt5MgT3lEHL72p3sDj7KwkIBpGKXs3ksXk3
	 DhP0s6EfB2N3duqdLHTbgvZCdBCK/eZvCvklsrzQ4FLCTS0E7ecY0BslVtKj2Fd0xQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785747;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DaVGxmqCBUQp82fembTkxPH/AbpcpjC7BYi4anIck3Q=;
	b=WOY51dUSn7cF/J6git6siJupXvZtvdQS0qRyelq1DChwMVmj+zmMGoifF7vX0w8iAq0G
	 43h9mjkM4z8z9Q4eLoSGQQQ7skqYHzrU3drFauIsUEFkU2fxeU8Zto0Za86ZWiM448xWP
	 vgg5D6NuoNPAdj4CHmkaHrPulisU48XzwjHcRiOgCQgiTGmSjsaszbpz5WurDgFmTcRHn
	 8ZwWv+0A91g765asGUK4yTkQbbhRmHYqGfdD3yA4a/OVSg2giSNp3XR7TmnMtD24CIpdD
	 6JtetIj/hXKd1JAs9uidToyMsRzWF5v1V6Md3nB7I6U8NUXyTPs88zpIHCq+qbN5odw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d06sqYK4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABFF606A31D;
	Wed,  9 Dec 2026 03:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d06sqYK4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09EE81F0092B;
	Wed,  9 Dec 2026 03:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796785747;
	bh=DaVGxmqCBUQp82fembTkxPH/AbpcpjC7BYi4anIck3Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d06sqYK4w/mIDCN8l8fZ+nR5PWbsCYS1VTs+Fl1hdRUC0wFs90ks4JkWlcdPhEFb4
	 jZfb+8383X4lShfBKB2wnHeH0glwzJMkg/0NoXhn/zZLzh3bu8HhKRDxzkZFG3dsGJ
	 lMCxn5326HdXQx5YwauOywqWQloCmLHbuYQFIM18/Y+TS8H2r1OJqB7YXlVUDxr3Et
	 HQAgRE0cWl5JSnHTFjko55v1UmD3THtySVRdlCUdgAe5cZy8TyJIGz9nzuF8EAYwZL
	 skggm+Ma+uS87NJFUXM0cB1d5RHMWZHrvncSvq558AT03+3OqjT2dk5pRkgyCABvOy
	 UclyWkMMapAVw==
Date: Tue, 8 Dec 2026 19:09:04 -0800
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
Subject: Re: [PATCH v7 00/20] fs: Introduce the Integrity Digest Cache
Message-ID: <20261209030904.GC2380@sol>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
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
In-Reply-To: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>

On Mon, Dec 07, 2026 at 03:45:40PM +0100, Roberto Sassu wrote:
> Digest lists are retrieved from the default path, a file or a
> directory set at build time and changeable at run time through sysfs.

From what I understand from looking at the actual users of this API in
your git repo (which were not sent out for some reason), this feature
opens the file /etc/digest_lists at runtime through LSM hooks for file
operations (e.g., bprm_check, file_mmap).

This seems like a very bad design choice that will cause a huge number
of problems.

If this feature is really needed it should work via a "push" model
instead, where userspace explicitly loads this data ahead of time via a
UAPI for that purpose.  That's how everything else works.

The concept of dynamically loading "parsers" via a custom in-kernel
re-implementation of modprobe also seems broken.  If they are so
critical that they are needed for the real modprobe to work, then they
should just be built into the kernel.

- Eric
