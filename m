Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841195;
	b=tzR6eG005wDddRq0Df8FWEKi1UOOilmdAQ1gXyka5zbPmOOguylA+f5GfEgXeg3SFM0f
	 80wb+DYTXBEwHNVt9r3yJ0AgYSq8I/9WWKSq10sPay9L/vDMjRp4op7WOTmib7HGRhFwm
	 SWNjNb1YI7YMWtHNS4vp54xT4t6VR1GO1HS8YD/e8LpkAJksSWgSxs23dPqAW+8y8lwS5
	 Hhc0RtyQ7qglzbQ4xO0Sc0puTgUGNlDuGKa1QzP258ABWg72mUXwQVQdRaSfiTH4aMFkW
	 eTzgzu6nPLLX0VfpyZNZBAtPQyCkP2cUFfxlYcm7mCjf8bG64sJBR7IQpfAHOZyZBrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841195;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SAr+5tuJh7U/rn2jFaY8lagHBvGGuaqTWR+DPAAUGUU=;
	b=Ul9eA9gsusKjGNfx6THLOF1ItAuJhG00VKmuSGbQShgHvAnU4HJ9MOO5yRNkNcBHxlgU
	 T/scENbF8eIPuFwyhDDwD0LPoimPx0+HLHSLW6xvunrzNfg8VXurtdJwAJtlHmIbvGUev
	 vEjQJaFEqLyWXSjzfK0k7DJZsHoV9MDkAGHkUgPaTcAnUpbdbN9c8Io+yhv+2qoU9oNbA
	 IFMNBKRB1Fo8dLpeZZGc4qP3RCMsIPaY2QP4xyDZfKOATxSs8gNxYZA6AE4VC2VFJ/ii2
	 hTQEY8XSA6dr27ZI9vHoe/aNYV1JH64v0LiC8oMHilLdULJWVst3UGKMBtrIuBCtQUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2w1YH0fW;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE29606A6AD;
	Wed,  9 Dec 2026 18:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE29606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2w1YH0fW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=SAr+5tuJh7U/rn2jFaY8lagHBvGGuaqTWR+DPAAUGUU=; b=2w1YH0fWwC770ZSv0R5Kr+o90x
	lEvuYY2d+FD2n7zTDW1DbMx/GZ0pnkCmmutREunT76kTHqh/px1SmvrkGxHHRvBTn4CZzqZb6UrnL
	LnlAscl9NxB+XX1sVgYKZ5uPlPsP7NQyI5y/HLhinsYxfz/kYmOGiXYaVCPHGduhWDyCx2RBBXI/t
	GOrhQTrLF5ze22OHhcMyRQfJtcTGl7qTWvEH+FSZZ9k6ynOhmV3XBcIZ1yUC9kUYubOuUvmqRGXHq
	NjgyH6fMxicG9yn0H+xyssCGUTbHp8wxai04CpVdLa+suafSddO23E8dTs6026JL2PeVRnmmkQN2T
	ASWzp5ug==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMTX-0000000CyNo-0cVs;
	Wed, 09 Dec 2026 18:33:11 +0000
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
Subject: [RFC PATCH 5/5] mm/madvise: skip the folio lock for exclusive folios in MADV_FREE
Date: Wed,  9 Dec 2026 13:32:28 -0500
Message-ID: <20261209183228.1312235-6-liam@infradead.org>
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

MADV_FREE takes the folio lock to clear the dirty flag.  Skip the lock
when the folio is exclusive, not in the swap cache and fully mapped
under the page table lock that is held.  Check the swap cache again
after clearing the flag since reclaim may be adding the folio.

MADV_FREE + MADV_UNFREE on 16M of 4K pages takes 61us instead of 99us.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 mm/madvise.c | 44 +++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 43 insertions(+), 1 deletion(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index 0940f28db71e1..b8b90c97434b9 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -661,12 +661,54 @@ static long madvise_pageout(struct madvise_behavior *madv_behavior)
 	return 0;
 }
 
+/*
+ * madvise_free_clear_dirty_nolock() - Clear the dirty flag of an exclusive
+ * anonymous folio without the folio lock.
+ * @folio: The folio
+ * @nr_mappings: The number of mappings of the folio under the page table lock
+ *
+ * The page table lock covering every mapping of the folio must be held.
+ * Reclaim may add the folio to the swap cache and then mark it dirty, so check
+ * the swap cache again after clearing the flag.
+ *
+ * Return: true if the flag was cleared, false if the folio lock is needed.
+ */
+static bool madvise_free_clear_dirty_nolock(struct folio *folio,
+		int nr_mappings)
+{
+	struct page *page = folio_page(folio, 0);
+	int i;
+
+	if (!folio_test_anon(folio) || folio_test_swapcache(folio))
+		return false;
+
+	/* KSM and forked folios are never exclusive */
+	for (i = 0; i < nr_mappings; i++) {
+		if (!PageAnonExclusive(page + i))
+			return false;
+	}
+
+	folio_clear_dirty(folio);
+	if (unlikely(folio_test_swapcache(folio))) {
+		folio_set_dirty(folio);
+		return false;
+	}
+
+	return true;
+}
+
 bool madvise_free_try_prepare_folio(struct folio *folio, int nr_mappings)
 {
 	if (!folio_test_swapcache(folio) && !folio_test_dirty(folio))
 		return true;
 
-	if (folio_mapcount(folio) != nr_mappings || !folio_trylock(folio))
+	if (folio_mapcount(folio) != nr_mappings)
+		return false;
+
+	if (madvise_free_clear_dirty_nolock(folio, nr_mappings))
+		return true;
+
+	if (!folio_trylock(folio))
 		return false;
 
 	/*
-- 
2.47.3

