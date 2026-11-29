Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795944741;
	b=uC3WnPHY5KdXLyDvsjvPJWpgwqGDOgaKlu0m5C5/UWda1Tl8qZ/Vw3BtVz+9p3eOoZHt
	 N5VV+D5DTYJKVa4c3ZzYw62GeqOeSs6iEA3kpawUS0CJTOsrdFJo+2umYNIrKTCkQl4yJ
	 UawZL9yjyHCR8NePbgBYQMYAuBUYA8WzHYmpYUMlDl+XeqHgCchDIkD3227jwLq/SmTsJ
	 ONpb7M3kWcsFkr2L9tLskR7+VdF5xHZYf0Rno/hAuwzexqe3QnHBDtHi02rkoxT3Jxd3f
	 fjzmAh45zVMfLIm4yet3EB1P9/6L0pOPlCV/puIRvJcvya2z3n3h9Rl7fOKntOHZzWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
	b=AITwnBcwMcP/Pz7+dCvhzVkl/+AyMuC1iAo5FYCX8KUuQ9uq5SkDSmWQoAQXmMs6g5VO
	 uAb0RJuHH6aCRDIxwUQ6OvJgV7VYte2vsiTjAidJIDcvkivwXlOYjTPMQfQ4YQW8yJPx0
	 INFTABI3kQ6aZoEt/tbSigT6jnScNkC3NMEnffRJnrGAR62R3fWCGioEatvGk4E3LnIXa
	 q2ZCrne63iOVF8nSErPwCLCh3FrKOqI5VsQLH0Mx3pav0ccfo3sUUyAtps1H0xH8iIt/s
	 2rM6CgoaA/2aK/P0BS//Eck+Qq/7wJ2UIoa9dbRlD+pIdWlux7vx58wh6IDw4pRrMAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yAfXi16;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AEF7606A32C
	for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 09:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AEF7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yAfXi16
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so12135472a12.2
        for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 01:32:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795944739; cv=none;
        d=google.com; s=arc-20260327;
        b=gpoJwh12IdR0jbwaFQppF0+ZxMenwQygRGRsbACoXHE3mG5NOm5eMjP/LKv6CoSarH
         71Vq6np0vmtlecb54KABimyPQf04vJ/Xu59Da/fatYzkxnCpLlJqRVrx6wPWYHzN1jMY
         UAdh6nuVbVVGxZ9bjoUqvjTX0eXKDh1H7SvSY45EjXXseEFek4XEEAJRRoRgtqvxuu8D
         3tpaMqMM/zFHsiYuMFnT9MZp1bxZTtGQmrIEUfffDBszh/GVGRWqO4XJZiMD6oNgqy32
         8L/GyQUxC0uLwANd2L37BbVSrMrLZrV624O40NbGeFy9K89bPdTq7QZs0noj/LQjcu38
         lXJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        fh=tSAVtMSy6Xb7gwDGlGV5dwVNnZBnJe0uS3vyvum5QyM=;
        b=U7U0GYNr4rTjls7MualGAuqbd7YskS3T4DmQ1KcF12ahD/AcHkzK8FUL/FpjwgE6M0
         hDXkis7YYZ+X2J32mAbbineKnMyUw7imIFixNBROdbOuBrYADgXcQcd/m2UXKTVEWyVY
         iWzmUb+PEvpVOoAjfbs1q5si64mvHTTrklCw09beIS29dQZ6DXeYPblo62KxH9i2d+As
         eR3yzg8ZO0Ld2UXQCkTTClo+JESe6ypZfCrXN1h79jwup8T8NSMzH515VguAcZ5+y9Vo
         uW1c/z/F5gqNPo+5zcglm0koHqNCEIcFzHygUNUM7YqN0eBq4qZxIP0KeDH0pX2+CTDP
         cXzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795944739; x=1796549539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        b=0yAfXi16T0ip+wm5cU+rlwO3cHNLBwQR66WcFvCCNQbtePnArYC/ryROh/Mtd/a35o
         5cAy8hhQowvwgmETs85FnSGdtOGk6YJjl3DLBUa6yzBpwKUGG/Zp9oWZ3Y7Ln7SZI0Ni
         goIA+HhxrkbRW7sceC3/zirPbq0l21xQPnk8mGxkMC/NRfq7mINBdMVi29Ss9wjO5pHp
         tlXg1PlRyeuzMj6V/apEvsDrGDIhnPovhfnB10mXRcMfDP81bUIbB5qMU99QyU1KgSHQ
         Q64pirAkhhgJlydpWoT+u7wTgU6ceaKqTcCt1LdlwOp71+vPwSSo2IpDc+4cecATsJAa
         PtbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944739; x=1796549539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        b=t5jvMYNA3E1GLhPnggUP+NpCqoMKZ2uOD68VRR8Vh4yX6xTYUR8CbQzwGQQQLS7Wx9
         spKFDdIX0paz2tbXbRdIlAquRNVmfkhYv+cmLzihX3CrB0zF0sOeyH5K2tk95WdvawSV
         AIKDeP6X3ip3nqNMulg+x7ztK3oqW5ks6mHA7cThTZv77EhnnFoZ+3Ehkk4rUyEnWy92
         /6ikALJCCLqN6wsaFLTjxpd7XcQsAKIJv/Jvk5G7NueyHcDCU0KuiPLOlRkp4x7znmtp
         zC27zGyjA7wbIphXLd9r/L9IYrTnIPpDNgOVowxPT9rDVM1EyGg/j+J2+cXQZJUumJ32
         PxNQ==
