Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796508925;
	b=gb/iIaXJIkwow3MUl31Q7R/S7Z4hgWqos754w3xuANMVeOaySFgnW4cxWzpifJZPvj82
	 VISqB5Jy0KxBnpVNsmVAh/R4TASHU2fmIUbWbwoAJKbzRkUCooms9exefOzZqG6eqGEtM
	 Ugt2mW59L3GuYHb1y0jinqxvnjCiANcWXGWZZcUuJ7Itqu/GKJKC8Wdo8VKGGTatTbhcF
	 by4Kzh6sAV3WR7rsR4UHLIqzsKwc/6ueaId/klyAw0UWr0I2D/cmQVZtLssEDLWgKcvVP
	 WkxB/SE4ExU6vUgkIJhNokfhvtbutfPRJ+QFa7kvcQrTAOJ+CY8+LhA3A/G0JnmD3Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
	b=ryqkMnIKd/prDqK3qYt+UnHi0C//qGxcWfM2F1MAOkfaw/4ceGpCx+RNE0uhwOimNzO7
	 rcdCFOc7UfcIzMm+Ni4uqD/bJ/28MpFhlid6eVA4P4js1hVdZJaTEVHCdnQc+x6TDvahE
	 qN34/K7TsspNMWGIFN5u1yPQ+1SvU4zZL2MiCDX3B8TFRokaimTWhL3OxlGTgTIy347AJ
	 WskMdjEpYYTs7NvJyUUKMTmIguznXgSCuG4BRxlVSB90+iADfO8OU8Dip5z0HUHy7/Pg2
	 apnGXiPnhVq5LFxnGZoItXeHjzg245C+VePHjaQFc2Ti8c90G9d1tRqL0KLZnn9fokQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXivDgd3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3131606A334
	for <linux-api@vger.kernel.org>; Sat,  5 Dec 2026 22:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3131606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXivDgd3
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso3049903a12.0
        for <linux-api@vger.kernel.org>; Sat, 05 Dec 2026 14:15:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796508923; cv=none;
        d=google.com; s=arc-20260327;
        b=eh7glajtQTnD1wdq+864WKZ+dskRUCowg0HA4vW0cHcrmOJiNUJvpp9qhrvIrwaLja
         pvtjeElx4pMbvLduIkcM8DWXOvbdB/6roOMytiBzYPiuFXmOV+oSs0HoyjkDQA0cluCG
         ue00OnxUyzecqL1HcKkLA1ZTf/C0ZLXG6zvGg2c8wikUxwJoScycOih7AR8cD+2fvlVm
         nAfqX673Qf9dlCSXwPWj4DsXJ1QSq81zjF5Nlq8+2B0MeatwrPEZkFSNEUKWJLx4IKdk
         zdMLZwnAHNN4QFACh8U+UoHEd/QsHWNau72JxfCv+2PRcdRJLPXwJ0A3B2GcPwML/DT6
         BlhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        fh=YF6898o2IRIKkSbSt6AlAKULWmmuNXUj+C1CN1vSBSc=;
        b=OFtX2VhbtubnoU5o19vFB7HWi6reCRvaY5/Pb5aYFm2CbR+N91NlSfodsmflzbg7Qf
         /moC5/i9ctT4qaird8TCnEil61XUkuKeW2wn3tCKu3AE/Gn68JAxvA3IkXAeP/G6dDXv
         rivY18hTcnR7OXyCgpTwxQ+ljY9lHuXAnAo80EDMB2C1PvS6ogRfvUqiVio/yrph671M
         e+uoRgIrOFCG0KMokkWfNNY9jJ5wL2H4PCWxr97CKziUWAAW6BKzhy83pxI3EhX1ct5g
         R3syAGYjMaq6Zm8vfpYQoMfTZWUYRn1VcqOkpdhzXEZdUSGz9eGp6rXzTQUKTQeYs7yk
         fWag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508923; x=1797113723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        b=nXivDgd3Vm7cyhMY0g/kwqEhYT4D0zdsM8UgK+9l/pBrhV0YVWOVJJBiFDhPAh+2MI
         L/KCoihm/WEjYkWT4w0IjCriLZMgytTUImIO1xDngE89BFa+RU8Ei5oWqQ/3K+y7eAbo
         6Gvi3N1/SjViJ7l/hmLo41OzJzpQfmj3/kelQqnHMSf1lVbtZYq+zXGXLBWIMfTtMBvY
         Qutx+nUI95Y4aVkrUwGUef90rOKoi+1PRYEtJoVygdtJI7Z8ZABrYQggQHkYjPCo+42o
         8qxNVS6j97a+4j1oYTTdwGODot2e2pjtyeAqxnwTwigqY4VI4PBQ7m1hLeGA7dPhzGic
         KdGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508923; x=1797113723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        b=CpWrKyEAhoijG3KSIfiUMiN5uCdH7jtjOMXA9k481lQ78hv5DM/E7WzXW8B3EHHwb0
         rkjLLgvODFc7ONeK5QjVh0JZr8DsIjAVv0RRtobxl5biPT5JRS4HcQn8sG/WZAg5o9aX
         W7w+gGUKw4WG07p1cDhOjNm8EfaiJsD6KeObOAeLXlmj3K+/Js9qRPmezwrGswlL8/6T
         V/8z7zBEZMOTNXJsKX+k8PnXJpkoc6n8Bc8c/UnP5hQCsa2gSTlYvaO6hGRVy6t7TXrb
         x192XiYNN69bnOguTKMZNEhiMXDcveTVySxXyofktK6HF1Qoi5Xhpd2QhyMUVLtYEEpy
         CkLQ==
