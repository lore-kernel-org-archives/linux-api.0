Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156540;
	b=3BRyuVEg5tx9T2EeL0whcZYSZoG5BCKqsFsYQPB7eGe4L0i977+GXKiwDNkhv2/2Ff6f
	 yJrVJGDQ1Vyflzfftlp4m1jfqQ5H6CUU4xr6rUlcl7s+eHNQK9lJOuC/KmnD8PrKvxzSe
	 ++/nwfQTlrqI7GI7XwW1PvOrfcGVTHLcUN+6gFBJbujLvU5EMHbUIld6kHNagOZPQE0IP
	 y6KBQcM8jRWvDr8v/MZHsSNqHN92frV5JZnACA5+XpEYeS8TGSvdF5Ci9wfTk1gUT5wMq
	 SWfWHCrzn3Bm+XYDTfAVtwHu6qQeMF1bFyoz2t5yDsDjyHG0KaEc6C9IDVTm2r/P52w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
	b=r5GPJHNtEr3V12NmV2mlzwgVCN2RoRdfndax4D1UFla9zMUF6qBr4A8fbK46boZWUZTi
	 Iy5706szHu3nET8R3Z+CBsXrO/cjnuHm802mLQ4B0mWeykwTlHjTT99oaOexSPEGGdE4n
	 aJoueenJSW2pCd0yeOHshbjz2Ldo63kVWrK9w4fhsQ/KMNvyoB+IBi0w2H6Rr9FU3k2w7
	 LgXajMUetcMM0T5V3VgRgn5dXiYsb/2hj0JgPD411sL2YIJz4pF1ieyEMk2rirjpTGj2x
	 1wRdUa61NLRHOZjFYErnD4Qoxs1xVk0iE/wU0wwe81uARHMXD+YFoUE/PyfTCPUe0UA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feHDS44A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1F2606A32A
	for <linux-api@vger.kernel.org>; Tue,  1 Dec 2026 20:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B1F2606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feHDS44A
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so8429420a12.1
        for <linux-api@vger.kernel.org>; Tue, 01 Dec 2026 12:22:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796156538; cv=none;
        d=google.com; s=arc-20260327;
        b=C42faC/w4YQq4RnGwAgUvXAZdE9pkway3ZoJfACme+1ztz4sdqRlJnWHAwiA3UdV25
         o5xditiyK/2KtEpW8sWlKclB6+mvwACwH8Z11zWAsAQBuTUWpSQuhtQLFFkCHmAYlX56
         OMf5WF/Sz0h0GqYSKDDSCzoA4Zbq/Q3JzE2f+inA15q9hkpyNEw6Ww2rdkfP0mM0MAml
         A/3mNaOdza4melWgfPgxWt/NJKKOgQQ2gbIwyXhw4QqKfEnJ0FZTyvOkzE48EDRpZyoB
         1tQkkfQo6yOHZvJX03aPVfMLHoqk5Qkois0y4qd7N7//joela9cygAGApn2Qy13jQevG
         sKIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        fh=bYeEzEr/Is6nSUoipTJ3uFTaWP9DMBZDgFn0rabuKR4=;
        b=V/TDDOrStTxOzlkw6LYAQ3jn+HQ5DV0QT7s6ZwkqdY1gcuLHNfoX9jF7uB5CLlpWPa
         LRvtoIa0J6oXklTWj5EV7yvwMu9EmD9UateqBfxgNZouitEyDbnagT6Ze0V1ZXD1j9hp
         3SwXbGk4mxhl8c0xbphNb5n0aUlL3i+fGFkPOXz7vqu5sjharkp15hQMLWOdv6tP+nVY
         gIVqeLJwT5B9epQqZLnU3JbNuiCFv2+gx9prln9Ipe6jDGuf+YbTBjm+J68DFtyw0gFx
         LjTjXdW5Wzl1tSPmvdaEkLd5+nBsaSniJSnelKYjvPu0EcsYPUFZDwt0Gsd+RV9d0PL7
         od0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156538; x=1796761338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        b=feHDS44AVqM+7+7glFDNRYVkJZJEpQ73h974LPrnr8enG9HGjhV/x07yKGnPuEseJn
         e649jAeQUK76JSzbVe3PWOIEELOBA/PO3PFyKL1/YIMQszFojiZiR/AOBFE5pHe1y+ti
         rViCdYRdfaDFgFGK2wnZ1VoG7SsY4Cyto8IltsmChh56nwaH3flQ4N2D5xbLDcRPDMxw
         67POoQVFdq1AeCLGb/+os/KCK9Ebh+gw+TlGPKBduWISsvb2Nn+VlR2YrOgejkxSSYow
         xdWAs6IGbc9m79h4R37r3V/rqmqQhp043LkLleT4DJDrLe2oXsgUTPsG/M7KBX5/+QCr
         3dgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156538; x=1796761338;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        b=wEcCNH9NdTg85eDCa2qsE3SJp55JJsk8WEgeEa70cF1mu4u1kZYHkSn0QvO/qt8TQq
         4VZ3N7Fxo05XYkWNYyaMNYcsBQgM21nITDz4yEiBzv2wuSZTIV4BVnNHn93ddtCEpOwL
         KNe4blaBSTR+DbzbQfp+iec8Q4M7jhxMNKA9msQsEN7tpXjmI/0UioY7s3hfUoIoldhC
         FJMVonZRLLJu3eoshmjuHRkeNuAz6bklz4O0HpvAJhrC8rfyPXTFQVGhGXk4lRypIba9
         68xmkXREcMfvHnucUHuBXHIYIg1UyFpJdXuOq6ccGJgpByNEVidaa267vXneFB/dY33o
         0OEg==
