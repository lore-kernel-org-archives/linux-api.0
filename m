Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684336;
	b=pAvh0FLbDFhrSua45Kw4tew9CQar4YYJvIBSjWA+kslY+Nn8FggBJVO3x8Mk3exBgCRL
	 u3RH1weIync/vOIqrQiQ5LeqyBUWOhfV2Zj6g0LXcIg2Iv03JsZ9DqrJK4c2yjyabCWuD
	 KinL/NTVWdptGjAlANcR72dADHy6ZYHwWe1UqOPXP6DKYPQQoKOxHPahJz3vlUgUzNWyP
	 QgmKAgWZ4abFx+jxHmRUFwLTuIc6A1YL44teDzkDGotQTm/ZBWO/NpcoBAnyjPWK+tpQD
	 CTIEzDnxksurfbqhRwLRYDmIoMMKMoqotLipCV90GTHvWLl5KptHUkWtWBHB6y1t0SA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
	b=mYgbb2BJZxcFDUdrntg6ApkLdfi22wmY5u/WWdyElwkDiA+F53ngvQYfQQLHezldN1Ti
	 k/MYgaFAYp0k7RQPHGci2w+QI/ImkU59grtUTFe2FY5gGLSOgyiDgfBB7VjLnV0ecj73V
	 Zq4WHMLokPR498LDrNqyyOVaI0jRtBJgw5JmfqVR/6J3cLOvE1touG/872hBpWBCt5Wgz
	 esSSBZhMqLupR49VpyVZtRoz3tiq2iGyDOcoZLMUYM7/cjJ24RowD60A1RIwakpi4waTj
	 DlYVCx+v2m3/0mHKFK5WfWW9SZ3QCWkVISerxyXkpIuJS9S85dJxF04hiTw6q9Ek/sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBVHVJvQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF89606A31D
	for <linux-api@vger.kernel.org>; Mon,  7 Dec 2026 22:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBVHVJvQ
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso4668359a12.1
        for <linux-api@vger.kernel.org>; Mon, 07 Dec 2026 14:58:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684335; cv=none;
        d=google.com; s=arc-20260327;
        b=kkL5OTzlMipvU461Vg6SCtRwFsM12tuw/gTnq2peAHXCUyCxRext+zKCq0SxIsLoIt
         JgWRpQYZXtglTqT3aTF7s1mgWcPV++BbBZqtKXPv5nO5R4XnCTzK2YgBD2MfM45nMGNJ
         GloHRCkp0jcpv5ul0x4jjv3GHSWU4rbCIZzfVducJq3SnY9fpjlPqIleF2DpnYuQIEM0
         nfwDOAtgf+t683VdknWXgpLz8y8FYy8DZ2cznrKdXz1BRi7Fg8/I9F2ER3INB8Ntb/t7
         nIGt6whA8gXzKGXLw3K1AMooo23LxWf7B6Mj1FsEr0CfJ6+QyOm1d/GElDuCPxG+a6Lh
         XfPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        fh=XHWOpE/F25O2nqNPOMioP29pWhcNsA7C9R+DWiKzCyc=;
        b=h9evQZhqEWcV+X3saIS1Vw88KjUCo5r2QWF/Ah7+hqG5FbYVLlmVOYEy6RFx7SkC2E
         26GGbC7U/m9U7Y6l22L8yN5tAvigeMo5fkZxCUh/B3bZ09GuF++JI3iuwHp22Ouug23J
         8sMLr+5MGvjIK+NzZD67WO2MRQMXxIkrxtPaMyj9vu9ap5w7gbDXsPjqXYtc8liA7Qhm
         lrKKOn+2XoHVZgojTRlS+r+nCuusPBKGielG6Ba/qnSvVXWA14OaP9NaSHhltbkWgQE/
         fnVrfVGPaFck7lIKpqbpN816xT0Qj3LyMKqQ2ki6UclA+yTJmNkEoLZUVIyid89rHRnZ
         OE4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684335; x=1797289135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        b=UBVHVJvQkTDbNLTW6ciKWSB9VmKcLSxwRV3dKaJIzqT3FqKGKVdYDa+IcLyunE+dA1
         DxPT1Y6LKVK5hPLNcj0RsggL+oUmoYnsYNJXS/Q4+fNFiTCrmz2qwYGwuysL2+T9D1jD
         DLONLla/YXVJGVeN5qkO/NjwqeHwHkYEeRp8hY/+9Nvw+s0o538ZsdslGFNB+mrw4nlK
         ZpQW/HI/+eu4xKT5G4/cmmz+Acd7DGCM5ASdOlp2eNVkYB3+6tRe33UICNr7shHWUOne
         TcSNXAWI15ieM9KNNdzWptAIkkl9/b+wvbQkTWMbBLbTPBjgajZ38kXwJbVfGrOU6v5I
         14Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684335; x=1797289135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        b=J8VdL6tygGxdTYD4WSBbbSnWZEnDbbSbPBeOxO4hvSG6eUamKWtqjo/9bPxy7ZlCDp
         CDCrgs1h+4lCyp97n3pXrcgaC6ewg9QMkcdMLSrMmk8+x7+zwC9KVWApnQHIphyQPHlx
         fwacUv3EkWU+Y9pRhoxEnDfeHmQ5lClwbIwDU0ufVgtGt/lz/guxHNWkBFq6a/Y5TC8X
         Un9duJ6jGWXzZLUTGfVBcRFOQeyxIb7nckxhhWW8qhSv6icXhHPNQNf2ZQHkN3YTDCxK
         XYPs3Amn3SfqyuWjCzhqhk8uzFV09gZ5lW8Cxe+xX1xP/yGex1hvTUZ0L1PenPLElBV+
         YNZA==
