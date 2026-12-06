Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565708;
	b=IUH0oEAZOQscypQcGY0UaLglGEAKNwjT1FupmbeG9QQIR81VbOiaIoYKayh56YA1O661
	 /5u5MKtiEJkXoKQiadqMT6BzxIC6gj3G1fM2yJA7WcWEqBc1UmiST7uemGthy1QSHDrKK
	 5oWPNRPtnhYg11eKDBefoWUTjN2SSP2oYrkcOf/Nn/AIB4HxCWR+j95IifvJkHR04VIQm
	 sZLAU7tfmVXjocy9LAl+gMd5Nlju4vzTgP3X0dtLEK8yGAr/0rhsdzBl7WQx+KGr+yT9S
	 PMr3Kcs/XWKQINUNGHgdOJDbpWUgC+lT/mDmSeRVTYG6R0t9okMyOJcNbeuYGWc65LA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
	b=fqgOInPcDT0BW1Kkglk4+nBXEywyj4jDztd6Cr54+wCnAVuS+p2Uv2rH/AZ132Drmf1c
	 lYNaWiTcKrudJINj9P2QGxPxP1rOgudTfZjTN7IL4G4Ab8bSYCD5aRYs/R/d7gxC6r1Sx
	 ufKtJwWHaqp9GAVh76ULktGD/hRWeizYN5+DlCQBjyo52scSaWIDH9XxPIemtX1KsmvNj
	 JSCAcKxuzVSlXTfhIKdbhhGZDWXaE4zOP13nXO3nUAH9RqDXctR0goy64/kY0PM1zGO7J
	 FjF8nnb5PVYJH53YI5Bqms+FCXp+ugpX3/W8YeEpPQYGZHq8++iRUGMvLZwMP+RF/sA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roVMesne;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830F9606A321
	for <linux-api@vger.kernel.org>; Sun,  6 Dec 2026 14:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 830F9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roVMesne
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso3507200a12.0
        for <linux-api@vger.kernel.org>; Sun, 06 Dec 2026 06:01:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565707; cv=none;
        d=google.com; s=arc-20260327;
        b=fZlu5ZJBi/FU0XmYbQ9awkCw3dp36bU/B+XBWDr7rdXU8l+IcQBusv3Uh+B3ABctgG
         QxonWDq0euZHS2s+gMTDAKR2fAotmAvU5OA0uvTgb22tXdPaJoUfqYSfsoQI/EOrMpKy
         Ry2YGTKRuH1cbYaytq0GI8G/vhBsPINzvmJy4oQE4j4rPqkhh1OiEO7MmMrh5pIdqF+r
         P3uFORlfGTAZlABtH4n4OrinJ6r1pyy33k6mBp5PBxb4GtX0ZskMfFYQ1MCEaPWDoJTJ
         pKJZOm/a4gUBl1SruxDyv6MXCUfkuoEMyQa97GiNmeWqKNcRB+2UKh9JeWyVJ5Omx+Gi
         GlHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        fh=mosAQSlIm0D8OYp0+nmbECjxgr6+0NgTj7/D9sy7YRU=;
        b=bJYmeNwFANOtzgce1Zfu8LfW8lrjvnSutNnhF1K5Jrq6gPH4r0RQlB171ROcl2ikoK
         /8+PDvwrdeRGKuJel9z9XiKGtcC2csDAv5sHdNP/aPsZ4kKav8WCt+tdZwXCULBuNt8n
         IivWdQ8WRqykGkhYW+rgmuFY85sVQ5n0Y7P7hXqou7TTWqvUdg97rtzR7bVpY8T4qVXu
         IPPDOJSli1O8N2Ur64u62LZpcwNzxd3qRez3vENuvnyIZObtDE7UwGLdeNCPMOZXI/EQ
         ULY8V5OwlG9yp5adKmXsMsqu/WBrcp7UhjH9aZHSKb4G8vZd8lTqFmp5yJpiEqdfU4pN
         cc5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565707; x=1797170507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        b=roVMesneyWVyYn5RFnf8dJ1jjqwbzM64eJjwHAxbgiFvzWA/DN7/OFA2IjusGqYZNX
         lmSWuuriFo0nt5B5YjN437uVIRpKKzYp+kOolONJAc7lortaikPCo9Aea21IB1YUMNmi
         x/BR5nns6K80KYSNEsz6kSpshRhRu2QCJf1xoqVVyk0prfD38Sm3dbHf3HY/u8Ge5BCs
         nnDVL08YlXRIMUvkaO42pGVaFYt3VFOvyzcBIJvnlHfZ1kxmh+0k5y55Gw7R63GnIQ+J
         Jaz84J/sb/KFgTJ7G+RSL2W0KZLRRRpJygRrjfpkGWYz9FB63PRPzKpE/NB1JXsAjlHr
         7zpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565707; x=1797170507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        b=wGrUrqsQA7fnAXzAV6npMCqbbKFQs28X/fZcgN4W5nIyV6UWolo6d8k3QfDzeLFj1+
         qbRkpc+cm0f2kWAHMd8SctgFjEufh0Cmd5/FhCq5/FqGxEnxSKzyjXFxLyh1r6p1bAOb
         wQImQESadTA1+Pl0zwWB+YgRpl9Yc10TCQSWbdnkJ7ezTdas2APzUJtlK6F/f31lAgRT
         9/USTSr40o633bec0KMWQsICxTn5LbXS1rYNAcgKnPJSBHdl875FKu71z5pfWzuRgJPy
         OlnUHX0PCFbnAf8hAWa/kD+hG1MbmxyzNd/lGcawJ0wuxbAUDbBxaxQTK+iSTbehkKSN
         gMag==
