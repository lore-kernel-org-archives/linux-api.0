Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796336996;
	b=SQM81sTG/ewFuO/y046fb0guqNE4eRXjwlLlOsDaGHFxMHR3QHaVJOnC2Ut8z6iupoZy
	 j/JJdpH6+ijkpCZlbRc/c7o8C4qfh9yEkgACXh/v++84qv9BPrg3LZMykErE1MO4z3h/3
	 bGLXSYajgkL+yQi/36y1H4m9iK8lcMUa/q772nJ2kZTbquzleoE43DLWMRqXCfeQ+3EuV
	 3LW/GtlAnEpkittwgd8mt0ol65U4pVDPpLy8pIq9rHmrYqHB6XrMAHazy0F54u1cGbY9c
	 BMQIn1kNjCYIoDvXxNmVn8zW+v0mtTHxbY4zM8eWdJA+WNV0LcMo6rOEV1tg1J7Ft6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
	b=FmhI2aUCNwdoVhnzKJAqGs82T+eUouF03yVmwrpLGojE+GJxOfEwyglWmAvcM97jm9hX
	 JVYzsOEThN0gV+jFxPcOQ6tpfjBUcsb0nJ614UQNlFmEag9/PGxjUpA6JC4z3IZw8dA4u
	 lALeeEYcWUEp2M5suhXG8WHvR0OK2FJhD1LpUMtJaFHE6Fi3i/CGSm9E38xxGkCoVuiCX
	 91/+0P+qK+dys0fKptj91t7DmrglUSeEP7D019vv59xWFOtFPXlyOjEuTajULTgrYVxzJ
	 MCSplSK3teeFxJWAzYgFncLwDnSFkZZXmTQd41hkWu1RH1TmQgPXobxyEuHcpn6Ctcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuqW24Vq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09715606A334
	for <linux-api@vger.kernel.org>; Thu,  3 Dec 2026 22:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09715606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuqW24Vq
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso351300a12.1
        for <linux-api@vger.kernel.org>; Thu, 03 Dec 2026 14:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796336994; cv=none;
        d=google.com; s=arc-20260327;
        b=e9Fs07fgUOy0GIgjTziItpOAtdipR+auoTFqGO+rr8Bb9TPbJTqQdVMV+XhlkhABDc
         sPoa6Sy6LqzHnmaweuDXf+oH0SxG0VLcFhoG9rUH1GvyBnlOZ6XoeSoZn7mZ8kQyfJHc
         6tPLL7tO4+yWcCTIgTOhHy1M8wojrW00sCrdPnJYoXSD1TFyfW7JEwjzFSJ7FQ0NDxcd
         RnzDZVi3/ODS5osxYkQcrIUleSAv1CuhcVSQV3uUZMH10YmvyzZg4UNL2fpFOuPtJcRo
         4KiB29ul85f2N3OssEoKJ+lkiJBVegr2cMs4GFtSRfMcYvp/hpIRYDN0v3GloVmlpVN3
         pOGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        fh=0svUixTFP0T289kRBokoQR0vVwM4yMkVRmrPWL/RXro=;
        b=Kqr2uvJElzuJ90aJ7SZ4sJgC3d3v4TRjiI5vA/YaALBbhaoWFrAEADq6NqKD57meh5
         gc1BDS0vgDHpYELFWAwVfcXSlOVJSVdv498r/mpqOwA9GkT7CtyY+odx0aJGSJSipopu
         zOM6xMpSmvs5h/nyzMCanfgqWH3E2xxdAIeN5ZjQ0wAsdrLDe+68y2sm2Hxj9KxvHIiP
         DkIxLyxVkaSEpOb1qd4NxqFiT2yszaCdrdH8W7zCQE03mOqRB0jITrXxzAcVsJkp7XV/
         gHtEm3SssKPrxDlh+zqxP0JZj7s1gqrzFTLQ20Y7VA7OQOyL9jZfjNhZqlPCCfA8i6So
         mbDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336994; x=1796941794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        b=uuqW24Vq7Q/oJM3HAPuyMiSbyKmXaaM0VkIC5nOI/6khjXbMxxUOrgKdx3MAKgcLrU
         wOlREhi7CIOeecoXDuDZ98DGnf7Gpq7rfX3v6dUWXFj9lOL9a1NONWCEO6Ca2V9BUA+h
         r0NREZ4tOHRXuui0EjzushpfZROnedOBIBaIDXp89Pi1rDynSZNyMw0iJiuGAYz40sH0
         VEDrrIjtRNiznSMmCBjDk02RD2vWSqk/TRrtFdx1nwV6e2UTsgvUf7mECatwSHq2kMay
         VZEKhLzgYnX4aOmSm0ocWjW0fYOXO4chtOSGj493CqiY1cwyZgrgpFqYg3pevS0g558Z
         PR7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336994; x=1796941794;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        b=E1uEvgITea0QJBCxC93fYCl2LisAANOTiSDyAMQwiNA7hKUhIqgGqJfjg7/G30E8F0
         PghfPxjNyJCi9XCyrzEsSun2l69qKSZ0Vswa6VaB1To0cQWKoUXKwlG2gbnbAY8HFrAk
         QpCeamqUGVCS1XwEJVsTNJDbj35XuH4nEHellixyxqZ74J4GQf2qTK7fMRSD6qqYBSIl
         9hsTxHv0EdFLydwt+8BG31o7xTfgO32zlxLBtytDJtqoEjT3ylePeadaV59TQ4Bd7rO8
         MHw+7XKL6Ug7zpirTm6HaA3BUQeQVT3MCof3p6KpKxfeODWwf2VDwBBgfug/yt9tZLBN
         5DjA==
