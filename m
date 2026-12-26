Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798282862;
	b=3pXgfANwM0h0AlZHkxGc4DeHn3xj48oZhYg7Cgp0gG61d/owDR7NTJibRXwYkbDYNNDr
	 uDouU8Y6TnC1Va20bOy7Jp8aq/zlSGrHMygt/xZGoGvLYUwp6+FuehSNGV7dhClGgySLQ
	 HERqIZGxXmdZ5kZmcGgDgJ36UMkcEsUZPg0Rplf8oUZKcztgg57ytUB/+cKiKUT32efO7
	 KNUTCPZpJXvuflk36lcM55+nOQx2kVfK+HFAAd1JycKgpPaUN4DQJvgBFyuxCLnJ3bmw1
	 2LweBecmUddaA2M0dMHfyiUOb8fXE20KoBYRWkc3J9vY34ALNsOJbmjgYRjoFV+uE0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798282862;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QB9olw2G/ASL2iH8zXJXRIbyirKNXKEYETBNL7C3oks=;
	b=pwuj2q26Cx1QXUKPJliTRyrwZCbi5SCLlGrDIUGWVPLB0eKv/PlysktOTOGXVIM0YThB
	 GL7gAHS52hilFtdcCFsEUxNuywx/I+z2vZ1TVK9r3t4TcgIye179fC4yGTfWOJZKGWpwa
	 exqBWT6JveTX0x1usLLfQS7/fgPcB11qR8JxHtzC6QC/vrWF+Nulx6gBKsUapeNm9Z7Rm
	 N++RHnMJTpiBMziw1lzs4joaKInFXnyD1Q3dXpk5JAtnK6bUGeWC6ys94jPQ4Uf+cn78q
	 ISxkkWsSkVWPH05L5T8y62HCW5EY3WYG63PQuoNAuWUgDQXV8aVuN3MBbwZcNGpRQ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xxme5YSw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D12606A31A;
	Sat, 26 Dec 2026 11:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xxme5YSw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A4431F000D9;
	Sat, 26 Dec 2026 11:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798282862;
	bh=QB9olw2G/ASL2iH8zXJXRIbyirKNXKEYETBNL7C3oks=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xxme5YSw9P+h1RuSwI6PXgHubSKKTyyy42s0fLF6aqAtazHsubhL0pIeIVdJTeq4C
	 pTt779PSD87AoJO5LjSZzdtyUBrWZZKOGQqLTBO+vJN+AvbiYhFSN8/l7uoItQMow5
	 etAMWFVs7SLVetw3ZVRToLr89gZh35f/ETFGcThNdKsKqqIZA5tlmlfvWlkDOzbnbs
	 1TQ2oeEzX83bivjOlQDn27rxMF8QGw2JRJi/3FBH91FYOgvAxNyKCDI0PJYANEABNS
	 x5uT23QzH9l1BB+2JfRCVo3bjvp+dmgIRQ+sWU9qbTlXTJnvqWw5gUaOo28jb3TCnL
	 67j7h2Drbf7kg==
Date: Sat, 26 Dec 2026 13:00:54 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Omer Oz <farukozderim@gmail.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org,
	OmerOz007 <44067394+OmerOz007@users.noreply.github.com>,
	Jeff Layton <jlayton@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Alejandro Colomar <alx@kernel.org>, linux-mm@kvack.org,
	linux-api@vger.kernel.org, linux-man@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] fs: add RWF_WRITEBACK for early writeback without
 eviction
Message-ID: <ay-eZlNdTFC2csHw@kernel.org>
References: <20261226023008.542985-1-farukozderim@gmail.com>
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
In-Reply-To: <20261226023008.542985-1-farukozderim@gmail.com>

Hi Omer,

On Fri, Dec 25, 2026 at 06:29:49PM -0800, Omer Oz wrote:
> From: OmerOz007 <44067394+OmerOz007@users.noreply.github.com>

Please read Documentation/process/submitting-patches.rst before sending
anything else.

-- 
Sincerely yours,
Mike.
