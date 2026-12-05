Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506985;
	b=DzuYqmNgSaI2/gsU4FtNgXqi6lMTmssVNPclTojqKjC2/yVlDKpavpxkkXwtsm9K6rJk
	 DanLtaIG1nkFdxukm4YLYIP1JcJabQ5yTA48lwMbMR5/wAWHnm3lxA/53I6OC5DLPGefB
	 RrgZHUVNRc4AMwAS/z9vSlJtRNWLOtP9U4kyJgxAoVYyC/Fx3E0Pv/z4E/4ROYJQ78EB/
	 Qdg44uYibB9zBlUK2+RbOa4Kc/rgl744lf7LAOEGrGxABITIH5wVvdXyq6xYZOd44j/ls
	 s3x1LkYv4pT7yMISVsbu6UrdmelLJjytBSpUgoIg/UjbpurBmPxjBgzqYIk2womQdQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
	b=f59+Zedtr3OsOZjjSIrO2dplVdKS+kKHW2TJ8qw27AwbJnq9JfTGByII/aDwJDMRnWsp
	 hGcv+7trdVLdLv0bILB9mirE1YRW+1V9IBwMuVDTOxXaT5E9wbqqSTT78x0BowzQCIV7I
	 H4hJddP+ULUrsYl5pfqFkfm4DSlztkPNtIWetI2secnSGi89l1cmguUNkaSCq78GfJNtc
	 ooIOYurcA7eZ9vawxvHpldRFwP5W37KtDPtlaCwYY/Sz1IjhV9/CFS1SmT4xirbNh129j
	 pTLTC12nH/mOSWRE5h6MkJmc9xZwBejdMIZOFt+pW9psecwwnMXFFgY6SHy0q0OFqTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhxyS431;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8240D606A322
	for <linux-api@vger.kernel.org>; Sat,  5 Dec 2026 21:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8240D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhxyS431
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2568216a12.2
        for <linux-api@vger.kernel.org>; Sat, 05 Dec 2026 13:43:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796506984; cv=none;
        d=google.com; s=arc-20260327;
        b=or0NtR8sS5p37HdzFVvJtUB+QGcjwCjq/mHCM+iO35hx4lpTtgKSWyBOLX2UGusIWL
         KqWf/F3Qfn29MfBlRFanz8dFuvh3E/WV//BlrOX+5vQIF8HECbqekkDjmxZXCbcz94yY
         BmtEoP161eezXLh/hi6TmpGkges3YSng0ezWKhbvOTD4PRMI1mvQFeo6jdJo5rwOfFrP
         PPWC1kOxQwYoqH/cff7ExfinkDJMyFT3dfVqPSaF7vNNozmagIT5ozpcoVAuJCVJmj1u
         mtT4AJvEIuLthzTa88dJcgiAAHATJCDXNWRfGd9TRSNYq0SlkmeIQ1GaQbl5GacqKs5U
         REFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        fh=7f4m3gUwHQbGYGxmxxpd0X5i/zS2PESHQHHbWOPzrcI=;
        b=mYdSdoWKL+dH0aERE8ja3+s8lL9b7LTICeDKljLUSWQs3G7fWGOoIvebMeifNgOfOr
         C1j45ze5v2gB4PNzjXAUbRHnFUHRzHRuUgi3kUm/5fcdAxJufLa/YMl7HW7BXqnXrWhM
         WvsEjG1JWU95pbxX6HuqlQccA8dGR5XgyryMGpsxuFw3YhQa6tbVIqDzA4HBdd1557yO
         NDwH5MfI16ICdvtQvP8t9ud60AOPg9TezwS0OrZbGY88BBjHVkRNpYXOHTdi+QHMPqAd
         Wzn40ZsV35RUtN/517GD/+vbJjUSD4vngl63esOGhWN3IpIi7QMmLXZVpwcQVsNejkm1
         0g5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506984; x=1797111784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        b=RhxyS431yrkt/VPjJ5sgrWdnOMziZQ9+4gF0qNzQ4oS74QVOc/p9t26Ub8ggoKC8Jj
         ihubZZS8B5r1ZINrKzAU2mT0623o/XF9xqsFxDVrm8mDz62rNJYgIvRb4/gl0o1JJXrB
         3hNI7dO/ByPAxJJPv8+agt2GnBl4tQ99wyMl7kwbw+ZAUkmLQDhPokKqBfiELR3khz9x
         cRney5jSgesMAfWdjgFu90x6okJWYTfIpr3Eh+iSXwoDZYV00aaGA712zQ9t8PXgomhM
         swIS5MxcB57CHD9MmGBnEQFYomvQSzyT9PZ2dpHAQ9yfpFJOT9jVQIRb/7azyWjvZ4ZJ
         /yRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506984; x=1797111784;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        b=tnKzV8Z8anbnpObCwCwyG4qDNs5OnX5LRt7ej2XuA9byWfnI5Mo5HJpmK81ZJj483g
         c619hEzN9Bqg46dXHwntG2n/dB5vePI3MXaIyGfCzFUke13bI27tCeJFg7CGexEXb+YQ
         BGJU8npPHw4XsQD7/R72MVUs8iatD/Txtt/BDH78oTFr9rEDwEhCOp5Vo8wJ88QEcIj0
         m4VwQAt7h1BPoxOnjuZo5deBc1NIawpmqCdhT4o5IelMWjFGFb4RW2lm2mbZfa+SlXX+
         DrJ24i8FsAQxKR5cQG6n/BOxakTmIYRKXOCi8ePKwoiDoipMS6Cv9dGPB2umHmx2AKVI
         azWg==
