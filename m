Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795943574;
	b=FDqhNeQZvG+lBgLLNeDRo3LqUdZb3qCGigyy6rKjMmqjOYcsOqJNYpei1/fXQKncqSW7
	 9NA7TIO5szIb4WjYjiacCrF7R0poy9RoftZUarC+lcSBZoSn6h9h6wrVHOzeBC7MWnUFj
	 l6Y/PH8MmAA6cBWsDUBe3iQW+aO83mIFYZDRarYZESzxhOAriKj9CUNDVl0z+tqQpAZcx
	 LYOqEyaxDQcE8eXeu2rNzPEAJ3CfOy550y6unYlqZtVWW6oUpy4VYTIZmUFv3AQE2dICR
	 Q6uTQNeZOLGVGl8CHAv3diWL4YIgYtgJTMKIVBI8KmKRK+YoCHgdG4DJmj3zdX5aW0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
	b=Nuq4ASUB6rZuLgqoc2hiNJ5WP8mYYFsXAEHDuL93gtjLa7QklQtqmX/nRrjg3bjr5rQj
	 teumgCz+9vx0gvWetiEbL/lvk9HArDZXghqX1Gw+9GDNUjaMzB5CNVVoyvYMeC2xdAjf/
	 PE6wG2ZlvaSAN9lhUSJC+iOXFzrdFR6AAkNjCSLmzP9qlLfGeiH5/bKYtVaQ1XyIfgPSY
	 YMfoXM6ZiWnROsxkhyGWD5MUIXOH5lO222wJsfQFBvn8y6nWLwqyDNamuF0qnHUYbVWvQ
	 WoiJL7u828zxgGw6sxIKcwV9WKCp1gu5IGq2Rqo9+KeCotW+M+6WTm0UWRE/Sk95Isg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSeC380I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86C5606A325
	for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 09:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D86C5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSeC380I
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso12696465a12.3
        for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 01:12:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943572; cv=none;
        d=google.com; s=arc-20260327;
        b=hyNlCo2pFWZWJzEIOsBIwVJKTdV5RAJ4r8Lw3DyKRQ21ZlBzx0b96yKSMJ2G8oz6yA
         OKl0Vnr4Dg5qnwzSX278iXXCswYPtXogPT8cbbbitF8YEhN3O1FwwcWgDA3NUINmeX2p
         bs6lOO+48rl08EQXLarrM1fq4tTmBZRAkXNGGtPfs/gnyYQaAjowvOjwiAez0mET0rtB
         BRaNY21T+zWQuH18co4hMu3mZ8xNkpY62mYeE59/c1E5i8Rly634h95OtpdhIIDTrDqs
         2kNQwc3OxqYjoc4awmF6g/0dspznBsGso2JhjNsjns1hyH1x8kORXQHpmTTWTbeApYBV
         VSsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
        fh=69KfKQcosDusvS6CteY8oQZ/C1oWh9QWNSl3xHQBh10=;
        b=SJeYAy6Cf2Fath0eVBuJtHngeLyM0hrcIdqVN2WPcNtB/Af2KVm5e6E2VDnh7idWTR
         QbUSihG/YWNClrHU5w3FMfoJ7Xkdh5F3+8tkOE6dUZG/E+O6dWL7mYjzP1D1QWuqFHgi
         rz1YzVdwxFt2cLhwgbIy1k6F+7UdIfp3nr3KK5mlVbbZBv9upW6TisgPhe1Qt7yOHFHX
         360V0RvksaZiieZIcVG8j4kS5LpgZKTJnFDJPbJUotInjeq2gSIqV7rURqCwpVgHqaX6
         mLf9Q2SQ4CeF6chH4DMVrDIvINV1Y9d75BIFczVaDgLo5zkIKDI6qsm6/6ofbNhVkQPJ
         z6tw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795943572; x=1796548372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
        b=xSeC380InsuYMs5MKzUEmFRkS9ZfG57fpzxBlAFfMv9T8IqjgKN2mm6TLNmNcvgOdz
         tuMGG+wyuIpa/YUBm6u28nJyCZ2ZDMOWlXJ3LJabZM/rWipk0j6jNsMDdiHYacJZUWRj
         XVx4G7wQEr4zC9FbgEFHVCdknU3K3W/yFeVbcV4Ed+gbZFkmx+68vZR7Ypr/GzRBAXFA
         FrKfhjrVmJ8PBz1VkyL8HKC9C2vZiUpCszhx4/so/8LKFr8j0vHKmeaMQakM0aXPvGXF
         uWYXecHrPEDAAtB0lmHmzsbpaRcyTyb9BGFWtN6Hf+DLa6C/BLAUHCn/5O3+dlg70cR5
         1Eng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943572; x=1796548372;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
        b=lIDkSxz3aQj16wB9iSeji4zQOp9o4h/K3jPwMuu60K23SLzkNGvlDZOlOprv5d8uHv
         HB/SukAjdG7Sippss8RmgJJszqbhLnXWc7koVI5h1ZnpSCjyvXUJvDQJ1ESXqgTT9oSn
         0pBsbE+y7m+89AVu/9mt7vBCvLSl2lgbgcyVGmFxYe2nZDyp9FNKrn8oQj3LVUlr0VIu
         PxSH3Q5hXFyV4UA2AQ1xeHUfcKwINzp2Bp7X1ppX/RJ8woEJmIVFEYnBWJ0Lwaf4DoRx
         2+Z1cS0NcwRLr7tZkO2Ysb4w0qnv6rCSXTFKHJ3S2i2Hx/UphBFFC/g29rRFrEvuVNnW
         qvaA==
