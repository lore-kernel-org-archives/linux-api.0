Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796339616;
	b=rh3wb5B7diW7E+lKu2zNIoltyTRGD1M4TLdUS1Cz+gCsx7cpNhtyM1Jw/jpi06R2QlbD
	 BQXp//iu/a6p6ggPWckJrjCRUoSF4S+hQ1Kv7NJO8tu35uWhUrzwdF7Jwr1Ewt9fXeGO3
	 5wa/9+tEaOOW/Q0NJ6lUpEMlUriOQE0DZstynTQ2XTsKFatnStsig6Yj9ppV0I8M8vQ2r
	 pUDZT5ursMBScrCg4BBSyrzYkM48JmtAtNruLLpFYnYQAd2t4Wm79aKuE3TByxddbyioc
	 kJL7dyfJ2tp7rVGgl1su7Gjzp+UxxwgIhIR2osuM7reSVPE1+i2mkyxDDlFzr2oxtvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Wq3X/LvcmMI+Go4/NBcqy2TVr4YacRZUYxGm3qVqKvU=;
	b=jTV9XrTVcAj1h37xKnVlthJXE1uXjXPRu6VsQa3QIf32nj2Rs9+01+cex8TLnNIXda2H
	 OW2omPgXZQFtyyUbzCjatt/Rr6Tt9Oe367TZHZWMXxeSz1xboWRbj0PtkWKZnJj1PhuFw
	 THIRdRmSz5tkBbPEI7tMc+7xDLczYr7uMhL7kPztBH1OIjSVUCfIorh+GUqo9PtspyrBJ
	 4E8aVj/gAT/75oAedCgwYhyjsNHpiNxbo7VpmWXkPS1kOSUCaGkq5YZI4l/9F9T2wYSe/
	 5k8FiDwXBPbvguorjQrlyZWsIwvx5TUk6UxfHZKsmgSNEEHbN9shryaO51ttM1nu6ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8Ha57bW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B21606A333
	for <linux-api@vger.kernel.org>; Thu,  3 Dec 2026 23:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03B21606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8Ha57bW
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so389906a12.2
        for <linux-api@vger.kernel.org>; Thu, 03 Dec 2026 15:13:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796339613; cv=none;
        d=google.com; s=arc-20260327;
        b=s6y6imedmdrOAK1uaKpHbsBznskFhODpKVRRL4QXAGZVGtOS2TWqVetEnDSC3I37tk
         uq0FCN44qAGDw1WqgjPbUFGY1ZPaEv6CHa8DQFC4xEseITPXS5pPBaZ79Cv5ctew8GHh
         uRWoCeJ3COV+zPYgfjcArJnBFLi1Zh8cNwDFR9h8qtroPquPE8E2fz+ZsOseZM0IZ+Kz
         Gf5YEuX/wX9f74aG2geE8h8SWH0WoXVJD11biuHX2oMW+Ob+kcfHKtxckN3LML0G2zAM
         t+duz63ggorEYOe+Omp68amL93Ixg9rnku8Sa9e7l5HteqgSJFCwJGtKhhzKr14PWjat
         7ROA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Wq3X/LvcmMI+Go4/NBcqy2TVr4YacRZUYxGm3qVqKvU=;
        fh=abZbWujVD/OJlr8kg684kdDWm5MIhQgXpGL4l386B1o=;
        b=JM5Lf1NOCQYITL13CG7PyIZzvHMLsdyZPAPoSYEN/gnN3pVnaL9S3Laq3GKot2+EOj
         GxYCLLUVQP5deWI3HkD6+c0pDq8aVTGS/XCByAj5iejCOaYJKMm/jPTHBTYhgO3M//Sh
         5N/oocfvMsg0SiqPzqepsBKt1dXNaXFEmOQJd9cntz294M0w/5HaIzJKTH/4RoBxwy6g
         NnBdPqhLiSPBdaGGiMKtBPXZjeNzEcBSsd1+SFpYvjSHsS4lbUpTFM7fo9r7duwt3A41
         C9S44OpLQHVQAoCBjjM+fKXXyIuM7zmW99ohOssCbvfXeeQ7OnXS4zu63p71yb902XzP
         6JBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796339613; x=1796944413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wq3X/LvcmMI+Go4/NBcqy2TVr4YacRZUYxGm3qVqKvU=;
        b=i8Ha57bWx21slRHy8JGVc/JGrvKka4iSEbw4Lj8oZdExQU0CRwC3pEQ4lOKA/LMCDm
         lOJL6q0PoRRBDAiBOiypeFWNqhLl6iMYBajVHKgSkFsSYBGFgd+VjOinFv9mpd5GbKew
         KwAngCTZ1JSuNVFWP+WWK+bH84Il54bEEczZ03BstWpa4eZtXKhLXC9CE9KZgyXtABga
         LaG3OZ37H0JTWSxHhpZ6/FkI+m0Ua7u4+FOHwyLSBWhpiPzD4nv5mirnDWV4YqVIQTWW
         4LgGfif7GEsq6xfnDvKYlckOki08st/FF01lKT8f/iFfAkPCDjBQgDyVLzk3Oe764uSi
         nFtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796339613; x=1796944413;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wq3X/LvcmMI+Go4/NBcqy2TVr4YacRZUYxGm3qVqKvU=;
        b=fX1S+RoYFgU9hYS91e+YFD/eXUHeQSgg0+AAZVBAN6l9waK1jQJhyyQs3lv+38p5Bm
         0nFiwHR3J+TeC8IcKj2wuVsQ59mps9Hg2nKm4XjaWpnzz/qtf0fXZkUPlPt9DYStzXZM
         jyv9TdXIi3k07WRwpPT0Rmoalk534pgfeIznjSLLBaatsAV3iCFgmiT6HOiVzXJ0ERPt
         2jFQUuQWrUW8cf6VONzRUPfygw7hLavGz7+BY9Ed2GiWplsq6eQPtyMJlcPBPpcPdawT
         2BqtKzTmtaSx6YTFe7gnZvyGuNm4i7MyHGE0cd1BSVL5DbBh0HUrD0UXkuJSOh4nObux
         r8hw==
