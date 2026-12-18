Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624618;
	b=EWMDQn6Muwsj5xlEfjpLsbRe4dFBN1Vup5oXTxnnMyttg423rr/qsgPfe1UTGUGJBFO+
	 g6i1HydJMZ1vYExBQR5HHuyCL1RyAvSNjTi+VYgYTnI138FUxBqs9uh1LDPUJZwUwaDHB
	 1a+BaOGAOJz/UquYAfBRJPzaWfACaQqzu7AcX7soZXlBbzw7Uxw/dbcoZ3grOYykVSNXm
	 uVvueKiz+Nivf2YJBw3c5PQ8vF/BENf0s+IyokxdbyQXYzak8G3oAYMd/Bm/YWgf8Nhjr
	 Yzd704VXrc+TdWLf8tmuaw6Cq/cdWCZ9hJKHbsRE7MZxKha88wyTjWdXu90f7yRaUeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624618;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3rUxyn3boZ8WUAQAGi0AmU/bHlsRuq4BPPkJmOrWPq4=;
	b=0YW2tzTxSiqC9Lix0xYaA/SdAsaZ2plbQOU9i8fTqtUXjfvunUPuUtp8C3vNV9yWFo2Z
	 P9sTjpjGDz/uhm01y52OYbFEcJxKh8DjPJF2xGYkwPGmsLZ+qWrmnMlEllnElBaJOa8sT
	 /vyiMPLlO7wMfTAqeKW1sDUJfIts4wN/Tiu50kYteOB70E+XdhkhdDAbMmelw6DXToAWV
	 0oCxSLIRu3revCrGsDAtqX/OvbY2Jb1iVtR1Uvrsh2ViIIAeOpGIyrlquKu9lTTCiO1oJ
	 44KTriDWA0kfzBSrGpd/mIKT18QwHNWfIFtf52lVhYU7aWaYEbD1yeNdG8HRhPO0f4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBTTAWDw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD15606A32D;
	Fri, 18 Dec 2026 20:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBTTAWDw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 290D41F000D9;
	Fri, 18 Dec 2026 20:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624618;
	bh=3rUxyn3boZ8WUAQAGi0AmU/bHlsRuq4BPPkJmOrWPq4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RBTTAWDwrIL9egOhFVRkhT3RhpaY4+xP5YZBU6yycDV0fObNzwOwfDtcs4Ap4Hsms
	 +UwSTkyhTtgs5ZMCm2cj8L+OThS9TWy2E6I1w/bStIh9SBBxd9u4s9/Ajv9qjdqQKv
	 hnF1O2fXQ5uXLgFpALLecHtdIsFgvqHBUeZ9jTSjCuy5qk5v1BotGQ86v2Nn8DvDmr
	 IE26dHaOCDIiYYBu2Td08nNE9B8TKvQzaQ5MA6QZG0+gr32neAnLbs/EbtnDZGdKc0
	 jN6l7N3fXtdlrr5LxVSD8erE0hwP0M/Y4G7in+mbTa3gFiaherHMTtXPYakNHhYVVM
	 mHRowBmfh1VIw==
Date: Fri, 18 Dec 2026 12:10:17 -0800
From: Kees Cook <kees@kernel.org>
To: Avi Weiss <thnkslprpt@gmail.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com,
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
	tommaso.cucinotta@gmail.com, linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org
Subject: Re: [PATCH] sched/deadline: Clamp negative runtime in sched_getattr
Message-ID: <1797493570.27241c90ee5e814b@kernel.org>
References: <20261103171013.2511027-2-thnkslprpt@gmail.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261103171013.2511027-2-thnkslprpt@gmail.com>

On Tue, Nov 03, 2026 at 07:10:14PM +0200, Avi Weiss wrote:
> Clamp negative runtime to zero when reporting the dynamic value.
> Keep the signed deadline accounting unchanged.

Yup, dl_se->runtime is an s64 that goes negative on an overrun, but
sched_runtime is a __u64, so user space should see zero here.

FWIW, this conflicts with Guopeng Zhang's fix for the locking in the same
function[1], which is still needed, too.

-Kees

[1] https://lore.kernel.org/all/20260718094847.1239114-1-guopeng.zhang@linux.dev/

-- 
Kees Cook
