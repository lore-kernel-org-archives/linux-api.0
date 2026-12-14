Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249318;
	b=YgjxHRt0fC514N/lU6VkhUxNh6rsnmqeqNy2IGMNoK1rCflW4U+shyq6SZAgySeq4DWM
	 TswGsndjhn/HhV9FkPk3xLcXlgL8pM7vTGbCRsA+2/0edMe+B85g7yNtDZQEj94I5Z0Iw
	 Af/CC5U3RjvENmokPxLMCrGzhjeXndBp/uS2BQ7luDJxqQYkJ98y+zavOtJ/hpYkypXSD
	 q6/s6mlrEiNCx79qv2jQ3UouO6DPfWxytz65aduqItnL0oQEH0T0B+oTOnOhCbcZ4Y0bI
	 +hXxLizUVIZAQzL1l4e6f1vUTlp1SYrNPd0k8pfpIMKnnJ/H9dsfNecT9pkTbiafOTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249318;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=27HeSrsjtCQxJkHMMylJm7hMoGbvv5T/i4y2PgtI5l4=;
	b=vXCEbDsTTYdNL/uIBHn9VMsTNsLCdWhi4z/WZe6jDgchBLgdkmlEetpcIGaR3IVSIy23
	 MhHdqY2xsN4Wg7uhmG3DEWDACheKVpP0UputWnbDM6c8jxKfAbY8J4El83fv1/hDVU27J
	 JeM6P0DpOdSIrMIutLZmjwE9t9NkLgt4Gh0anRugW7HhmvTae1Xb9LS20yNyGmLpHKHTB
	 x3J5BLnsfV0It77cNwUohYxrD+LBYUjXM9BQkSTSlN8pMhS7TfdI5kuGSmA+6Tl6je9fT
	 YLzg7UjJt88FRxVO91u3iQLqzp4jLD7Ar3S8LtGksfjJXT1eMOpYBVyuUE0wnuH1SKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Laud6QyH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA17606A31D;
	Mon, 14 Dec 2026 11:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Laud6QyH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B18E91F00936;
	Mon, 14 Dec 2026 11:55:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797249318;
	bh=27HeSrsjtCQxJkHMMylJm7hMoGbvv5T/i4y2PgtI5l4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Laud6QyHemzXaiLlZXln237Nu267/FMXXs8PdmlU4SFUps3o8GMr7PsXCx9zrzjHe
	 TlD8nnxH/1uDKWgSnw7eKWlnimLBQTLjKOdgXCoBtlemzalwVfF0ct/IHj1N8zKNWm
	 o8Fkl1XHvZEzrayF0mpe9FiBl/P3Rq2gcFK/JmSmPlFlsjRJAU1f5aKB0nwkjIdg4q
	 NPY1gOUQdB/sFTefL3zB36Z98RodJwXgNeTvHetXJJfv/KlNeoFFUp2PgF+xhhNMmT
	 v9ee4MrNX+CvgwR2p6V1eawfaO0cV+Hy3LFLpRMreZCgBNJY8b1f7X3vPDQhaKKP3h
	 zyrJlLIK0oNzg==
From: Christian Brauner <brauner@kernel.org>
To: linux-fsdevel@vger.kernel.org, Alejandro Colomar <alx@kernel.org>
Cc: linux-api@vger.kernel.org, linux-man@vger.kernel.org, 
 Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>
In-Reply-To: <331f241755a20df4801e3545514c1dbdaaf908ba.1796128105.git.alx@kernel.org>
References: <331f241755a20df4801e3545514c1dbdaaf908ba.1796128105.git.alx@kernel.org>
Subject: Re: [RFC v1] include/uapi/linux/sched.h: Add UNSHARE_* flags for
 consistency
Message-Id: <20261214-ankurbeln-quecksilber-intolerant-f70f76f59976@brauner>
Date: Mon, 14 Dec 2026 12:55:14 +0100
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b

On Tue, 01 Dec 2026 13:37:15 +0100, Alejandro Colomar wrote:
> These are just aliases for the same bits from CLONE_* flags (except for
> UNSHARE_EMPTY_MNTNS), but they make unshare(2) read consistently, and
> make it easier to document.
> 
> User-space doesn't need to worry about implementation-details concerning
> bits shared between system calls.
> 
> [...]

Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.misc

[1/1] include/uapi/linux/sched.h: Add UNSHARE_* flags for consistency
      https://git.kernel.org/vfs/vfs/c/bbbd23b32717

