Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158120;
	b=ybCYdEUWDUqR7uhMGaVtQFildlbPbW1g3W796bA4wBaSs0QBU2P/l+UZGigVRRkHtyBP
	 FRR700+Ud9ILNSZm71awC8nqfxvHHAghZvrmH4OEbu3uFXh2uEX0aAehvVjGkI7U54OXy
	 CKvuyLaK4VoE5Cb5S4HHxr2Cqk3ThYBSwCDmOAYh/P8eBinR9h8CEGn8nKEQ63Svj5KbI
	 8zYTHF/a6R/iXYK3dM+RVq66KH1iNKNl2JZrrjG95k0ekAIwPZPq5BqWEz01HTj4DVzBQ
	 EVVD6+LP9g4aRK27n8pYZ1gPhP9W8BtWD6EFfyjztLmv2l38zvJGVMukeMqNlJHLkeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158120;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ldqszqO+TOI1SF3gRBtmRVT8xjO6o5/BUM3aLk2I8jY=;
	b=wFih15PA+QXgSqW/4hFYR3cs+4gY1awp0qEHGt1H4K0jp6mJJ5g+4ldfa6JB2MlvsTj/
	 4LarnLiNeC4s0pl1g7mm/33tBN+GklQjx7vNhNDtzkSAXyTK9S2LfSDKIbhTjmewGLptt
	 ma6Y5136Fs2SJTun3nGtEomScPgCHCHqDL6eanYe9vf+KrymYtclYDW1NXxg7XV7r3Q+9
	 U5D/4TGxRIGz0nWR29LK24KwehLnQAMKwbhT6YxKaIiW4tNjfSkq78+rq6e+BBnsH7i1U
	 yLGom0SudnM/gkeoUPzOMndZnXYVxHQN1+moAi1EWqkY3eg/yTh2dddVgzYGgar4xnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="gG/0zI2j";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263AB606A31A;
	Tue,  1 Dec 2026 20:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 263AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gG/0zI2j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ld
	qszqO+TOI1SF3gRBtmRVT8xjO6o5/BUM3aLk2I8jY=; b=gG/0zI2j4xFDSLsZxg
	ArGXKwtptbijdoUqwWK7iZZs5g+Yb2PzSDcAmm+Z2Cp4jDLwjrYQJEf5iwKFFiXY
	hippChCV8r6tZnwLO0xd1zaMq8tYvq2aG1hfyeUl99TUrQsGvMJweovyz4cb69Mg
	x36Llt8k1soHC1pGMgkyUuffw=
Received: from ubuntu (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3P615Mg9rPtRxJQ--.11761S2;
	Wed, 02 Dec 2026 04:48:03 +0800 (CST)
From: Shaopei Zhu <shaopei_1012@163.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	exfat@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Matthew Wilcox <willy@infradead.org>
Subject: Re: [PATCH v13] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another
Date: Wed,  2 Dec 2026 04:47:46 +0800
Message-ID: <20261201204747.1008821-1-shaopei_1012@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAKYAXd_ZOpU+AZ=KuEFg+X+EBLtDVcs4jZ5AcjWFO0B3s5iCEA@mail.gmail.com>
References: <20261128135710.961256-1-shaopei_1012@163.com> <CAKYAXd_ZOpU+AZ=KuEFg+X+EBLtDVcs4jZ5AcjWFO0B3s5iCEA@mail.gmail.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgD3P615Mg9rPtRxJQ--.11761S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUO6wZDUUUU
X-CM-SenderInfo: pvkd01phlbiiirs6il2tof0z/xtbC6QRM2msPMoQ1LwAA3z

On Sun, Nov 29, 2026 at 11:10 AM Namjae Jeon <linkinjeon@kernel.org> wrote:
> > +       err = blkdev_issue_flush(sb->s_bdev);
> Please return the error without updating the source entry when
> blkdev_issue_flush() fails.

Hi Namjae,

Thanks.  You are right: if the flush fails, the destination entry may
not be on the medium, so the source must not be emptied.  v14 returns
the error there without updating the source entry.

Shaopei

