Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796505366;
	b=Wcrn4r8iERc5LhSbIj+13vdbNjBFv456XWkoq+5nxRt9G3KxxkD+lB+DLpDumr+HMMWP
	 R0Pc5+4rpI4/7NXjwT8VzIjAbPnuFP+GbZhnkmPCQSNtOJrH+akQU6rfUXCXlscKnBsgv
	 JsjcoOWMTJKMwxFHjVMpDhUKh0N0zdUQgoO1brv9S7xHglIpcMJWcrDdmX3/cEcNZfOjp
	 B7lc7eryo33Uj5eVQqwBbtmDuAGvfcTUTgy4146e2A01Var0XhyYWWlezMkNExlm98Won
	 6eqqw4Y+qhrRnTkMpWR0srGEUhEScQdpTyAHGJni3u6BnXB0hsdXtsSpLVLHUml2yHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sG+KsOyYCNMZv5DV4fHQgU+9Nr67d78Ahg8DiXseVOw=;
	b=lLyTiSwcdpwAqeROovX8j0yOIWR7DzIHSY8ZeqL29CGmaZxoVj/ZaGujPATGjxf/Vf0Q
	 /PK69xPFtx1fDAfQh9KfRHImmv6c+XICfXnQzvWhiFr8BGoep82Q/pdGLzeCia0qHy5kc
	 Mn9nar3slxo5iRTCf00R9ViCgOqMeI+p8jJ+Y1v7XsdC2nksxl70U0Uc2RmF8tzEBxkz3
	 7IdDe0aNFAipbt7iT5p/1mpmZdMOYDU5hblYCy5F7leedlXZGn8JS8JZS4/Yv1gJuFCw1
	 HQ9OC/unfftEBMniH7TxkPuDhk8lOYgTz8k47YMga7BJqYPuBx0+T8XcvePaibO9/2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buQP7oY0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587DB606A339
	for <linux-api@vger.kernel.org>; Sat,  5 Dec 2026 21:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 587DB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buQP7oY0
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so2587143a12.3
        for <linux-api@vger.kernel.org>; Sat, 05 Dec 2026 13:16:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796505364; cv=none;
        d=google.com; s=arc-20260327;
        b=c+shIJdIzDQF4YLft/gwkDUMTCEBbwzvHz2YFWKZe4En8Eq2teIU9D5Qr+ladn/+zm
         Dje8n2ikCYo2hy2QpM9dFptGaTO3lX3M+m31sLuE1CHQ31joNGojN/4hoKmSLTN87yXq
         zoz3SYy+gdrRJI7KCYMoByRtwEqJAnaCxdYk5NUDipC+GglmbFR5fYqEG3QHGhLeNWpk
         AVKK4WPgmrOFAERvIHkbb49fiCJqbj10NOMYeHgLxU58N5r5jghojznW6DmreR79U29x
         m56ANloJUQ6g6azlvaMevfh00He11ACvMMYYMZf3XYu18lm8XPFEjZodEJCIwGAzTfwf
         lilA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sG+KsOyYCNMZv5DV4fHQgU+9Nr67d78Ahg8DiXseVOw=;
        fh=rWaVH4NUs8EudUkgthz72RzQWIuSnL+qNwfR6e3y5ok=;
        b=mQqEBn+u0iSN60u1kaXlr7lHwHgO1XARnuyBgAF/A3m/d3Tz3c/rGGFlgqJp9I2K+7
         l/USETtK9M9wS00jOAFmimZpTf8xjgCqaDlnqqCu10jGj3pSX6S8w5Kh3K7YzJxfkIME
         xH/uedBGmDYd1kdWDMIVKjYqeu4bEDSFHvqGJ8+ZI9q7p5jFj1Kt8HdOFp+AFHkh+z3H
         HOekolhFPJPnd2zS3dceml6y0iAEHf8Xh1z8seJiwm4Rf2H1vxId48v8Btxt7Gy9oEyC
         XcmotcI4hAL0xLIt4rm++Ip3+jC/q2K87Aw5/EPEEOry1sZsCp86WPeJSugNGcWZmqOK
         DJXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796505364; x=1797110164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sG+KsOyYCNMZv5DV4fHQgU+9Nr67d78Ahg8DiXseVOw=;
        b=buQP7oY0MLq7uTKwr2cVoFVDMcoT1Qm1r9FLxZ4MnboG501Dn2kaC7WmqdxDmkehXF
         9LpEufytXmNn7kBr3+XKS/4uXO8EgJZMyxr0D19Ol95Vh5AT+NFPjobKWdzBLyPyKhhg
         TW0RS4kjhj1bdoJTFcpdLJNpHmX8oFTIFaHb7nEVnSBe2dUSQ1fH28vAG5Q+t5xCPCF+
         f39iCu4tjfkI399CAnkpLvyaLDZNuhwTneAI9zugbvUUPKfCNfQsAJ1KnzwLYzUQlBH7
         Sxyb6n/FqlRxHqiAg8gjVpbudC/bKuFXwY+Le5JYO6vAy1eK1vSeBcmvsLe5G+BTPsDv
         Cj5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505364; x=1797110164;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sG+KsOyYCNMZv5DV4fHQgU+9Nr67d78Ahg8DiXseVOw=;
        b=TpoN6w2pa42NWkyZP1P0ZqFFwTbTR8hKm0vSqC9LpvTraHjim6JMp40y8agPdNGIEd
         PCZhniSpve2KNd/4xPigrAErY4ho7L0QJY+lU3eumzcky0LSborKngLFwoWaWfyvNxs1
         JatO0z/FZiB6wqe6F0brSmxyW2a3unJaieG/ipWwaVuPffgQ6xpLNQQEjvhiK5uQDaPC
         +oWsuZQVblY1oqnv/sI0GbfD0JoF6YmpdtiTomY2DuJ0STM+ZYNZdF6cquXbpiNdN/mu
         86Lf1t4uxiV7qr56ZFWK31/2g0n7NhFKoFGbyR9H10UNBEpcIbjSm1eqk8ZxZkK40CTu
         OCeA==
