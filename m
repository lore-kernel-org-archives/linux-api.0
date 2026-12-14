Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242467;
	b=l0ac/6915sSc5vE/uzvtppdPL7sX6eOl2jKt7mdzGhaPiZJc9Pz/G+I1pMX3r6iyKmOY
	 G8ZlQqVdwsUqV+xlyWUqyqPdMQTauoGpkF4yE0Jp0sKATt0/k84bC7TDBlxgkdqoLFqZQ
	 PkztkQpd/BtdSHf7MSJhU+DPqailhXS69pGOxFqDCrnkIkrQ8SuEGVHpxwAThdXFk+5br
	 q6XQNuZJ7/KPi3yosw4/SA3rWLXDrobg37WeSuxmgVZ/d0vT4htCEB5tWroc8nVRn3qYd
	 AGjdMCHZjzO9CfMt2QM6J3qTOH//8f0EhGGvSthyHvjvAjLNtUyLjcqjKlg6kYiEvGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242467;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=s5hgBwa2UVmuel5JzQzu7oIFmbaLvCCTb9Xt+inSbrY=;
	b=qN0wHZVwM7pMCnwmuNAanNPovsWIEPeedRKxTG4FIdL1tPDQGKro0SnYzRHYudu3gPSv
	 B3fd66kw992tQP2QHHYv6g1NEiQsg34UGBZnzoVsOf2gnJBubSt7cuqPJIkPV9Z6YrEDN
	 6JKGigWb0aEaLAVJGkLkUVP/cw9uWztkTd+AQhl5wsIzKDB6URSZxbyvz1+1JzF/rXfvV
	 c/V5MQ0TdWlBzph9ZjBk8NHWAuSEe5yZWrT2haNkjO+cDqOE9Motv1/c3nuUTVleFblSC
	 ZXkHq7ZOYt+dG3tOrJkFZPLF1Ltt6TkzcWmXjVKBxqvPwWSTvobReMPjIppRVBs1nbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItbNVUkA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090C6606A690;
	Mon, 14 Dec 2026 10:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItbNVUkA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE05B1F01564;
	Mon, 14 Dec 2026 10:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242466;
	bh=s5hgBwa2UVmuel5JzQzu7oIFmbaLvCCTb9Xt+inSbrY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ItbNVUkAWft/9/6UtCELS5Y7x98hGOuFh+1bDWQmBjoLhbw+hQazltwwupGU0a1ek
	 XJNhyRa0TdnjHvfPOcizxhr0Dyh0EcPTua23QqkyjZvso/vj/4dV9MmeWBQtYMTQyK
	 tyYGNGznWe+4lXT/Qjn6NacqH3Z3f0OgriM8r6ziO+lm8v3h9uL3teDxIaLjzovm4m
	 lVZm9w8c1Z0AJ+RdIV2C2ilD4mqcL3UI420wepuH+rgJlFefTAcbQD82u+aZlaqde0
	 qwhpynLpiumOa6GTDiB5u09rG/CUcwE4xFGle5KehA73Isy2YUfLAqxPeqLYgJHc7o
	 CVksbfFaXVYfQ==
From: Christian Brauner <brauner@kernel.org>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Oleg Nesterov <oleg@redhat.com>, linux-api@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261129014115.57332-1-ndokutovich@gmail.com>
References: <20261129014115.57332-1-ndokutovich@gmail.com>
Subject: Re: [PATCH] uapi/pidfd: correct the coredump signal and code
 comments
Message-Id: <20261214-einkalkulieren-unkenntlich-ersetzbar-e57ec0e77737@brauner>
Date: Mon, 14 Dec 2026 11:01:03 +0100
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
X-Mailer: b4 0.17-dev-79e7b

On Sun, 29 Nov 2026 04:41:15 +0300, Nikolai Dokutovich wrote:
> PIDFD_INFO_COREDUMP_SIGNAL and PIDFD_INFO_COREDUMP_CODE are documented
> as "always returned if PIDFD_INFO_COREDUMP is requested", but pidfs
> only raises them when a coredump has actually been recorded for the
> task.  Requesting PIDFD_INFO_COREDUMP for a live task returns
> PIDFD_INFO_COREDUMP and coredump_mask without the signal and code bits,
> because nothing was dumped:
> 
> [...]

Applied to the vfs-7.5.pidfd branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.pidfd branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.pidfd

[1/1] uapi/pidfd: correct the coredump signal and code comments
      https://git.kernel.org/vfs/vfs/c/343023dce0dd

