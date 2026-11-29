Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795960643;
	b=gCZ1vV3ibjKM+UEe2edF8Nf6Fy0kjQuXmOqzZfxXGxsih/hCmISK3Ejrve6YPRY5f4CQ
	 /HF83nkYLC8mDOehKxNiSQfDcQIFMj0tK3NXps2FvakRT5K1sHFOuIUyWIqjOPmqcsMbs
	 yYLDM9evd5Xyhc9EUEC/d/3uu3CuiIU476x2NeiN8KSQ746ff1CnlerOcJQbvxFmm37fk
	 MleNV4Uxd8LRmS9pFEXJRndekH3HDueSn5nrKFIs5eEQOfkg/B3VMz/cCvHU4x6mvLcc4
	 DBRrGCcz11cD1hbWdiAWIHQTL8QH86S56OAk6gCOHN+WuCGZup/xSSYHghM8hH7QAOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
	b=ixlJAUiZpGaJiscKF+zjiMlOTuy/nsQDGpZj1GoAGaJxdA591p6YzhbV4SN3WsysorjM
	 XF//QfKA6hi5IxoacSHA51eq69FLRWszMQsQfvrCh07O9e7pUnBynObH7Z9dUWJqly5vp
	 oZavZTaZl/GE+vmQXLe8dyEaZ14O4AkkduhT/scGe6NPha/KlxiOf44fBI2Fof6amdybK
	 GAhUsNyC0Qw1qpdiTR8LMv/MsTFMd97NYhrF/UgJzTprZLW9xM8Nr+7hdPgVnMlSbLWnQ
	 Ue4nXvciUhXwuXFWiY0FKv2o2I8l5b9c2ZvxSvNIW7MBo/r/Om3nicoLUkU+o13nYbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ULRfkc/y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EFE606A32E
	for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 13:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96EFE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULRfkc/y
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so7890399a12.1
        for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 05:57:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795960641; cv=none;
        d=google.com; s=arc-20260327;
        b=YJcnSKZwEDX77dsIS1MoLa7h55N4q+jH4I/jDkppuGZ83NMdm41sEbdfch7ZMDHGR8
         cQYl5lUNCTs/3MIUtsCcr09yLo5jNRPRFTCuqR6rpc6jP4utreYoSczTGnar517MufzZ
         BDIN1P8+2gXxiFBTZUr1UlN6FuvLh6kuxIAXC7/a/bErloFy4fLu28ZJUGfrzKcAXYoS
         RsIxvU+m53dATXCPXIXzc/xApZQeWPMwgPmd/NbvNjMzIIioPL9V01QzSzLWtb4BBmY7
         awa7aA+q+W0k2j0L6gReG53p1K5nc0JeNc1Xj5diWVjWyDYNErX9jjBCPoDR5slR2bZc
         xv/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        fh=qseqSL5SFrjM82Om5TqGw6XEebBsbipddxeppFYZdL8=;
        b=WEi9C5UvPPRBoWKkdZ085KPATC2ZwFdTMs+EB4J7CT8CN0pOpf0omeCfR3spH88iaO
         SC+8XuO9wUI4vRkwtVb7qS10uSB1qmbY8whAsjoaiGelyqTZeAKGlcq32lycHHBq+ShS
         WxErV6RaI78kWdnwOrlZH+U87KFQoY8nWV2qElEMc5fl4MwyMKZhrMnwF38eZCHGZRzH
         JsClGTNU6VYI0yxnhQ48kz6vv7fKWixP/tnOzVsFAv4h4PR1e/40v4VagWdB0xbdukch
         h0lb5QDTY5Xm6kLBoBthNvx9OajmJayIXdYjqT0UzuLGmxcO747OPzX277Mwb8r/Warn
         SPvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960641; x=1796565441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        b=ULRfkc/yprt4cPizXPbn1+ZF5m7dAmXQunO1IIdgDwsPt/S1SYTjKCiD9OMAmWs/6A
         nUNtRA9hOikNr+LIzTjxV+pJ+xaV0ys4pUQ0etPaB6lSW97JOdgDedaH/qRhi5Qg+Ps8
         KLLEpaJlCZukRUdLq9jjYLwHAxt7xIpnGD+2SCi8HDQZadOGBf8mQFkz0pdOtT+i1nR3
         j0P0RPcDcxjPrKhbvxjj0QnzvfGHnSYNjkydWiwyysdkNhAe12qj+nGo+qrQLO2XGCae
         +sHM+q/ORGibk8SoVX8YNtiBMyKRr3JfQ+i6nIfatF9JKQnI3lnQMDS7oQNmnsZfHQ2j
         2dtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960641; x=1796565441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        b=W33+SZsCP8dypn7bxUZqga6l4GvYl5z1IPS2bcmWDXluUQOehPC4U3HSADaMWJ9t+k
         yAgiuyvOIzHgOAEFU8x1/GpXgram22qLgQilbN0VH6zBQ/io5CODC2NR2zS125pSqTgw
         jr2FDYihcAis/PF8JTjJVj0jlR9nHC/VL992wst+Os+jhppneqJq1GrgZ0bc6g6xZDOc
         cVEi57oo0mQQD+j66OMkZsBm+AxJ8P1OVDL+kc1lE0L97EaIKTNcRz+KoHVY2AsgbnAj
         z3EkITRsY3VKx04LJRqdPUP7VPS56CPwM+gEMCb1GD7bnDOnJWqYLTlhAUlarkP+gIF6
         sinQ==