X-Forwarded-Encrypted: i=1; AL+hErE1HOzlzH9GBCt5zF3UVeV76kueDEWySgMej8l43UadpZFuhxUzoz1qFe3LaaZrvrnksjvtgl9QGKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDQpQ+yClIIT08fKGsDgODMmYxblbEDbA7O68IS5GRz/KXwOzw
	sFTUNlYv2x515KPpz1pechA/3pnPPp/yJQYvfnwMFdBYyLZ14ZGtcCyuypQYuNTrXfBHyXyhmVV
	JrAqsxjZ2BI65qpqf2ymqpjPvMTckUrs=
X-Gm-Gg: AZFdTZd3hjOZEsnNDbDRKf7/oUGvkOMHvh8LZbuWOizQXdlG6y/P2fcYwQPupE0oI0A
	VZJqEc2nBQhTdoJ1QGZfE/a9e2GTxPZ/6G7QGaH5vhEwaIkrw1AC/GB+KTfy8hpGrSdzlmerBwR
	ZAmgFk3FnO28Hp6eujRnrdm5wqR5KOOUGq9tHI8wP2jFkKFA3TRBxuQgbyZdsIs01yZWcYrwTT+
	CjSj+Y7LJshRsu/BQ8xBsBtU/LM6Hg8qM8Gph1ao46pfLbs80IaVxIy+g+wXw75w0olKcMgcwhq
	Bd1kFzVB57kPVi7eQM7mNfO4GJQheB5Mai4H5/cO9RsUJIb2WYC2pHAttFA444jjKo2fhkBbLdw
	myjiX9+HsaDQNKnyBzAgCr7rY88GjsLqxQfw+uWd9u4pN4heiMEERNONITIE7LBKI0k4DL/o=
X-Received: by 2002:a05:6402:1ed6:b0:6ba:649a:34c1 with SMTP id
 4fb4d7f45d1cf-6bcc2253034mr3017301a12.35.1796505363531; Sat, 05 Dec 2026
 13:16:03 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-12-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-12-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 22:15:51 +0100
X-Gm-Features: Aa3M54pTj1fjzp0TRXvJJeSzO2kvNFrt8emAAYp3mRVzU2utUakcNSM9ayY_aqA
Message-ID: <CAOQ4uxgY4jTvhyf6Mw62v1=YPh3=1BRCogyVasrv3nwQxM+OMg@mail.gmail.com>
Subject: Re: [PATCH v5 11/12] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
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

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add support for the new fileattr API with masks in ntfs_fileattr_get()
> and ntfs_fileattr_set().
>
> To check for unsupported xflags in the masks, add fileattr_fsx_masks_ok()
> helper and use it in place of the previous checks in ntfs_fileattr_set().
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>

Nice and clean!

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

