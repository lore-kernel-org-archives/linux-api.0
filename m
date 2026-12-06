Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796566353;
	b=rJgMhMWjDChh/gx35Jd5uHNftKZw/AZGAlapXKXmyyKLvwq3zsE2Zr9rstQ9Mn1ico8G
	 4jUhV9zpI/gpPbbH5/p+mldOD+zJQxczx3dJS34NjD6Ac1r7HR1hpjClBJ13Th/yqGbcj
	 P+YuVjw4rzF/ZAagvVqBsOP62lGOkVDL81Oixbbk7ujnXsBrh0qvreKz87HgK+6tU7Jpo
	 cLCo2O9FSzOG/v713vqfn8szo0mkMcqWG7H5z+SmSs5akcnq/AgP7r4rN4EpRFPj257Qz
	 Y8yp39e6qSH7Ba/98nlUAJ1Ag4ng7yyyXQFzDwuvUZI4ws8Jf+PZsklr7hqsudabWDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
	b=VBkV49qDsAZIqQ008wUzMPO/V6zcrwM4BymiqgzZhcJw+/FTrZVs7aXQN+jNXcP7V5zT
	 vmTk184rDotq9EYoYjpwTks8n1HJmW2qs1gmFUSBJVvCss+CXrLoOgmWANT2ArerG8VfW
	 7Ey/dnGYV82KjnfjgG8qpZBbaYtuqaLhVSnzn9E1d1mzelFAELo7ehWd1L6faRGnbIeP+
	 /ujNcfOrnCsqm8/m+aYh66sEpVKtAoepI0CpXSbXc+ECBEEPJvJQ29AVKKlKEBFvSuLSs
	 bxAYdR7zgeg9NeLBaElLNBbc2BYRZpAghq4SeFcVNyO68azFvjejICQi0F04rtLIjdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSpMwpIM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D2A606A681
	for <linux-api@vger.kernel.org>; Sun,  6 Dec 2026 14:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D2A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSpMwpIM
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so3019708a12.3
        for <linux-api@vger.kernel.org>; Sun, 06 Dec 2026 06:12:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796566352; cv=none;
        d=google.com; s=arc-20260327;
        b=J7vbKWPxttzprsW4Kv79CrKkEoJjp9uBuuIiP/2uDPvsqEs3QQYKunAuOt2i5iUNkr
         7yIP5UpBL2RHd3uTKaG2SZJpo3RTXKnQkqwzDilaBdRtsc2hsLKrZbojdvTpqlZj7sCP
         RGEdFDr+wM7cbH5PT1SOL9xl7ZL1VgLqgbUsKoo9uqHM6zDrRIfDsApL33WuAvBhy0je
         LMtKJ9iaOqFiUzn6V/5L4xgdd0wH6ZpQyCcJL4zoSwFv5/5IscfMKAat2ywtW1rz/D8Y
         /pkv1mk+g6/NpgrBQi8QiZzzfJxGYMPOAahCWMSj3KkU2tuDqpI5mPWr6NNZMf9V3MCX
         d9cA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        fh=YHC/EMC8FpJsu1UNzA59OaBYxwRy9LOmSxYmaG0i8K8=;
        b=a4SuXg7E4fWuhkz45ktYASuKWgEfK/msO4OgLc0pGwZx30DMyB6rZ3vpHJXqDhbS/E
         X4Sb/7f+d4VfS2C3sqn875tHdLWHErwMXA3tzjPDQfrotctuRvmQF+0OqRFRWdC8I0xz
         xLIoqRiItA82SGwkgTplfxsdh09njK9qtDIbfUdtL2mAm19bYk6y7lzyZnM3H6chUTla
         PmzVDEEbBp4RqrDw8JgcYkVMKfCrU7zy0yHH0KFSNmo++nw54coYDGaUA+TArLukRYSz
         D7I1N4vNdq5raym3xkn1lg68EBE4dunTz6nQxkE8m+5eQgQsUPShe7q6K7KHRXj39dyk
         uDSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566352; x=1797171152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        b=hSpMwpIMYnbEDLSY0293CBhOICvHQ9rTpEGa0shtH5l1IyI4ZGb2ZxXULOYz+jXgMo
         EH18pAWVbdIimZjKaJJ7+S2nPItgtXn/Cie9wj8fcqwomRUWNie1nqAAbN6YjkQkf7b+
         Ykg4sP4GZkAU2FsoKLnjNJv9J15no7vt0gY5dM9v+u6nhPYs4jET+M9hqF8DchyYrdjR
         bWC2mWLRlUJUzuR29ei/DrOclXX3wJwkGfWrcCL6tkd5FSr33HXe8G4kRPeCMeFeloex
         ZWCVjYDsnUFskgI6aUuBlJoLri+9XGT9TagZdVs+N7fyJUmgSmqQZXk6P5IvDGIVJyHg
         fY6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566352; x=1797171152;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        b=C1wI3cZVu2hPF6S1Wh1RTdQmwcHWLw8tBf6+nIuYUTh3aiPTGLAgAOfCogWYPnUyxI
         V6S2QfnGsnf9WbavtbASMDszF/LI3C/GGcPJtHNBW+nlLhb6rwxHZr5dXpDvF9MzWW/V
         kyp0xhwxKkWmZoiU13KnXkXgI5acktSSsmHDgBkP2boFtvDdv6O4rdRNKaOIOd7juGaf
         2/cyXIqwS/VoQJFFU9iMb8w/tNfxYTxXovTZHK60AiTTkbhjwAlWuIkVaalwl/u1nk1d
         uTYDW27ZAE+R7+/GNwDFvE+NIjS2fnumgVDjTgT5aQU1IJhwCOQ9Md9sDbZlahE5xIP7
         Ikjg==
