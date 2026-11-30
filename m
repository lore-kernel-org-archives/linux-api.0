Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079924;
	b=40ljvj1aobzSzIlP4v49frdmbn/Iv8mj3V+1pGZCE/d042zhAt5VucgvNQ89hwTT77lf
	 7bdUyuwn3WDjy6RffXDB2QFKJj6PWpRBpqpBoX6YYuZ536QqVNxFJmup8BG2udBbkwxLM
	 IZ7/rWsE/Hw9rnVhqQKYrKP9kS4hL30I+Bb25KaPyiCSMpCEkvQigTsWKSw/cgSBaDbVC
	 iikD3ZM55umyIgzrwVvpjkChsrUDTUrm6WHQZhqiuL67P4i3p13HRWuUsUBlkxr72mUZP
	 tUpRUwK/gTnjCZgh55+r2sHX5YEKFJxEvkTIBiMvp5IdccxBysr1VW7hWuOKJXP13Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:
	 References:In-Reply-To;
	bh=8e1xWTlEg4W3kq7Qcea55rx8JiARuOkXGQlFzp6tNyk=;
	b=x1MPixju7X/vPPFvg0hprtZfWOv83aR0vIE1weCu7oRgOtUnWT9jOPj9o7CX4pYu/pzx
	 oq+LECCtCglmwE5TdBosi8cObA5Cn4QJCd3Mdl71raOBn7VtA70IxOomzHwifiXTy5zFM
	 AhGcGs9XPmidSm1s1qqG+rZoAtcnNy+uXFM/nn4J7/flmyOe3sbEMVrnrM/1jCcIDEUJ8
	 5+oBECicja5FXHYCmEs3XDV05Sr/VRsHt3dWTK1zVF5WJojYiEpzNXSklsgc+T0oioKdt
	 IRj0n6k8aBlmj5rZYXppzs7LvzdWPitPLPASCiye8jtjwLLmrdIT/cbQYK8nYfTUgXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APgpPzIw;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CBCC606A32D
	for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 23:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CBCC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APgpPzIw
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so6028785f8f.0
        for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 15:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796079923; x=1796684723; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8e1xWTlEg4W3kq7Qcea55rx8JiARuOkXGQlFzp6tNyk=;
        b=APgpPzIwc9lymnSAhYbegyrSSHYkBKh9HmAgHdfGNoQydZsZz+KoSnk0TysfSqNyjX
         klESfG2i8zav7uk8yyhYlTLCJxcRW2sIXdzLAqrWgRTKJaRRWK3/cZVA5W1Jx2Qb8oDD
         pyth8l1IM5nk0b0vGA+zULScD3PxMMlFqGvAvC8cvKeKZLKSFcnS14vCNcElV/FlihQ5
         T8Swjglb3kLbuyVvkwsgpb09Q326pLlMuIZDMFT9+b014A+q+b2l8CfQIag97/0fD11P
         7qQcfX/B57UBF9zWgkaYhBB8uA+Z8G/RC6NzNdvnxXj6Xsxgvf5+0b5H00ec2n3hy2jf
         qb1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079923; x=1796684723;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8e1xWTlEg4W3kq7Qcea55rx8JiARuOkXGQlFzp6tNyk=;
        b=zUBgEcrXTFgMq1N+8A+frPzuKK8S50NW+BR2cANvX+z+3TDAtX6I7st1UbvgsEt6KY
         aanqDT4gtXtLTtwWr0V4aNKp8+fPytNWC8Lx8hSjusFe/EHy2h6aqRbCNnoo+lBjrOf3
         eLnHKUk5DQWzSkIWN5+qGU4nLKVmybdvP8Pe9J/l2uLd6zigIXPqfVCmVsOWaxD8mPHp
         a2LWXIWHx4uxVJJhQqd5dMiBd0bf5qomrP6CADKl1i44qUq/anrGczz6A3BDKTVYh8Lu
         MgVp4LQ+70uL0czlIJwJkyIeQXqS7oNdrYZqUw91No2glvCK3YwhTJmB6w+AXvyrtUKe
         LJqA==
X-Forwarded-Encrypted: i=1; AL+hErGcekKTEDQLzjN76XuOqTjvnJkFZI58jD/FZqI1SlQy0n5lfB3LrlvY66cHzGnra9ftFgM3n14dV6U=@vger.kernel.org
X-Gm-Message-State: APuU4Z89J8ZIWf9+J2saIYRQME+qrqFcuG7p/uEbgXalIVP/E56fPx7l
	mYVxczvXqOv6+vnkOGRR6TWwHERfo7+Iel/mhAbjqSdEmVNhUTkMU7pA