X-Forwarded-Encrypted: i=1; AL+hErEJ9c7nSuwuxUw34YPhEC04amZRgCiB2m/HvFVSKK5VoS+I4YjfwBrtSq15V1jQe6QKLZ9Pt1jMOJw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5R5Ik8tyRnIazuvJ/GbAdRpTeWaLohWZIyKFvYPExANMhTxln
	BmQOv1KbkILjqWY3pJHd1x60OBJsTDnrjTZw7RLoXf9Yh+M0vpI8FyLF/1S5591vHmU6zvJC8lm
	v+3ISFBF1E063XYmnmsljtFXPgQ9qquA=
X-Gm-Gg: AZFdTZdAVsq2Qy5B3hldQH3GVFOuU1Tgt9ZHuRZRvclXZfYT0jgtLGjjX+bbjn6rwT/
	/AMfPaINpgGYrkFrlHzKXrOJ0NwhmMa2fqzCNwh8dEQbiuQvKo6AtyT2mU3S6TrKmqwxMU1p85/
	QeCFSqOSlgz0uTc+8nlMG6HZxhjpg7CV/JvU++cuOr38m8CbOFKE8hgU/YcMjsoMp8D9BkRtEbr
	wQz5n8wcWSrtTF6RlwgMYXsnXZNYUdiKjWgojAaL3ibMO9ZwrLs7J12OqaWX1qTBhH67iKB+NyZ
	qEANJNByW9vOVQXuAnV7endUAeC162MDQCOubFu7fLxp+1pXRjKiidjc4QhmaFcdsL5zGcWLpDu
	S89HTn06P899yQucerrGKGOyEuc+SOgvBpWwNjoOAThsDNZSGi76GlZhLZbFRb9NLuXQmbg==
X-Received: by 2002:a05:6402:1cc3:b0:6b8:7816:8735 with SMTP id
 4fb4d7f45d1cf-6ba37cc09f1mr20377394a12.3.1795960640584; Sun, 29 Nov 2026
 05:57:20 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-3-koray.fra@gmail.com> <20261129131024.92875-1-lauri.gates@gmail.com>
In-Reply-To: <20261129131024.92875-1-lauri.gates@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 14:57:09 +0100
X-Gm-Features: Aa3M54oCMbgFN2NfTgTyoNApo8YYPTVG3vsoCrBfZWsG7k91DlDQfzcMcW86CyM
Message-ID: <CAOQ4uxjP+RoLg15gnijBUE666fvK3WJW+-=GgVOjZSSMSwuyRw@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
To: Lauri Gates <lauri.gates@gmail.com>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, linux-btrfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, ntfs@lists.linux.dev, 
	linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 2:10=E2=80=AFPM Lauri Gates <lauri.gates@gmail.com>=
 wrote:
