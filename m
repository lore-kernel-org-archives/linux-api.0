Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795987854;
	b=UABd27arSiQROs5YXOIvWOMFb3/Y1CKt1SLCRwKNj5YUsPOiXgogmf0uOuN3Ai/XVlZn
	 Q3+BQVagAGbskFDe2AQAgfVUF9CLfKTYAAlXCo64AnsQnnw/PEWm6hufBmEqRoRo4WW/t
	 XRtGUf23D5KyXTFo53JUN77qH12yk+y2l9istsbhLfjavnRNbvgQVnHS3Gt60IgTZypA7
	 QEatRK2k9wAQ1JkJ34uaCp6M2Y7+DBcOPGk1DvE3HTVubQSWLqK/62gWES7QsFDJDIORR
	 jaKt/JFMOPsfU4WGMGQEwMC5r3Xq4elc4evRgFuVHpL60dqjucMf8jJNetWt1FYxAZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
	b=1ZpKnyfcNx57MMUiPHdtDiTRgWsnOG2e6+q3c7YOrehdw8uxIN1E12olt8qEAUb/KNC/
	 8BrMpdfrIRCJb0Ml2yvwRnQ+ptjg3gBsNJ9SkQK/ipvKeAuq4X3WyujhVow2JNvdKCdib
	 opwhpsiSYWrybd/Klzz6cPagzf4WNhYzt8w8ts0J7OkldSIhPvhf2oYes9ZApYhOKrowO
	 eTc3j/s1aN3Q59mlepR+UQImhc9/KgYyX8GYt1fVVAemClnJ2vWPN6W8zrulY/93coB1C
	 HJddh5nFalGe3/en7eHBA0WwMHqrlpLcbi/wZhGBqsu3W5U/sxNFXc4sVP3i+K2zuQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RJf/lVVI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77ECD606A329
	for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 21:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77ECD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJf/lVVI
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so12968522a12.3
        for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 13:30:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795987853; cv=none;
        d=google.com; s=arc-20260327;
        b=imlnIVwNpgzsMpZs0airUSRdzxH12qaKHeaBwptT7t96+ihrpjIvTvbNIoOpsCqHGc
         AneOv4tvF/u/j2s1lYNBtgipMng5rVccXsBvufVik/IhBQ5nFuR60M6eg8TaJ4NHptHg
         3aLR/G7qZYquN4BE6ABFXnvlia2wgfV9OQoadVQ2ArfogyMu30Zb/dE50DPm8/GDMuWn
         hkQEPMoUNsg8IVLpMHh0kPuKVWRduTxKJhRJdCTLUhipVsryIa5OVI2mzorBpRQ9c3PE
         jmqCcCxkfZAVfMpijXYsHIOnX65r/doqSZIlS+zcCA1/66njwlJAXJpgPiLw41p5xQMa
         gh5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        fh=PWgRoh0BKRPdHwTxBkyBG9hE7iPZYITNkUGxLbaEIq4=;
        b=V6NHhv4lbPSy6CflxPJ3nq4D4jASC9xs4TjsJ6aTB+GQNIQtnlajyIAu7NMtzf+umK
         HLu5uieOZULzo+3Sw4+NRmZWD5+y1okzXSjKZIwrlWIYFcfi+n1O94J9+tsIhAQ9mAoq
         2KwzAidXv0/u2m1i+eS36j+qBUlOgEqOe0/d0pYiUTkoi0qde2FqoCXJXGbPq9r7rYSw
         ryDvbrgh9Pfg1EZUonYx/McuReGNuUNXsC16ihImvK9CobAPcgDQsyAnYD+v0mh+A3O2
         mdceQ+v0Y5WxkyTHYgVBNYIY0LVsS61Ip1LIm9/vCtnYquwUM2ry9YZ3TvobA5hI3NWE
         HtBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987853; x=1796592653; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        b=RJf/lVVIaZt1ITw+HOG6xP/4jE7uADa3lXjsIgVCVwpsZI0E38uEeou4Yp2i2cg8BW
         vhd7+1we861aLz+lFM34CCyMW2o7quFGlYJ0aenGl6YVm1va6rLYiqVuk+Mp3nJhAKpV
         MDOdt+f1sDr+duSaAeB+ZRqPqSFfTvIY7P1DOpvdgSK0huJyjO1x+yp4fqnol6XUISAG
         wMobSSfiBmyNh/DpGk6E9xzgl04rg9z/lrZMoc388v+NpQubG2yJiJaiTtnuA2Wf2iLN
         SMbN10MmvM89u4ws6MbkX9yC0R81m8y0pFnM2CbpUC6n3+q6t0x4elZgNxwYbIddlK5s
         q+QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987853; x=1796592653;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        b=mc4s3nocy+esxUo/TTj0AscugJ8l72stctQxTb6BLYUwbY0ypIi3sLsp9vFwd0AXq0
         kb7WXC9So/K+k7oSDqpbaFu4cLti9CLnLmbPkUEbZ9fDeqn9QUiENLeu/miC5+caNZT8
         Batdkd934Rpo/I1bQMyPFb+teWhg1Mhp6stCafnbTWNuzVasb2CogAehTTX46t4tL1ig
         zo4h4tgp9amYbzh2VibKaXy7LK3jsi/n0ZEQNoUt12cuHDXEF7m6OoF0vl9+tNS6sJPg
         7YyX1HNM68FoTO9fmdiWpaoWu+A/KUve7AK5IuJKRIB38IKUspm53INif2gSSmxBp4sz
         FErw==
