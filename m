Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395315;
	b=NAuX146YKkbk6DDitDMng6ehD7yM5LEHApQT/Xf/zNhVBL4Y1ED9ABcF6UMEPVJkIQLd
	 etenZzD56z815HrDOx0Z6Wlc5OtJADPCqESVprrn/22PTi1PzWi/mgG+XU3LlI3VKtmPb
	 TYcV+YQ7IgLBlRALon1Fg776jo0ztdNLTBVAlMUE2+OCK9fCOH63KWNjPyoVtfQzluiEw
	 flomwNVAHmvCNzy6gB/54rTfEqbVzrqx7LSJVUN3VHNwWKMe0BRwI3Dne3izQAAHrLCsu
	 /2L4cLiINL9rQpDyVm16Ete+9/Lf3p4KeCHTzLO6WzTSWdGYD4sE20jWeBM/kWjoLvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395315;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aq0qMElxksJTtzNEGddLqUTmMAHdQaSWUcPVYx9apjA=;
	b=a1PRuwMXtDnXOU4LJG766mXZmW0SYhkyDpLh46RtK5XiYerY+KurtDgGG5ayGRb4VkUP
	 W42L3plRgtfVRdQR4Fa/qMMV6gPqUu+blw44bRlhst11R0wAsNjRsUIdq4nOn6OFzw/I9
	 MlhxZ91JWCUf/3boxUv2ryMvhtfOVjsxLgC5kejQ4e5M7ZVoO4xvWWTga222GMeGqkN5u
	 Y/eh4AgE8RK9v1slQ5B46IFn81Gn8QApYh5uw+Z2vMUdFmcIFQZd/5phC26c+TrjjMcMA
	 oAjBJgb7Dv+gtZFcoomPuqmtmNWtIi81HO7CV0p96BD03Ost5YgHPvM74jHkaRg2UaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ax7JTVRX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA4D606A324
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 04:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ax7JTVRX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AB9D1F01570
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 04:28:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395315;
	bh=aq0qMElxksJTtzNEGddLqUTmMAHdQaSWUcPVYx9apjA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ax7JTVRX3jzfiM8+s8WqiuofRP2zTqRttT5dLVAPNhL3752XAIy8ib05SYppxg08o
	 drV/oBBOLnBhQrkMZia4RnqPJxMuJ54Ar62sLGKU4Qfw0q6zE5RtrH5BwF3O3rPnwc
	 BtJkr8jV8TdawnS6az5yc8yxtpPlGDqRhoewuxsGf560FlIxC3mkuUuNZLf9f+GFA6
	 G0h2cnW4+JPILKh2hRj5+1s8rn1D8Kb8A7z0WxFZjvs8QZWb31LxE8gR/m5MCHpERI
	 B81t+FXfVhzY8Jaoyst2TYOdzA4tggXjB2BoVRPhfDUFkLypapZMr7JK6plouREyhb
	 K4AFZtR9JNigA==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so13202731fa.2
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 20:28:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEkdgb8W4htbipSutszgkRiz4Y/ihblcGCPVLA17oDVJmmtDdzjiM/M8/Nm19OgLMime2EowWyP4bA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBhvykDprvMxTuhURgZ2xDOey8nej1tzwtyRjzDbK7Kg5kc8SH
	04n18Wft5FUx/TO9wb7a+XzJLHrST7Nsvnz83pdc89OXm2bRMfMPhT1h5VDfeFCQt13VwO/xaf3
	mkzOerJa+eqHSev8TRISE7MEFczWVYhwgG19l24jK
X-Received: by 2002:a2e:b888:0:b0:3a9:7f37:9bbc with SMTP id
 38308e7fff4ca-3ba09750040mr1856281fa.11.1797395313773; Tue, 15 Dec 2026
 20:28:33 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
