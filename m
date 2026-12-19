Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.89.141.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646788;
	b=1m3hanL5XK/QB7O3VOuxEnOtpmAuf07YYMXDj1hUcInpit9No6IEBtEOd0iWM6IaeeBX
	 gFdf8TWWO0im9fJ5u7aoS5VRvwzBkk8PtfejY0FMNf06ULBtCBIl+0so0fZ/ZJpoqm/JK
	 E4NwbXRmMJwjvBeVvOp4DY117auVOgZSUgB/HVLDa8GXT2q5KkPiN+Rx3slGLN6C+mOUD
	 rPCfbyjNcYq0w4IlF/ljivGPzO7hjbLl1jB5qT9jGHtPY8RrZjR/W9kp0M3vVkCP6ue+L
	 QLKOKPMSgBE0t9zxqaXk3/5evzosyVKeWiqDtvbU8bC9hVgaTHIllVx3OyJqVxqlBbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646788;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:Sender;
	bh=kdoKSjRUGMTF/pQlc8v4GD3rFOUrddysdIY8gvgKH9Q=;
	b=h7HekmNrHwYmrqXsebi//vC2yGO6wNDBzFXUWg6EQgUvnapzG9ccf86XaR+4z6QNk4M6
	 Bk98Rxih3Gfen+YAUiHZNGZwQ2Sk5ftXd0MgrlDY8z01gXIfJ77rsXkFNVvZjuUJRMYEb
	 5D3MhhpU/ya7hCqgrg/1mTCCBj9Up5YvDzagRr7p2F1EgLwqz0cyIWDN45byPTgs1+BOJ
	 kshkjNaxW3Tm92QEcidKXEMcO/Ecj9EmlubsTA/hGqlVmTUvgmV876dMSWJiPywyMPOMR
	 DoaGG5zCT74AAOgjNH8bHfs2Xg8WV0FboV2QgDSgYX/qWi6OOcUEXNQNVlw7kIePygw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zeniv.linux.org.uk;
	spf=none smtp.mailfrom=ftp.linux.org.uk;
	dkim=pass header.d=linux.org.uk header.i=@linux.org.uk header.a=rsa-sha256 header.s=zeniv-20220401 header.b=eeMf0tfJ;
	arc=none smtp.remote-ip=62.89.141.173
Received: from zeniv.linux.org.uk (zeniv.linux.org.uk [62.89.141.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87882606A32D;
	Sat, 19 Dec 2026 02:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87882606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zeniv.linux.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=ftp.linux.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linux.org.uk header.i=@linux.org.uk header.a=rsa-sha256 header.s=zeniv-20220401 header.b=eeMf0tfJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=linux.org.uk; s=zeniv-20220401; h=Sender:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=kdoKSjRUGMTF/pQlc8v4GD3rFOUrddysdIY8gvgKH9Q=; b=eeMf0tfJbka22zRV1kfDOaGOtj
	omXnmZcp2BjN7BOr/+puCkiMcWAQGUT+gt+LxFfuGv/Lk0m9VCjRUM87aY0uWuzNqVY84ef1SERpn
	Ke+m4X6C16E0JzpqMqYzGmQTIabyd+rrYXaX5QFC7nSg5KS2yIO5z7H33zCxZgAoJWPV/2EtPKCy6
	OFUFP14nTeuoQpYg9Rm52PH/ZWW98lDdJQTgmk3PDtWWaSxJ3KXmVaX7URrz39Qyv985dgGaFS0bh
	VRbEwbHTbk6Nio+KDDXMgBKEk++mmbnX88XCp/w/s2vYt9yDd/1o+k9c56A7jimsSNqm/Sj9UJ8GX
	hBKdYQRw==;
Received: from viro by zeniv.linux.org.uk with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xek2e-0000000FzI0-3jma;
	Sat, 19 Dec 2026 02:19:24 +0000
Date: Sat, 19 Dec 2026 02:19:24 +0000
From: Al Viro <viro@zeniv.linux.org.uk>
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
Cc: Eric Biggers <ebiggers@kernel.org>, corbet@lwn.net,
	skhan@linuxfoundation.org, rdunlap@infradead.org,
	brauner@kernel.org, jack@suse.cz, mcgrof@kernel.org,
	petr.pavlu@suse.com, da.gomez@kernel.org, samitolvanen@google.com,
	atomlin@atomlin.com, akpm@linux-foundation.org, wufan@kernel.org,
	paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com,
	stephen.smalley.work@gmail.com, omosnacek@gmail.com,
	mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-api@vger.kernel.org,
	linux-modules@vger.kernel.org,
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
Message-ID: <20261219021924.GA989762@ZenIV>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261209030904.GC2380@sol>
 <56ae1089-c682-4ff8-be56-8296e85d0ae3@huaweicloud.com>
 <20261210214330.GA1983@quark>
 <716e2678-377b-4dd9-a196-04877b8fddfa@huaweicloud.com>
 <20261212202451.GA8422@quark>
 <05ce46dba9a85dff90fc56769cb0f5376a94db70.camel@huaweicloud.com>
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
In-Reply-To: <05ce46dba9a85dff90fc56769cb0f5376a94db70.camel@huaweicloud.com>
Sender: Al Viro <viro@ftp.linux.org.uk>

On Thu, Dec 17, 2026 at 06:19:42PM +0100, Roberto Sassu wrote:

> Opening files, or even more elaborate operations, are not unusual in
> the kernel. Think for example that overlayfs copies up data and
> metadata on modifications by using the mounter's credentials.

overlayfs is not playing silly buggers with kern_path() and friends.