X-Forwarded-Encrypted: i=1; AL+hErEDk9IlHXY6FxMwq3dSmFODUolXhqPQihX9LOmG4ou9SWX3pis0ot32k4aBDWJmhwsmOdlWNGyTBjU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yjBOFGv1L5LScUa0iXi8xQWI7Yq8iVmrll8yLk5Tf+g/rAd5c
	o27kcaemeOMCtInYxvsKxjDuw0HSDCxD4XPCx/Q9QLsM0j2o0A65rx5U+LYiuHP2Yxzf/Frpc3E
	ZVRZh9+J2Ugp3LzvuGdyW3T1PIVQZk+w=
X-Gm-Gg: AZFdTZdbJnup0TA40Wa7leNlTxyb93Od8mbaWq3YGX7/4wcY61yfJgNR1H9lARsXyDg
	nhFhzqAbq8eng8tF1P6mhbkkiNkmO8/YzWErYLBtr2Q5OTlVlfaakXhYrb/mv9XT2id5zquW5zS
	e2rEwQEFxul/mAycjpAMjPgkNWLrCtDNRFaAMBKRWN9RmekS3NRf14Nj5I5GvH0Agdrh+auUeoC
	uxTR5yv/MoVZLGy6W0tvn/NaBVNXxr8se/QlLLITZZHbR3tsiS6EkLOOVNgZpSIRGzqziM6L45D
	ev39Qp6zJa5MyO7yyrh5gXW9ZSj1CvX/efOuziAFnKfe/qOAs8WaYkF6f14nY3PbM+0cWqFI6iA
	SFY5lT+8LY+UglFrYrZ2md5zJutEWUfv2j4dEZVEQ57/QtLQe6TV1Mr10ppHESn86INUBKg==
X-Received: by 2002:a05:6402:1ec9:b0:6bb:d5a2:721 with SMTP id
 4fb4d7f45d1cf-6bbd5a20917mr1828612a12.5.1795987852496; Sun, 29 Nov 2026
 13:30:52 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-4-koray.fra@gmail.com>
 <CAOQ4uxhizfmELpBDVN2d8J_yABXTrvZEAAVPatixVj99cH_LMQ@mail.gmail.com> <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
In-Reply-To: <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 22:30:41 +0100
X-Gm-Features: Aa3M54rtRnrAm8FjaX0AtohOiw4mb6SyNC4NvlgBEcoj1E23NDOyvlu-womVzfc
Message-ID: <CAOQ4uxhZSebgF1NBBtPg4UXZeUNOeaN3ORzxyyzbx=BnX-sryA@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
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

On Sun, Nov 29, 2026 at 7:20=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sun Nov 29, 2026 at 11:11 AM CET, Amir Goldstein wrote:
> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >
> > "vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL"
> >
> > This is not the best description of this change.
> >
> > A better description would be
> >
> > "vfs: advertise COMPR/ENCRYPT xflags in file_getattr()"
> >
> > Which is exactly the behavior change that I asked you to spell out.
> > You spelled it out in the cover letter, but not here.
>
> Hmm ok yeah now I understand what you mean.
> I should make the commit more about "let userspace know we have these
> too" instead of just a "add missing flags".
>
> > The commit message should also mention FS_IOC_FSGETXATTR
> > but for brevity the subject above is enough.
>
> what about this?
>
> "vfs: fileattr: advertise COMPR/ENCRYPT xflags on get"
>
> and the masks patch could become:
>
> "vfs: fileattr: add xflags masks to internal and user API"
>

I see no reason to go there

"fs: advertise COMPR/ENCRYPT xflags in file_getattr()"

is better because it names the actual syscall name.

fs: is more standard practice than vfs: in this code base.

fs: add xflags masks to fileattr API

is just fine as a subject IMO.

> > The commit message should also mention FS_IOC_FSGETXATTR
> (And I'll add this to the description)
>
> >> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> >> _masks API upgrade for fs/ntfs ([1] and newer versions).
> >>
> >> Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
> >> FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-write
> >> for some filesystems and read-only for others, to avoid breaking
> >> existing filesystems.
> >
> > This sentence is very hard to understand, because it is missing some
> > important information.
> > The CASEFOLD flag (and now COMPR) is only read-write via the legacy
> > SETFLAGS ioctl and read-only via the xflag apis.
> > Also in your documentation patch, you list them as RO/RW which does not
> > fully convey this meaning.
> > Don't forget why you started this patch set - BTIME is also going to be=
 RO
> > on some fs and RW on others, but in a very different category than thos=
e two.
> >
> >>
> >> Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
> >> FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
> >> all filesystems.
> >
> > ... in all the uapi flavors.
>
> Hmm, yes, but I should mention both "uapi flavors" and "filesystems",
> since casefold can be toggled only with SETFLAGS, but not on all
> filesystems, while saying that ENCRYPT is read-only for all uapi
> flavours doesn't mean that no filesystems supports setting it (well, in
> this case that's true, but in general there could be a filesystem that
> decides to expose a FS-specific ioctl to enable/disable
> FS_XFLAG_ENCRYPT and that reports FS_XFLAG_ENCRYPT in fileattr_get).
>
> Anyway, I'll change the message to be more easily readable and mention
> these cases.
>

Just try to keep it minimal but also accurate.

The fact that ENCRYPT is settable via another API is very much
non interesting for this context, so just need to find a phrasing that
is not incorrect but also conveys the rules about when it is ok to
put a flag in the common mask.

Thanks,
Amir.