X-Forwarded-Encrypted: i=1; AL+hErFGOYjFPRwk7IHljuL8cxXnyklzm7d8UymkBg+8xttCj2id9JBEc0oHiN5sTgYcjwu9EGD20nwOWNY=@vger.kernel.org
X-Gm-Message-State: APuU4Z97ASVZEvT8//GzDkneGgXR3nDizBmY7Y73sq3Xfz7meWfbqxwU
	jflRep2crwmJN3xGDPMHuZz2DRWV+cT4UCLxANEchM0o+ydTm6NenVvWi/DzJKDBjA0bFxGCTZi
	Dq8/dw4Whnr+j/XV6blAd1RtDIUd+rHU=
X-Gm-Gg: AZFdTZcU4guW4x3q3din48I9s7hnIxuQPpatUS4j/K5VbssYT8I3mekMPQSLODR1yfZ
	a1LTlcncpDrFymvL2061i7ph9lxrNbeNKWBZSlbFWOW9/AhoAb+QRC9YgkolPJ8R2ikxf/NIxXr
	DUJh532qWwkVonks24j3D4LuToUcFAoRJV3bOPJUWpx85eGiKpc91O2zUXb1Yd36+AVyk8uFTJK
	bwaTZ5phZiYrj6ZAHgVe7LKZ0gRyeybm/KgQ15+8gZHjCMkqHQO2VAbDjRFYyyzC5rSj6sktqR4
	zEhlSvBRAlzFAUoEyC8lu2Y8z0MBpE0sJ4bywYi/VotGfd0Y7QLvB+u+w3HQMDZCK19RrKlxTOD
	tDguOmzJ5GsTnc4JCW6aOoB4hFIscH21htsWJ0tfHDif3OfkdjW4WkeZ1BLWAH04WnpZty4JtBl
	Pf51fYsi5UOzLvwRw=
X-Received: by 2002:a05:6402:1d52:b0:6bc:9242:fa82 with SMTP id
 4fb4d7f45d1cf-6bcc163db13mr196212a12.34.1796339613054; Thu, 03 Dec 2026
 15:13:33 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-4-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-4-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 00:13:20 +0100
X-Gm-Features: Aa3M54qAPCcF8khaoalYkC-SXS9oFQfdrNDEjjBeXFvOiCv2sOe34gUaw5IoA08
Message-ID: <CAOQ4uxgtiFXP=JYgj_451DrACaCync1acQwfescBRGKxRtm80w@mail.gmail.com>
Subject: Re: [PATCH v4 3/7] fs: add xflags masks to fileattr API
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

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Add read-write and read-only masks to the fileattr API to let
> filesystems advertise their support for specific xflags, like
> statx.stx_attributes_mask, and to let userspace specify only which
> xflags it wants to change without needing a RMW cycle.
>
> The masks have the following semantics:
> - read-write mask:
>   * for filesystems: advertise which xflags they support changing
>   * for userspace:   specify which xflags it wants to modify
> - read-only mask:
>   * for filesystems: advertise which xflags they support only reading
>   * for userspace:   ignored
>
> And they should be filled according to the following:
> - GET:
>   each filesystem that wants to implement this new API fills the masks
>   according to its supported read-write and read-only xflags,
>   then:
>   * for boolean xflags: it fills fsx_xflags with the current on-disk valu=
e;
>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
>     xflag value in the struct field;
> - SET:
>   userspace fills the rw_mask with the bits of the xflags it wants to
>   change, then:
>   * for boolean xflags: it provides the xflag value as a bit in fa_xflags=
;
>   * for value xflags: it sets the xflag bit to 1 in fa_xflags and then
>     provides the value in the struct field; if the xflag bit is set to 0
>     instead and the value is 0, this informs the kernel to unset/clear
>     that value (if the value field is non-zero it gets rejected with
>     -EINVAL).
>
> To achieve this, add fa_xflags_rw_mask and fa_xflags_ro_mask to struct
> file_attr, both __u64 to match fa_xflags' size, and bump
> FILE_ATTR_SIZE_LATEST to FILE_ATTR_SIZE_VER1.
>
> Add AT_FILEATTR_MASKS at_flags option that userspace needs to pass
> (with usize >=3D FILE_ATTR_SIZE_VER1) in order to be able to use masks,
> otherwise normal RMW semantics are used.
>
> Add equivalent masks and has_masks, use_masks and get_only_masks
> selectors to struct file_kattr, so we can know when a user of this API
> (userspace or filesystem) supports them.
>
> If AT_FILEATTR_MASKS is not specified:
> - on GET: set fa_xflags_rw_mask and fa_xflags_ro_mask to 0 and strip new
>   xflags added in or after VER1, so older programs doing RMW don't pass
>   them back on SET;
> - on SET: reject the operation with -EINVAL if fa_xflags_rw_mask or
>   fa_xflags_ro_mask is non-zero; if they're zero, convert the input as
>   necessary for masks filesystem or do normal RMW for non-masks
>   filesystems.
>
> If AT_FILEATTR_MASKS is specified:
> - on GET: if the filesystem supports masks, they will be filled,
>   otherwise they will be zero, either way return the full struct;
> - on SET: convert the input as necessary for non-masks filesystems or
>   pass the input directly to the filesystem if it supports masks; if the
>   rw_mask is 0, reject it with -EINVAL.
>
> To make both non-masks and masks programs interact correctly with both
> non-masks and masks filesystems, add:
> - xflags_to_flags() / flags_to_xflags(): use fileattr_fill_*() to
>   convert FS_XFLAG_* xflags to their FS_*_FL flag counterpart and
>   vice-versa, returning only the converted bitmask;
> - fileattr_set_from_masks() / fileattr_set_to_masks(): convert
>   between non-masks read-modify-write API and masks API.
>
> Furthermore, add the missing FS_XFLAG_PROJID xflag, to allow userspace
> to set the Project ID using file_[gs]etattr() by leveraging the new
> masks. In order to prevent FS_IOC_FSSETXATTR from accepting
> FS_XFLAG_PROJID, add FSX_FILEATTR_MASK (superset of FSX_FSXATTR_MASK) to
> support new xflags and FSX_FSXATTR_SET_MASK to allow masked requests to
> use FS_XFLAG_PROJID on filesystems without masks.
>
> Finally, move FILE_ATTR_SIZE_* constants from the user-facing
> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c             | 365 +++++++++++++++++++++++++++++++++----