X-Gm-Gg: AZFdTZeFx1cAtpwpAK2VVUnY/bqnJRyGP5iSSCbgkICANf7GF3TqFExbutsPfMULQgF
	JYMNYLdvnPXG1GxhPmgoUEL8d7Wnm4eE3HxF3fmWVx3s0+R9gzLsWYeCxaZ4BpiUmuW2SisGfNF
	5AtbV50jcUxhtupU9a4xCwM8JyJe/RWEOm2Muz+BIvpuvJjivFOR6pN7rb29djfvPA9osXKYWpS
	dtaOc8QIb2F3zk6R3GeKfwUXrIX2INh9h596nheSeJe2GmDPw+IeU28I5yz3OpvHDPzhz9P4D+/
	6d9u5Sk525atoQRWgBMGBXSXiwiGKK7pB+I/+InwRW7mHkm5W9shrlP8EJTn/82uP7ntW1K1OtK
	XI0UqHXxYrg6i+aAl93e9UbwTtY/9xbsIpc9DQE4OXCzTHGfQxDciiPUiTeYPQMzwFmP86MWXBZ
	zeGDJTkAWIBsmnyrl8rxqCY7SbqqJLixCQgU0oRKOobDN2KC2YzlaoFCpTdIzqmnLaiPKAQ0rmu
	yH03GRhfjWxGFcnOREs9OxroVH+p5rK9cjw5I52hv7Ca8mT5CvCPWmDHs0An7GsxIobaNHaYQ4p
	tLeqF9Bf5W+9237PhCn/xvHvtQ==
X-Received: by 2002:a05:6000:2886:b0:4af:9172:3238 with SMTP id ffacd0b85a97d-4af917234abmr66925301f8f.43.1796079922666;
        Mon, 30 Nov 2026 15:05:22 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f281sm64217562f8f.22.2026.11.30.15.05.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 15:05:21 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=32fe4cacfd6502b9f1573240d1121a46ffe0bc047f8b98fa581cbfd9df21;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Tue, 01 Dec 2026 00:05:17 +0100
Message-Id: <DN8X6ZGF78ZH.1OHQO5COG7NC7@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>
 <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
 <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com>
 <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com>
 <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com>
 <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com>
 <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>

--32fe4cacfd6502b9f1573240d1121a46ffe0bc047f8b98fa581cbfd9df21
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 11:54 PM CET, Amir Goldstein wrote:
> On Mon, Nov 30, 2026 at 10:25=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
>>
> ...
>
>> > This is exactly what I was looking for.
>> > PROJID is only singled out in one place (here) when defining the macro
>> > and a comment above the macro explains why.
>> > From this point on the macro describes a trait, which has a very clear
>> > meaning, without mentioning any specific flag.
>> >
>> > Good job, bot ;)
>>
>> Yes, though, when trying to change the current code to use it, I'm not
>> liking the name too much, since it seems like it's a subset of
>> FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
>> FS_XFLAGS_FSXATTR_MASK does not include PROJID.
>>
>
> IDK, you can try _[GS]ET_MASK
> it's a more accurate description.

Right, I'll with that as well.

>> >> Also, could we change FS_XFLAGS_FSXATTR_MASK to FS_XFLAGS_FSXATTR? (a=
nd
>> >> so also FS_XFLAGS_FSXATTR_RW)
>> >
>> > This reduces readability considerably IMO.
>> > There needs to be a clear separation between the
>> > flag macros and the flag collection macros (traits if you will).
>>
>> Hmm, fair, I proposed this change because the names are getting a bit
>> long and formatting the code is harder, also they have FLAG*S* that can
>> indicate it's a collection, but that's easily missable (and indeed, I
>> can never remember if it's FS_XFLAG_MASK or FS_XFLAGS_MASK, one more
>> reason removing the _MASK may be beneficial, at least to me lol).
>>
>> >> And I'd also change FS_FILE_ATTR_XFLAGS_MASK to maybe only
>> >> FS_FILE_ATTR_MASK, so it's not too long.
>> >
>> > Losing the FS_XFLAGS_ prefix is not good IMO.
>> > I did want to offer a change to FS_XFLAGS_FILEATTR_MASK
>> > to be consistent with the rest of the collection/trait macros.
>>
>> Hmm, right, FS_XFLAGS_FILEATTR_MASK does indeed look better, though it
>> is getting a bit hard to distinguish between them when they have such a
>> long prefix.
>>
>> FS_*_FL are easier to read.
>> Actually, could we maybe do something like FSX_ as prefix, if the FS_
>> prefix is not that important?
>
> It's not that important, but..
>
>>
>> FSX_IMMUTABLE
>
> This is in the uapi and changing them in kernel will be a lot of churn

