Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796564965;
	b=LfHausYICkOTRnAQPzudGZIDYeqUuzhRW3WeXFAyaE7mEMSNU5HroGRDSyOJaASJ5Mo3
	 /T0mp8SYhMkc9rcVCHqlg1TxP9aaYR3NhHuMKIN1NM7MWHuEL2daVQGiI3ez3c1ltIqio
	 6ZLjlKJ60Tj7KpaaDWqSxwANqlf9Izic4VkH0Js7z+zP3bYVzM0NhypaKFwkMXxX+TEyK
	 v7fCutEq6MSQQ8RrSRx3VkcxRF1gpqy/pgxvGe1nhCcWlop5ccZdvf6UyUUev3/Hp0BxC
	 ragRXHxcQWG4EAz0sUiQm2MgGGqBRhUV6PF3Qs4NxskZVJwlIk1tGqP6+/a+zxP6WrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
	b=MAmMMUZ9wM5jmjjCI1Zwv+RhMLQ2am/q0mB2SVpouWJn5S36lmDpYVLUSKmb2N9tsPuR
	 2cZYi0WHKo7DEJ7UiPx138GXvv/WBGL9QR1WxRc4eni2h/BvG3vmZLDwiqjXWTbdwUUw7
	 jnfkl05fuwnTCahV+1A/7WRLHkT73An4WTr7PGDgmpAbSmUpftILP0/2hzZz8EpJlrCi1
	 /Mzu8SDisx595U/OsgADWCmzlhcEepdXTfU/zfrzALgDYjUHH4kqKcbOBdQZxieGJX82J
	 mPnWvfbgnyiKYqiupvPNWqfIXxTknqP/ohAwU1wMv5hoy91gAnQWicxSRjDb7V0/Qbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYs5olmt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564ED606A33F
	for <linux-api@vger.kernel.org>; Sun,  6 Dec 2026 13:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 564ED606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYs5olmt
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso3067845a12.3
        for <linux-api@vger.kernel.org>; Sun, 06 Dec 2026 05:49:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796564963; cv=none;
        d=google.com; s=arc-20260327;
        b=lSVxCkgCf3cAfThBEO03XbyerqfCK31ItM7mhGPhMc5U+PmH9cspsLvd2xRcBy4IdK
         GOcIG4WTTofNFGraJ7OYm9lUnhNchejmUCenwMQxS6+ifGM9KGAAjjML82p/XtgBi1ML
         RVjwy/bGy6eLl8pV3lK2ai1B8vLevES3i+D5wqshD/IgmO2vTxnSmf+lAZoFpeZ5Kvz+
         bj1HlaoY7fxB4EUiqhBSe4S93HekgtCN3Bdq12S3YjmBUNJBcs5AV3IvrWRW5ihBCPLA
         4xqcHLBWhy4CMz+hlRec2q8WVDI3pDcedOEINOJgGmSXKk5gVuW6vSeN+ku707eXtKcC
         Dm+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        fh=TIJkcQ3u2/Q0nSbEhYMju8CTvbouYUFJ3j8Sa9KrGNg=;
        b=a9o7BNrHgoZbX+6vTRdMom/Tz9nc3CqG+5HJIO41u+Yl8CRBg6qkaepOa2P81KoMcJ
         3K34vjn47tPqs+nvD99B9YS46qDQDruoOs8ebeiszKDkwmRJzIE+hVT/ArSeouiAX2pr
         vaVKb+1SNp5Px3zi6FHhkzW8TyWsFP+dp9nfujVIIuOsrFCcsYs9CTDZUe0F8EHKHgBA
         G48KsuKRBNWtDJZaj8KhRGM3bjNm1Ja4LNLDcnc7Dr11/ImeXpGFcEH8aFB1eLF7ij7B
         ghjE7hes5YbMVWWKd2rsByzsjIa3gnABWiqmoHW2MJ/jBKpoxygCjQvQFeojcgchgrRb
         tw5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796564963; x=1797169763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        b=vYs5olmtiCLM6dHUfIB36mvEv70YpOTTylxUPTGFfCEhS0T5dtuI040xv+qUPuKsWX
         eHv6tAb9f7pbjr3HUHJi7D7AbLn9KZdVU+qcd8AJw7uRbdCqVzhZdb+6LnQRsLvlXkWi
         wkj1eNROFCvbg36Pt6HTDF0DAZbb/HKkT1ocax9ll3m/HH3Efwlc/rCVx+FB5BBQAmam
         gZkJPeAoELVkEPzujLUyE+/sOwyWy26HwNKDFta4cvTMKkVIJko/DyYsTL7+YztOMR/O
         IaiJheyo2OADA81ok/SGLLTPBNmSBEK1wodDxPy4qAXFOQRBevTGz/bYOZOTjAmEf344
         4bfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564963; x=1797169763;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        b=b1RHFYW76EFv1zcJpPR7vbMWlYsnzcFJt9/c7HFupuyRuGdzBQ2aAvspK2y/VmXCAJ
         QhoHD4vtyXjSBMEm3WXTOsgX/KU7u97VK6x4M9PGg6E/KE6A8YGKhxCzBI6caNfrb+6J
         BaTbmvjs7Xrlie/fc4rezGRH0ke+PIQ88ehUDotMiXNxYcPBSmrhXH2DvgtCQl4IvXcW
         xKb2bJfLNEJd7pDBXm9/o3qgpYgck+ypr5TBUKkd4Z/10GVQRlS63l5h3+NOMA6vkPC+
         +K161AIAKVYtLtCVSL4eFz5AMPjzy3NEdhHYXnydgLmKQO7T+agCwdLWa722GJUFUUUy
         ZnNA==
