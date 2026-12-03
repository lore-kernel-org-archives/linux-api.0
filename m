Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321417;
	b=H2XRED7iWtZ4aXW6eLw1L8WMRYOyW93rqF8K+3O2vFX0pciNdTgdFpqAq8hM/dybxiWT
	 azdZgFcJBAwuHex7R1+4cdYaAgkyY40hklrBRHUmpsdSvS/suMQ7S1pQdc7MLVYqc3Yxl
	 zHheEvLcsdzMLTFuFW4DT9NyCA0KCJlJLvXZyFTHmMH/G8T3Dm48c+nW5fLAYkQwVqfWR
	 adZt8F5pX9UKg1mM3OC1m750Vtja3YMgN6FrwYw50QhD8Qs8lIiOMuPir2UyyjjIw2+jp
	 bYDBCE6HCSvK6U7WOs3Dg414F+d/EKZHYK7li6gJDqtEDhWnQ1IH+RsL7z0yOXyH8xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
	b=eHqovPBvDWxcY7mcs8y+5PUAtAaS5robL2Rk35SWDXzsu84xXoZpne75QGtzpcNAR/7U
	 LpOJ6Pqi5dhJAIUvdmADCdhQMGAokSWLAmWpRR5j1jRgnH1YpP3pTH95jgQagrrEkJ2C1
	 X7VYpsRzRKIwMmq+6f6fCbaAljBT2qhfNQ4RQSMCDJRie9Kxujmc2Ui75LM639uIPdncX
	 FR2tXyyXCzzymUnYFcMcb+nKZPCnb1vruz3qZtvrCpsIQT6YyrZg7MnJoUOQ3vG2Sphnq
	 wr/7xJLs4q7VYQMZLiMfcKnj2031nfZMgmSpO+mozYBUIrSwqReaO9H9KIY6HCY7WlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOCpkKQk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C197C606A32C
	for <linux-api@vger.kernel.org>; Thu,  3 Dec 2026 18:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C197C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOCpkKQk
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso51004a12.3
        for <linux-api@vger.kernel.org>; Thu, 03 Dec 2026 10:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321415; cv=none;
        d=google.com; s=arc-20260327;
        b=NXZxGARaBwXC1bH0Tfzxu9EvWXQ5NvCAlwZhggq+wNdz9P69IltQrfWmesB+IRidOd
         +8BtpRbTmIZrFdRKZyECrxFhpMvSe1u87SE5m4z5/w8eB/c4tdoLU8ux/RmEZMHO9liS
         IWcg0qHEKS11WFYahDNn4VVymMmMpT/xCFwKcQyyseac27w/FVK2FL4BepKOWmMeY3VM
         4tr/wsK7edP1dWjX1WzqBxv5kE/iwyHh676MB4gsQ00g79hlvsdHd7Hq1k0UcmmpYVV+
         ppUJzYhMD+Auc9sR8g10HvZ2x1n0kx1icwp4dgPOdMiOZXcuC84Mm+uHTQY1Vd/LOOTV
         IbOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        fh=iK9WDJBs/AoCK/zotYi/5Cu+t13eZRY/nTz8j/i1d/Q=;
        b=bzWaHjkT+M/IcO+3QO3NlMsJm6x8g9A9H2+mm2lvvXka52FD5MIuPDQezWwkg6v3rc
         PGvPrC55O3Jjmx5w48Yq3b/JxS+nGjgnbS79yH7iciczKDJL8APuwFX1TjHwWj+l3nAD
         4SAOk74SWwiIP1gwSk+X51KpeR1gdqMaHkwNfWj+4us1L/szAGMWF6QWNxtkI+lEd3Yp
         0epSyM6VN6ENgJAA+W24NSqTbcr6TW9pK8l/1VAod+d43r0OxCQ/RfSnkyjAX+BKNNWi
         kDy8VnLt/sTW40R8rQkcTb6Z7w9wALcqJgKl7eOuESzmA4GmB5j4Axvtn48nDUsTyJlc
         7VOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321415; x=1796926215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        b=vOCpkKQkj2e9H65CMmN5shnG6hX9vXLXnkjIZGIK08wtcg64PQVYQJuoTO207tcyu5
         SmMo+F7IC1wWSqqo3UeIqJnelvPFGz/WI3Mex/YQt15THMgvvW+2lUkfKVPfyfWWqEEa
         rL4gKGoYyEdJqtlzSuj3mShPwy0HR8GL7zaW//31Gbrwkg3/ebN0jqFEpUXs0bSr1NTF
         27VAPBXDH/tdu8rxXvowqnx4eIqySUiAT+M1NVP6exIMFkn3NxsryPeyV9TVeC+VRPy6
         l6tkVe7xvdg2rQEmfum6QhdSyt7KNYW7B9nOw1GxxR2b5aWq/9QSmblkZWHe8QfA+fCG
         Fv+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321415; x=1796926215;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        b=XPb00qXV4hSaRPgyBctqHygoJ4eRwU9dKya3So5cXVotdU4SH+x9azfqkt8AUrM1bT
         E8QFyoAV6Vv1EwnUHjNguSldn6QvIh2ECI6s8Swd33VTPO/I0+DYqwr3+8cbETgeh4Ul
         S1mbvhoFhU06gA+sYi/KC0pbUh+fqV0sbhbo/S+RLxDbDrvEzK/BOhCghz4V7mlVPOFD
         /LRpa4d568nAGoJ1vbIel3vLdtA6KA8JcMOJQ29XH8jwqURHt7iIblISN3vEbLziJ3Ly
         7cAWLWAd42hjDlQOecdCFFdhD6Xz7tbOZzjkkyoPz695H4zm6RAX3zvk9783SC2l76l+
         xz3Q==