X-Forwarded-Encrypted: i=1; AL+hErHgxyHwZCtzWRnlRKneT/psc4ICPk3kB1k/YwY2Pujyr8o6cnBVVewoic0ComuPwFz9HHCZiszBX5I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/obdZKXw2zkfD4b5Zmpp3T+SRCtzNnMIVeI/byf6ldX0uzNG1B
	ocWZtN0xOjnGkbodBANXj+tbtAgGg1srFZa7y7BXttGxZ7TJqlm7I/YzODgKlsg4rYAfM9UNTgy
	MtkbP0Z6rbYDvOaY6rXKc71ZsN1vKXlA=
X-Gm-Gg: AZFdTZcfR42tF5kdI67TJtTdMlLCWcdOPd6c72iWjaHxCybSITZ7A/bh/GeNhspvtvs
	0wjTbbIKWOSUXW2apRf0MDNleRhr5wQK2/r9gB4MXboRYh4VgJw4IFk3/xG5kCzxQg9t8BpTKdg
	4vIgBOxi4f0nYEcrgBpvfLfvjlrw8czLWAJHandjKzt6CJ56d0aUh1D77v3kEH1YR6Tgm2mq3E7
	GeqC3TDO8IMzb6mxx0BbLsXcD3tXSgJJw89sf5/Eedx/mpqbhK0zhi1wnvp/Qtw/ZLgFT2jhwr/
	kJvjhwwn1q/PkQllcS0Mkxp1LR9JAqiko9tmVYr2x4lzYwM4C2ZZ8tWU/PsjJdSdJodVTm4aTXE
	6EWmpkMEapgO75D1oVf7Zvyz/IbxCMZT1kSHOPnOiZSa7Hu7tAhFll+JbVH6prG6Tlexb3hUmu5
	SicQ0Ldyzn9BOwvfrM
X-Received: by 2002:aa7:d849:0:b0:6b6:e6a9:bf45 with SMTP id
 4fb4d7f45d1cf-6ba37cc0d05mr15287514a12.5.1795943571872; Sun, 29 Nov 2026
 01:12:51 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-5-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 10:12:40 +0100
