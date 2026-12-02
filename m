Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201788;
	b=aJT0Jb5hq64YvjNhNso555gjyjKKcmZNhLgxV0xetESkmV2ivu9Z0cE8g+rxIDAZNo2h
	 3R2JMCG1FTVBpr57J5LWIczOlyfyC65WaypykRhOAo7E/PlTOTfmTXURwu9qw2levDfdn
	 48KDVfpBgyR5ztw4cahRdqXbLnyQFDKqsMch8x7nzKpfPbJreLIr8eGXPF4oE0BXrjPa3
	 l2U7zcxvxmZ/YbEmuQKxwofaCarmXNhU1U8xtcEnsk5FNDRSNRY15UZ6UpdxCJqlEWf8K
	 fwTektgJVLcGKvra3YAplqMbZ9xOC8XCbtJ5hUZZHU4n9AitANU0gcp00o4rtWooXsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201788;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=9IhtKu5icQWWNzf5cabh55dG3Pfap2StMXq/JXRcXEg=;
	b=tA/POXdtUQS8IjGpZAm5XQatdCarTCQqW+lNE1LevUTa/yK7GHQXha8Pq1m4tM2VOwPN
	 ZvVhUYcxEioPjJe0Xf888FvoYcGvdt6dclFP2ctnjgJipGpiG92owAe60386qP/vp/t5w
	 k5Y4lBbFFeXfgTOvyYVYp53kJL9SP8P6nzNPxOioQlWcMxzn848WS+N6Y2KVOkc4a0tG2
	 g0Y6DfqLM5R7tdldlwIwftYvdANsDyAgxB9mwwCDsWzAlLjY1FMP/aBQO1KhZ+ccsEHSO
	 XshxfLxUctIjbWFOjdthWYct/C/2jEg3pA75YeOQN4LBtK3L4K2K/suE2w1jEK0FRtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dejReVIH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21624606A31A;
	Wed,  2 Dec 2026 08:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dejReVIH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 500151F000C1;
	Wed,  2 Dec 2026 08:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201787;
	bh=9IhtKu5icQWWNzf5cabh55dG3Pfap2StMXq/JXRcXEg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dejReVIHVtYWLo4hEnwwppY2iqivZlscufsJ3AlLnkdvea+9S/EtVPUX5HU1GTO/0
	 CbcAxE2hXm8gHZkIO+vI3fwHjS5yqhjfx3z6nEtO1ez6I0vkS6mBFajccvBfx6AFbt
	 PNgABj1V2KPGpZ9dts6Nj+gf/WBoN7hsxy6cB1JFZIpKyGWeWYvlPoJqFYCcudsNfz
	 csfQrLoBQNEvZ+Onw8W2AM5xfU4bLEyZOVZl/dZnLVjZLgsEUU+kItu830bO7IcwkO
	 hPO5dNgDrjhudAdLfYABCjxhR1tDHMI3Zzh5f1mipDY7feNIUBYJslKiMBonlSeV32
	 L630NMTMitYRw==
From: Christian Brauner <brauner@kernel.org>
To: Kees Cook <kees@kernel.org>, Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
 Alexander Aring <alex.aring@gmail.com>, linux-api@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261129014101.57272-1-ndokutovich@gmail.com>
References: <20261129014101.57272-1-ndokutovich@gmail.com>
Subject: Re: [PATCH] uapi/fcntl: fix the syscall name in the
 AT_EXECVE_CHECK comment
Message-Id: <20261202-dates-pirat-erfuhren-71600de6b929@brauner>
Date: Wed, 02 Dec 2026 09:56:22 +0100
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-04696

On Sun, 29 Nov 2026 04:41:01 +0300, Nikolai Dokutovich wrote:
> The comment calls AT_EXECVE_CHECK a flag for execveat2(2), but no
> execveat2(2) system call exists.  The flag belongs to execveat(2): the
> commit that added it is titled "exec: Add a new AT_EXECVE_CHECK flag to
> execveat(2)" (a5874fde3c08), and fs/exec.c, security/ and samples/ all
> name execveat(2).
> 
> The header is installed for userspace, so a wrong name sends readers
> looking for a system call that is not there.
> 
> [...]

Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.misc

[1/1] uapi/fcntl: fix the syscall name in the AT_EXECVE_CHECK comment
      https://git.kernel.org/vfs/vfs/c/0609172e7839