X-Forwarded-Encrypted: i=1; AL+hErE3sQvexGVymUAWrzJg8LIlfASNRxdcf4KqEnnPKiuC8U6kg/X1gNksNuoylcDYrAeSUM/eU9TP5og=@vger.kernel.org
X-Gm-Message-State: APuU4Z88u3UisG/BnpBzClef9fdXUgt5rc7rObZAJd0Obuz5wnf7YIOU
	BsMfhJ2AOY9bvW3GMgSW1uaaCdr/eWyymwaO1H/JtWiEjf52cxcmngC2BzykrvMmJ8Y48x19ha1
	JQqGx6dJLsssCgNHX7rKjCeonoW9wSVs=
X-Gm-Gg: AZFdTZebjfQSX4+a7Sl3FdUAnTW2Mn/vpk3o6vYOl0vDqdR0+LQU2LJ7t1hlIFLCEj2
	HEZNzyOlSfY3sj0hmS2NGaklVkfNIw050VY3MngUAF9oUuGT3hqFLJYwKRgBKlH3nk9c63OCHa+
	HzycWWSPr8RZisZT6DGOyEyVdTFRGaqznVGBEWvgTBa9uSRyq1q5e68zOfiwjGyWXFb+fH/5yqt
	cMyzzqioXKObO5bUXUsaUA6KFenmRnIOnac2FK6Jbh/EQN5wGu8xktZgiC6YSeSHGuxsdyAdj03
	CG3xhdcdCoWcGZXSVqdQ9Yp/2XADyuwmWnHi4eOzMDeB1rmhiR+VuM+Ri/yCVpl+qiXCPwG7Ofl
	D/m7K6aWw3tfEC6t0c/l1xcfcYhE2ChjYeozPxefCYGc7CSyDbl50OVtFD1f+2Ss52+aQtw==
X-Received: by 2002:a05:6402:4028:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bb079203damr23500040a12.5.1796321415012; Thu, 03 Dec 2026
 10:10:15 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 19:10:03 +0100
X-Gm-Features: Aa3M54ozDn8vu2sXnJS7W6n20Qa7H0eQO_K_34X8igxOncSWvpJqSEHvkF-YoRM
Message-ID: <CAOQ4uxgdMOCuFKBjGv0_6CKwgjTmPpcrhTwBo0=OBMPVA6Gzmg@mail.gmail.com>
Subject: Re: [PATCH v4 0/7] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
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

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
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
> The series has been tested with custom xfstests [3] (generic/816-835,
> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> quotas and extent size hints), Btrfs, and F2FS.
> Note: these tests were written by gemini and not manually checked,
> before sending them upstream (if needed) I'll have to review/rewrite
> them manually.
>
> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> (generic/832-835 above) when using a masks filesystem, I haven't
> investigated them deeply yet since I would first need to understand a
> lot more how overlayfs works, but the robot's report is in [5].
> A few of them can be fixed with the robot-proposed simple diff at [10],
> but I haven't investigated much why it works (as I also don't really
> understand well how overlayfs works yet).

You can ask me ;)

These bugs are real. ovl_fileattr_get() reports the real layer's masks
as its own, so overlayfs gets masked set requests, but ovl_set_protattr()
treats fa->flags as the full set of flags. For example, chattr +d on an
append-only file would clear the append-only flag.

This robot fix [10] is correct: overlayfs does not support masks on set.
Please post it as an overlayfs patch in this series, before converting
ntfs of course.

Thanks,
Amir.
