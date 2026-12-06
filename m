Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796577088;
	b=VE+49/AIfZW9eozle9PwnbAF+lglqqUwbAFtL/G40zidWuUB5Ov3Uh5FKrm39om4BTOb
	 G6/h2l6na4rQBT/xG6IERxa1NCen8/kZP0MNJK0gG11KddpPJKBjv1zZTE1hOuYppT81F
	 e3YVJ02ePOyRYbEnC6VNtUR/gCVkRKYxTWQt5XY6W7IOV14SvzWu6CIQxIm/FUuWio0eF
	 g4sBa+q1sT22/q8f98xB14nxS1i//LqmF5fpH0sJZZsPsQ9mw2BeamxU9YDYYTeY+S7dT
	 cwqFcHGo/JWMmyMPZQqvdxJJr09xa425dM9xhO7uKFM+h7QM3cOCvYKzfbBacxZrHGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
	b=ibRzOVK+31pQi+2WGR0DMLbGwdxq10Nh3HbtGb1yOV2sphFJRmW8qR+igDijWJc5vMQI
	 Yea3B+DRenr26ABc20RIMYfDgyDBBjjuqTi7R8L6fo4i/291dUslHp5lmAj9EHqbQrj+S
	 Tvyl/w8jGjwiDKCenjE0MCUUxLmliwWwT+XoYUPMC2GVAaSH7mQc4D+2H4NLy4n2Keozt
	 IPLJaHpjH2207Ef4Y3MVDK09IlMz06U1uztH0Qy8+28xNTvKSiZPjHLQ7HZ9g2OiMU3Vt
	 ExRR9xIMsoc/0HimrAsl8OCMl64p0WxyJY8U16BfggEaC0zGwz+q8CkGnoQyPY8N5fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd0jjCwJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D88606A32F
	for <linux-api@vger.kernel.org>; Sun,  6 Dec 2026 17:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D88606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd0jjCwJ
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so3634897a12.1
        for <linux-api@vger.kernel.org>; Sun, 06 Dec 2026 09:11:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796577086; cv=none;
        d=google.com; s=arc-20260327;
        b=HQiLyOw2wVGKlI3FfFekUBrDPvsZPwQZhIhWsk7UQgklQHqeMms4sa6glD5WpGkADt
         QIedIGAFzcdaKo/zgL2eZiIqJXJWlTe7GeHYdliUcibe1f1wLVSsfEdGab45dki+wC1v
         UWzSmSvkRLK35B5tU4fTBtN/7fnX74hC4FzNxiJXLN+RMQWawkYKhjcpR64Xkmp883Is
         PLjrHRrTgHQRpwBcW+KdLJrSySXB+7hyuW0slZp99B+kWsHJNc3V/TORIdamKxcWa03b
         x6Mu9Ch6leraM1NY+4do2C9ssLKOYOqWRTfowZ5Ft32z+/xb75Th+QUIgNGQlHoYqrjq
         Z11A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        fh=GCsJlzG5NibrjOvq9YW9zjD7yZPJJPCDfid+wBky02U=;
        b=OTKLdcF4dt4e5V3YUThWiLw2Zrl+wmut5KLYcfdsrOs6wd02HCe8wfMB/x4ZzWG+6n
         rSFwCP62zEZbkMFC4eWaMH69AnT+ffUT/xlZVtX14riBAbVnvKMScebwBIR+yeC4qmN/
         hDVgYZRz1Fr7UyjsLvvz6+efo71edSuq+a4Jy68GKcECQKJrJ5+OrZ8kSBZr7q1lXxmI
         7Ok0oJLk5AZV22Q+es94HgtLpwOZwNH9gOy2e9NcZnR1ppobCCh1UaQpKUK5qqs4irQy
         tNYty5znpYJuTjsRm+H248MlpxXpETXgcHQd+mlVIj2hDk88leCactne4eHawM3pO09d
         qYUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577086; x=1797181886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        b=dd0jjCwJc0dBSr5O9/RqadGfN4qmOf9ImCnV9DMSbjGek6SiuSIMF3xGF4a2XqPRfa
         l1wWQCig5lPD+pMQqOmvDm68huzIhsBzPezlhvRpSLyW/eQFxt4ObtoPkDEYq0ny1NVE
         Dc7Dw+pbeiQiCM8V3wGLnUvc9KF99k4k9QfG7W2xSjUkUar9+4VeJvfIaV9UvOeL9FLP
         gqpGrq5AtMe+uHNIX3yhcw1wVq49EjDiSh+1HHgqI9m3pToXZQhHMZMNuszbCIIqtxTz
         J9E9wu8ZELNLWIkTFyJ2XwTYFc2vH9s21mvPE2O/1zBWXs/WbnBAMg/tph0RqHRB1YhC
         W6Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577086; x=1797181886;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        b=Aatw5C8ROY6Q3IDeLYyD0TWibIhsBYP6CGxfgDygngO67+ykhhn4uCemsckVKH6Rj2
         qhHyU3ispFNkvDob/nK6UPjzOQddLvnxXKKUVdrdPnRzjkopUdm247kmLChPb1Ljr6dQ
         K+FOegN6Xt7PB30zA/H8kWnuzmp3Tt3Xd3Yi8pQ7tupXjaeugQFI50BXVbG8mSeNMqpH
         KuWzvQzLYJP+Wl5lvERgMqxj5AnLf0B2+N/UvUWN1+F14cIxE6PwMLqsDFQX+JggGJUB
         X/gpqOFMVAKrs5lsLoUxTQJLHJU0HngvbW+xPssWWdViQB3Qce2LqmQezrZCAL6kZIx7
         46BA==