In-Reply-To: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
From: Andy Lutomirski <luto@kernel.org>
Date: Tue, 15 Dec 2026 20:28:22 -0800
X-Gmail-Original-Message-ID: <CALCETrXDLtm-0ce=knphMN=-S_yGMrbbNTH457U_+4vsdC6GVA@mail.gmail.com>
X-Gm-Features: Aa3M54psWdrdMYKRVkWyGX7OVHgVnBWTYRwoUdWapufuyfbcmtDtpZ2mgGjfWjM
Message-ID: <CALCETrXDLtm-0ce=knphMN=-S_yGMrbbNTH457U_+4vsdC6GVA@mail.gmail.com>
Subject: Re: [PATCH RFC 00/13] fs: add seals to open files
To: Josef Bacik <josef@bacik.io>
Cc: Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>, 
	Miklos Szeredi <miklos@szeredi.hu>, Aleksa Sarai <aleksa@amutable.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>, 
	Andy Lutomirski <luto@kernel.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Jens Axboe <axboe@kernel.dk>, Eric Dumazet <edumazet@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org, netdev@vger.kernel.org, 
	io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:37=E2=80=AFAM Josef Bacik <josef@bacik.io> wrote=
:
>
> Hello,
>
> If you pass an fd to another task, it can do a lot more with it than you
> might want.  It can open the file again through /proc/self/fd with a
> different mode, do any ioctl, fchmod() it, connect a socket to something
> else, or leave a directory with "..".  There's no way to tell it "this is=
 a
> handle, use it, but don't change what it is".
>
> I want this for cells [1], which get their files from whoever creates the=
m,
> but I think it's useful for everybody who passes fds to something that th=
ey
> don't trust.  So this adds seals to struct file, a bit like those of a
> memfd.  Each of them takes something away from everybody who has the file=
,
> and nobody can remove it:

Contemplating more concretely:

>
>     F_OFD_SEAL_REOPEN    opening it again through /proc or an empty path

I'm wondering whether this one should be implicit.  If an OFD has
seals at all, then don't you kind of have to set this to avoid
bypassing them all?  Maybe the rule should be that the kernel will not
allow reopening a sealed OFD until such time as someone adds support
to the kernel to propagate the seals to the reopened OFD.  (Or just do
that as part of this patchset.)

Otherwise we may end up in the awkward state where programs want to
seal REOPEN but only on kernels that aren't smart enough to not need
it.

>     F_OFD_SEAL_FLAGS     changing its flags, except for O_NONBLOCK

On the one hand, this is kind of critical to making read-only stick.
On the other hand, I think it's somewhat gross to express no-writes by
setting the readonly flag and then sealing flags.  I have mixed
opinions here.

>     F_OFD_SEAL_META      changing its inode, like with fchmod()
>     F_OFD_SEAL_IOCTL     all ioctls, except for a few that don't hurt
>     F_OFD_SEAL_BENEATH   leaving the directory

>     F_OFD_SEAL_ADDR      binding or connecting the socket
>     F_OFD_SEAL_SOCKOPT   changing the options of the socket

This is kind of cool.  I guess you could use it to give something a
socket that is bound to a particular address / interface without
allowing the holder to change those settings.

>     F_OFD_SEAL_SEAL      adding more seals

Can you give an example of what this one is for?

>
> I'd like to know what you think about the whole idea, and also about:
>
> - F_ADD_SEALS.  Bit 31 says that it's not about a memfd.  fcntl.h reserve=
s
>   that for signed error codes, but it's never returned.  F_GET_SEALS has =
no
>   argument, so adding 0 seals is how you read them.  I can also add new
>   fcntl commands instead.

I think these OFD seals are sufficiently different from memfd (inode)
seals that it doesn't make sense to try to combine them at all.

>
> - F_OFD_SEAL_ALL.  A newer kernel can have more seals, so a program that
>   uses this may break there.  Without it, you'd have to change all progra=
ms
>   for each new seal.

Can you give an example of how one could usefully use this?

>
> - Who can add seals.  That's the user who opened the file, or CAP_SYS_ADM=
IN
>   in that user's namespace.

You're getting into the space of fine-grained capabilities, and I
don't think that using f_cred really works well here.  Users of this
thing are going to want to have more and less privileged tasks that
have identical cred.

My brain dump completely solves this problem by making the act of
*opening* an OFD set the restrictions.  I admit that it doesn't cover
the socket case.


I'll keep contemplating.