X-Forwarded-Encrypted: i=1; AL+hErFuksfyaP/vOkbrMQkOHWgG048OFcJK6GmRo+fdk1Z8J1UV9aReUTXZdOWyhTgLqYDS75z8cwVX1MI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9c+950n8lDfVB+tHPqgjKTcLgWib0hbbwabnEY5mmvMTrPiJS3
	yWNfaxEnuLjMB8luX871QmBdf9bteCv0qssUYirFkmSYvGtwtqmt/PgWT8pzouUQidy3q6tPr6F
	IzOHNLk28S7hF+xaymnCk3r/MtE9OxrM=
X-Gm-Gg: AZFdTZfw9ZZZIBH2UiZQWUxqwlZWJSvB7xn+lWMvSk/7QAHKxBwOsrC8hsAG2wv9VxW
	xuZrAqy6x7PY7bX+VJJJrLz8R/CdngQ1B4JrMLIUVy/Aq+bKT8vWhQpN70G8H+PE6IcjT0ke0LO
	BsuGNXZkbDPvF48p0faeJ2EYdydbvKODcIo4EbjT1z0naxhL/YxAYLSIpRHdggMjIerqENs3Psq
	BTeMg/rtzM3A0S/AK7gDIXlsWAUSoHhQ4PXOqO6aqOACq1vNOTDV3PTTeFCSidgW+ep46vHXAba
	YCQhOvi1o2jpipw08l3hCRjYEYcODZjzan8JTOflxZ+nfIrQZQRSNJMk2Gvk2ioFIMArzo0yuuk
	uALYuA0s3pVKNwqSfyOfIBuAChxcoWwg7JkcNAHzs1WbvJmMQ4xehTDgLx0TYyx7BAhiwEA==
X-Received: by 2002:a05:6402:13cb:b0:6b5:709e:2196 with SMTP id
 4fb4d7f45d1cf-6ba37ec43e9mr26435670a12.40.1796156538030; Tue, 01 Dec 2026
 12:22:18 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com> <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
 <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com> <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com>
 <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com> <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com> <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>
 <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
In-Reply-To: <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 1 Dec 2026 21:22:05 +0100
X-Gm-Features: Aa3M54oj-d3LyFAUqnwRz3v0K6CKB5ViQpEOtQPfU_NHy0JGK6AEFsEDF3p4gq4
Message-ID: <CAOQ4uxiyTc1z9HZSAapcmwA-QaZi9FMFBOu5i6D0JU7Cv=G1ig@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 8:51=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Mon Nov 30, 2026 at 11:54 PM CET, Amir Goldstein wrote:
> > On Mon, Nov 30, 2026 at 10:25=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
> >>
> > ...
> >
> >> > This is exactly what I was looking for.
> >> > PROJID is only singled out in one place (here) when defining the mac=
ro
> >> > and a comment above the macro explains why.
> >> > From this point on the macro describes a trait, which has a very cle=
ar
> >> > meaning, without mentioning any specific flag.
> >> >
> >> > Good job, bot ;)
> >>
> >> Yes, though, when trying to change the current code to use it, I'm not
> >> liking the name too much, since it seems like it's a subset of
> >> FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
> >> FS_XFLAGS_FSXATTR_MASK does not include PROJID.
> >>
> >
> > IDK, you can try _[GS]ET_MASK
> > it's a more accurate description.
>
> (definition reminder:)
>
> /*
>  * Writable xflags used to check and convert from masked request to unmas=
ked
>  * request.
>  * Includes FS_XFLAG_PROJID because masked requests use it but unmasked
>  * filesystems that support fsx_projid don't know about it (because
>  * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID bit).
>  */

If they don't know about it why don't we strip it?
This comment does not explain this at all.

Let me try:
/*
 * xflags that can be changed on a filesystem that does not support masks.
 * The VFS converts a masked request to an FS_IOC_FSSETXATTR style request
 * for such a filesystem, so these are the writable xflags of that interfac=
e.
 * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID, but it can change the project
 * ID via fsx_projid.  A masked request selects a project ID change with
 * FS_XFLAG_PROJID, so it is allowed here and converted to fsx_projid.
 */
> #define FSX_FSXATTR_SET_MASK \
>         ((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
>
>
> Which of these do you think is better?
>
> FSX_FSXATTR_SET_MASK
> FSX_SET_MASK
> FSX_UNMASK_CONV_MASK
> FSX_UNMASKED_SET_MASK
> FSX_CONVERT_SET_MASK
> FSX_COMPAT_SET_MASK

FSX_FSXATTR_SET_MASK is ok.
None of the other names make much sense to me.

You could consider FSX_FSXATTR_MODIFIABLE
named after FS_FL_USER_MODIFIABLE.

I don't think it is better than _SET_MASK, but I could live with either.

Thanks,
Amir.
