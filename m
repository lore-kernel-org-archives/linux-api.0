Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273316;
	b=Ww/B39mb73gJ7erbIQDwMraOLQxU3Tg3Z45XvQ9/dnQcLYaDmlWA8758YgtZDWrmaezA
	 C5Q+4SNDYNSwBn/rMaVzKawWxrhZiRBP09oYExeKHTwEWFKnegtp9oOYbJmf51c37HAtz
	 zQam3K9qX1dyhLwULHHJZ8WS4TB1CzFzE4T3ZGLsLgQoQvwz+adAdXaWoJB8MEY+6FLga
	 QB+gcX7op3P+yaX3JgWfNv5f68fZtMA1z+oNnEg0EqI8rcFOR5jQCkFXJ1tNYm5S25qiV
	 qssWVqSOcjYOy/zQ1xL4Um1biLvBXPpbjXpmhI0gELZwzStKJmWtsdqQu+ELWwfRJ6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
	b=zfx7N3G2i4YPsSyu/xqnHo3DiZPsWza6XfsSvFfIZz3nCpHlLRfnfrUIzReH8B5WowpJ
	 6F6B1AVeBe1cDPgE0Rrk5VhuHUKPuDVeP0P26YO7O5imFQkTu5BT1XhfAtNc89DVtFFdG
	 nA+ZuujqfNJHcKfYRzuPhaI6Ol6W2/W2cgU1M1XSCgm6aSmLXJFfaIMCpIAnoP8uI59BV
	 6talYpvEpwunakucvuftIfODlx2W+S5zSMQoN2eQseJLCg2cORBUAAt0BK2lrPyyKPP8p
	 wxFuVaMTW+WiEqk+l8EemR03dbY0eqecVnIadm20zFp1y3reRBkr09+URkMoQCMPP2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i+0030ti;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA95C606A680
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 18:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA95C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i+0030ti
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55df91cf1e0so63521cf.0
        for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 10:35:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273315; cv=none;
        d=google.com; s=arc-20260327;
        b=GJPpm62BfM1uc9khsbWkHSidDEMBQHZ+ovRoW9ED2ENOagL89iFNlJZtmTHkgob8uE
         pU6B6YW+uKxnLD8IxR2UNKHO+mZSyk3+tHdx7vbQgFc2MSjLDZM1wMGj8m/1EzvXMkN+
         hVIE4xpErKWVOEVpQNdjd1jR1ZcNKxBXMu4RhQyE/S7z0uXMsmd2rrenW3DWbt/mNvJw
         UVfTem8B7Ov04BL8c68ZeUbvClA3HbuaIVgNS9cSkJ21imUEMRqE0SGNYjI2VwW/0X6X
         PoDszPm23a7DGUhfpZ9XcqD9fFzfS6AnpFusV+Zk8kUlYfPeWzbzS4Ht90NwelwxY7hF
         VZ+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        fh=71GeabtqVwe5vrY+qlwRpjaOiJIr6zEdV5OBwTq6SfQ=;
        b=segGxGE0mYpZVpi0p7jo4BA6ZRrulJ4Cz5xZTK59EAOotuaX3hSMIJosJiVJvAdAUv
         raM9zK68Eq6M+JG8rsu6YFi1gI+LolgOahtsodBDW3hr2qlYMFb47HOR+zSzdS3xJrQ3
         wJbK5WUAbIf5QvAloV8qfLwo1MHgPz13sOmiZ/DHrRXPmmQaYW0Kx5R20kF2VriMuNFD
         uI6XBK5FIG5Bw0gqY+0/5W4VLfUrIvgicGKGpzaCImToNpp2k+NvUG5xkHVz15H7DE0R
         rwUTzlanV8UVbpTmKA1C1a7Dfiu+lyFScNd94ArNDfErfHfhKRmgsyxfUgjFdM3esZw+
         nl2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273315; x=1797878115; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        b=i+0030tiiicVcOa2tfwfKqL5crzcWjwAByG4/HjpYeJbijFNy82t40MnNWajGHv5tA
         nvtXJdYg6Gc3ta/q2Ru42OVYmlN9q1MWF7zn3ddK31korR1RTv1GDkxohuNaiFpKJqCd
         6eun9PaZeDz77qAWUgHdfuGpXEoCuCObwiDKRo+oP7RYTpsRKOMp1BbcNAbxyDOG7T06
         55xRJOIDzAKHIyFy1EsG7as2D3dAciq2DL0JJPZvfr77F0yYpWLA3erSigk4fI+lmc6S
         C3Ap3OeFNYFtWi+DS3SQ9i2bpLLfUOTASHGdy4i1fgVzpeSsmVgSK0oL4EEGfUcPP8WI
         GU+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273315; x=1797878115;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        b=w5GfYWxYCaCMt4QQTgUZFiu3rIyznT3qMwY3XUf2qn0KvxkkBjhP1dJ1GVzZDgLJxv
         1SBJTwskdmHfjJI6WRDEeWIb4KHHP1VfIzgiJMN4mj8YUgn5ew/i0REtmdzSIUvlhc8j
         yYRDOJ1BMOYLnQvuQpau2o5L/4c180J3G5N0AIHfseQbefLA3U6e/kW1Lhv4wlhkdPmt
         2VH6DqN0YwC2ZS6zLki/y4+iW0j/oEIdKFuGKf9rs8nPVJvV8jq2zDvCbQGc8GlRho33
         /Dn96t+cKMpJX+g7fBPLSqlGohYsyF1r6AoU594R3mjoCt2utuRqL1unIPTDQsgWp02G
         qHkA==
