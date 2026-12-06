Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565895;
	b=ZvCQrEnQ87BmTZTQrFQ37GxrbsbIr3Hz12S626v5Z+VAK14mwJmeqCPJM2Rmrte6LETt
	 qNv2EC4uQq9NLidoal1xcChLSFTERoGp6DtSKWMbwCKWMnl70DVE2ApPucs8Udz3L1RsP
	 Mc5kYAMFZMCwLZ7Xw1TeyC3YKS7zQKckZzpyxc36qCJDffpZd18njDZ5SmOfT1iLu8l7B
	 Frxlf/H/zNIG2JiDlGlQZn8SIybVzkYKIEbr4HQBb7aHMerW02Htq/rgnfqWtX6LD1YLV
	 c8D4LgOhOpGkQYdUGjK0r4VnXbp3XXsSzGmiDRsWtakbZ7wao2RdEzY5o9CWFHBiUYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
	b=F0BrV/hhiYdzom/PyXnv3vkt6VZChJ7fTMLHRQcge+Bvuf1MWodwHfCbfx9wRWs2KuCa
	 M0Cv93/q3WhHTrP0AInA5WuqpEojaA0D0nj7dD8k2vwJXq+AQojbyTW7TbXXH1x/bgOUu
	 72ABiHg+ETynEkP2tlU3h7Qe1J9IwBrcjtjhAQnFnyPXU0B/9DWVULngbaSENzx0lgI/R
	 ++Q/mI/W2tCQ2ICrZoqG0rGDyxgFPmn/g/RsHF4YaPA3L27igcidp30bKn9bXp0u8jDDM
	 mNJvV8JftPLVaGyDGHWhVA10QOHwWs4SWpNKE4yRRvsVMTk+O5g3j+Vkl+C0ZTgivkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcOJoDoN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F691606A332
	for <linux-api@vger.kernel.org>; Sun,  6 Dec 2026 14:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F691606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcOJoDoN
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so5613270a12.1
        for <linux-api@vger.kernel.org>; Sun, 06 Dec 2026 06:04:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565893; cv=none;
        d=google.com; s=arc-20260327;
        b=m0PuUsZ8uwL12j9fVjjpq7pBO6ZrXmjQnSbYuf0svL3tpNR3AGo+98VHEPsMxxr7QA
         P9qoQxUgR9GJFlm/cI8raxo/jik1vOlPBcN/9grjKKPrrS6Ws50JcgYyykhkfy39RLbt
         fVcxGp7RHj+/RQdEIXQSGj41Kf7e2fJIlYd32VLxbM56KrSNskmerPyjmVHNreidbwpd
         fILru/9lCsz1QxBLr3E/bhsjhe95CtnOt+gOocdm4Q3/o6CAdOrsWnSdAVoWGgtS15K7
         pnxlO6DFbRdCVAFTxqIWEA5ra1xDHGNrD4FJmmuFDh1oF0gZCZLvk+ATieVkd6Tao/DR
         JKwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        fh=low4qR9cI9z5M+40lqux1SbGsvqT883szoAOfhG7j9w=;
        b=BgrExy1Zf2myjTyazOLCUjgKSkIHvrN71VyDw5VwJlb/B6lbH0gZDucECosdU0tUU+
         XwAlHWVfqU3wzBI99cqCfOkpQvXhwv1yM6yNhiTBZeNEktpTv3og+eckc/KK2Sko3sos
         G5jXkUdTy2Qk4pN7h5DyXqam68EI8t40Y1W5iR7lyR3578TzQAl/bSBjL4Ceay9Xbaj2
         1QR0gw5ELXiuRh0d+tv3pEGW5dAX37nwWHH3zmAiVsTMDcRK5U/EhGI8RBN62ehrfWEz
         a3SLIPpNVItEbKYl9c5gjDUAEbQiR6yB/py9qkC1k4Fjgim+zpAvrtCL0fG6g+wxMv31
         0j5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565893; x=1797170693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        b=jcOJoDoNaV7yF5pmNjKpTdREgDj2YTTym/GI6IuSm1w1cz+6z9Qdmnxugd87bGzypr
         v/Lhl21HliliWxv08V6thZbprxENT7vy8aRboHuS3xDCNt5NZ0IgWxHMLT1rmvVrgVO6
         eHN0MMA8HHVrVfBdP/zJ/GN+p0+D2ZARmLoE92NCnoSh50qfIDveGXFLanmUtUflzO/P
         PzLYA1Hg57KjhnOFwGl0m+AyLszXW6IzraXX9lDDAQ7PDe/h1Ig+RxSjme5o86MbhagZ
         C3SkrH/903fHoDunrenSYa49pz65GlGbOVDWIvToJNQTvStx2C9uNA9c4MpGPUUClhml
         F1oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565893; x=1797170693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        b=OyfrFEcfo5ToWyNqPZv3Gr+8pfGu+WQzOc9Lh0qFTJm+LWk+FgJWsaMF/dNfwWwlC9
         sP5y16nIzUaQWNzzAYiVvViBGH5Qvj0ieq3O2S7ZVbyPU1yjoMEyn8sCSv0lFxX8C/NA
         EzrWSldfHVZIKpHr15uAqqs39jkclQqFNrg84NaAATUplCZepxHb2aWIVuwdFkyM1fSs
         czUu02els+jJAWZltiLxva3wuZ8uPY5JE+kN9CffBu8VN2SKYDX/QY6Pi3hGz6gNS96k
         xYnooF0KzYJ4H503zRcLc9HAWzcaTvKNuUD4E+iJ+j9Bp90v1ADYlHfDusZZgZnoVYI/
         XV5Q==
