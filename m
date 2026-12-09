Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841184;
	b=SPazIbiL0Zw0msyC/CHUV7cDL6KEQf639V7EogjsYLRYAF2j6i881vocKLpPvWL3p/oU
	 Mz7z04k6/JwQ+p9yHDqVZcwALzBqFBbDKSzalCc7tP8ZWk2j5QfQDf1T1NSAqPOGdayxc
	 HIJrcVikouigpv+6p48AZp6sIVAf5Uaz2a/bq7LUwHSk+QDZXI79nvIagEN1tPWT7dMnp
	 zAap3eqy2ZX9+jcPZkM1WZcXLBztkaPBeA02X6OO/H4I3I6eJAveltI7dm38MEaSuTE/u
	 nOQe4sPi101K1qDQcqvgn9a7eStggFGBZ8eUt30wivZr0OIqoZI0tVJo2+9WAwHAJzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841184;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LXUmz3FzUBiR/ChxiShPO0Lbj4Xw1y2rfX+0C84jwQs=;
	b=c3d2YwIQ/f7BYF9Q7vD4su4wmB3SFSvWfT0ALWTyxs+K10QDy6qi+RLIJReJESziMAbI
	 uzkDxgegaotcMhfgG2Tk0iWJKbG5U/MbwIz3F5eW7qxfQCwaQijmDQGyBUcfCjL0BPL0i
	 Tfw51H5O1Dt6BsCJkWVE9X8FLrrwTdGp9fCo6LDzYoQrGhYBF9AUZMe1034Okco5MQQkA
	 UOBSx8DXYleHufz7xwWsQBxo1MYYHlZcPuxELMOvGiIq8YaSXIDfFpahDg4x5z+2mU3A7
	 U+ALlpz61SBp1fUMftuXI+/M+Dtdc90Q5y5OmoIT4f2BiLKKf6jshv4s9ylxUxaQEfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kC9M1VxM;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB95606A681;
	Wed,  9 Dec 2026 18:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB95606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kC9M1VxM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=LXUmz3FzUBiR/ChxiShPO0Lbj4Xw1y2rfX+0C84jwQs=; b=kC9M1VxM3xtkKKv6oMOxJNbd3h
	5eMcv2bdhr4458WFbLPCCNxMmis6TvvZXLBn7DBCfKrRiXCKROaS1R7l5NdZ+5NiQfg+i+Kp0gJb6
	njnOtXJUr1Qq26JRPxjuzioiLivEVcFLtao+IvZ8adX2/tNWZlEShazhLIKJf/duTvzSrCXyrHNyu
	8drpkBXAz+XPhkzTNROmpmbqOTUV16K5Dg6tA04AIt9rZGT3iUAZjWxiLqI9vpzueV6rABlnuRuab
	kSKmp5nIjggoPxEebYkrrC8uAVoztlT632VoNVhXGm/+jYP8663g5YcnSxR8JjbyxwVVB8GCuC5Cz
	qdH0SjPg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMTN-0000000CyKA-1Ohv;
	Wed, 09 Dec 2026 18:33:01 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Hirotaka Yamagata <hiro@pisnp.net>
Cc: ljs@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	linux-api@vger.kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	arnd@arndb.de,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeel.butt@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	cgroups@vger.kernel.org,
	jstultz@google.com,
	minchan@kernel.org,
	raging@google.com,
	ishitatsuyuki@google.com,
	"Liam R. Howlett (Google)" <liam@infradead.org>
Subject: [RFC PATCH 3/5] docs/proc: say what MADV_UNFREE does to LazyFree in smaps
Date: Wed,  9 Dec 2026 13:32:26 -0500
Message-ID: <20261209183228.1312235-4-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209183228.1312235-1-liam@infradead.org>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Memory taken back with MADV_UNFREE is no longer counted in LazyFree, the
same as memory that was written to again.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 Documentation/filesystems/proc.rst | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index 8696359b06498..b2857f88a7e40 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -537,7 +537,9 @@ are not included, only actual KSM pages.
 
 "LazyFree" shows the amount of memory which is marked by madvise(MADV_FREE).
 The memory isn't freed immediately with madvise(). It's freed in memory
-pressure if the memory is clean. Please note that the printed value might
+pressure if the memory is clean. Memory that was written to again, or taken
+back with madvise(MADV_UNFREE), is no longer counted: it will not be freed.
+Please note that the printed value might
 be lower than the real value due to optimizations used in the current
 implementation. If this is not desirable please file a bug report.
 
-- 
2.47.3