Yeah, I remembered that after sending the email lol.

>> FSX_PROJID
>>
>> FSX_RDONLY_MASK
>> FSX_FSXATTR_MASK
>> FSX_FILEATTR_MASK
>
> Those are fine by me

Nice, then I'll switch to them if the patch wouldn't be too large.

>>
>> or if FS_ is important:
>>
>> FS_FSX_IMMUTABLE
>> FS_FSX_PROJID
>
> Those not for same reason
>
>>
>> FS_FSX_RDONLY_MASK
>> FS_FSX_FSXATTR_MASK
>> FS_FSX_FILEATTR_MASK
>
> Those fine
>
>>
>> or maybe?
>>
>> FS_XFL_IMMUTABLE
>> FS_XFL_PROJID
>>
>> FS_XFL_RDONLY_MASK
>> FS_XFL_FSXATTR_MASK
>> FS_XFL_FILEATTR_MASK
>
> Those are worse than all of the above IMO
>
>>
>> or something else that is shorter, idk.
>>
>> >>
>> >> And at this point, we should consider all _MASKs to be frozen and onl=
y
>> >> expand FS_FILE_ATTR_MASK, with the exception of converterd FS_*_FL
>> >> flags.
>> >
>> > This is something that we can definitely document as a guideline -
>> > use the latest v1 syscall uapi for new flags, with the exception of
>> > xflags for existing FS_*_FL flags.
>>
>> Yes.
>>
>> > However, a filesystem can only report a new flag after it has opted in=
to
>> > masks,
>>
>> Report as RW or as RO?
>>
>> Since for RO reporting it doesn't need to, it just needs to do that for
>> get (and actually, only for the wanted xflag, it probably doesn't even
>> need to report all its xflags in rw/ro masks apart from e.g. MAYSHARE...
>> or maybe not even in the masks, since on the set path vfs treats it as a
>> "legacy RMW"/VER0 filesystem).
>>
>
> Whatever guideline you write - if it makes sense its good,

Fair.

>> > so if a new flag requires converting many filesystems,
>> > it may not be realistic to maintain the freeze rule.
>> >
>> > Hopefully, the work on the may-share flag came just at the right time
>> > to allow for the ro_mask exception, so observing the guideline for
>> > new read-only flags seems doable.
>>
>> Yes, MAYSHARE for testing read-only, BTIME for testing read-write (and
>> read-only).
>>
>> >
>> >>
>> >> so:
>> >>
>> >> FS_XFLAGS_FSXATTR would have the ones that are in right now + all new
>> >> FS_*_FL converted ones (same for RDONLY and COMMON, etc)
>> >>
>> >> FS_FILE_ATTR_MASK would have all FS_XFLAGS_FSXATTR + all new ones
>> >> (MAYSHARE, BTIME, ...).
>> >>
>> >
>> > Yes, it sounds like we are converging :)
>>
>> Yes, though that has been my thinking since the first time I wrote
>> "FS_FILE_ATTR_MASK" for the ptime patch :D
>>
>
> Yeh this is a tough one
> and this is before the patch set got review from a wider audience...
> I praise your perseverance.

I really just want ptime or settable btime, lmao.

>
>> >> > Isn't PROJID in FS_XFLAGS_FILE_ATTR_MASK, but not in
>> >> > FS_XFLAGS_FSXATTR_MASK?
>> >> > Is there more to it than that?
>> >>
>> >> Currently it's set like this, and there shouldn't be anything more to
>> >> it.
>> >>
>> >
>> > Nice. Looking forward to v4.
>> > I hope I have some time to rest before, but probably not :)
>>
>> I should take >=3D 1 breaks too instead of working on this when I'm not
>> doing other stuff, but I already know I won't :)
>>
>
> Maybe if there is AI outage you can rest :D

I actually finished my normal tokens and using some API credits I got
for free right now, so maybe I'll take it as an excuse :)

Thanks,
koraynilay

> Thanks,
> Amir.



--32fe4cacfd6502b9f1573240d1121a46ffe0bc047f8b98fa581cbfd9df21
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaw4BLQAKCRDmj22qf5IG
XGNAAP9cipNNRkl3b/wt+ge30TBRtIK5YY3b3z4HCKmRWC8WTAD/UvanMWjh+T/4
XSm+6I9afpFy5E8Q14Ai7nGOOWZkrg4=
=bPVy
-----END PGP SIGNATURE-----

--32fe4cacfd6502b9f1573240d1121a46ffe0bc047f8b98fa581cbfd9df21--
