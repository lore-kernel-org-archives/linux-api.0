Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622211;
	b=BJXhH1RK6QBTD1Ik1ZqBgMaxfNqn848al/PTaivdHNouHVnJ16d2+xgkcw8dqZvpbEKc
	 07xtOn/oUSLZw/auUfBgjA9JyIAikJ1/4VmRonBg9L6KOWVmTp3jtl+8VshMYARq4j8Cq
	 tOMnS3hjO6ORDYodcwPXJnpEFk6MP6OZOGlqorfhVUMqqpeQOYSa/cjcx7fgyWUGBDjTX
	 X0DmVfDz9M4E7lUFJv+ZaxlnoBKL11Xh+u3duXApgoisDQkBUWxKoBfoSbk4SMpa0qdL7
	 3qhyot7zEYTFWUXxW6NmGIwnxLc6dOb9fsEiLX8BkLzv0zD08sx5dy1fRRWSJCnMTXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622211;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Pk42vJmApqgFSLCz9W03vsko1R1/xFRDOiwh3yzfbOY=;
	b=UC2L48eX94Ja6ySnjEOW8uIy7XCft0v/6Wp38f5kymvVRmtbkbDcPBl6JX2reub7rMIn
	 pse11VUO+1yOoMvHtK/W8vB6xmEJN06Z4TXXzlI1YEf4WCk8jDHmOF3tttO6srAThiSgL
	 ZksfQJdZfSFEl6dJxTKvHrL6h8qCICZFUOLIBRqcxn6Tu0hg+3xHD1b4ZhPzEefsCMVkm
	 OIJDh+WAfPsFrf9WiScHLIdE03nyt8LSPupMhw80fr1u9tElpHo70vHejSw9YjmE+8H31
	 zKC+QNcL0kE5juvsktug8F/EfzpgBdFdpURjFAcnb5kxLiBmj7zkjzHGlpCqOdnI7FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfqlakF5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 854AF606A687;
	Fri, 18 Dec 2026 19:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfqlakF5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24F2D1F000DB;
	Fri, 18 Dec 2026 19:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622211;
	bh=Pk42vJmApqgFSLCz9W03vsko1R1/xFRDOiwh3yzfbOY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UfqlakF58QuYVpsnODrXjsINEqTmTint07kYww9hOO2+IWqQmLWtJibgzyrjikpG+
	 pUmQl1oWlQx79fvtIUaVN+GCF1Y6s9UzXDkG7xvjDQimK4qGuwo8wQrwxpcTT2biNL
	 jbqpJfvL9q1o3g2UmbA69fMKPvXOY1wtJXR8Ar6qL/E5Ye6+9c7/ZWLO1W2GKxANIb
	 aPP3pNu70SCdRygcUSXuQrUVMznCKSFPZy+MIYyZ3El6OLoWkOS81pba0S0sJ9xQzn
	 UNvg8tb9ue56B+d+RxseDIfPAQRrbPsHwvUIKqmgAFvOiAQ/Ia3MNEd6jVz4TJ1h2s
	 PM/lPeKLoTY1g==
Date: Fri, 18 Dec 2026 11:30:10 -0800
From: Kees Cook <kees@kernel.org>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Chris Mason <mason@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Shuah Khan <shuah@kernel.org>, Gregory Price <gourry@gourry.net>,
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>,
	Florent Revest <revest@chromium.org>, linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-hardening@vger.kernel.org, linux-api@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] exec: don't honor PT_GNU_STACK PF_X under MDWE
Message-ID: <1797489672.5794b424a0e756ce@kernel.org>
References: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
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
In-Reply-To: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>

On Sat, Dec 05, 2026 at 10:55:45AM +0000, Hang Zhengyang wrote:
> Failing the exec is the other choice, and the one Kees Cook suggested
> for such programs on the RFC that led to MDWE [1]. I chose to drop
> VM_EXEC because the marking can be an accident [...]

That works for me. It's what mm is going to do for brk(), too, and it
only creates problems (i.e. SEGV) for a program that actually runs code
from its stack. I like it! :)

> Patch 1 leaves the arch default alone, so a program without
> PT_GNU_STACK can still get an executable stack where that is the
> default. [...] I can do the same for the stack.

Yes, please. Then MDWE means the same thing for every program.

It tests well here, under x86_64 QEMU: the two new exec_stack tests fail
on v7.4-rc7 and pass with patch 1.

-Kees

-- 
Kees Cook