X-Forwarded-Encrypted: i=1; AL+hErF4CIPJkw0FroHfOzoYVyudOANyfs9Psjc/Kw/0qNdkegidHvdooACxmDZvgnNbAB0HQi1qtRYGP5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLVmWyfM+PVKV96A90voIQci3YD2OwFHDUEFcfMqGoSB9eAFRy
	hiVuqyvudsL3SUui5DSm0llZ5X7Ytiry8LXuOdmk0S+uzOG2abou40nI4QdB5aemrTWZQOT7F2n
	SpYsODq3mTDxb73eHP6oxaMORO+ZaJnc=
X-Gm-Gg: AZFdTZcwlFZpJhON8xbPhbSLhn/NeBpYcHNuj4J5OQOwirw7eD8v7jn4n8FewAO2OoN
	qhDVUmhZAL/A7N0idOH/m7BL4vSdvORo7GPCQ/xKkFvdSa+aM4PHf1BevIqbS6q08E6T19UHQdG
	vfwc0N8zjhLmoK8+yxYktNiEsgXHT8/w6jrtc8Gis50QbI+T4sRqHZu5bBQSkGy6B9cUXuEvzG3
	wTdn8nz1lCJIKE7QWImpjIioJ4uNWGFvauJYpqCZ3wUEVqDQvFEPqaED0Mi/JPFtRB9+XAAm6KJ
	aJS4xTyxX+qg4rLFWPDXpD3uWJQEkX8LUcVNrVdgg/4IqQchDjQqKAbobQK0QY1NZ+ryOtfF9Ii
	vig0wgs4AVlcOBFfNFNgfU5U6NNxS8Tc0s8E8Sk46PKA/BIpkU+YI2VT1BAFA4H1EoNVkSA==
X-Received: by 2002:a05:6402:5686:b0:6bc:9126:d63e with SMTP id
 4fb4d7f45d1cf-6bc9c6c675bmr4550767a12.19.1796565893196; Sun, 06 Dec 2026
 06:04:53 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-5-koray.fra@gmail.com>
 <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com> <DNDPDAPAYIGC.3BI81Y22Q8QNT@gmail.com>
In-Reply-To: <DNDPDAPAYIGC.3BI81Y22Q8QNT@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:04:41 +0100
X-Gm-Features: Aa3M54pXVPYByQ1o2DFIiv63lkfI5bFmzc8l7VnoBRmHMXU0A-9WdFw2q-noWKQ
Message-ID: <CAOQ4uxhkD4aQ8=gvh=3LXsmePyFEpifO1E-cWQkd5z4vgCjumQ@mail.gmail.com>
Subject: Re: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags and
 refactor projid check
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

On Sun, Dec 6, 2026 at 3:00=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 1:19 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> In preparation for the addition of masks to the fileattr API, switch
> >> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
> >> xflags and refactor project ID value check to be cleaner.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/file_attr.c | 30 ++++++++++++++++++++----------
> >>  1 file changed, 20 insertions(+), 10 deletions(-)
> >>
> >> diff --git a/fs/file_attr.c b/fs/file_attr.c
> >> index 77e2f1bc22ad..c1a0272f1a83 100644
> >> --- a/fs/file_attr.c
> >> +++ b/fs/file_attr.c
> >> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32=
 flags)
> >>  }
> >>  EXPORT_SYMBOL(fileattr_fill_flags);
> >>
> >> +static u32 xflags_to_flags(u32 xflags)
> >> +{
> >> +       struct file_kattr tmp =3D {};
> >> +
> >> +       fileattr_fill_xflags(&tmp, xflags);
> >> +       return tmp.flags;
> >> +}
> >> +
> >>  /**
> >>   * vfs_fileattr_get - retrieve miscellaneous file attributes
> >>   * @dentry:    the object to retrieve from
> >> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *in=
ode,
> >>                               const struct file_kattr *old_ma,
> >>                               struct file_kattr *fa)
> >>  {
> >> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FS=
XATTR_MASK;
> >>         int err;
> >>
> >>         /*
> >>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
> >>          * the relevant capability.
> >>          */
> >> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE=
_FL) &&
> >> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
> >>             !capable(CAP_LINUX_IMMUTABLE))
> >>                 return -EPERM;
> >>
> >> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->fla=
gs);
> >> +       err =3D fscrypt_prepare_setflags(inode,
> >> +                                      xflags_to_flags(old_ma->fsx_xfl=
ags),
> >> +                                      xflags_to_flags(fa->fsx_xflags)=
);
> >
> > Why is this needed?
> > fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
> > VFS in all paths,
> Right,
> > including the masks conversions,
> > and fscrypt only cares about a newly set CASEFOLD flag.
> > I think this hunk can be dropped and xflags_to_flags() can be introduce=
d
> > in the patch that first needs it.
>
> but wouldn't it be better to keep it for consistency, since from now on
> set_prepare should only handle xflags, and not rely on the assumption
> that flags is kept up to date?
>
> Though since right now it is kept up to date in all paths, we would just
> need to be careful in later patches and wait until fscrypt_prepare_setfla=
gs
> is switched to xflags (?).
>

I think it need to be switched to xlags with signature and name change
as we discussed in v2, but for now, I think it is a bit of an overkill, so
a simple TODO: comment will do and no need for the xflags_to_flags().

Thanks,
Amir.