X-Forwarded-Encrypted: i=1; AL+hErEOpaqAxzq9mrsEQgsObjmVvDbYIlL7VNUv0ACnPIPfq0GUQ6eHfOQliFLRH/FuoEd6PTxPxJPqFmw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lhhGpv1Dm9OybdFgGlxEDfiylFvp+G7fhruQGEcCVZJkjJ6Q5
	INQHavEIFFO7BrUftueLucBP6syrYEmtcpoqOnb37qX9t/g3viptjU7EbA3AVykxmgEdrR4EIJG
	uWSs/4ZHNCAuKcP3DBITB6b64gnq4+C8R+E0untHQ
X-Gm-Gg: AZFdTZeGsuA7K/tTRobyHYA0mOUynfQ9un15X5y42cCD9GmVezNipmmpUTrW2ljq/mu
	9DYKTxe4ZDsvlCpf7NUlzdrj4KsLzj30SAasbaExqMkznYEOmcEEw6NHDPtoplGwbfPmakjfCl+
	7bvkMA0Pa5R9o2iPpww2BT2VjLf0zoig7796iksIr+cwubejMsBoLVA3/xhhT3k1wr1IECvnYus
	6hl/aC3LUnjD15697lHUZXG7Lj+MyLV1Mg0xCoVnpHznUcyxUuB1u/qdm9XGFDaaDChvXDlicdL
	dwN7r98SpAQ9vVktPd9GtOfJ9mHLvJ1FQ9/jBI+1gUmYOhKc2+v/K9dLPmPKOUrHNa+ij5XQHBb
	+YxWVT55KNvWBWG6/BbFiS/6zUV4EnhKiJsn0hMjtUgl5whf18Nq0YA3p7pWqOzdtm9mQ5gVOJW
	Wpwc+YG3lzsHbuKtX+UjQXzS99iTAkQ3walOhP5QS3FvAVgH8=
X-Received: by 2002:ac8:5c94:0:b0:55e:36fd:9305 with SMTP id
 d75a77b69052e-5602f3d369emr252671cf.26.1797273314162; Mon, 14 Dec 2026
 10:35:14 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com> <20261214030448.2826328-6-souravpanda@google.com>
In-Reply-To: <20261214030448.2826328-6-souravpanda@google.com>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 10:35:02 -0800
X-Gm-Features: Aa3M54qyHQvuSjQBMeDvZzZDLuzjd6ZJ38l7hSxTrekGQe9c91rvkW2wCGRWEh8
Message-ID: <CANruzcS6y71eY6T9KMXNCe0yEdMzprt+bEb5PxEjoPrD6q43Rg@mail.gmail.com>
Subject: Re: [PATCH 5/7] vfs: allow fallocate() on character devices
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 7:04=E2=80=AFPM Sourav Panda <souravpanda@google.co=
m> wrote:
>
> vfs_fallocate() returns -ENODEV for anything that is not a regular file
> or a block device, before it looks at f_op->fallocate.  Let character
> devices through as well, so that a driver can implement ->fallocate().
>
> No character device in the tree implements ->fallocate() today.  For
> those the only change is the error.  Instead of -ENODEV they now get
> what the checks further down return, which for an otherwise valid
> request is -EOPNOTSUPP from the f_op->fallocate test, as for a regular
> file on a filesystem without ->fallocate().
>
> The first user is device-dax, in a later patch, where punching a hole
> releases device memory.  An ioctl could do that too, but
> madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
> FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
> through ->fallocate() lets an allocator release part of a device-dax
> mapping with the madvise() call it already uses for shmem.
>
> The permission and sanity checks in vfs_fallocate() are unchanged and
> still run before the driver is called.
>
> Signed-off-by: Sourav Panda <souravpanda@google.com>
> ---
>  fs/open.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/fs/open.c b/fs/open.c
> index bb484b07390ac..95ae2d2c1f075 100644
> --- a/fs/open.c
> +++ b/fs/open.c
> @@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff_t=
 offset, loff_t len)
>         if (S_ISDIR(inode->i_mode))
>                 return -EISDIR;
>
> -       if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> +       if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> +           !S_ISCHR(inode->i_mode))
>                 return -ENODEV;
>
>         /* Check for wraparound */
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

Got feedback from Christian Brauner <brauner@kernel.org> to revert to
the RFC implementation wherein we do

+ if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
+    !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))

https://lore.kernel.org/linux-mm/20261214-punkrock-befruchten-wahlgang-bd0d=
71b822a2@brauner/