X-Forwarded-Encrypted: i=1; AL+hErEsWLw80fjAB57kdLh1l72dNqnXy9zCl1aoOtJmsDzHa/drxTQqYJF8LHgP4Xpme1/4sgOZQ6i3uK8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OaC0NSjBqd45zh6/iISEKnStJlC762V4DeZyTKvHrVmXSqQmd
	Spma0n5KQGeknDAypCrqwcShvRDJOeKfARIm4xvorOaBwY+lAO7H7hEV4FyVNuDuGZ7HeNvWS/N
	Wf+IoQHtNJ1FLbJ/657YcHhKTDi//D1g=
X-Gm-Gg: AZFdTZfkMWQvXsgWycup3Hbz5sLcX2F5GQuwvMNbUY9qA0nJAPo04kvaDdqGARED0Vr
	0tg4nFEaLRYjO+P1mpcRNqYQi6g141W4LSWUu/tygvuq4tuGLv29ZJaRz/MHSasCLwwgoaeGJi7
	NLD6B8D5IND1ohQMczo8755Low9m1a/IO2naH9wpOrvXA8yk7V57SO6MoGrN1MCvAws2w0ERN9G
	siCU982qTLuSYKlpDzK8UC69qkzSzHmuGSmZkafefvgJWCQgNvrnKglyKeEAt7QiJFg4OuRokoy
	ASUOVFvdfKHqjHgCRyYejxsZac+ukdslQKj4PXRMvzJEWS44B+9B/2xl9QdnfuGw9Xf/qCdRfmy
	K/+j+SDEtwP2MGN2vgwqBk+qUzq3eG+c0k828j6RgHlX7ewiP47G+CZFEE58M4vxnD3+5BDJi7c
	jDhE31SQ/tmjpBabk=
X-Received: by 2002:a05:6402:1941:b0:6bc:6bba:1e5b with SMTP id
 4fb4d7f45d1cf-6bcc0d6badfmr142019a12.17.1796336994124; Thu, 03 Dec 2026
 14:29:54 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-7-koray.fra@gmail.com>
 <CAOQ4uxj-fy+Js_03YGQdpgb=nje6K583wZC_wRgrEbwShPqEAA@mail.gmail.com> <DNBFX0TWI3EJ.11K0JQ9YMMN1T@gmail.com>