X-Forwarded-Encrypted: i=1; AL+hErH2J/9srlEpgzoWGybtNnJ3XrNxGM90gdz8Krai0i087/AkfOHCqG5Ju0DzNQEuBi1CCHgDV0fwyGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjfpccF1H8rVRZDntGrHsPWLFzBKKzJLc95PTfW1i09xxxBgfm
	I4IMVTl4m14+GZ0aibE4Od8fuHaDHWo9lRr9I2dfSvqBN98QrodBplTi2O0fiOulyduNh/4gpLo
	CdVOdzc0B3jXDiFMPrJAwUGul97KP4QQ=
X-Gm-Gg: AZFdTZeibjktsVyOy9oVhwY2Zs2CG4kg8ZXaQx1Gzk11kVH+KJV5vsoIQEJ/HbgsBOo
	t4DPwNBE39Zg+ZG4DKaLZ6eaiPwdMqREIRe9Oz3X30LhFFJrx+aCxn31pf8tH0Dg3A7cyAsz8kJ
	XZJU/VPqW3rQ4UtyGpt7RHPdEDOxvJX/APyoN4PoahxLuci/2Qcrepi6RKlwCurtgkXLb7suZ6r
	U6dcMrXstMJHuf9RmWJfdq4fl/DxpnOpBB84TFoGwwBlUvZ2bu5ls8WIDG5Ftngztx4Of7XLkAm
	0U6CJlr26fqyuSImj+IFpZYtYtyKBMbNMUt3Xtx7364Dw6VOw4KabFNha36w8uE0mTHXwhYZWvg
	Jz3lNnOc8APWf4Rt8onpNTzc5YQHee1B+dFVRlwWUlrg7XwPJozmtk+KE1DpEK5RRsVUjRQ==
X-Received: by 2002:a05:6402:1952:b0:6bc:786e:7cfb with SMTP id
 4fb4d7f45d1cf-6bcc125e79dmr3573997a12.33.1796508923162; Sat, 05 Dec 2026
 14:15:23 -0800 (PST)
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
In-Reply-To: <20261205142411.164484-4-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 23:15:12 +0100
X-Gm-Features: Aa3M54polua73kDQsENCUFsmLgu8k9-cM1zwNi3a8stLrEqnvxJKQ1_-UgkUgwI
Message-ID: <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com>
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

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Move FILE_ATTR_SIZE_* constants from the user-facing
> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>
> Move old flags preservation from vfs_fileattr_set() to a dedicated
> helper in preparation for the addition of masks to the fileattr API.

This is a combination of two very random unrelated things so no.

Please move the move of flags to the definition of VER1 unless
you have a good reason otherwise.


>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 26 +++++++++++++++++---------
>  include/linux/fileattr.h |  4 ++++
>  include/uapi/linux/fs.h  |  3 ---
>  3 files changed, 21 insertions(+), 12 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index cc1621d3b710..77e2f1bc22ad 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kattr =
*fa,
>         return 0;
>  }
>
> +static void fileattr_set_preserve(struct file_kattr *fa,
> +                                 const struct file_kattr *old_ma)
> +{
> +       if (fa->flags_valid) {
> +               /* FS_IOC_SETFLAGS */
> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> +               fa->fsx_projid =3D old_ma->fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> +       } else {
> +               /* FS_IOC_FSSETXATTR or file_setattr */
> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> +       }
> +}
> +


Excellent way to make the code more readable and break into
understandable pieces but this non trivial helpers needs a comment to
explain what it does, similar to the not trivial comment that you added
above FSX_COMMON.

Thanks,
Amir.

>  /*
>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values an=
d reject
>   * any invalid configurations.
> @@ -289,15 +305,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>                 goto out;
>
>         /* initialize missing bits from old_ma */
> -       if (fa->flags_valid) {
> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
> -               fa->fsx_extsize =3D old_ma.fsx_extsize;
> -               fa->fsx_nextents =3D old_ma.fsx_nextents;
> -               fa->fsx_projid =3D old_ma.fsx_projid;
> -               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -       } else {
> -               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -       }
> +       fileattr_set_preserve(fa, &old_ma);
>
>         err =3D fileattr_set_prepare(inode, &old_ma, fa);
>         if (err)
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 79371aa93a61..d9e89e171f3e 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -3,6 +3,10 @@
>  #ifndef _LINUX_FILEATTR_H
>  #define _LINUX_FILEATTR_H
>
> +/* Version UAPI's struct file_attr based on size */
> +#define FILE_ATTR_SIZE_VER0 24
> +#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> +
>  /*
>   * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
>   * flavor. They must NOT include flags that are read-write via one API f=
lavor
> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index a13c7b32a1bd..f77e2b929f6d 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -240,9 +240,6 @@ struct file_attr {
>         __u32 fa_cowextsize;    /* CoW extsize field value (get/set) */
>  };
>
> -#define FILE_ATTR_SIZE_VER0 24
> -#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> -
>  /*
>   * Flags for the fsx_xflags field
>   */
> --
> 2.56.1.dirty
>
