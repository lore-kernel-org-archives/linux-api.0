Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463909;
	b=YQqoh1/OHJsGjw0axKVxqiGFdyHuid9gmRJ9pyb+yer8D7tZ9f5okUzk8ax1w+IJkHJS
	 O59dLnN0/9m/4+DujPm36NNfjRXTdg2x6dqK/8yek3J2c/NoAoPtqUUbT6p29M3c0g7H0
	 YIINduKS46V0dxFqJR6iI9x2AeXFNkAQb76vuIaqs8/UCMajNbalCs6fuqXW9t7u17kyM
	 kgaTCXTUj9L3/JqjWMr6jjUvcADKQCNMgpFAcCFfdLeedBr86a7gmsmT6XN9RwMUAcjIq
	 BeWK7DNMdaoTdnHD8J2Z6sWXUr+I5NXuMnTUeL5QxQm2hLJpjtm1evqcmdKuQV0bmjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463909;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=zYHSYNiZvpPHdDQSLrTb0t5tr5eB036d8eNEospeIe8=;
	b=hVhxh5yanF+eE5kQCclwVH67Ogskahx+0hMvbbDeSP5/HetLz42M1kDbbr8f703EII2m
	 gRKK9cDkuFBYJXrZN5ilNqvh/y5/2pfHJKI1QjVZAezWH9Nn2rnvmwflDLI5TshuDXXFA
	 SOtrzpEHJP49Hype+ZBekq6aeCkPP1YbWQ0QULmSWVT+hHhr+ECmnktWudz8pYMFnQ88P
	 ilA2asQxNTqlx4hwmP/rM/YkB8VLSAJboNoBixmWtLDg3nqXKh8zV27G/t6rqu7SJju7l
	 WPHnKjubbWDj22/fg6eQwm/1VbLM/hbflBdo77e9vE2+yWT2UlxzYSxEDRKzrNatPig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=AWKla+aw;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA96606A31D;
	Wed, 16 Dec 2026 23:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=AWKla+aw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=zYHSYNiZvpPHdDQSLrTb0t5tr5eB036d8eNEospeIe8=; b=AWKla+awKtDF2V1TigDGM1Tkz9
	ztJp+3UT5h6Ru8YXC73Wxrqo4lNnUux97h6L3vG+I9OZ8/EpxqMIN687hy+KBn+QVCnvgbWxq9u81
	hcWy4haXecAHAXVI8JhB6epavoRCMlEdkv6BCrd6olVj6F9Rro5f8E20xLQtttsyrFRISOGCouRv4
	ZZpnEePlAvihwt2j7CQjYk15Y4PQNtz9wAA+bKKBDZBC5qijBl4CVgMlmPiuO4W+VdArg2RSVZtqH
	gyTvNZR53yqcvmolS4lwntRlm0LM5KxPg8AWRHkqIJ3Am9MmcblzwezcfPv/wbnay6YsOepLQwd/d
	lLL+m+jg==;
Received: from willy by casper.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdyT9-0000000CDp8-2q1H;
	Wed, 16 Dec 2026 23:31:35 +0000
Date: Wed, 16 Dec 2026 23:31:35 +0000
From: Matthew Wilcox <willy@infradead.org>
To: Josef Bacik <josef@bacik.io>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>,
	Andy Lutomirski <luto@kernel.org>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Colin Walters <walters@verbum.org>,
	Paul Moore <paul@paul-moore.com>, Serge Hallyn <sergeh@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Eric Dumazet <eric.dumazet@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@gmail.com>, linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
	keyrings@vger.kernel.org, netdev@vger.kernel.org,
	io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v2 00/15] fs: add seals to open files
Message-ID: <ayMfV-aASdqJgqus@casper.infradead.org>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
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
In-Reply-To: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>

On Wed, Dec 16, 2026 at 03:20:22PM -0500, Josef Bacik wrote:
> struct file grows from 176 to 184 bytes.  That's still three cache lines, and
> a bit in f_mode says if there are any seals, so nobody has to read the third
> one for files that don't have them.

FWIW, that costs us 5% extra memory for files:

4096 / 176
23.27272727272727272727
4096 / 184
22.26086956521739130434

so we go from 23 objects per 4KiB page to 22 objects.  That may be a
price worth paying; I just want to make it explicit what the cost is.
