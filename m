Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514122;
	b=LDcw5eXMqsN+HICSs1vGFCzvtciU2ZhiFKwYwsmzSa134jTrEE2pJs/R7P988hhXGs3g
	 WeNq52C1zXt2jR18tNQnm90PEpRm+cu55aWf900tB9VyF2Pj4Par8RgYMGoA9XSvlXeFg
	 PsiYVI2cfMeWMR64eLWl7l9yb1keF/6IKkTCOhxrnXEHQeQf2868FBXmsfcVeqkGSmQhh
	 U3S2E21yCeUTWT/hswR5B5W3xZgG+f9/ww9dxdp9M/saxLNGQGuZY36aVuLDN0tN0YJu7
	 eK8fpnGGM1nVCrjV7UrnNWWMH5WbjFmvscciUjeaZc34F0a/vxMqpudgH5F3XUYqO0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514122;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VQyhAsLjuuIUFjYkzUSph1LNFBrrvp8SVNt+FXO2Ww4=;
	b=XyBlIgv8cSVs8jFrFhDBvomE3er51AQKaav1+C1qogNfEm/7MLv5ia1MkAw2ZB9QnVQM
	 GqtDK/emkK6AU6UAHX5km331+wEtDvY12bh7ubgcNTB2nffy8d3aaLqn3a44AwiaOMmNJ
	 JzAfw/y0NTN7JO1H0LvEWOiegvJvidO8+I4A/hkzz0Jr9EX99wiJ9rCZfWV81vAhE3N5f
	 Ii5mX2agCYIlrz/82WTShym/DxVzbC9NcImhQEd3VvNcoOuoBJD41fxCLbT1g4veIedRZ
	 RdpyIPWddmPtIOfwnWQlSK47Y/xffG3i6g+s5ClDiNqQmZGV7EaDhpkmvJ1FkJEOw0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5K9Gq6I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA45D606A31D;
	Thu, 17 Dec 2026 13:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5K9Gq6I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FBB91F00936;
	Thu, 17 Dec 2026 13:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514122;
	bh=VQyhAsLjuuIUFjYkzUSph1LNFBrrvp8SVNt+FXO2Ww4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P5K9Gq6IDxReBv9hFlxkeS9zB/An/vEb90NFx30HrDCYbAUKOorgKnC0f+FvuT2ZG
	 qW8eb5mBY9vt0lSTggHtMjk2et3ImZWyOmCttTCm0UI/Q/3cvnHejIKOA7LrKvq7Uw
	 HEe1uQrWcshlGbvvCAsDruYT/RTSbRicb3gp7xC0WeusE3cCdbiTazIMexcbKJU0+x
	 /NuaUP0+ARQL31KQ9/hCcPGA1UngKkSOA38Cy7e8vAa0OSTnAaF0ZgJ8j26h70ymFw
	 Yx35VX4baUhJa90yuFOYQfD3XXH+K1dCvuKxBwcVcdukZ8L/4N0p6f6xur67gkMCs8
	 uN8bsP2yERb0g==
Date: Thu, 17 Dec 2026 15:28:35 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pratyush Yadav <pratyush@kernel.org>, pasha.tatashin@soleen.com,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	linux-kselftest@vger.kernel.org, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH 0/2] liveupdate: Check the ioctl number before reading
 the user size
Message-ID: <ayPjg7YJobb-USVy@kernel.org>
References: <cover.1796710977.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1796710977.git.chris@chrisdown.name>

On Mon, Dec 07, 2026 at 10:23:26PM -0800, Chris Down wrote:
> luo_ioctl() and luo_session_ioctl() read the size field from the
> argument before they check that the command is one of theirs. So
> another driver's command whose number falls inside their ioctl table
> fails with EFAULT instead of ENOTTY when its argument is NULL, eg.
> TCGETS on /dev/liveupdate.
> 
> Patch 1 checks the command before calling get_user(), as fwctl already
> does. Patch 2 extends the unknown_ioctl_number selftest with these
> cases.
> 
> Chris Down (2):
>   liveupdate: Check the ioctl number before reading the user size
>   selftests/liveupdate: Test ENOTTY for foreign ioctls with a NULL
>     argument

I queued these for the next cycle, after the merge window they'll appear in
liveupdate-7.6
 
>  kernel/liveupdate/luo_core.c                    |  7 ++++---
>  kernel/liveupdate/luo_session.c                 |  7 ++++---
>  tools/testing/selftests/liveupdate/liveupdate.c | 17 ++++++++++++++++-
>  3 files changed, 24 insertions(+), 7 deletions(-)
> 
> 
> base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
> -- 
> 2.56.1
> 

-- 
Sincerely yours,
Mike.