X-Forwarded-Encrypted: i=1; AL+hErFUKvQVKhDWUyCpN5NzPDPhZECsHP1tf9FCyVmYJTWF8XqMNUFI2u0HvdgqPe9L3umGy4IX6edDqiI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB2Pv97S5Uz7UVP4TKR4t+9HJllBgx9dHEyu+4uFRcfhY6yWtY
	oOWQLBCnnUhlUl6wz8ur24GFSGG/2hlGoJPhOFfSvJcQp5my+BzOeQI8vb6qVv8tyAvHdA62+tg
	s+adXzuduiiTo4sE6UWNgidiy+jqUJ14=
X-Gm-Gg: AZFdTZcq4vExmo6QZlnJQdxYvVdWLdrX6ihGccnvT+x5Wbt+c0fLg9jxRPwTvpwWhfr
	091ESdVqf8V7HkTjZ1ZCKS83ebRh/3CDykPo02OzExpiNxfERoQsJlEfny/4+RNxG9yMF+7vWgl
	VGdIolVvoY3o2F9nOFZQW0Zf2bljS8q2vpL/BjF3erc9X4uh0/zGgZo5T2Q2ZbXzi5/+xOCbbxE
	cEV5v/hwYhV2C+S8Rj3CTQCOikH0pHE8+lB2Ab15LGitlk8qIm5RuVMlP5LM5k9BhCM2qrUB9eh
	NDT7OWuWlin7hjV+FOEf51DV3vaX573JqQbVTZ0JH/IYbNmmb4UzVjahq/MPffEXMNFUCvx104H
	dxU1Bu8QGf3lS3ZOXacfdthZM2oc/fKl5M3oxl9VuBiVM/MyOMsXyDgdvlTeV+lnH0EYSzQ==
X-Received: by 2002:a05:6402:909:b0:6ba:8541:e530 with SMTP id
 4fb4d7f45d1cf-6bcc213d29cmr4018351a12.45.1796564962476; Sun, 06 Dec 2026
 05:49:22 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-4-koray.fra@gmail.com>
 <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com> <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
In-Reply-To: <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 14:49:11 +0100
X-Gm-Features: Aa3M54qMlH8pqH6-oHOCiKCbgX1uavBt0p1aeDPUmP8tja-Onm1r8TVzZiFHLJo
Message-ID: <CAOQ4uxhjiQxtWAbUUs5M+rJRiucczPaZAn-8j5V8AhhCbw97ag@mail.gmail.com>
Subject: Re: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor
 out set_preserve()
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

On Sun, Dec 6, 2026 at 12:39=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sat Dec 5, 2026 at 11:15 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> Move FILE_ATTR_SIZE_* constants from the user-facing
> >> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
> >>
> >> Move old flags preservation from vfs_fileattr_set() to a dedicated
> >> helper in preparation for the addition of masks to the fileattr API.
> >
> > This is a combination of two very random unrelated things so no.
> Fair.
> > Please move the move of flags to the definition of VER1 unless
> > you have a good reason otherwise.
> Yeah, I did it like this because the robot suggested it and I thought it
> was a fine since it's a preparatory patch.
> (Moved the SIZE changes to the uapi patch now)
>
> >
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/file_attr.c           | 26 +++++++++++++++++---------
> >>  include/linux/fileattr.h |  4 ++++
> >>  include/uapi/linux/fs.h  |  3 ---
> >>  3 files changed, 21 insertions(+), 12 deletions(-)
> >>
> >> diff --git a/fs/file_attr.c b/fs/file_attr.c
> >> index cc1621d3b710..77e2f1bc22ad 100644
> >> --- a/fs/file_attr.c
> >> +++ b/fs/file_attr.c
> >> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kat=
tr *fa,
> >>         return 0;
> >>  }
> >>
> >> +static void fileattr_set_preserve(struct file_kattr *fa,
> >> +                                 const struct file_kattr *old_ma)
> >> +{
> >> +       if (fa->flags_valid) {
> >> +               /* FS_IOC_SETFLAGS */
> >> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> >> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> >> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> >> +               fa->fsx_projid =3D old_ma->fsx_projid;
> >> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> >> +       } else {
> >> +               /* FS_IOC_FSSETXATTR or file_setattr */
> >> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> >> +       }
> >> +}
> >> +
> >
> >
> > Excellent way to make the code more readable and break into
> Nice.
> > understandable pieces but this non trivial helpers needs a comment to
> > explain what it does, similar to the not trivial comment that you added
> > above FSX_COMMON.
> Ah yeah, makes sense.

And for just the factor out of preserve (with matching subject), feel
free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
