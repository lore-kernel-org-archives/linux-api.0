Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795947133;
	b=Xq3mxJNDRYE+yEuSM6bdy/s5LQa+54XfQrogUVpPNTwwxZk14FTE1ib1HhsH4CE5CHqn
	 y9pqo70YgV28C/3F8hdBv7UW+yCZdlias7k1dmEuPSsmQ/hHBVMMBuoawg1KHG2mE3s55
	 nmFAlmQTmrLuZMKL8X9RWU8/w0ACqn4K60ayE8x2PUg70DW0aRkGOsPUU3iTW7X8WUMVo
	 PgXK/SpyzBLtG1AqiGgs78ABtkt/Gh6jROyRtq5XJGIJV5ersy7r4zETInsx/wxXbJvZB
	 44e4Z4F08klY3dJ/1LRmosBbjvx+fjC3/tV7wsBkxNKW3FtNbXyUgjJjxBeDQRC8WAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
	b=PFX2ibI5TDQXcL8sLSv9cPh6M87/KK2F4gUjI+4rP0nig0t45USQNmgIK/jpB9cj2JA7
	 rvtdMsSQwdZSBjGE9dwlQgepd9y9W+lHjKvnKYuKPuUNmzPE6XBzvY+yZrFptHigfODL1
	 01C3G+AbFdeYIrlW7vQWV+SUwBsiSF1xDdO83BD6xBZahnC8zGkxVgOpL9VcnTYvlzgk8
	 ftsOODWs+FKUPWHg/tKuhJbtOn0fchBv44CvrucknH78JXzF7NHljn+cvQWYdefWmM9mE
	 2rda1ipqV9mbHTFHVKo9I+GCpRiJ+Fou4fNZOZ6aDhJqMIJKnWr/JXPpMfeyoUnwh/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ost049hh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3972E606A333
	for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 10:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3972E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ost049hh
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso11609346a12.1
        for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 02:12:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795947130; cv=none;
        d=google.com; s=arc-20260327;
        b=o6intykbkXTCYKhAMR02iA1J2MQU87X7hVmj3ZCILR/cVa8JkcUHauxRfYq1CIceD8
         b/GWPS7CPpZywa8acM9zz7iQybUqyxRoJII8iEoF3JjjI6kDkAR+/7NmplwIqtkbFgWP
         jVY7GpZnq0Wb6pIN0PhUMas/jTklUTumqEb7YZyHebYcb8DlISNqW09eIsvrtOi+LYWp
         Z4Tbpv3VqDTtR7FnNBbVminnVCHshtEkARL4ka67PrGTPCyrDCcY9a2dJNyr1YIfYvPw
         T9UK5iTc3W4RlqpHAQY8roB4lL40PJaGosVkgpZfkXd7tISC6Ty0B9/iKFHw6ibQqn5l
         ugQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
        fh=c3HXqA4qDvBK5Fm474CAvspUiJL8W0b+UG6SZsXAqtU=;
        b=VrSqll6KA+5MFpzL8zDp/crXy6VCrpAFL6XBxbncunRNen+vGDCaauqtgiyllaFbWi
         eGGzzPSoiPDsHhlqHsRFqR4rupHsgm3haFxkeDblrh+ACUbxVG3ccM3R04JALi6kqF0p
         bl/6ASP0j4AlOdkH3G9YA2dwkRNAsDwAChkk5yOrkP+fOISB5HWKH8ppc4jtdYz2QC1p
         vuqLoXUMCay/ciEhpyif0oYRLgUuJZUCp2ZNjLkaAdbAoqLy33pfYFX2iZ+8umS+/1BR
         5+wAzr5u+Kvewbrju6dVMnB32kBL0XcL8pfQpdvpEhnkqJtwu+mtq9XQY9xWYpwf+lhD
         zMDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795947130; x=1796551930; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
        b=Ost049hh13Y7XUgV0vy3aUjTIBqEWCQNgQ2Dl0Kj5KPCjPMb/KJGSxERdTG05lYb16
         PUCVV6TSnH1kskNR8faj/V2QqZ3dFTsMmyOxqI5gg5AcAwskWWfmDhufqbILI9xhEjf1
         LnSgy24vjUiOto6iNxIui6MTSMtLoJfNwVrrMt1+5s9NvFTSoeC72NVPptYIA9UdmJD2
         7XBQF2HdF3Op8ZpgTKR3hvhniBVMOQmHH4Ees+qLHx4gRVRVR23PWOEOILa5oLfH4Nv7
         ibwMvX+wd+9E4gyRa1dY9ITQppOPxb9b4htFNSvOLxvqpkW/1t1jyeJhDwBQYnUK/Z1t
         4xcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795947130; x=1796551930;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
        b=fWhCfr8NCdHpR/df+nSFJhex38UWVjGWLMrq13Vdht57TC8wo8tPMXmg4G+S+h2OYS
         eab3+S1y5fHDukE58h3N1hEbg9ZIcdWQtwwHsDdqssRQbt9oAKewbUbvATJWgBo9MpR2
         yRKWdSVNKySwj0YNptbwosMbymuWnzII+il62WmEGmJ52+55P7Nr15KKHRpP0lr2J+Mn
         u6Xg0C4aaOUWVtKQq9jSs2BmG13m7JBTG1WnU21B3wbW/rAGdnAlCXz/dMKiuK7TdPdE
         ks0ij8/Tb84R+4/HoA4R4d48J6v5PCQePtvLPLOzVpUJ0Gxaoy604NH6jTmGmIBSPPMI
         FpCQ==