In-Reply-To: <DNBFX0TWI3EJ.11K0JQ9YMMN1T@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 23:29:43 +0100
X-Gm-Features: Aa3M54pbxisTPwmpy2035Buz2I7JAmJXU132WkIiYWZ2ql5VAedUmq8KzvgdZfs
Message-ID: <CAOQ4uxgRSEoRD97_KY2X0aoYRwnzE9r7xbr4b7TaodAnEQVbsQ@mail.gmail.com>
Subject: Re: [PATCH v4 6/7] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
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

On Thu, Dec 3, 2026 at 11:11=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Thu Dec 3, 2026 at 5:55 PM CET, Amir Goldstein wrote:
> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >> Add support for the new fileattr API with masks in ntfs_fileattr_get()
> >> and ntfs_fileattr_set().
> >>
> >> To check for unsupported xflags, add fileattr_has_invalid_fsx_masks()
> >> helper and use it in place of the previous checks in ntfs_fileattr_set=
().
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/ntfs/file.c           | 72 +++++++++++++++++++++++----------------=
-
> >>  include/linux/fileattr.h | 31 +++++++++++++++++
> >>  2 files changed, 72 insertions(+), 31 deletions(-)
> >>
> >> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> >> index ca088e7d636b..44c025c7280a 100644
> >> --- a/fs/ntfs/file.c
> >> +++ b/fs/ntfs/file.c
> >> @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct fi=
le *filp)
> >>         return 0;
> >>  }
> >>
> >> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> >> +                       FS_XFLAG_CASEFOLD)
> >> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> >> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> >
> > I think you may have misunderstood or missed my comments about introduc=
ing those
> > in the prep patch, or maybe I missed your answer, so I will repeat it h=
ere.
> > Include the above and below in the prep patch...
>
> Ah, yeah, completely forgot about that.
>
> > #define NTFS_XFLAGS (NTFS_RO_XFLAGS | NTFS_RW_XFLAGS)
> >
> >> +
> >>  /*
> >>   * ntfs_fileattr_get - inode_operations::fileattr_get
> >>   * @dentry: dentry to report the flags of
> >> @@ -180,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struc=
t file_kattr *fa)
> >>                 xflags |=3D FS_XFLAG_CASEFOLD;
> >>
> >>         fileattr_fill_xflags(fa, xflags);
> >> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> >> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> >> +       fa->has_masks =3D true;
> >>         return 0;
> >>  }
> >>
> >> @@ -207,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *id=
map, struct dentry *dentry,
> >>  {
> >>         struct inode *vi =3D d_inode(dentry);
> >>         struct ntfs_inode *ni =3D NTFS_I(vi);
> >> -       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLA=
G_NODUMP |
> >> -                     FS_XFLAG_NOATIME;
> >> -       u32 readonly =3D 0;
> >> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> >> -       unsigned int new_fl =3D 0;
> >> -       bool forced_immutable;
> >> +       u32 linuxflags =3D ni->linuxflags;
> >> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> >> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
> >> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
> >> +       bool forced_immutable =3D false;
> >>         int err;
> >>
> >>         err =3D ntfs_emergency_state(ni->vol);
> >>         if (err)
> >>                 return err;
> >>
> >> -       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
> >> -               return -EOPNOTSUPP;
> >> -
> >> -       /* chattr passes the unchanged read-only flags back to us too.=
 */
> >> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> >> -               readonly |=3D FS_XFLAG_COMPR;
> >> -       if (NInoEncrypted(ni))
> >> -               readonly |=3D FS_XFLAG_ENCRYPT;
> >> -       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_E=
NCRYPT))
> >> +       if (fileattr_has_invalid_fsx_masks(fa, NTFS_RW_XFLAGS, NTFS_RO=
_XFLAGS))
> >
> > If has INVAL flag return EOPNOPSUPP? do you read how weird that sounds?
>
> Personally I find it fine lmao, but I can see what you mean.
>
> > Why not has_unsupported_?
>
> I did it with has_unsupported_ originally, but
> fileattr_has_unsupported_fsx_masks() is a bit too long and I'd have had

Yes it's a mouthful. If you prefer shorter something like:

  if (!fileattr_check_fsx_{flags,masks}

Is also fine IMO.

Thanks,
Amir.
