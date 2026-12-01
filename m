Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122942;
	b=YVI82PExh/togQ7fqN8nFGYhWAKaWCD3LBZqZ0Uv3hvIo1xsYvqsivAB3lmQeUdel9Kd
	 NNl/uUfdciZ+U8zyTgQPTfjQvuWCZdRyRbVZ+cjcSYAS0PhQLW2bHpib3ZjD3FqqfXpu+
	 CPgpGqWG5uojjDP3UGb5vE7FvV7fLxivwxuGhb9n6bRsDYGfLskZqCJl/rvGYGVFLwpfW
	 ti8ThmR6pRcZoO0K3VDGfv5WH7YcXM2spnXLVvcT7W+iKknm+2+tcrulJONBPXnJ80Nvl
	 UHYxudCIlOjP8XI1HkdtScViXcPJz5OqL1uX/lHrFAUZgho9tiCdgce9P3Tj6U/d1lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122942;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P68hXHrB6yAgSprxa71GSSccTC0waULKha4pRKfHwhA=;
	b=aLe6xLeohutI6qQHFz/KCQMvw3yYI+8BBFWtCNx3b0xj1Kz6JkHBT+OrlG3YhO66S9K4
	 XjnWP3p+JF7NaSuI6QDsdAOiaVq8LRKXPu1KmHSjDPbci6gYRqUQRIhPAHC6l6RvK4SMW
	 /5IrY9hipXDZn3Q89qpHRWOyJs71CqIsGE3U+6gN7+Q/rrfF9OBaW5EnKYCCgr0gRSLCH
	 p2zvyQZsn8D1LVRJWSGH701w4KPR8LcyHINktkxH+TISfzmyJlJ1C66DL21Bb0fUyikFJ
	 f2+pcrjn+uLc7ZZLmrh2RM9vxhfGsYZ/XPVo6kPAQJ77QsXEe9CgJCtqNUcb2r26Vsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f/iQo52Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B395B606A327;
	Tue,  1 Dec 2026 11:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f/iQo52Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 793971F0089F;
	Tue,  1 Dec 2026 11:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122942;
	bh=P68hXHrB6yAgSprxa71GSSccTC0waULKha4pRKfHwhA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f/iQo52ZTj5xnADBnh+6HzN50RWe/at7EclHWbybm9klNJMFfREifEFFgx8F0aUla
	 0VeVMi5qNBnmh/S+6kxuZ1a6HtrEJFUQ4AGgsdsiFIdFKUQ2DVjU0c9swoQw2NVxuk
	 bLxmnB6SN9GHFb9leMPr1ieUs9jNmQJQ5PNK0pBktpnw7FPyKNgyI9H1IWJcFd6NYM
	 tcvZX/th2FI7rheXW+ZpbqL+wlreonNFgd1jZ6kJGwhmmFnd2M+MKlSIBkenzMVhx/
	 eSPJpPUsOXl1TyiX2Qg5Cd6qIEAkHeT/IMCY8QHoaVH/XyEwbc/+HQckoq5EGhQFMp
	 VNJMWTmMpTj6g==
Date: Tue, 1 Dec 2026 12:02:18 +0100
From: Christian Brauner <brauner@kernel.org>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: Niklas =?utf-8?Q?Hamb=C3=BCchen?= <mail@nh2.me>, 
	linux-man@vger.kernel.org, linux-api@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>
Subject: Re: man 2 unshare: UNSHARE_EMPTY_MNTNS
Message-ID: <20261201-mehrweg-seeufer-kureinrichtung-5ddf3fd1111e@brauner>
References: <64fb02fd-0ffa-4311-bf21-a3211e9d599e@nh2.me>
 <av-DinDzrAeN_1mU@devuan>
 <20261127-rundlich-geldkassette-farbaufnahme-62856c08c80b@brauner>
 <awl-h1Kdc61JccWC@devuan>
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
In-Reply-To: <awl-h1Kdc61JccWC@devuan>

On Fri, Nov 27, 2026 at 02:08:04PM +0100, Alejandro Colomar wrote:
> Would it make sense to create new UNSHARE_* flags for all the existing
> CLONE_* flags that make sense in unshare(2)?  That would avoid some
> possible confusion.

Sounds ok albeit a bit silly since they're just aliases for the same
bits but it makes unshare(2) read consistently.

-- 