X-Forwarded-Encrypted: i=1; AL+hErGt6T68X6VikNaQdetnXiHYFJnamDj14aqdyAxbiqSslmk4pM/YY23gdwrV5NIGHY8Hgr1BlpkDK1A=@vger.kernel.org
X-Gm-Message-State: APuU4Z86vE78uoV68DmVKxbG6m3ObYteMcLPbPLl45+zj1G+3nGyAGdd
	4x1zCWya2YaTQQ8PqIoLtAOXQytkKyp2cyb9Hb3z8peV8iTDLoXZSJ3wWFawuYW3BNpcKcNKUvB
	n103y4ZOMpJ9baX332s22nvU4sq6KMJs=
X-Gm-Gg: AZFdTZesNkIdqpVCBy+9hkXPSN6J3KxAMXBlPkfkMMbM12g6pbqv3bgQA3t7563gNuz
	WckQi/jOyANsy6eX5WbX81uVm8Ugt2BacVymVYPsFyr0qcBdCRsUaOKPDlb4AbGZmSYIQ5fYLnm
	dnwEynijbmD3mRPI1jFkPuEUfK9Gz/z6UwDjd2ECc6dJyWPeqcFE1yR7612+irvJwdMlWFMFQ9p
	HLx63F3touWIbK8u+STPUqQKvlv1uxjfxBY8S9rhlAp3FkNMVmKTBNoizxMXplHaigoZ0+LQdVz
	iWj9w2PKZBsq/Y8JXDk7ZfAufvgiaoOo3ezte+wHNEDA07wx3Z3k0fBdTRwmD42Cc/rt/Hi5fPx
	hPIb2X4P7bC5weDCn215T7FMS6K+iE8cXKjwS3eDBi1uXutHsyQTYukCQ62w+b8YrcPyO0w==
X-Received: by 2002:a05:6402:274d:b0:6ba:92c3:fef7 with SMTP id
 4fb4d7f45d1cf-6ba92c4088cmr18422681a12.19.1795944739176; Sun, 29 Nov 2026
 01:32:19 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-2-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-2-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 10:32:07 +0100
X-Gm-Features: Aa3M54qP_LFyaLbWuE0O3zIQY2ZkbusFexbBIXydIUzSLaQcutdYWVb6KlphxuM
Message-ID: <CAOQ4uxip52JtwALanExgK6Z0H=LTgKq-6fhw7w5c1DuY4NvRfg@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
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

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Switch from using if (!err) { ... } to the cleaner if (err) goto out;
> in the main body of vfs_fileattr_set().
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

A note about RVB/S-o-b order.
This is not a rule and not universally followed practice, but for me
S-o-b is signing the entire contact of the commit body and commit
message above the S-o-b which includes the RVB collected by you.

If this was a standalone patch and Christian would be picking it up
to vfs tree based on our RVB, the history records will show
S-o-b: koraynilay
RVB: aalbersh
RVB: amir73il
S-o-b: brauner

But if you posted v4 first and Christian would pick the series later
history records would show

RVB: aalbersh
RVB: amir73il
S-o-b: koraynilay
S-o-b: brauner

I think this is a more accurate representation of the change record.

This is definitely not critical at all, but since you are developing your
developer SKILLs, I thought this was worth mentioning.

And also if it was not clear:
- You never need to post another revision of a patch set if all that
  changed in RVBs. This is something that the maintainers pick up when
  applying the patch set
- Please take care to carry RVBs yourself in following revisions, as
  a sign for reviewers that nothing has changed since their last review
- Please do NOT remove RVB for minor changes!
  This rule requires judgement and common sense and the definition of
  "minor changes" may very well depend on the reviewer, so if unsure
  you can ask, or better yet remove RVB and write in notes after ---
  what changed since vX, so the re-review becomes less of a burden

Thanks,
Amir.

> ---
>  fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
>  1 file changed, 23 insertions(+), 22 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 833e03810b24..40d6518f1d8e 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>
>         inode_lock(inode);
>         err =3D vfs_fileattr_get(dentry, &old_ma);
> -       if (!err) {
> -               /* initialize missing bits from old_ma */
> -               if (fa->flags_valid) {
> -                       fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG=
_COMMON;
> -                       fa->fsx_extsize =3D old_ma.fsx_extsize;
> -                       fa->fsx_nextents =3D old_ma.fsx_nextents;
> -                       fa->fsx_projid =3D old_ma.fsx_projid;
> -                       fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -               } else {
> -                       fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -               }
> -
> -               err =3D fileattr_set_prepare(inode, &old_ma, fa);
> -               if (err)
> -                       goto out;
> -               err =3D security_inode_file_setattr(dentry, fa);
> -               if (err)
> -                       goto out;
> -               err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
> -               if (err)
> -                       goto out;
> -               fsnotify_xattr(dentry);
> +       if (err)
> +               goto out;
> +
> +       /* initialize missing bits from old_ma */
> +       if (fa->flags_valid) {
> +               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
> +               fa->fsx_extsize =3D old_ma.fsx_extsize;
> +               fa->fsx_nextents =3D old_ma.fsx_nextents;
> +               fa->fsx_projid =3D old_ma.fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> +       } else {
> +               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>         }
>
> +       err =3D fileattr_set_prepare(inode, &old_ma, fa);
> +       if (err)
> +               goto out;
> +       err =3D security_inode_file_setattr(dentry, fa);
> +       if (err)
> +               goto out;
> +       err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
> +       if (err)
> +               goto out;
> +       fsnotify_xattr(dentry);
> +
>  out:
>         inode_unlock(inode);
>         return err;
> --
> 2.56.0
>