X-Forwarded-Encrypted: i=1; AL+hErGtbkfBY3LkZuIYW98yVV/zLEofA7L/1gD3S49agmGWxpUfGFatAnJkk67GtnZQchYciR5gKLTYC7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT8YnXjFMGdxAodpG5LVvQEzNZ0rU/RGb8RvqRieWoXHxwf7lm
	WIBcVnIlDj+fWwavCsztyCkKKyNrzur/CWk5nr++VZiz2AQ+m5JrI6w97RHczvDO4Cb2wf0c4ac
	xd03xqJPYhuJeHE9ZANuAAKxVAg7B9YA=
X-Gm-Gg: AZFdTZc3R7i38ZG5hSvqrn8Gl8OveR/QCG2jnYRgcKhpudACugDKGFxYvC047SIHVB0
	adShR/52zK8wC7PPzhJ8CyuZRX64Eo/3EPveY3dES7oszL62kCAmCFs/6O6bEojPEXIAJ6jzPZF
	FMOW2kD2vNcfCwFX+ZURoExsZTTjAmuMt5vmYDPQfUa0L+a2da61iKZmNjh8/UcqZkJUox2oJ1N
	BOFNhodtX+vITH28i+9Sokcl78jkyjkJKbW9Xe9bLjAk2wrdEI53OGwzYSwluXB40Elw8SgTfaz
	UJd/6N97Xx0Yu2/LWl6mU0zoW/s7/DtVYp9ps33p3AYQPrh5oonXRUjj0ghwAWfG1rS1VcThxTD
	/JwSPv/3JhPEPME+NYMXBUUQdQiJYS9RS7gDRmYsd0MyzRxKRTMKGUIhXaXCNWikrfI25sw==
X-Received: by 2002:a05:6402:4517:b0:6bb:64cc:b96e with SMTP id
 4fb4d7f45d1cf-6bcc1d0acf6mr3938335a12.7.1796506983647; Sat, 05 Dec 2026
 13:43:03 -0800 (PST)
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
In-Reply-To: <20261205142411.164484-9-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 22:42:51 +0100
X-Gm-Features: Aa3M54r9SCAbIN57tojYKCUZjFcHZbMDDA--p68PAs-JgJYlOcZUxSHBJ103-JU
Message-ID: <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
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

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add transitional get_only_masks selector in file_kattr for filesystems
> that want to advertise their read-only mask on GET but don't want to
> receive masked requests on SET.
>
> Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
> underlying filesystem returns masks on GET, otherwise ovl_set_protattr()
> treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>
> Amir, is this commit message correct?
> This is what I understood, but I'm not 100% sure.
>
> I wanted to mention the actual bugs fixed, but since I haven't
> understood them that much I didn't want to just leave the robot's
> explanation in the commit message :D
>

It's ok that you framed it as an API patch which ovl uses, but in fact
there are no other users in-tree at the moment, only a future one,
so we can frame this the other way around, as a property added to
solve an ovl problem:

ovl: do not accept masked fileattr set requests

ovl_fileattr_get() reports the real inode's masks as its own.
When the upper filesystem supports masks, the VFS would send
overlayfs masked set requests, where fa->flags only contains the
flags selected by fsx_xflags_rw_mask.

ovl_set_protattr() treats fa->flags as the full set of flags,
so for example chattr +d on an append-only file would clear the
append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
not catch this because the request does not select APPEND.

Add a transitional get_only_masks selector, and set it in
ovl_fileattr_get(), so the VFS converts masked set requests to
unmasked set requests before calling ovl_fileattr_set().

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