X-Gm-Features: Aa3M54pjeJHxxAwBeb-ZLcmUKXSy9VxN5ZeKsuRbalKbX3nqGfUdWvqpdGNXJ14
Message-ID: <CAOQ4uxhDteU-jEoTk4UvXqPh-Jb3VJSo42BRMZMPo2tiU=yzNQ@mail.gmail.com>
Subject: Re: [PATCH v3 4/5] ntfs: switch to the new xflags fileattr API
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
> Switch ntfs_fileattr_[gs]et() from the legacy FS_*_FL flags to the
> modern xflags (FS_XFLAG_*) fileattr API with masks.
>
> Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.11

You know you are not required to add this tag anymore. Some vfs
maintainers would prefer that rather than specifying the model and
version of LLM to describe the how/what you used LLM in cover letter
or notes, which you already partly did.

I know how much extensive personal effort you put into this patch set
and for me this work is a great example of human+LLM synergy, but new
reviewers don't know that if the scope of "Assisted-by" is not spelled out.

So my recommendation is to drop it and add a small section in the cover let=
ter
about the essential role of LLM in auditing all the filesystems and all the
possible UAPI compatibility issues with legacy UAPI and internal vfs api.

Otherwise, this is a very clean patch and very nice reference example of
how to convert a filesystem to the new masks api.

Some minor comments below

> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/ntfs/file.c | 109 ++++++++++++++++++++++++++-----------------------
>  1 file changed, 58 insertions(+), 51 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..34acf9333c41 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -155,31 +155,38 @@ int ntfs_file_release(struct inode *vi, struct file=
 *filp)
>   * @dentry: dentry to report the flags of
>   * @fa: filled in with the flags of @dentry
>   */
> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> +                       FS_XFLAG_CASEFOLD)
> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
>  int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 flags =3D 0;
> +       u32 xflags =3D 0;
>
>         if (NVolShutdown(ni->vol))
>                 return -EIO;
>
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               flags |=3D FS_COMPR_FL;
> +               xflags |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               flags |=3D FS_ENCRYPT_FL;
> +               xflags |=3D FS_XFLAG_ENCRYPT;
>         if (vi->i_flags & S_IMMUTABLE)
> -               flags |=3D FS_IMMUTABLE_FL;
> +               xflags |=3D FS_XFLAG_IMMUTABLE;
>         if (vi->i_flags & S_APPEND)
> -               flags |=3D FS_APPEND_FL;
> +               xflags |=3D FS_XFLAG_APPEND;
>         if (vi->i_flags & S_NOATIME)
> -               flags |=3D FS_NOATIME_FL;
> +               xflags |=3D FS_XFLAG_NOATIME;
>         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
> -               flags |=3D FS_NODUMP_FL;
> +               xflags |=3D FS_XFLAG_NODUMP;
>         if (!NVolCaseSensitive(ni->vol))
> -               flags |=3D FS_CASEFOLD_FL;
> +               xflags |=3D FS_XFLAG_CASEFOLD;
>
> -       fileattr_fill_flags(fa, flags);
> +       fileattr_fill_xflags(fa, xflags);
> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> +       fa->has_masks =3D true;
>         return 0;
>  }
>
> @@ -207,11 +214,9 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> -                     FS_NOATIME_FL;
> -       u32 readonly =3D 0;
> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> -       unsigned int new_fl =3D 0;
> +       u32 linuxflags =3D ni->linuxflags;
> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
>         bool forced_immutable;
>         int err;
>
> @@ -219,44 +224,46 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>         if (err)
>                 return err;
>
> -       if (fileattr_has_fsx(fa))
> -               return -EOPNOTSUPP;

Something about this feels wrong, meaning that the filesystem should
protect itself
from getting called with the wrong fileattr and not fully rely on vfs
to do that.

This over trust is probably part of the problems you see with overlayfs
and also creates problems with ksmbd over ntfs.

