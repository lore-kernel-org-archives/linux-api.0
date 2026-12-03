Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296500;
	b=ctnGD30wD73XCF0JQTAJ45lZCrNou/s7VwuuL8YXxcs1VFSAsElgPc3YUCs15bZxQfid
	 zyNMQRh7fj3K5Nly8ST7t1X24eXMMNBELMh4dguckl69iizUbDKPUq1OmtSKk2TSNYy7J
	 0D5ua0p2RJj1MiIkl2YKruYs6we7hSdgJQTs6YZz2PSrnpCINIhWjVG+pzZthaEKbxf0o
	 jEa7N/wK3GWsTD13k7RqlrQ/2RTRVB1ULvQHkbAdN4QfX4QBZagAwikzxEuJ3jT50vbAd
	 B1MwKEPbS67J6So7KwT4LWNhJIF/J+vCqMVU0TAAtJ7t7qnpbUzRW+5JdcenFLfzhig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296500;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=P5p8TWlOx2pRRDZxitUKkfML4JTRj3JllQFnMG4X2qk=;
	b=kFrMrcR80r2GjBHUwY/cF5DlRSPDQi7sK07DSPZd2CXjfJcvJVgvVwLoA1kEF46gQ0u5
	 5s5ntRr8k0kxq9jpw6fNRyXOEhXkEH590sDvqj7xI1gNhzcuQFJc/aYAlOX9y2gjtcBb7
	 WYBRFkpR2TyclVEHzV/iNOO3lR6k+HBt8vtQXeVk1T4CQQLLDbAqQWGHs7YFvJUlI0+x9
	 qAaVCrKlGfycDTKdBwsE/aoN5GF2DfrAHFGsm55mQayFjEgOHAh7ZWeWVdCES4YxUqS5n
	 eaeB1rJhQaosWSrrPDOeHNZtiXy5MVJ/iRM6SxDj1fdnEsGKhe3RL0sBIgIO0bAZGDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLyTU5Eo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCAC606A32F;
	Thu,  3 Dec 2026 11:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLyTU5Eo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72C421F00893;
	Thu,  3 Dec 2026 11:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296500;
	bh=P5p8TWlOx2pRRDZxitUKkfML4JTRj3JllQFnMG4X2qk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=oLyTU5Eo7tgUjc2FuAAoae6KfD/aKk29YlxMZctqOAlA6Kp1Bv7dHN7aIsHX83GZS
	 0G/SxxaCk/WwOW1IsTF6j5V0vAhC5l4mb3ZYbEyx/TWGL7lLfu3n2uU0Qnt0YyjbaL
	 UmSxrM7uVQ6ynIhHFsasX3m6l9lcMOKcy739NZ3Tht6tyHT8tHosMfGh4bs4z37L6Z
	 iWex6MPIyIOvrDrM7fnRKRFEU1XFz6A/dGZllPV6bCL0Be/AXBla4TO5WnATEdaulg
	 76Ysmi3zn6e0icXa8ZwdD32yC9nOXfi+lcxNgcPzJtMDpJ4Y+LO51EMkgpLeHzc967
	 yJp8K7UPBWJdg==
From: Pratyush Yadav <pratyush@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,  Mike Rapoport
 <rppt@kernel.org>,  Pratyush Yadav <pratyush@kernel.org>,  Shuah Khan
 <shuah@kernel.org>,  Shuah Khan <skhan@linuxfoundation.org>,
  linux-kselftest@vger.kernel.org,  kexec@lists.infradead.org,
  linux-kernel@vger.kernel.org,  linux-api@vger.kernel.org,
  sashiko-bot@kernel.org,  kernel-team@meta.com
Subject: Re: [PATCH v2 2/2] selftests/liveupdate: Test ENOTTY for unknown
 ioctl numbers
In-Reply-To: <af0418a555337f9f016f8bf5d4853ad2e132396e.1796251200.git.chris@chrisdown.name>
	(Chris Down's message of "Wed, 02 Dec 2026 14:44:42 -0800")
References: <cover.1796251200.git.chris@chrisdown.name>
	<af0418a555337f9f016f8bf5d4853ad2e132396e.1796251200.git.chris@chrisdown.name>
Date: Thu, 03 Dec 2026 11:14:55 +0000
Message-ID: <2vxzv75aty34.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, Dec 02 2026, Chris Down wrote:

> Check that command numbers outside the ioctl tables of /dev/liveupdate
> and of a session fd fail with ENOTTY, not EINVAL.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Pratyush Yadav <pratyush@kernel.org>

[...]

-- 
Regards,
Pratyush Yadav