> ---
>  fs/ntfs/file.c           | 67 +++++++++++++++++++++-------------------
>  include/linux/fileattr.h | 31 +++++++++++++++++++
>  2 files changed, 67 insertions(+), 31 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 68e66e7912ca..f20fa46c0d61 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -185,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct f=
ile_kattr *fa)
>                 xflags |=3D FS_XFLAG_CASEFOLD;
>
>         fileattr_fill_xflags(fa, xflags);
> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> +       fa->has_masks =3D true;
>         return 0;
>  }
>
> @@ -212,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D NTFS_RW_XFLAGS;
> -       u32 readonly =3D 0;
> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> -       unsigned int new_fl =3D 0;
> -       bool forced_immutable;
> +       u32 linuxflags =3D ni->linuxflags;
> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
> +       bool forced_immutable =3D false;
>         int err;
>
>         err =3D ntfs_emergency_state(ni->vol);
>         if (err)
>                 return err;
>
> -       if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
> +       if (!fileattr_fsx_masks_ok(fa, NTFS_RW_XFLAGS, NTFS_RO_XFLAGS))
>                 return -EOPNOTSUPP;
>
> -       /* chattr passes the unchanged read-only flags back to us too. */
> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_XFLAG_COMPR;
> -       if (NInoEncrypted(ni))
> -               readonly |=3D FS_XFLAG_ENCRYPT;
> -       if (fa->flags_valid &&
> -           ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENC=
RYPT)))
> -               return -EOPNOTSUPP;
> -       allowed |=3D readonly;
> -
> -       /* Case folding is a read-only, mount-wide property. */
> -       if (!NVolCaseSensitive(ni->vol))
> -               allowed |=3D FS_XFLAG_CASEFOLD;
> -       if (fa->fsx_xflags & ~allowed)
> -               return -EOPNOTSUPP;
> -
> -       forced_immutable =3D ntfs_is_forced_immutable(vi);
> -       if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
> -               return -EPERM;
> +       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
> +               forced_immutable =3D ntfs_is_forced_immutable(vi);
> +               if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immu=
table)
> +                       return -EPERM;
>
> +               mask_fl |=3D S_IMMUTABLE;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       }
>         if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
>                 new_fl |=3D S_IMMUTABLE;
>                 /* Do not persist an immutable bit derived from the mount=
. */
>                 if (!forced_immutable ||
>                     (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> -                       linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +                       new_linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       }
> +
> +       if (rw_user_mask & FS_XFLAG_APPEND) {
> +               mask_fl |=3D S_APPEND;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>         }
>         if (fa->fsx_xflags & FS_XFLAG_APPEND) {
>                 new_fl |=3D S_APPEND;
> -               linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>         }
> +
> +       if (rw_user_mask & FS_XFLAG_NODUMP)
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
>         if (fa->fsx_xflags & FS_XFLAG_NODUMP)
> -               linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +
> +       if (rw_user_mask & FS_XFLAG_NOATIME) {
> +               mask_fl |=3D S_NOATIME;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +       }
>         if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
>                 new_fl |=3D S_NOATIME;
> -               linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>         }
>
>         mutex_lock(&ni->mrec_lock);
> -       err =3D ntfs_ea_set_linuxflags(vi, linuxflags);
> +       new_linuxflags |=3D linuxflags & ~mask_linuxflags;
> +       err =3D ntfs_ea_set_linuxflags(vi, new_linuxflags);
>         mutex_unlock(&ni->mrec_lock);
>         if (err)
>                 return err;
>
> -       inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
> +       inode_set_flags(vi, new_fl, mask_fl);
>         inode_set_ctime_current(vi);
>         mark_inode_dirty(vi);
>         return 0;
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index d62b1cafea84..d237465153ac 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -129,6 +129,37 @@ static inline bool fileattr_fsx_ok(const struct file=
_kattr *fa,
>         return true;
>  }
>
> +/**
> + * fileattr_fsx_masks_ok - check if fileattr masks and values are valid =
and
> + * supported
> + * @fa:                pointer to the input request
> + * @allowed_rw:        bitmask of supported writable FS_XFLAG_* flags
> + * @allowed_ro:        bitmask of supported read-only FS_XFLAG_* flags
> + *
> + * Used in ->fileattr_set() by filesystems that support masks on set, in=
stead
> + * of fileattr_fsx_ok().
> + * See Documentation/filesystems/fileattr.rst for the full filesystem co=
ntract.
> + *
> + * Return: true if @fa satisfies mask invariants, only requests modifyin=
g flags
> + * in @allowed_rw and only contains supported xflags/values, false other=
wise.
> + */
> +static inline bool fileattr_fsx_masks_ok(const struct file_kattr *fa,
> +                                        const u32 allowed_rw,
> +                                        const u32 allowed_ro)
> +{
> +       if (WARN_ON_ONCE(!fa->fsx_valid || !fa->has_masks))
> +               return false;
> +
> +       if (WARN_ON_ONCE((fa->fsx_xflags & allowed_rw) &
> +                        ~fa->fsx_xflags_rw_mask))
> +               return false;
> +
> +       if (fa->fsx_xflags_rw_mask & ~allowed_rw)
> +               return false;
> +
> +       return fileattr_fsx_ok(fa, allowed_rw | allowed_ro);
> +}
> +
>  /**
>   * fileattr_has_fsx - check for extended flags/attributes
>   * @fa:                fileattr pointer
> --
> 2.56.1.dirty
>
