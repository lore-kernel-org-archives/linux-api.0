Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251487;
	b=lYlTNA1AHmkJxY/B3j5DypisqFek48UMKY+sTpfD+iop8ifYYycPrdU3toTg8jdoIdCb
	 uzBXrdiBOEYeimTza6owUKv+Od36Y0vZsFZ/rRWjZTkSAMYlikB/wJ+cdnV0JkQvv99IK
	 37SMj+DZHtlrHakgTFjuOXX6A+EHmPa0H7V9lIhwvlJp3UiKwYvI8iif5I5Xqq3FwTqLk
	 w3qz1NQ/qmBnm4u6t2H+kQaupgBYHGdDquHchmfydqfkdaX4ehC+eD/RaT9iwMluJXuZs
	 eu34R5CWr1qNkKHbbFkVNp4e8NDhLZLwrwwf0BMyOud/LkXylNBiofUOKyfNnvLdEvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=+lVR0ONyu31aQMu0oyxe1KdWsCnTwLbjpkYZ3hXrA58=;
	b=J3myhLdsXqP1TNRHue8DT1wsuouyaWR2eqt9dxKjjOAkCFHpvoC6tTJP2bzu6SrF/hP9
	 LNnq7X0nBIF4DF3xrfLRXjLPT7HZPo/PuwLi2eaeFkpPkUDJgPvBq6cDexKXwtTnemlY1
	 zGkLKubU+Znx9NLx0RLkSSOxRauLlcvBXk2L4UnDABlYqoAVWaQlR2/3jcAERDIigMFOs
	 YKNxcvu+AENEMxrbQy1kWL0uiNXpvAniZa0uUpTY4aUCsNv3p/xeola8L5KHNEqyymVy6
	 z/XwVnFcaGcTQ5BbpNWGLNRyGXJYL3qd7Zf75kNU9w80vKaOV60I5i7IVONmzJosBYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jXmxMhXX;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D40A606A680
	for <linux-api@vger.kernel.org>; Wed,  2 Dec 2026 22:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D40A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jXmxMhXX
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67db8985419so4032682d50.1
        for <linux-api@vger.kernel.org>; Wed, 02 Dec 2026 14:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796251487; x=1796856287; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+lVR0ONyu31aQMu0oyxe1KdWsCnTwLbjpkYZ3hXrA58=;
        b=jXmxMhXXetw8Ir5TAkiTXm54LoMKIdQma+uYMhtiGcyZ//DZdG+u6fDAlI2YN3S6Pu
         1GCo7/8Fs+5bdU0cHrzKH+tmVb77CVt8JvNyV+rN3O32zCFtYBp2/lz2CI5vEZMO3srI
         M45HoCuvdRbimOJ5NJCRsOVci2nndU37JPbZw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251487; x=1796856287;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+lVR0ONyu31aQMu0oyxe1KdWsCnTwLbjpkYZ3hXrA58=;
        b=wfDNFP/j8zBmBjjNYyCazLbVs8R8JIS2aWVBc4oSbjpK1g3Aau3D9gAIfgC5MA1rI4
         U3KxC/ySQUqkIkk1z0NmHcXA5R6HLrOo97T3dKpxO8Zc5B6XXUUZqz3gIxx6xDWAXfWU
         IX6deXnxa2ab2QanzdvxogubkbBqHA2uHzquy7Tzua+SFWu6LwQLrovh/Qhqdz2ICUxx
         lXzgp65NIeKWjZq5126oFl1B5p4lTHB/EAWHXq2oxqnAcO4vlrveVdL009YSqjcarMe+
         FpQsmO2bOaWTpJ8RKmwzgiY7rmuJxjrtnf7/JxlrH1ekJtpGlylPrXqAG83xfoj3gY+3
         HDaw==
X-Forwarded-Encrypted: i=1; AL+hErEo6gmjbl2xU1JScFuLCfNNr3ZtYD2oIYr14ZuDJZplqpmmv6pQ2d1WLWReZQ9DfQn/SW8FzKJQbJg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FdDdfKQLtQ+1Y8tz4wOjToDlktL8FW27cVBUOKEHQ5r85KSpZ
	4Iw+z+OFLFOODe4PpA4nB62Iu5Crqn6v1Hu5J7eojmOWFON85c0f6r4+eWTyqgyYJYY=