This patch is too much for me I cannot review it as is

Try to use mechanical smaller steps which are easier to review

Some suggestions from the bot:
1. switch fileattr_set_prepare() to xflags + factor out
fileattr_set_convert() (no functional change)
2. kernel-internal masks in file_kattr + fileattr_set_to_masks()
3. uapi: AT_FILEATTR_MASKS, file_attr masks + fileattr_set_from_masks()
4. FS_XFLAG_PROJID

Honestly, I don't know if those are good suggestion and I really don't
care how it is split, just try to frikin read it yourself -
it's too big to swallow - or maybe I am too old for this - a dinosaur
still trying to read a patch with human eyes :)

>  include/linux/fileattr.h   |  29 ++-
>  include/uapi/linux/fcntl.h |   6 +
>  include/uapi/linux/fs.h    |  36 +++-
>  4 files changed, 394 insertions(+), 42 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 226ee34fde2d..3b3e84226f71 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -74,6 +74,22 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> +static u32 flags_to_xflags(u32 flags)
> +{
> +       struct file_kattr tmp =3D {};
> +
> +       fileattr_fill_flags(&tmp, flags);
> +       return tmp.fsx_xflags;
> +}
> +
> +static u32 xflags_to_flags(u32 xflags)
> +{
> +       struct file_kattr tmp =3D {};
> +
> +       fileattr_fill_xflags(&tmp, xflags);
> +       return tmp.flags;
> +}
> +
>  /**
>   * vfs_fileattr_get - retrieve miscellaneous file attributes
>   * @dentry:    the object to retrieve from
> @@ -95,20 +111,35 @@ int vfs_fileattr_get(struct dentry *dentry, struct f=
ile_kattr *fa)
>         if (error)
>                 return error;
>
> -       return inode->i_op->fileattr_get(dentry, fa);
> +       error =3D inode->i_op->fileattr_get(dentry, fa);
> +       if (error)
> +               return error;
> +
> +       if (fa->has_masks) {
> +               fa->fsx_xflags_rw_mask &=3D FSX_FILEATTR_MASK;
> +               fa->fsx_xflags_ro_mask &=3D FSX_FILEATTR_MASK;
> +       }
> +       fa->fsx_xflags &=3D FSX_FILEATTR_MASK;
> +
> +       return 0;
>  }
>  EXPORT_SYMBOL(vfs_fileattr_get);
>
>  static void fileattr_to_file_attr(const struct file_kattr *fa,
>                                   struct file_attr *fattr)
>  {
> -       __u32 mask =3D FSX_FSXATTR_MASK;
> -
>         memset(fattr, 0, sizeof(struct file_attr));
> -       fattr->fa_xflags =3D fa->fsx_xflags & mask;
> +       /* Pass the masks to userspace if underlying fs uses them. */
> +       if (fa->has_masks) {
> +               fattr->fa_xflags_rw_mask =3D fa->fsx_xflags_rw_mask;
> +               fattr->fa_xflags_ro_mask =3D fa->fsx_xflags_ro_mask;
> +       }
> +       fattr->fa_xflags =3D fa->fsx_xflags;
>         fattr->fa_extsize =3D fa->fsx_extsize;
>         fattr->fa_nextents =3D fa->fsx_nextents;
>         fattr->fa_projid =3D fa->fsx_projid;
> +       if (fa->fsx_projid)
> +               fattr->fa_xflags |=3D FS_XFLAG_PROJID;
>         fattr->fa_cowextsize =3D fa->fsx_cowextsize;
>  }
>
> @@ -141,15 +172,62 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
>  static int file_attr_to_fileattr(const struct file_attr *fattr,
>                                  struct file_kattr *fa)
>  {
> -       __u64 mask =3D FSX_FSXATTR_MASK;
> +       bool use_masks =3D fa->use_masks && fa->has_masks;
> +       u64 mask =3D use_masks ? FSX_FILEATTR_MASK : FSX_FSXATTR_MASK;
>
>         if (fattr->fa_xflags & ~mask)
>                 return -EINVAL;
>
> -       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
> -       fa->fsx_extsize =3D fattr->fa_extsize;
> -       fa->fsx_projid =3D fattr->fa_projid;
> -       fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +       if (use_masks) {

It's too frikin long scope to stay in an if statement it needs a helper
functions need to be shorter and avoid unneeded nesting.

Sorry I cannot give more constructive feedback.

That's what bots are for :-p

Thanks,
Amir.


> +               u64 rw_user_mask =3D fattr->fa_xflags_rw_mask;
> +               u64 tmp_xflag =3D 0;
> +
> +               if (rw_user_mask & ~FSX_FILEATTR_MASK)
> +                       return -EINVAL;
> +
> +               /*
> +                * Pass xflags clamped to the rw_mask, so the rest of the=
 code
> +                * can assume that if a flag is not in fsx_xflags, it isn=
't
> +                * being changed.
> +                */
> +               fileattr_fill_xflags(fa, fattr->fa_xflags & rw_user_mask)=
;
> +               fa->fsx_xflags_rw_mask =3D rw_user_mask;
> +
> +               /*
> +                * For value attributes, clearing the xflag bit in fa_xfl=
ags
> +                * while selecting it in rw_mask requires the field value=
 to
> +                * be 0, to prevent accidental resets.
> +                */
> +               tmp_xflag =3D FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT;
> +               if (fa->fsx_xflags & tmp_xflag)
> +                       fa->fsx_extsize =3D fattr->fa_extsize;
> +               else if ((rw_user_mask & tmp_xflag) && fattr->fa_extsize)
> +                       return -EINVAL;
> +               else
> +                       fa->fsx_extsize =3D 0;
> +
> +               tmp_xflag =3D FS_XFLAG_PROJID;
> +               if (fa->fsx_xflags & tmp_xflag)
> +                       fa->fsx_projid =3D fattr->fa_projid;
> +               else if ((rw_user_mask & tmp_xflag) && fattr->fa_projid)
> +                       return -EINVAL;
> +               else
> +                       fa->fsx_projid =3D 0;
> +
> +               tmp_xflag =3D FS_XFLAG_COWEXTSIZE;
> +               if (fa->fsx_xflags & tmp_xflag)
> +                       fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +               else if ((rw_user_mask & tmp_xflag) && fattr->fa_cowextsi=
ze)
> +                       return -EINVAL;
> +               else
> +                       fa->fsx_cowextsize =3D 0;
> +       } else {
> +               fileattr_fill_xflags(fa,
> +                                    fattr->fa_xflags & ~FSX_RDONLY_MASK)=
;
> +               fa->fsx_extsize =3D fattr->fa_extsize;
> +               fa->fsx_projid =3D fattr->fa_projid;
> +               fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +       }
>
>         return 0;
>  }
> @@ -175,6 +253,178 @@ static int copy_fsxattr_from_user(struct file_kattr=
 *fa,
>         return 0;
>  }
>
> +/*
> + * Convert FSSETXATTR input format without masks, coming from userspace,=
 to
> + * input format with masks, for filesystems that already support masks.
> + */
> +static int fileattr_set_to_masks(struct file_kattr *fa,
> +                                const struct file_kattr *old_ma)
> +{
> +       u32 changed =3D 0;
> +       u32 new_rw_mask =3D 0;
> +       u32 new_xflags =3D 0;
> +
> +       if (fa->flags_valid) {
> +               /*
> +                * Assume that if the filesystem supports masks it suppor=
ts its
> +                * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_r=
w_mask.
> +                */
> +               changed =3D fa->flags ^ old_ma->flags;
> +               if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask=
))
> +                       return -EOPNOTSUPP;
> +
> +               changed =3D flags_to_xflags(changed);
> +       } else { /* if (fa->fsx_valid) */
> +               changed =3D fa->fsx_xflags ^ old_ma->fsx_xflags;
> +               changed &=3D FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
> +       }
> +
> +       new_xflags =3D fa->fsx_xflags;
> +
> +       new_rw_mask =3D changed;
> +
> +       if (fa->fsx_valid) {
> +               if (fa->fsx_extsize !=3D old_ma->fsx_extsize)
> +                       new_rw_mask |=3D new_xflags &
> +                               (FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT=
);
> +
> +               if (fa->fsx_projid !=3D old_ma->fsx_projid) {
> +                       new_rw_mask |=3D FS_XFLAG_PROJID;
> +                       if (fa->fsx_projid > 0)
> +                               new_xflags |=3D FS_XFLAG_PROJID;
> +               }
> +
> +               if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
> +                   fa->fsx_cowextsize !=3D old_ma->fsx_cowextsize)
> +                       new_rw_mask |=3D FS_XFLAG_COWEXTSIZE;
> +       }
> +
> +       /* Make sure we're only setting the wanted bits. */
> +       new_xflags &=3D new_rw_mask;
> +
> +       /* Mask aware filesystems shouldn't use fa->flags, but just to be=
 sure. */