X-Forwarded-Encrypted: i=1; AL+hErHfPwCizkYRkrez1Y0CsOjzek+VrL8NFTBm/bwBU3x43d94yCJftmJnEKOTSrIPQIQOajJGplb2p+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2mbaBLdVfsyuoy8so+til1ZinI73nQJMSwKG010XztC3qrkR9
	7tKYw3b+UeIcvh6Bt1/EQI4ZrOBauGOsbyg1N3ICqCjn9Abs3//xPhjwSmyOssnQWtahU2bVuiM
	7sAwA5RBLFA/kr953wT7jbZjthAgF3pA=
X-Gm-Gg: AZFdTZfcrPR2lSiYzk7z7kzysYDimpF1GuLWIUx7BUtOnK0L/brxVfjesnAfrPf9isJ
	UfdM8cogrUNlsa3yIOfT5/j7NOd5zHG/LeiAjbKWfzeNrtMKsMCkxKpvz6o5n+v6CjTNT3i0MD3
	8PTqPai/xf0YDK0pTLQ0wmjUciZSGZERjMCa3Wasqei5fh+93LgfCRxIhG0Mo56ACilHvrxyrGa
	RK8HWzQrIo5ClY6rqGWDmKiN4hthYuriaqrOk+BRzcAw8Wv+5THkqJo06lPG+alb7Y+xCsDFl/q
	2zDbw1lGYroSrP5UC0TzXxZIWYIGO7kpuKURI3MaHvNPYHr/hsPpZRnRW+gG/14pslDSXjC11BN
	iB6o1q9feTtupzBXSnEo1Lj/57OyBAHjWlx0RciYjVoTcuUsIA0mFSxHbJFrZapPB7f7iEQ==
X-Received: by 2002:a05:6402:4505:b0:6bc:7784:9499 with SMTP id
 4fb4d7f45d1cf-6bcc1142942mr6830383a12.38.1796684334319; Mon, 07 Dec 2026
 14:58:54 -0800 (PST)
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
 <20261207213003.GF1010416@google.com>
In-Reply-To: <20261207213003.GF1010416@google.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 7 Dec 2026 23:58:42 +0100
X-Gm-Features: Aa3M54oANVqKwkJCPLy1rTUUK1Zn1a76EnfhQKuevBh3L_Rik8WHgOTuqjOSVwQ
Message-ID: <CAOQ4uxhUFZXKFn+OY6m__D9_dMxpW3Wn25Zh3Anp_4673ar0fw@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
To: Eric Biggers <ebiggers@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, "Theodore Y . Ts'o" <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
	Jan Kara <jack@suse.cz>, Alexander Aring <alex.aring@gmail.com>, 
	"Darrick J . Wong" <djwong@kernel.org>, Andrey Albershteyn <aalbersh@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:30=E2=80=AFPM Eric Biggers <ebiggers@kernel.org> =
wrote:
>
> On Sun, Nov 29, 2026 at 03:42:31AM +0100, koraynilay wrote:
> > Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> > _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Do we really need yet another way to request the same information?

It is not really "another" way, it's more like a different API revision.

We created the fileattr vfs api and later the syscalls for standardization =
of
features that different file systems used in various different ways.
This is one more step in that journey and it came from a need that
could not be catered with the existing API.

Thanks,
Amir.