We discussed at some point a replacement for this helper - I am
not sure what exactly it should be called or exactly doing and maybe
it even needs to WARN_ON_ONCE() if an internal caller passes
unexpected fa format, because this function now expects a certain fa format=
.

> -
> -       /* chattr passes the unchanged read-only flags back to us too. */
> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_COMPR_FL;
> -       if (NInoEncrypted(ni))
> -               readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> -               return -EOPNOTSUPP;
> -       allowed |=3D readonly;
> -
> -       /* Case folding is a read-only, mount-wide property. */
> -       if (!NVolCaseSensitive(ni->vol))
> -               allowed |=3D FS_CASEFOLD_FL;
> -       if (fa->flags & ~allowed)
> -               return -EOPNOTSUPP;

It is very surprising to see this hunk removed when reviewing the series
backwards ;)

A commit should explain itself without relying on the reviewer keeping
context from previous patches, so the commit message needs to
explain why those protections were removed.


> -
> -       forced_immutable =3D ntfs_is_forced_immutable(vi);
> -       if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
> -               return -EPERM;
> -
> -       if (fa->flags & FS_IMMUTABLE_FL) {
> -               new_fl |=3D S_IMMUTABLE;
> -               /* Do not persist an immutable bit derived from the mount=
. */
> -               if (!forced_immutable ||
> -                   (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> -                       linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
> +               forced_immutable =3D ntfs_is_forced_immutable(vi);
> +               if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immu=
table)
> +                       return -EPERM;
> +
> +               mask_fl |=3D S_IMMUTABLE;
> +               if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
> +                       new_fl |=3D S_IMMUTABLE;
> +                       /* Do not persist an immutable bit derived from t=
he mount. */
> +                       if (!forced_immutable ||
> +                           (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> +                               linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE=
;
> +               } else {
> +                       if (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE)
> +                               linuxflags &=3D ~NTFS_LINUXFLAGS_IMMUTABL=
E;
> +               }
>         }
> -       if (fa->flags & FS_APPEND_FL) {
> -               new_fl |=3D S_APPEND;
> -               linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> +       if (rw_user_mask & FS_XFLAG_APPEND) {
> +               mask_fl |=3D S_APPEND;
> +               if (fa->fsx_xflags & FS_XFLAG_APPEND) {
> +                       new_fl |=3D S_APPEND;
> +                       linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> +               } else {
> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_APPEND;
> +               }
> +       }
> +       if (rw_user_mask & FS_XFLAG_NODUMP) {
> +               if (fa->fsx_xflags & FS_XFLAG_NODUMP)
> +                       linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +               else
> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_NODUMP;
>         }
> -       if (fa->flags & FS_NODUMP_FL)
> -               linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> -       if (fa->flags & FS_NOATIME_FL) {
> -               new_fl |=3D S_NOATIME;
> -               linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +       if (rw_user_mask & FS_XFLAG_NOATIME) {
> +               mask_fl |=3D S_NOATIME;
> +               if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
> +                       new_fl |=3D S_NOATIME;
> +                       linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +               } else {
> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_NOATIME;
> +               }
>         }


It's a bummer that email review has so much diffstat for what is essentiall=
y
indentation. Sometimes we need to accept that but I have a proposal
If you like it, maybe the diffstat will become even smaller.

      if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
              mask_fl |=3D S_IMMUTABLE;
              linuxflags_mask |=3D NTFS_LINUXFLAGS_IMMUTABLE;
      }
      if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {

[ no change here and no else ]

...
        err =3D ntfs_ea_set_linuxflags(vi, linuxflags & ~linuxflags_mask);

consistent with inode_set_flags(vi, new_fl, mask_fl);

Whether fa->fsx_xflags check should be logically in the nested scope
is a matter of taste. I personally like better the smaller patch which
is easier to review, but it is not a must.

Using linuxflags_mask instead of the else is definitely better IMO,
because it makes S_ flags and LINUXFLAGS handling consistent.

WDYT?

Thanks,
Amir.