X-Forwarded-Encrypted: i=1; AL+hErECrKiERTUPAFMS9MfjEDAGbU3YwUHLpJ7WQmsATyU/6dZvGRMWc+V9+nuPY7C46VPQrC9f8VkUzuY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyTWDkLePI6R6fyXutpeDFxAvUxCfloB8KjbMufX49+qqVHPfL
	TLYwwE7BrAdAy/X5EFPfHUMWLkFOAtx7NlD1LR3QdB6YL50LDfn8vhXYPmOLdzFKtjHvYT5bGM1
	Rc3ZTuDqVTTPZIJo0xT95lhOzs43KBYQ=
X-Gm-Gg: AZFdTZdCusyNpOx+YyrFv2PUOi5Uc31yh1iHKO8nEXJ9UD+4BA9LAsXuRy+O/SAhDIu
	9EvCeFZfFWXC8cvmSXJfWUeZ6YpDpp9azAAUxw4LiPTy19IOYSP1g6bDvkp6I/j3LbKxfz8EAQy
	sHF5RzLoFfBBQIzuAiM6f8q8tDT+qTtn+dIb78uncObVGhQCROycwySpE/5zeFWlfv++LEHhovz
	JMompdAI41BqLisqydFuvVa8BTr7p1h6e9NQn/KTNhqy2ylo6hn40R76oLqfjQsre3W50IZSFgz
	yqrRhRj96/UBvvj/GybQWftOf9Vb8YbzwcCTnUMFQzH2cF34UIjJe8nB3FvZek2yanJynhEaRU1
	pXG7xA7XsKn2vwpMDsnzD0cnrS3HX9sUkZrLaQWs6KT3xvjHrcYwlgQCh+/iWhOHERFLlGdQ=
X-Received: by 2002:a05:6402:c706:10b0:6b4:8b1e:2866 with SMTP id
 4fb4d7f45d1cf-6bc9c6bc994mr4237274a12.16.1796577086006; Sun, 06 Dec 2026
 09:11:26 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-9-koray.fra@gmail.com>
 <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 18:11:14 +0100
X-Gm-Features: Aa3M54pltGY74ln3v9ltAyP7zN7kvqiFKu_b6MVcyL4Qkfz5NLe0dDuJclxmzzI
Message-ID: <CAOQ4uxhyGgr_vwT=QaZ7-1r_PLuCQm9538dzO1yHpEoEkz9W_A@mail.gmail.com>
Subject: Re: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on get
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

On Sat, Dec 5, 2026 at 10:42=E2=80=AFPM Amir Goldstein <amir73il@gmail.com>=
 wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Add transitional get_only_masks selector in file_kattr for filesystems
> > that want to advertise their read-only mask on GET but don't want to
> > receive masked requests on SET.
> >
> > Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
> > underlying filesystem returns masks on GET, otherwise ovl_set_protattr(=
)
> > treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
> >
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >
> > Amir, is this commit message correct?
> > This is what I understood, but I'm not 100% sure.
> >
> > I wanted to mention the actual bugs fixed, but since I haven't
> > understood them that much I didn't want to just leave the robot's
> > explanation in the commit message :D
> >
>
> It's ok that you framed it as an API patch which ovl uses, but in fact
> there are no other users in-tree at the moment, only a future one,
> so we can frame this the other way around, as a property added to
> solve an ovl problem:
>
> ovl: do not accept masked fileattr set requests
>
> ovl_fileattr_get() reports the real inode's masks as its own.
> When the upper filesystem supports masks, the VFS would send
> overlayfs masked set requests, where fa->flags only contains the
> flags selected by fsx_xflags_rw_mask.
>
> ovl_set_protattr() treats fa->flags as the full set of flags,
> so for example chattr +d on an append-only file would clear the
> append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
> not catch this because the request does not select APPEND.
>
> Add a transitional get_only_masks selector, and set it in
> ovl_fileattr_get(), so the VFS converts masked set requests to
> unmasked set requests before calling ovl_fileattr_set().
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>

On second thought, after seeing your answers about failing overlayfs
tests, I think that overlayfs should not report masks at all, instead of
reporting the masks of the real inode with get_only_masks.

The masks of the real inode do not describe what overlayfs can do:
overlayfs implements IMMUTABLE/APPEND itself in overlay.protattr,
does not allow changing CASEFOLD, and before copy up the masks are those
of the lower inode. This would also take care of "bug 3".

So in ovl_fileattr_get() something like:

/* overlayfs does not support fileattr masks */
fa->has_masks =3D false;
fa->fsx_xflags_rw_mask =3D 0;
fa->fsx_xflags_ro_mask =3D 0;

This should be done in the patch that introduces the vfs interface.

Then, this get_only_masks patch keeps your original v5 commit message,
without the overlayfs part. It should document the future user f2fs with a
link to explain why it was added without an existing user.

Thanks,
Amir.
