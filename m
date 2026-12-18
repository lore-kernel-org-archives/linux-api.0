Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592511;
	b=FZ44WuNGIw0dP+7AGeV6q4XV1uwNMCWOoaXIsdBH+kl4lqt2xY0qC0LppEcLhovqK037
	 AymPPF7LvRuRf+1xnSWbctp4qKtvfhU70Y1uo/UJ6FzIGgMBueLUeFvjOezyzBXxK5UKu
	 DPxUhWJXr2ywUE4F794W2B1J/IW1AObKYGErny90maUxufKvlOW9N8vQDfOqTvpt0MORh
	 JPmo13sl5MiB57m08IF7tj6MUbnW7IN73/7nYqPoClZPSSjcllBYqmFEnSuXXA95apS27
	 nYPio55kywtHyshVmzdCaMunWy4UnxpHhPpON9q6Rf3CVi2fab8h23+W0luDBkr2xhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592511;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qTI65jEhvUTNhT+oZffis0tQnDHtPI0cpaEkZmFIu/s=;
	b=dWpU9TMBQWfL2eff6GkZAGDRhL+ZGb6KJMLlsX2EKEKZKtotbKNS8CKfJn9yFQgi4nZc
	 nG0AevN+C2jU7FTMkniFowIJoSqH4usW31niU+4hTqVyakVeQKLtx8/dyfsDLHIE8mg6T
	 dhIRH5baN1SZT7JsOB5k6q3CEUPRfqDGfcRYpUW7UGRyZ3c4lI9Su2ogIdnajTfFztw+D
	 r7by2BBwx3ViNQJGJHcT9H4iPbWmOIxbHidpK2WlnphzqlYWTCoEvUMDm3PXudVJ7UbEr
	 UbbBzuy22IdZ7/yWpRKa3TjgJKFB+Tb6bamoHrHlXGDh+3UlMIt0keJpxO3JLt6+D4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5L5Z2no;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE962606A336;
	Fri, 18 Dec 2026 11:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5L5Z2no
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C66DB1F000D9;
	Fri, 18 Dec 2026 11:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797592510;
	bh=qTI65jEhvUTNhT+oZffis0tQnDHtPI0cpaEkZmFIu/s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S5L5Z2no3rJrRi9qU3qcs61vW1WCWdk2V0X37cx5ByRLQDQBd7pwu/y7VMm+/Gz5T
	 T65PdGXgmjKK6xPFJNd/xqffvT82zaRiIpokZL75rDq/IRuAH8VB1BW3IBGQvC3HkO
	 uf2KVdO9fqw/TscMFCg7hasfqe3ypp/l3CjVvWuW2KSPkeoRLcVgc7TcdZy8eUHXKL
	 8xdsQYo09fUv7rCK+KsJTbnqShu8RBnlKUN5WC53WYIc7+z8faJQQnE/yCOJihjQcs
	 SoyrNePGPGNFe8tj0iAlwpDqVlRpijSUh0RRhNVA4IuCYKpEvTRkmq/BD37oH/shs+
	 Pod+5y3suzhrA==
Date: Fri, 18 Dec 2026 12:15:06 +0100
From: Christian Brauner <brauner@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: Mateusz Guzik <mjguzik@gmail.com>, 
	Bradley Morgan <bradley.morgan@linux.dev>, linux-api@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, oleg@redhat.com
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
Message-ID: <20261218-zunahm-golfclub-plauschen-a44f939a5e30@brauner>
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk>
 <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
 <20261215-eiern-banken-stark-433308821f35@brauner>
 <g7juigdr42bkw26hlrybt3lu5tnz5zi2v4os2gv6epg3wqxhsv@pk3o6go2ziyf>
 <fdb86316-28a0-4be9-a92f-20b75eaad1d1@kernel.dk>
 <ead78f46-f868-4d1c-8f07-ec8060c3e400@kernel.dk>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ead78f46-f868-4d1c-8f07-ec8060c3e400@kernel.dk>

> This series has two parts. The first part removes tasklist_lock from
> the wait path. The second part lets io_uring reap many children at a
> time.

The whole prep-work around ptrace, exec, signal, exit, and pid should
please go out separately. I'd take that for v7.6 only.
