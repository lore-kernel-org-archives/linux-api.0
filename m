Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310000;
	b=KS5N8JTzAkG4ldun3nctpcFrfscASKK7ScErct9L/85bBNJPxgTUlXJkVq4760eF+Jpv
	 BfzApYa+XG+LtErskuhFnhilJvEZU7bucHxoK9Vcfurq9NIEbw4cCaicSycQPBETe3euB
	 7DQEVAO8pxt3lQlnp3GTsfwqx4IS5oxMUS+0pc7r6X5xb0e7ayAF4HMlrc/qXwg63mL2L
	 YlSeOvk7jJyXDmh57j3bWNUyr17FVCoP4wtF/ioeoXa9hr8cSjSh6JEKceCKVJmDXq2TR
	 p1hwMSdrHLh1ah85KShdHWC7+0wUFYLw99MGCSCbO/frooXYj2yI1EyCQGnI4aYscmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310000;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uJLpXP4g1HD8y96ll/4bEd3sFWSs7W8Saegx2qCqtQg=;
	b=tx75gIJotX4etrQo49FosUVQIh2mQHQQuXKyvuB/L83V/E89V9aig6FvmWNK5APL/exo
	 4egWfOfodH1Bpalz/F+qyrULJSBFxEpGo+EWEWzhgmgvXGC3f90+0M3YUTTuYgO6Iqrt6
	 yd3qAHmE5OZvRVtq9VQb6OetFvgLZmZborkrruj7QhB1CXED/T3oaWMIpNPb9MBQqkVyC
	 J5+ocYS7/CU5Uq2QpYzqZWeu8Jy0JQJ1bv8121itgICN1E/6qn5i2Lz8mBoKdheIlOKwF
	 TjKpl6uUkXrihsSqD+/y6OWJUpmEPCll5kb6KiJqqWnGcyvHCGIl4d4js2vh+cmC3dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnuCCd2K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6273E60A5BCA;
	Thu,  3 Dec 2026 15:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnuCCd2K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1A4A1F00933;
	Thu,  3 Dec 2026 14:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309999;
	bh=uJLpXP4g1HD8y96ll/4bEd3sFWSs7W8Saegx2qCqtQg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EnuCCd2KIADReLK8e6L50H1Ni9og/3xlK+TVVTqHQUNvfRXaBae9OMbO+yF87Nc3c
	 CHmYFB27PqsK4kMnBbriOXO0QWL7QYwKshziBb7n/kBEpOldpngBhKntTWerHI+vqS
	 gerf6rbJcBx1EAmdVOQn4rFzUM69s2wSwmPSD0odewJ+zVnIIhqlowY/7tQKNSBlW1
	 Nr5v0GUOZyRkjrLBoVOFO9HRezGfwrQjTR2RvpJ4dVdrTTB2Ieas5oVkUx8qOOhZvH
	 Y7FvD/qBlv/1eDqYeT1sZjs7T56kmIr48n1+Vsi6a/iBpBEtMhwuszSDGzhtCF5G81
	 +asWAAJEPVmiw==
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-kselftest@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org,
	sashiko-bot@kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH v2 0/2] liveupdate: Return -ENOTTY for unknown ioctl numbers
Date: Thu,  3 Dec 2026 16:59:52 +0200
Message-ID: <179630987979.2072116.14430151660886493574.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796251200.git.chris@chrisdown.name>
References: <cover.1796251200.git.chris@chrisdown.name>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Wed, 02 Dec 2026 14:44:38 -0800, Chris Down wrote:
> luo_ioctl() and luo_session_ioctl() return -EINVAL for a command number
> outside their ops table, but ENOTTY for an in-table number whose full
> command does not match. That contradicts the errno contract in
> include/uapi/linux/liveupdate.h, and it means a program cannot tell an
> ioctl the kernel does not have from a known ioctl with a bad argument.
> It also makes isatty() on a LUO fd fail with EINVAL instead of ENOTTY.
> 
> [...]

Applied to liveupdate-7.5 branch of liveupdate/linux.git tree, thanks!

[1/2] liveupdate: Return -ENOTTY for unknown ioctl numbers
      commit: b36e33d8903d7ebcf5a5ab87c4a057eb6eec19df
[2/2] selftests/liveupdate: Test ENOTTY for unknown ioctl numbers
      commit: 6f8be8fa8e6f98d30949762d4e73cedad280dbdb

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.

