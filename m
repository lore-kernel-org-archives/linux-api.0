Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610633;
	b=ade4vj8yoh9+tSb8BGAJlH/ioN51d3W2qYiFIg9Qm8X0NizZPWvUQgrB3vsItZsdcqtt
	 OFnekTl64VZQ4JQlU/kDjucnm0xNpgF2PJ7GLiU325hta0MiG7eSznHMxdxWtIG4KLXNq
	 zRn2ACwpVsDpFTVM1+wWXyVR5maPHZJfpvNVLSSaNVx02isBeJtsbseFDOJ+6s5WCAe0/
	 3MeHN1JzO4gymbEnQPIrQVUS4P9cvOulViHOGKOEmhkPDFb3otMl12YhZB8u+RJJ/AjJW
	 TYRoMJdGFVb+ccU4WjJxuu8qH0J8P9OLqe5M2ZjHKpV3WdcvqKQFswDlIjmfzY3esIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610633;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Wjn/6p8JCoMrmgNmg1XScTclFLxy9usOjyZPpHQrcdY=;
	b=x2QzzidqOmiHnoKAVUXcsQxJyThxUZJZT9rW5rNuCXFFqK6SyFtBRDtiDozR+y9iynEY
	 D3F300UlJiwxyUGw7b7Cqx7guTRPg/VKPWC+MrVGl5OjXGINIgCpknrHmIYRuOOJ+aFJV
	 2IX2emfw8rUaCCgVwUitHIOq06IkrIbU4mARO/AXiNegbqY4YU+EGIP1F8gLFLiirsO/9
	 ikagKxEECx5Twd1n4BHFFNxG8UWELwDDi3NJznhgjNMLDtz4aDG9RgqQ3gGHK8gyEfOkM
	 TAAjEDny5f6NGCCBV7hr+SGbo454fYmNNhD1FvOFhI2eZGXCBDC31o6D6+99/r7SxiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uqfwc9nz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 882F3606A33C;
	Fri, 18 Dec 2026 16:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uqfwc9nz
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9BCDF1F000DE;
	Fri, 18 Dec 2026 16:17:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610633;
	bh=Wjn/6p8JCoMrmgNmg1XScTclFLxy9usOjyZPpHQrcdY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Uqfwc9nz2EQWXiAMMt/s4g/H/paTmjPbvtR922HBGzaC1Ytl9PUWiqpeMRNbM+5df
	 JnXfU/Zpk53nYrRCpMCqfCs7OCkUmOWcFedO08wpZuTJp50Nq2PK2K9yg+OtAFz8Tu
	 K7IjEdFFNy2R6o1Ov+CJxGlXRgD+fCm3dBLlyPBxxUDuHX7S6Q85rz48Y5WUro4a6N
	 K8LtKH1BbvxFlJoa+ZQheaDCdd6JRxGUcU00l0PGBBx0Ax67FzOM/Gn1qMEEb6aNvC
	 8G8dzdjLz2hINZlnJPXjXEQPCDT4wcDY9Hazy0p8UFskIdN/c4DUWptadAk0VA7NlD
	 2n/l5VLLbxt8A==
Date: Fri, 18 Dec 2026 18:17:09 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Josef Bacik <josef@bacik.io>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>,
	Andy Lutomirski <luto@kernel.org>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Colin Walters <walters@verbum.org>,
	Paul Moore <paul@paul-moore.com>, Serge Hallyn <sergeh@kernel.org>,
	David Howells <dhowells@redhat.com>, Jens Axboe <axboe@kernel.dk>,
	Eric Dumazet <eric.dumazet@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org,
	linux-security-module@vger.kernel.org, keyrings@vger.kernel.org,
	netdev@vger.kernel.org, io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jiri Slaby <jirislaby@kernel.org>
Subject: Re: [PATCH RFC v3 00/15] fs: add seals to open files
Message-ID: <ayVcharBrDg9I2RI@kernel.org>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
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
In-Reply-To: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>

On Fri, Dec 18, 2026 at 03:09:36PM +0000, Josef Bacik wrote:
> Hello,
> 
> If you pass an fd to another task, it can do a lot more with it than you
> might want.  It can open the file again through /proc/self/fd with a
> different mode, do any ioctl, fchmod() it, connect a socket to something
> else, or leave a directory with "..".  There's no way to tell it "this is a
> handle, use it, but don't change what it is".
> 
> I want this for cells [1], which get their files from whoever creates them,
> but I think it's useful for everybody who passes fds to something that they
> don't trust.  So this adds seals to struct file, a bit like those of a
> memfd.  Each of them takes something away from everybody who has the file,
> and nobody can remove it:
> 
>     F_OFD_SEAL_REOPEN    opening it again through /proc or an empty path
>     F_OFD_SEAL_FLAGS     changing its flags, except for O_NONBLOCK
>     F_OFD_SEAL_META      changing its mode, owner, xattrs and so on
>     F_OFD_SEAL_IOCTL     all ioctls, except for a few that don't hurt
>     F_OFD_SEAL_BENEATH   leaving the directory
>     F_OFD_SEAL_ADDR      binding or connecting the socket
>     F_OFD_SEAL_SOCKOPT   changing the options of the socket

I'll try this under a feature flag in my Landstrip sandbox project.
Generally, I like the idea.

One thing I noticed, which has turned handy with larger patch sets: in
order to quickly stablize them is to make most out of Sashiko issues,
and maintain "an errata test" throughout the process.

It does not have to be anything too complicate, see validate.sh:

	https://lore.kernel.org/keyrings/20261217235106.2732079-39-jarkko@kernel.org

It would be also nice, especially if doable with bash, to check up
things from it in the future versions, and it would be easier to 
notify if a review comment is unaddressed.

Just an opinion/idea but something like this might make sense both with
this and also Cells.

Landstrip has a concept of shields:

	https://github.com/landstrip/landstrip/README.md

What I'll do is to add an experimental "cells" shield for Linux, and
see how all this behaves.

Br, Jarkko