>
> On Sun, Nov 29, 2026 at 03:42:30AM +0100, koraynilay wrote:
> > +     if (fa->flags_valid) {
> > +             /*
> > +              * Assume that if the filesystem supports masks it suppor=
ts its
> > +              * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_r=
w_mask.
> > +              */
> > +             changed =3D fa->flags ^ old_ma->flags;
> > +             if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask=
))
> > +                     return -EOPNOTSUPP;
>
> I would like to ask for a change here before v4: let FS_IOC_SETFLAGS
> keep working for flags that the rw mask cannot express, instead of
> failing with EOPNOTSUPP. A sketch and the reason follow; would you take
> something like it?
>
> I ran into this assumption while putting the may-share flag from the
> FIEMAP thread [1] on top of v3, in a series I have not posted yet. The
> flag is read-only, so it is reported through fa_xflags_ro_mask, which
> the VFS fills only when the filesystem sets has_masks. My series
> therefore sets has_masks for ocfs2 as well as xfs. On ocfs2 that broke
> FS_IOC_SETFLAGS for six flags it accepts today. Five have no FS_XFLAG_*
> counterpart: SECRM, UNRM and NOTAIL on files, DIRSYNC and TOPDIR on
> directories. The sixth is COMPR, whose xflag from 3/5 is read-only, so
> it can never be in fsx_xflags_rw_mask. Each set failed with EOPNOTSUPP
> (QEMU, v7.4-rc1 plus v3 1-3 and my series); without my series all six
> work.
>
> ocfs2 is only the first case. Of the filesystems in v3 only ntfs sets
> has_masks, but ext4 (DIRSYNC, TOPDIR, JOURNAL_DATA, EXTENTS) and btrfs
> (DIRSYNC, NOCOW) have the same kind of flags, so neither could set it
> without losing chattr for them. COMPR on btrfs is the case Amir asked to
> footnote in 5/5 as "RW only via SETFLAGS": with masks, chattr +c would
> fail the same way, and the footnote would no longer be true. With the
> fallback below it stays true. FS_IOC_FSSETXATTR is not affected, since
> it has never been able to set these flags.
>
> The sketch, against v3 2/5: when an FS_IOC_SETFLAGS call changes a flag
> that the rw mask cannot express, give the filesystem the full
> read-modify-write request it got before masks. The check quoted above
> can then never fire, so the sketch removes it:
>
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ static int fileattr_set_rmw_to_mask(struct file_kattr *fa,
>         if (fa->flags_valid) {
> -               /*
> -                * Assume that if the filesystem supports masks it suppor=
ts its
> -                * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_r=
w_mask.
> -                */
> -               changed =3D fa->flags ^ old_ma->flags;
> -               if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask=
))
> -                       return -EOPNOTSUPP;
> -
> -               changed =3D flags_to_xflags(changed);
> +               changed =3D flags_to_xflags(fa->flags ^ old_ma->flags);
>         } else { /* if (fa->fsx_valid) */
> @@ static int fileattr_set_convert(struct file_kattr *fa,
> -       if (old_ma->has_masks)
> +       /*
> +        * A masked request names only flags with an FS_XFLAG_* counterpa=
rt.
> +        * FS_IOC_SETFLAGS changing any other flag (e.g. FS_DIRSYNC_FL) g=
ets
> +        * the full request below, which the filesystem handled before ma=
sks.
> +        */
> +       if (old_ma->has_masks &&
> +           !(fa->flags_valid && ((fa->flags ^ old_ma->flags) &
> +                                 ~xflags_to_flags(old_ma->fsx_xflags_rw_=
mask))))
>                 return fileattr_set_rmw_to_mask(fa, old_ma);
>
> With it, all six ocfs2 flags set and clear again, and nothing else in my
> xfs, ocfs2 and overlayfs checks changes. The cost is in the contract: a
> filesystem that sets has_masks must still accept a full, unmasked
> request from FS_IOC_SETFLAGS. Every ->fileattr_set() does today, because
> has_masks on set is new in this series, but the documentation in 5/5
> would need to say so. The other way I can see is to keep the masked
> request and pass the unmapped FS_*_FL changes beside it, which needs a
> second mask. That seems like more API than the case needs, so I would go
> with the fallback.

I didn't look at the sketch, but I agree with the request, it makes a lot
of sense and for the context of FS_XFLAG_BTIME, it will also allow simpler
conversion for all the filesystems that only want to advertise read-only bt=
ime.

w.r.t describing capabilities, we need at least three different properties
instead of the single has_masks:
- filesystem can report masks in get
- filesystem can accept masks in set
- caller has specified masks (AT_FILEATTR_MASKS)

The single has_masks in v3 is probably the root cause of most of the
reported v3 overlayfs bugs.

With those properties, I think it is simpler than your sketch:
ocfs2 can advertise read-only flags in get without accepting masks
in set, so its legacy requests are passed as is.

The long term goal is for all fs methods to be converted to deal only
with the canonical masked format, so they don't need to carry legacy
code and all conversions will be done in the vfs.  A fs should accept
masks in set only when all its writable flags can be expressed with xflags,
which may require adding new xflags first (e.g. DIRSYNC).

Thanks,
Amir.