X-Gm-Gg: AZFdTZejOcBqTcuUZi7ifE/jWbYseZeiNs73sRrqKudVi0+aQZEuli384+12aNXQCJW
	a0U8D+I0ftaFlOZXz/oEX9E4Zzi4ZpGrxWEpjxqrV2XCSxa0taHmHxfIM0TqF1K921rsxQB/QsG
	fOeroePaWl0R7ZwGz4XfpytbVRhPZ7baqa1g0xkRVcNsP3wgKDkOpa4DZZlpW3sQBTW6RrTODzu
	0dLmBxpfTgCzLB4m96ZbKTrh2b+aSRK1sN5VZjB6ZwEoTQ0BkXW9yJbVrWqAt68GBHR5b3rkuYJ
	OAk5HY+TibPCXetsRCpTtYFDvN1NqvsGzL+9solXmf/jU5uHDUKok4vi7Zo+/CCSafpMEp6Sl66
	ci3izDxjIAMqx8rzFNFpOqxbXYpHlk8dqSyt42mxiLy82jZkfOZD+Qo68+24YhPp7MO7xnGotdI
	5RQmBHDmEbhg+2+PQmV/R/uibt+qs8pkIpIjtcnibCbeEjxbIZIjEbJykvA1g/gdh8ETVyaxcFj
	0w8OyQb5UqjwGRmCPmPHTuau9qLsq9VSSjkIQFRTmIhj+dXw70Cr5Xi9x8ULIwlrjIcHfWVFTtp
	nKiGPhuOrF6Cf7KZZvNqdyH3ywr2ZMm1Az/l+FHg7l5z4i+48Y+mtT6VJztSXs62YARU2ZDVdlV
	wygTLz5tSJa+Gr+XNjwDbgVxGjCfUsyrKWf2mOFamzHOeAyAgeSGpI09IBZFtXCq2ezbV+wPf2s
	6kzHRkv3AAxokdTLe9V54MBsV67CLC+MVwszBqiXw2D720KnsT68KExfN8fd8uNeNI0Kg5rt5ct
	tQRtv0TAKxttRsj2xn7urOuvH4sHa0gwq8JF9rtWYZK
X-Received: by 2002:a05:690e:1444:b0:67d:b0df:909b with SMTP id 956f58d0204a3-67df44101b2mr25748837d50.21.1796251486691;
        Wed, 02 Dec 2026 14:44:46 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df30e4407sm19228261d50.0.2026.12.02.14.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:44:46 -0800 (PST)
Date: Wed, 02 Dec 2026 14:44:43 -0800
From: Chris Down <chris@chrisdown.name>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, linux-kselftest@vger.kernel.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org
Subject: Re: [PATCH 2/2] selftests/liveupdate: Test ENOTTY for unknown ioctl
	numbers
In-Reply-To: <2vxzqzg0ufjh.fsf@kernel.org>
References: <cover.1796194107.git.chris@chrisdown.name>
	<77e3a5054b47829fd1ad103cef19fb57d93fd570.1796194107.git.chris@chrisdown.name>
	<2vxzqzg0ufjh.fsf@kernel.org>
Message-ID: <axCfW9x3EjBEqFqw@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Pratyush,

Pratyush Yadav writes:
>Why 0x3f and 0xff? I assume you use this because
>LIVEUPDATE_CMD_SESSION_BASE is 0x40, so you want to test for a command
>before and after the base. This makes sense for a session FD, but for
>/dev/liveupdate, LIVEUPDATE_CMD_BASE is 0x00, so both 0x3f and 0xff
>would test for the same condition, right?

Oh thank you, you're right. I'll fix that up for v2.

>Also, please give these numbers a name. Otherwise we will forget why
>these were used in the first place.

Will do :-)

Thanks!

Chris