X-Forwarded-Encrypted: i=1; AL+hErEfnqofRWqahFmTZ3wtCv623Mdtgr6+nxXaCYQn9f9s6+7s9HCpHoBcnClI7aXd/cTsxF3Lc4R5hxM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2ZiQksuFQyEKef/cvtb9YqFSulkeA44V7EkujJE462bVbq0Y4
	kYX+lGjZrZKsIB9yxQxdZDnGzyMN0qrXno2M6lpjnnTrPxLNv421So2QZi10mFy2eAT6+pusNtB
	VU7d+O91UU/zZt+Z3rbpbWvWuAqH24Tc=
X-Gm-Gg: AZFdTZd+VoCI1mCT+PY+RBGU/F8CncYSp/8KWIpLrRptC2v55gROnPqsUm7wrN/8CW5
	Fyq+Rjv4UXXConBVS58NK+s1b37GfRORnnOvUAJwF5T6M/kcj8Yu3EmCsumsppQbk175EceMZud
	77+/O9p32ANhn0bRQbU9OvRg0c1v3pNfyiYbRBQJoePz958s+zJ+d/9gYwLWyL0hDObe6xzUObg
	Xx2+D6GL5IszU5y4sCzM6kIRqYedptcJOSn6O7rE0Gj6TlCOC7siWSI/Wsq3Iwyu75ONTU4juha
	uv2kaD8uCobn3X7+W1OSGyY085vrhAnvkveiRnhdeYLUiPpgzhKDWciw5ux/p7//UGo4eSBWW+P
	QMtVags8YrO/VGQjEoEyB98PO2yKhOs0PVqK26rdbjvq2m/q9Xzz+r5KUk4zx1DEc5tBFtQ==
X-Received: by 2002:a05:6402:c9e3:b0:6ba:1347:5cf with SMTP id
 4fb4d7f45d1cf-6bcc04e40d0mr4036749a12.2.1796565706404; Sun, 06 Dec 2026
 06:01:46 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-1-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:01:34 +0100
X-Gm-Features: Aa3M54pdln4fXHGCNuYtIh-TI7H5K5JZKuVaPaiH-cWsxxLycjNIL0G3OkftpwQ
Message-ID: <CAOQ4uxjZwCwy+01wVG6M_zStJdqva1NXkePMVkknzzN8h4tWxA@mail.gmail.com>
Subject: Re: [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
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
> This is a follow up patch series stemmed from [1] and [2], splitting the
> _mask change for the fileattr API into its own separate patch series.
>
> The series extends the fileattr API with xflags masks by introducing:
> - fa_xflags_{rw,ro}_mask fields to struct file_attr
> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_mas=
ks
>   selectors to struct file_kattr
> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
>
> These masks have the following semantics:
> - rw_mask:
>   * for filesystems: advertise which xflags they support changing
>   * for userspace: specify which xflags it wants to modify
> - ro_mask:
>   * for filesystems: advertise which xflags they support only reading
>   * for userspace: ignored
>
> This allows userspace to not have to do a RMW cycle when using the
> file_[gs]etattr() syscalls, avoiding possible race conditions and
> simplifying their usage.
>
> The series also introduces the missing FS_XFLAG_PROJID flag so that
> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
> any new xflag (like the one proposed in [2]).
>
> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
> converted to the new mask API as an example. Old programs will also get
> these new flags, which should be fine since xflags were made to be
> expandable.
>
> Documentation/filesystems/fileattr.rst explains how this API can be used
> by both userspace and filesystems along with the various semantics (it
> doesn't go into *too much* detail though, since that would mean writing
> the code itself). The rendered page can be found at [4].
>
> Please also check the specific patch comments.
>
> The series has been tested with custom xfstests [3] (generic/816-835,
> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> quotas and extent size hints), Btrfs, and F2FS.
> Note: these tests were written by gemini and not manually checked,
> before sending them upstream (if needed) I'll have to review/rewrite
> them manually.

v5 has "conditional RVB" from me on all the patches.

Good job!

I think that for v6 it would be good to upgrade this statement and take
responsibility for the correctness of the test coverage.

Fully reviewed, fully tested series is a good candidate for merging.

But also an invitation for more reviewers that arrive late to the party ;)

>
> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> (generic/832-835 above) when using a masks filesystem, I haven't
> investigated them deeply yet since I would first need to understand a
> lot more how overlayfs works, but the robot's report is in [5].
>

This comment is (hopefully) stale?

Thanks,
Amir.

> To help me develop this patch series I used Gemini 4 Hydrogen/Neon in
> antigravity-cli to audit the code, find edge-cases, propose possible
> fixes, develop and run the tests above and help with
> comments/language/style.

Thank you for disclosing that.

On a personal note, since it's hard for people reading that to know,
I would like to say that your work on this series has been an example
of good use of AI tools, with plenty of supervision and personal judgement.

For fairness, in my review of this series I used AI tools to help me find b=
ugs,
check bistability and suggest code and wording for some of my comments.

Thanks,
Amir.