X-Forwarded-Encrypted: i=1; AL+hErH0X+4Ph716BkhLqf9XhJJy7ZK42KG8NDJxkiCQmjTMuVCIK6qJPsctvyPZqN0KYiXlrZEnd9OdYeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGa+aEpYIYOGkpcUY8TLI/0gOsIFHnaZ4w+V45Fsp1t6mVi8N/G
	VV1y28Zoc4ZfVwujGi4Ntpar549ijnaI9+Wv4BhKJ5m70Y8v0b7zhbsfdAhlkgtytlC4aTcLQY+
	1Ty3c2xiE1R6dgA/3R8CIYyF2SdFUCk4=
X-Gm-Gg: AZFdTZfEID9vOAOnfJgvrrWyQYHX0na77waT/Spo1hF/iZtSTr1MbyjMIskPPWQ7GsJ
	q2qNdw/Gb8ux58Y1LMcVOVjzFAtUFNisv4zefOMIvyIiVtrCyLRk6xVd5KqBdZZ+7OcFmUDXezB
	jUrVOd321QTFS/XOW4izUHg5M9XK8g//4R/ajwQYH6vNNlG0x3xgavtr5vwuA9kYkSwLWxaAlRE
	Br5yLzHj+rDbflVYmopttn1IfpC9R0gHMFPl06prULiRx4ahy5uWrgR1VfFDb/9m2GTCTX3jO12
	2BFKd2k23TqmURcweMKp6UMXi01JQWZLhU5sAf5TpAXKlFrSapbncgKIKDnOKOCSmbakve7KJ/n
	PXoqF/5Ob5LP71IM37oKY7B6FnS7AQkClUW+5eMawmVMomcC34pPxTlqM05o61MwKpj6QRA==
X-Received: by 2002:a05:6402:5106:b0:6bc:a422:fab7 with SMTP id
 4fb4d7f45d1cf-6bcc2261149mr4206561a12.44.1796566351450; Sun, 06 Dec 2026
 06:12:31 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-6-koray.fra@gmail.com>
 <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com> <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
In-Reply-To: <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:12:20 +0100
X-Gm-Features: Aa3M54qyRNUZABNDLrpk3jsv0g9mmplawpbwNmXD_vNlQeJtobBn31tpqmrL0ZM
Message-ID: <CAOQ4uxg=8cPpJZzg62P8PNXe623VoAvBN6x+vLdr=b6paigq0Q@mail.gmail.com>
Subject: Re: [PATCH v5 05/12] fs: add initial implementation of xflags masks
 to fileattr API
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

On Sun, Dec 6, 2026 at 3:05=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 2:22 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >
> > fs: add initial implementation of xflags masks to fileattr API
> >
> > "initial implementation" is too vague, this patch implements
> > the vfs parts of the fileattr mask api so just say so
> >
> >> Add read-write and read-only masks to the fileattr API to let
> >
> > to the vfs fileattr API, to avoid ambiguity
> >
> >> filesystems advertise their support for specific xflags, like
> >> statx.stx_attributes_mask, and to let userspace specify only which
> >> xflags it wants to change without needing a RMW cycle.
> >>
> >> The masks have the following semantics:
> >> - read-write mask:
> >>   * for filesystems: advertise which xflags they support changing
> >>   * for userspace:   specify which xflags it wants to modify
> >> - read-only mask:
> >>   * for filesystems: advertise which xflags they support only reading
> >>   * for userspace:   ignored
> >>
> >> And they should be filled according to the following:
> >> - GET:
> >>   each filesystem that wants to implement this new API fills the masks
> >>   according to its supported read-write and read-only xflags,
> >>   then:
> >>   * for boolean xflags: it fills fsx_xflags with the current on-disk v=
alue;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
> >>     xflag value in the struct field;
> >> - SET:
> >>   userspace fills the rw_mask with the bits of the xflags it wants to
> >>   change, then:
> >>   * for boolean xflags: it provides the xflag value as a bit in fsx_xf=
lags;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the=
n
> >>     provides the value in the struct field; if the xflag bit is set to=
 0
> >>     instead and the value is 0, this informs the kernel to unset/clear
> >>     that value (if the value field is non-zero it should get rejected
> >>     with -EINVAL).
> >>
> >> To achieve this, add fsx_xflags_{rw,ro}_mask fields and {has,use}_mask=
s
> >> selectors to struct file_kattr, so we can know when a user of this API
> >> (userspace or filesystem) supports them.
> >>
> >> To eventually make both non-masks and masks programs interact correctl=
y
> >> with both non-masks and masks filesystems, add:
> >> - fileattr_set_{from,to}_masks(): convert between non-masks
> >>   read-modify-write API and masks API;
> >> - fileattr_set_convert(): handles calling the above helpers as needed,
> >>   then calls fileattr_set_preserve() if neither userspace nor filesyst=
em
> >>   has masks.
> >>
> >> Note that this is only the initial internal VFS implementation: it
> >
> > Drop "initial"
> >
> >> doesn't include any changes to UAPI yet, nor does it include
> >> FS_XFLAG_PROJID, so with only this patch it's not possible to set the
> >> project ID using masks.
> >
> > odd remark - user cannot set anything with masks yet.
>
> Should I remove this paragraph altogether or change it to something like
> "Since we have no FS_XFLAG_PROJID yet, return changing it as
> unsupported"? (or something else?)
>

I think removing it is fine. I don't see what value it adds.

Thanks,
Amir.