> +       fa->flags =3D xflags_to_flags(new_xflags);
> +
> +       fa->fsx_xflags =3D new_xflags;
> +       fa->fsx_xflags_rw_mask =3D new_rw_mask;
> +       fa->has_masks =3D true;
> +       fa->use_masks =3D true;
> +
> +       fa->fsx_valid =3D true;
> +       fa->flags_valid =3D false;
> +
> +       return 0;
> +}
> +
> +/*
> + * Convert input format with masks, coming from userspace, to FSSETXATTR=
 input
> + * format without masks, for filesystems that don't support masks yet.
> + */
> +static int fileattr_set_from_masks(struct file_kattr *fa,
> +                                  const struct file_kattr *old_ma)
> +{
> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> +       u32 new_xflags =3D fa->fsx_xflags;
> +       u32 new_flags =3D 0;
> +       u32 tmp_xflag =3D 0;
> +
> +       if (rw_user_mask & ~FSX_FSXATTR_SET_MASK)
> +               return -EOPNOTSUPP;
> +
> +       /* Do RMW. */
> +       new_xflags |=3D old_ma->fsx_xflags & ~rw_user_mask;
> +
> +       /* RMW filesystems only expect writable fsxattr xflags. */
> +       new_xflags &=3D FSX_FSXATTR_SET_MASK;
> +
> +       new_flags =3D xflags_to_flags(new_xflags);
> +       new_flags |=3D old_ma->flags & ~FS_COMMON_FL;
> +
> +       tmp_xflag =3D FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT;
> +       /* User didn't turn on any flag for extsize. */
> +       if (!(fa->fsx_xflags & tmp_xflag)) {
> +               if ((rw_user_mask & tmp_xflag) && !(new_xflags & tmp_xfla=
g)) {
> +                       /*
> +                        * If the user wants to clear one of them and nei=
ther
> +                        * is set after the RMW above, clear fsx_extsize.
> +                        */
> +                       fa->fsx_extsize =3D 0;
> +               } else {
> +                       /*
> +                        * If the user doesn't want to clear either of th=
em OR
> +                        * the other flag is still set after RMW, preserv=
e the
> +                        * old value.
> +                        */
> +                       fa->fsx_extsize =3D old_ma->fsx_extsize;
> +               }
> +       }
> +
> +       tmp_xflag =3D FS_XFLAG_PROJID;
> +       if (!(rw_user_mask & tmp_xflag))
> +               fa->fsx_projid =3D old_ma->fsx_projid;
> +       else if (!(fa->fsx_xflags & tmp_xflag))
> +               fa->fsx_projid =3D 0;
> +       /* Strip PROJID now that we've used it, old format doesn't have i=
t. */
> +       new_xflags &=3D ~FS_XFLAG_PROJID;
> +
> +       tmp_xflag =3D FS_XFLAG_COWEXTSIZE;
> +       if (!(rw_user_mask & tmp_xflag))
> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> +       else if (!(new_xflags & tmp_xflag))
> +               fa->fsx_cowextsize =3D 0;
> +
> +       fa->flags =3D new_flags;
> +       fa->fsx_xflags =3D new_xflags;
> +       fa->fsx_xflags_rw_mask =3D 0;
> +       fa->has_masks =3D false;
> +       fa->use_masks =3D false;
> +
> +       fa->fsx_valid =3D true;
> +       fa->flags_valid =3D false;
> +
> +       return 0;
> +}
> +
> +/*
> + * Handle converting between FSSETXATTR and masks formats based on users=
pace and
> + * filesystem support.
> + * Preserve unchanged bits from old_ma.
> + */
> +static int fileattr_set_convert(struct file_kattr *fa,
> +                               const struct file_kattr *old_ma)
> +{
> +       bool fs_has_masks =3D old_ma->has_masks && !old_ma->get_only_mask=
s;
> +
> +       if (fa->has_masks) {
> +               if (!fs_has_masks)
> +                       return fileattr_set_from_masks(fa, old_ma);
> +
> +               /* Both have masks, pass the request through. */
> +               return 0;
> +       }
> +
> +       if (fs_has_masks)
> +               return fileattr_set_to_masks(fa, old_ma);
> +
> +       fa->fsx_xflags_rw_mask =3D 0;
> +
> +       /* Initialize missing bits from old_ma. */
> +       if (fa->flags_valid) {
> +               /* FS_IOC_SETFLAGS */
> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> +               fa->fsx_xflags &=3D FSX_FSXATTR_MASK;
> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> +               fa->fsx_projid =3D old_ma->fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> +       } else {
> +               /* FS_IOC_FSSETXATTR or file_setattr without AT_FILEATTR_=
MASKS */
> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> +       }
> +
> +       return 0;
> +}
> +
>  /*
>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values an=
d reject
>   * any invalid configurations.
> @@ -185,17 +435,27 @@ static int fileattr_set_prepare(struct inode *inode=
,
>                               const struct file_kattr *old_ma,
>                               struct file_kattr *fa)
>  {
> +       u32 rw_user_mask =3D fa->has_masks ?
> +                          fa->fsx_xflags_rw_mask : FSX_FILEATTR_MASK;
> +       u32 changed =3D 0;
>         int err;
>
> +       if (fa->has_masks && (rw_user_mask & ~old_ma->fsx_xflags_rw_mask)=
)
> +               return -EOPNOTSUPP;
> +
> +       changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & rw_user_mask;
> +
>         /*
>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
>          * the relevant capability.
>          */
> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL=
) &&
> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
>             !capable(CAP_LINUX_IMMUTABLE))
>                 return -EPERM;
>
> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags)=
;
> +       err =3D fscrypt_prepare_setflags(inode,
> +                                      xflags_to_flags(old_ma->fsx_xflags=
),
> +                                      xflags_to_flags(fa->fsx_xflags));
>         if (err)
>                 return err;
>
> @@ -204,21 +464,21 @@ static int fileattr_set_prepare(struct inode *inode=
,
>          * namespace. Enforce that restriction only if we are trying to c=
hange
>          * the quota ID state. Everything else is allowed in user namespa=
ces.
>          */
> -       if (current_user_ns() !=3D &init_user_ns) {
> -               if (old_ma->fsx_projid !=3D fa->fsx_projid)
> -                       return -EINVAL;
> -               if ((old_ma->fsx_xflags ^ fa->fsx_xflags) &
> -                               FS_XFLAG_PROJINHERIT)
> +       if ((rw_user_mask & FS_XFLAG_PROJID) &&
> +           old_ma->fsx_projid !=3D fa->fsx_projid) {
> +               /* Caller is not allowed to change the project ID. */
> +               if (current_user_ns() !=3D &init_user_ns)
>                         return -EINVAL;
> -       } else {
>                 /*
>                  * Caller is allowed to change the project ID. If it is b=
eing
>                  * changed, make sure that the new value is valid.
>                  */
> -               if (old_ma->fsx_projid !=3D fa->fsx_projid &&
> -                   !projid_valid(make_kprojid(&init_user_ns, fa->fsx_pro=
jid)))
> +               if (!projid_valid(make_kprojid(&init_user_ns, fa->fsx_pro=
jid)))
>                         return -EINVAL;
>         }
> +       if ((changed & FS_XFLAG_PROJINHERIT) &&
> +           current_user_ns() !=3D &init_user_ns)
> +               return -EINVAL;
>
>         /* Check extent size hints. */
>         if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) && !S_ISREG(inode->i_mode=
))
> @@ -250,6 +510,8 @@ static int fileattr_set_prepare(struct inode *inode,
>                 fa->fsx_xflags &=3D ~(FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZIN=
HERIT);
>         if (fa->fsx_cowextsize =3D=3D 0)
>                 fa->fsx_xflags &=3D ~FS_XFLAG_COWEXTSIZE;
> +       if (fa->fsx_projid =3D=3D 0)
> +               fa->fsx_xflags &=3D ~FS_XFLAG_PROJID;
>
>         return 0;
>  }
> @@ -283,21 +545,24 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>         if (!inode_owner_or_capable(idmap, inode))
>                 return -EPERM;
>
> +       if (fa->use_masks && !fa->has_masks)
> +               return -EINVAL;
> +
> +       /* This comes from an older call or caller wanted VER0 semantics =
*/
> +       if (!fa->use_masks)
> +               fa->has_masks =3D false;
> +
> +       if (fa->has_masks && !fa->fsx_xflags_rw_mask)
> +               return -EINVAL;
> +
>         inode_lock(inode);
>         err =3D vfs_fileattr_get(dentry, &old_ma);
>         if (err)
>                 goto out;
>
> -       /* initialize missing bits from old_ma */
> -       if (fa->flags_valid) {
> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
> -               fa->fsx_extsize =3D old_ma.fsx_extsize;
> -               fa->fsx_nextents =3D old_ma.fsx_nextents;
> -               fa->fsx_projid =3D old_ma.fsx_projid;
> -               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -       } else {
> -               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -       }
> +       err =3D fileattr_set_convert(fa, &old_ma);
> +       if (err)
> +               goto out;
>
>         err =3D fileattr_set_prepare(inode, &old_ma, fa);
>         if (err)
> @@ -390,7 +655,8 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char __=
user *, filename,
>         BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
>         BUILD_BUG_ON(sizeof(struct file_attr) !=3D FILE_ATTR_SIZE_LATEST)=
;
>
> -       if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) !=3D 0)
> +       if ((at_flags &
> +            ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS)) =
!=3D 0)
>                 return -EINVAL;
>
>         if (!(at_flags & AT_SYMLINK_NOFOLLOW))
> @@ -399,7 +665,10 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char _=
_user *, filename,
>         if (usize > PAGE_SIZE)
>                 return -E2BIG;
>
> -       if (usize < FILE_ATTR_SIZE_VER0)
> +       if (usize !=3D FILE_ATTR_SIZE_VER0 && usize < FILE_ATTR_SIZE_VER1=
)
> +               return -EINVAL;
> +
> +       if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER1=
)
>                 return -EINVAL;
>
>         CLASS(filename_maybe_null, name)(filename, at_flags);
> @@ -424,6 +693,17 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char _=
_user *, filename,
>                 return error;
>
>         fileattr_to_file_attr(&fa, &fattr);
> +       /*
> +        * Caller doesn't know about masks, so it also doesn't know about
> +        * xflags added in or after VER1.
> +        * Zero out the masks and strip VER1+ xflags.
> +        */
> +       if (!(at_flags & AT_FILEATTR_MASKS)) {
> +               fattr.fa_xflags &=3D FSX_FSXATTR_MASK;
> +               fattr.fa_xflags_rw_mask =3D 0;
> +               fattr.fa_xflags_ro_mask =3D 0;
> +       }
> +
>         error =3D copy_struct_to_user(ufattr, usize, &fattr,
>                                     sizeof(struct file_attr), NULL);
>
> @@ -443,7 +723,8 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __=
user *, filename,
>         BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
>         BUILD_BUG_ON(sizeof(struct file_attr) !=3D FILE_ATTR_SIZE_LATEST)=
;
>
> -       if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) !=3D 0)
> +       if ((at_flags &
> +            ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS)) =
!=3D 0)
>                 return -EINVAL;
>
>         if (!(at_flags & AT_SYMLINK_NOFOLLOW))
> @@ -452,7 +733,10 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char _=
_user *, filename,
>         if (usize > PAGE_SIZE)
>                 return -E2BIG;
>
> -       if (usize < FILE_ATTR_SIZE_VER0)
> +       if (usize !=3D FILE_ATTR_SIZE_VER0 && usize < FILE_ATTR_SIZE_VER1=
)
> +               return -EINVAL;
> +
> +       if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER1=
)
>                 return -EINVAL;
>
>         error =3D copy_struct_from_user(&fattr, sizeof(struct file_attr),=
 ufattr,
> @@ -460,9 +744,9 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __=
user *, filename,
>         if (error)
>                 return error;
>
> -       error =3D file_attr_to_fileattr(&fattr, &fa);
> -       if (error)
> -               return error;
> +       if (!(at_flags & AT_FILEATTR_MASKS) &&
> +           (fattr.fa_xflags_rw_mask || fattr.fa_xflags_ro_mask))
> +               return -EINVAL;
>
>         CLASS(filename_maybe_null, name)(filename, at_flags);
>         if (!name && dfd >=3D 0) {
> @@ -479,6 +763,15 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char _=
_user *, filename,
>                         return error;
>         }
>
> +       if (at_flags & AT_FILEATTR_MASKS) {
> +               fa.has_masks =3D true;
> +               fa.use_masks =3D true;
> +       }
> +
> +       error =3D file_attr_to_fileattr(&fattr, &fa);
> +       if (error)
> +               return error;
> +
>         error =3D mnt_want_write(filepath.mnt);
>         if (!error) {
>                 error =3D vfs_fileattr_set(mnt_idmap(filepath.mnt),
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index c26f70aaa3b8..4db19556981a 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -3,6 +3,11 @@
>  #ifndef _LINUX_FILEATTR_H
>  #define _LINUX_FILEATTR_H
>
> +/* Version UAPI's struct file_attr based on size */
> +#define FILE_ATTR_SIZE_VER0 24
> +#define FILE_ATTR_SIZE_VER1 40
> +#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
> +
>  /* Flags shared betwen flags/xflags */
>  #define FS_COMMON_FL \
>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
> @@ -31,11 +36,25 @@
>  #define FSX_MISC_MASK \
>         (FS_XFLAG_REALTIME | FS_XFLAG_NODEFRAG | FS_XFLAG_FILESTREAM)
>
> -/* xflags supported by FS_IOC_FS[GS]ETXATTR and file_[gs]etattr() */
> +/* xflags supported by FS_IOC_FS[GS]ETXATTR and VER0 file_[gs]etattr() *=
/
>  #define FSX_FSXATTR_MASK \
>         (FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
>          FSX_DIRONLY_MASK | FSX_MISC_MASK)
>
> +/*
> + * Writable xflags for filesystems that don't support masks.
> + * The VFS converts masked requests to FS_IOC_FSSETXATTR format, which l=
acks
> + * FS_XFLAG_PROJID and uses only file_kattr.fsx_projid instead.
> + * Include FS_XFLAG_PROJID here so masked callers can use it to select p=
roject
> + * ID changes on unmasked filesystems.
> + */
> +#define FSX_FSXATTR_SET_MASK \
> +       ((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
> +
> +/* All xflags supported by VER1+ file_[gs]etattr() with AT_FILEATTR_MASK=
S */
> +#define FSX_FILEATTR_MASK \
> +       (FSX_FSXATTR_MASK | FS_XFLAG_PROJID)
> +
>  /*
>   * Merged interface for miscellaneous file attributes.  'flags' originat=
es from
>   * ext* and 'fsx_flags' from xfs.  There's some overlap between the two,=
 which
> @@ -46,6 +65,9 @@ struct file_kattr {
>         u32     flags;          /* flags (FS_IOC_GETFLAGS/FS_IOC_SETFLAGS=
) */
>         /* struct fsxattr: */
>         u32     fsx_xflags;     /* xflags field value (get/set) */
> +       u32     fsx_xflags_rw_mask; /* supported writable xflags (get) /
> +                                      flags to set (set) */
> +       u32     fsx_xflags_ro_mask; /* supported read-only xflags (get) *=
/
>         u32     fsx_extsize;    /* extsize field value (get/set)*/
>         u32     fsx_nextents;   /* nextents field value (get)   */
>         u32     fsx_projid;     /* project identifier (get/set) */
> @@ -53,6 +75,11 @@ struct file_kattr {
>         /* selectors: */
>         bool    flags_valid:1;
>         bool    fsx_valid:1;
> +       bool    has_masks:1;    /* struct has valid masks (get/set) */
> +       bool    use_masks:1;    /* equivalent to AT_FILEATTR_MASKS but fo=
r
> +                                  in-kernel calls (set) */
> +       bool    get_only_masks:1;/* Transitional: filesystem doesn't supp=
ort
> +                                   rw_mask for set, but supports ro_mask=
 on get */
>  };
>
>  int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __u=
ser *ufa);
> diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
> index faa63d0b60d2..7347efb3df3c 100644
> --- a/include/uapi/linux/fcntl.h
> +++ b/include/uapi/linux/fcntl.h
> @@ -191,4 +191,10 @@ struct delegation {
>  #define AT_EXECVE_CHECK                0x10000 /* Only perform a check i=
f execution
>                                            would be allowed. */
>
> +/* Flags for file_getattr(2) / file_setattr(2). */
> +#define AT_FILEATTR_MASKS      0x001   /* Advertise knowing and being ab=
le to
> +                                          handle the struct file_attr fi=
elds
> +                                          fa_xflags_rw_mask and
> +                                          fa_xflags_ro_mask */
> +
>  #endif /* _UAPI_LINUX_FCNTL_H */
> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index a13c7b32a1bd..337bb00b0e64 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -225,9 +225,34 @@ struct fsxattr {
>         unsigned char   fsx_pad[8];
>  };
>
> -/*
> - * Variable size structure for file_[sg]et_attr().
> +/**
> + * struct file_attr - Variable size structure for file_getattr() / file_=
setattr().
> + *
> + * @fa_xflags: Bit mask of zero or more FS_XFLAG_* file attribute flags =
to be
> + *             set/unset (in) or currently enabled (out) on the inode. S=
ee
> + *             :ref:`Flag Reference <fileattr_flags>` for a list of flag=
s.
> + * @fa_extsize: Extent size allocator hint in bytes, value of the
> + *              FS_XFLAG_EXTSIZE/FS_XFLAG_EXTSZINHERIT xflag. This value
> + *              suggests a preferred extent size for new allocations. (i=
n/out)
> + * @fa_nextents: Number of data extents in the file, read-only. Filled i=
n by
> + *               file_getattr(2) and ignored by file_setattr(2). (out)
> + * @fa_projid: Project identifier, value of FS_XFLAG_PROJID. Used by quo=
ta
> + *             systems quotactl(2) to group related files. (in/out)
> + * @fa_cowextsize: Copy-on-Write (CoW) extent size hint in bytes, value =
of
> + *                 FS_XFLAG_COWEXTSIZE. This value suggests a preferred =
extent
> + *                 size for CoW operations. (in/out)
> + * @fa_xflags_rw_mask: Bit mask of writable xflags supported by the file=
system
> + *                     (out). Bit mask of xflags that need to be set to =
their
> + *                     corresponding on/off state in @fa_xflags and, if =
present,
> + *                     to their @fa_* value (in) ("flags that userspace =
wants
> + *                     to change"). See :ref:`Masks <masks>` for details=
.
> + * @fa_xflags_ro_mask: Bit mask of read-only xflags supported by the fil=
esystem
> + *                     (out). See :ref:`Masks <masks>` for details.
>   *
> + * Note: @fa_xflags_rw_mask and @fa_xflags_ro_mask need the
> + * ``AT_FILEATTR_MASKS`` at_flag to be used.
> + */
> +/*
>   * Note. This is alternative to the structure 'struct file_kattr'/'struc=
t fsxattr'.
>   * As this structure is passed to/from userspace with its size, this can
>   * be versioned based on the size.
> @@ -238,11 +263,10 @@ struct file_attr {
>         __u32 fa_nextents;      /* nextents field value (get)   */
>         __u32 fa_projid;        /* project identifier (get/set) */
>         __u32 fa_cowextsize;    /* CoW extsize field value (get/set) */
> +       __u64 fa_xflags_rw_mask;/* supported writable xflags (get) / flag=
s to set (set) */
> +       __u64 fa_xflags_ro_mask;/* supported read-only xflags (get) */
>  };
>
> -#define FILE_ATTR_SIZE_VER0 24
> -#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> -
>  /*
>   * Flags for the fsx_xflags field
>   */
> @@ -270,6 +294,8 @@ struct file_attr {
>   */
>  #define FS_XFLAG_CASEFOLD      0x00040000      /* case-insensitive looku=
ps */
>  #define FS_XFLAG_CASENONPRESERVING 0x00080000  /* case not preserved */
> +#define FS_XFLAG_PROJID                0x00100000      /* project ID */
> +
>  #define FS_XFLAG_HASATTR       0x80000000      /* no DIFLAG for this   *=
/
>
>  /* the read-only stuff doesn't really belong here, but any other place i=
s
> --
> 2.56.0
>