X-Forwarded-Encrypted: i=1; AL+hErHBVpEX9Sf3yL6LgDYfRFJimpf3Fa1gSD0kzRzP5mrPu/e+a7DK4CIDPZTk4exAP78cy9UfeoTPpXA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uadrH+BKm096x1yBlsznSZZ3GlhVjY2Xgeysk2QhPWVeqEpmP
	ppfYp6t5l4uQq3g3+ZWopEqjrXRbieCoyfdtdhcplzZKKTdI2VE5xhIPwBjqX03MALWwMCwyYx/
	2IP7iYKOhPNr+YOZyv6wfaas0iQEAZRY=
X-Gm-Gg: AZFdTZfZwAi+WzJ/7UthUBv3kFhm+YSJ3tNK/6GpEHpd94Jwuz0WfruU4z86q2zVkhP
	jrZpISujtYXOOJCLma7JEMKXajVtb9s9+yEhectCNZT4mzPjyoYP3aLXQ32Se1zTEe07P+PkCQs
	sUKko7Arc6gs8Z4oSbe650FVlG2574kSrVw91mmcr+86jfDWj02c2lhmFUnupbWzdDgCZB9DfSp
	/mxeIGK/exG1cIyc6o9lCaJyBdSUkKq3Cq7yZkSamV1BSp1Rx1+3RbrJEmDI2uzOQYv3f4afoVB
	adAruc/W5L5dMSPtTlfvyySEXK+K2TJ3fcg4a2P8CDt/4D6xQCCq4Y2lxNsKV3kBsbIiCNipOy5
	XKvEr3xPA55IPf+z0/KDSOqPmd2SpzofFjpfYfzNssQ2FV/QixPmvVCrgj+JwoyDxxzFq6xtcPp
	3pI5SA72CbhREf6P9Q
X-Received: by 2002:a05:6402:1e92:b0:6b5:87b1:ba05 with SMTP id
 4fb4d7f45d1cf-6ba37ed95c8mr20726566a12.39.1795947130192; Sun, 29 Nov 2026
 02:12:10 -0800 (PST)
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
In-Reply-To: <20261129024233.2361718-4-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 11:11:58 +0100
X-Gm-Features: Aa3M54pBYVC0O8SwhUgrGPIzNG-WkF9MnzZAINXdFdqCd93ragdZFmkN5O2wwNI
Message-ID: <CAOQ4uxhizfmELpBDVN2d8J_yABXTrvZEAAVPatixVj99cH_LMQ@mail.gmail.com>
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

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>

"vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL"

This is not the best description of this change.

A better description would be

"vfs: advertise COMPR/ENCRYPT xflags in file_getattr()"

Which is exactly the behavior change that I asked you to spell out.
You spelled it out in the cover letter, but not here.

The commit message should also mention FS_IOC_FSGETXATTR
but for brevity the subject above is enough.

> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
> FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-write
> for some filesystems and read-only for others, to avoid breaking
> existing filesystems.

This sentence is very hard to understand, because it is missing some
important information.
The CASEFOLD flag (and now COMPR) is only read-write via the legacy
SETFLAGS ioctl and read-only via the xflag apis.
Also in your documentation patch, you list them as RO/RW which does not
fully convey this meaning.
Don't forget why you started this patch set - BTIME is also going to be RO
on some fs and RW on others, but in a very different category than those tw=
o.

>
> Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
> FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
> all filesystems.

... in all the uapi flavors.

>
> Also update vfs fileattr_fill_* helpers to convert these two flags as
> well.

That's backwards. It's not the "Also" it's the main dish, as my comment
about the patch subject implies.
There is no "Also" in this patch - it does one thing.

Thanks,
Amir.

>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.11
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 8 ++++++++
>  include/linux/fileattr.h | 7 ++++---
>  include/uapi/linux/fs.h  | 2 ++
>  3 files changed, 14 insertions(+), 3 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 5d3834f4405b..314d779e41d6 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 x=
flags)
>                 fa->flags |=3D FS_VERITY_FL;
>         if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
>                 fa->flags |=3D FS_CASEFOLD_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_COMPR)
> +               fa->flags |=3D FS_COMPR_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
> +               fa->flags |=3D FS_ENCRYPT_FL;
>  }
>  EXPORT_SYMBOL(fileattr_fill_xflags);
>
> @@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>                 fa->fsx_xflags |=3D FS_XFLAG_VERITY;
>         if (fa->flags & FS_CASEFOLD_FL)
>                 fa->fsx_xflags |=3D FS_XFLAG_CASEFOLD;
> +       if (fa->flags & FS_COMPR_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_COMPR;
> +       if (fa->flags & FS_ENCRYPT_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_ENCRYPT;
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index fb158269b4ea..9a8de4190133 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -12,17 +12,18 @@
>  #define FS_COMMON_FL \
>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
> -        FS_PROJINHERIT_FL | FS_VERITY_FL)
> +        FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
>
>  #define FS_XFLAG_COMMON \
>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
> -        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
> +        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
>
>  /* Read-only inode flags */
>  #define FS_XFLAG_RDONLY_MASK \
>         (FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
> -        FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
> +        FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRYP=
T | \
> +        FS_XFLAG_COMPR)
>

The addition of FS_XFLAG_CASEFOLD in FS_XFLAG_RDONLY_MASK and not
in FS_XFLAG_COMMON left the code in a very fragile undocumented state which
took me personally a lot of time to figure out.

Let's please document the meaning of these macros better.
I propose something like:

/*
 * FS_COMMON_FL/FS_XFLAG_COMMON are preserved through RMW
 * cycle via either uapi flavor.
 * They may NOT include flags which are read-write via one api flavor and
 * read-only in another (e.g. CASEFOLD, COMPR).
 */
#define FS_XFLAG_COMMON \
...

/*
 * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
 * The respective flags may be read-write via the FS_IOC_SETFLAGS ioctl.
*/
#define FS_XFLAG_RDONLY_MASK \

Thanks,
Amir.
