Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.212.243.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027702;
	b=xAgNRA7hDLZUBijbzPQd/2suSm0aBmKmhJkxaX04GEalG6UMxKnA3MdbkYTjpRUY5NUG
	 s9u5cZYdJaHen3mvwCb8BJk4ZlfwL4FdlFSv2bjqg4A2cZoYQVuxwQxnvio8gcxCf9YNK
	 yopMJd624EaSyZbCYeyuQQUcRq5HLava0t/I6N4Tf444bt0c8ztmE72/kvtn0V+ucqUWR
	 dQ1JEzUIWEeMA9xnNSQyMDAPm1hWmGs4f3a2Q411GU3Otzt182kziZ3w1W337g0PNyaYT
	 +wbkTPpxDJ4antPoUByw+WiexbUFiS/3z89RnNEpOm200EhKllNczLWxRYDp2qnjr2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027702;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Anti-Virus-Server:X-Virus-Status;
	bh=ve4HGk3OLznBiOfxyv3finsr360G/+HhLGwq7V06OFA=;
	b=3fcflt0VHoAvfvkbnkKjfk4IQA5blTwTcdXIh88aBnQxWZVKkijVafvY8Tebs0QSqM6h
	 Um9sP4wLYdu5SozKM+szri2gefMHh4fsAwZ06wwdBaz4GHIGwnL7WmTO0hnjQHhDAXqon
	 eX/lLcFJinmbq6ePXIZkSXsEo3sM4Nd9YBMNU2SBrCf5M4hpVzqNNtT+/hWxo8k+Ej41M
	 hjm8tb94rL3TP+pxjkt1ARSwUo+jdm4xfKLk3vjUpSOwfTv+GNVm87Pr7H2cjotrwJkge
	 XeGeQ8cAhOxj3quBAMX9CbraVoIGXEe+JUUoL6GK9zY0rDKrkyNVBMH4PasWhvAJeag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pisnp.net;
	spf=pass smtp.mailfrom=pisnp.net;
	dkim=pass header.d=pisnp.net header.i=@pisnp.net header.a=rsa-sha256 header.s=rs20260908 header.b=WK4TKQ0j;
	arc=none smtp.remote-ip=49.212.243.145
Received: from www3605.sakura.ne.jp (www3605.sakura.ne.jp [49.212.243.145])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA31606A31C
	for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 08:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AA31606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pisnp.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pisnp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pisnp.net header.i=@pisnp.net header.a=rsa-sha256 header.s=rs20260908 header.b=WK4TKQ0j
Received: from www3605.sakura.ne.jp (localhost [127.0.0.1])
	by www3605.sakura.ne.jp (8.16.1/8.16.1) with ESMTP id 6AU8Ys5n026397;
	Mon, 30 Nov 2026 17:34:54 +0900 (JST)
	(envelope-from hiro@pisnp.net)
Received: from hirotakay.c.googlers.com.com (57.134.185.35.bc.googleusercontent.com [35.185.134.57])
	(authenticated bits=0)
	by www3605.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6AU8YbfR026202
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
	Mon, 30 Nov 2026 17:34:53 +0900 (JST)
	(envelope-from hiro@pisnp.net)
DKIM-Signature: a=rsa-sha256; bh=ve4HGk3OLznBiOfxyv3finsr360G/+HhLGwq7V06OFA=;
        c=relaxed/relaxed; d=pisnp.net;
        h=From:Message-ID:To:Subject:Date;
        s=rs20260908; t=1796027694; v=1;
        b=WK4TKQ0jx7bjYgkuZ3uGscRlIMz1kLUpo304uHgP3JEsmIMeExc3+pyJqQ3Osqhl
         SEhgyhahxPP4iIBkjcSWiH/x5RiGZFd3bnURdsV2mkxNqxJmK76s+r7FIHgMm4G8
         UfuMZywl7YJex9ELaWLNIklFxKWVgNJQ4GuhuWOH8nzN63aMWFRFsk++7dPdeE0O
         hoNOBDyNyZTWqNvmGDveHJl6nVasxzR1lIxhjAfz2megMaOYGUeZikrmcZ/IArch
         KIwL6y2yGywu7b2ivvp+GYuueDVFYQbkEf1itrsKSZiz98s1v5VS5PLchHiBVB0E
         N5w3WqzLC1tMuBu+fiCwoQ==
From: Hirotaka Yamagata <hiro@pisnp.net>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-api@vger.kernel.org, "Liam R. Howlett" <liam@infradead.org>,
        Lorenzo Stoakes <ljs@kernel.org>, David Hildenbrand <david@kernel.org>,
        Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
        Steven Rostedt <rostedt@goodmis.org>,
        Masami Hiramatsu <mhiramat@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
        Roman Gushchin <roman.gushchin@linux.dev>,
        Shakeel Butt <shakeel.butt@linux.dev>, linux-kernel@vger.kernel.org,
        linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
        linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org,
        cgroups@vger.kernel.org, John Stultz <jstultz@google.com>,
        Minchan Kim <minchan@kernel.org>,
        Alexandre Marciano Gimenez <raging@google.com>,
        Tatsuyuki Ishi <ishitatsuyuki@google.com>
Subject: [RFC PATCH v1 4/4] mm/volatile: add PGPURGE vmstat counter and purge tracepoint
Date: Mon, 30 Nov 2026 17:34:07 +0900
Message-ID: <20261130083407.2669584-5-hiro@pisnp.net>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130083407.2669584-1-hiro@pisnp.net>
References: <20261130083407.2669584-1-hiro@pisnp.net>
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
X-Anti-Virus-Server: fsav113.rs.sakura.ne.jp
X-Virus-Status: clean

Add accounting and a tracepoint for volatile folio purging:
- Add the PGPURGE ("pgpurge") vmstat and memcg event item counting the
  pages discarded by purge_volatile_folio(). Pages are counted once
  their mappings hold PTE_MARKER_PURGED markers and the swap cache is
  gone, and are charged to the folio's memcg as well, so memory.stat
  shows purges per cgroup.
- Add the mm_purge_volatile_folio tracepoint in
  include/trace/events/vmscan.h recording the folio PFN, page count, and
  whether the folio was purged or, being a large folio, left to swap.

Cc: John Stultz <jstultz@google.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Alexandre Marciano Gimenez <raging@google.com>
Cc: Tatsuyuki Ishi <ishitatsuyuki@google.com>
Signed-off-by: Hirotaka Yamagata <hiro@pisnp.net>
---
 include/linux/vm_event_item.h |  1 +
 include/trace/events/vmscan.h | 24 ++++++++++++++++++++++++
 mm/memcontrol.c               |  1 +
 mm/mvolatile.c                | 20 ++++++++++++++++++--
 mm/vmstat.c                   |  1 +
 5 files changed, 45 insertions(+), 2 deletions(-)

diff --git a/include/linux/vm_event_item.h b/include/linux/vm_event_item.h
index 2628ccda076a..9832711eafa7 100644
--- a/include/linux/vm_event_item.h
+++ b/include/linux/vm_event_item.h
@@ -38,6 +38,7 @@ enum vm_event_item { PGPGIN, PGPGOUT, PSWPIN, PSWPOUT,
 		PGFREE, PGACTIVATE, PGDEACTIVATE, PGLAZYFREE,
 		PGFAULT, PGMAJFAULT,
 		PGLAZYFREED,
+		PGPURGE,
 		PGREUSE,
 		PGSCAN_DIRECT_THROTTLE,
 #ifdef CONFIG_NUMA
diff --git a/include/trace/events/vmscan.h b/include/trace/events/vmscan.h
index b4bf7b8def1f..15e22b119914 100644
--- a/include/trace/events/vmscan.h
+++ b/include/trace/events/vmscan.h
@@ -429,6 +429,30 @@ TRACE_EVENT(mm_vmscan_write_folio,
 		show_reclaim_flags(__entry->reclaim_flags))
 );
 
+TRACE_EVENT(mm_purge_volatile_folio,
+
+	TP_PROTO(struct folio *folio, bool purged),
+
+	TP_ARGS(folio, purged),
+
+	TP_STRUCT__entry(
+		__field(unsigned long, pfn)
+		__field(unsigned long, nr_pages)
+		__field(bool, purged)
+	),
+
+	TP_fast_assign(
+		__entry->pfn = folio_pfn(folio);
+		__entry->nr_pages = folio_nr_pages(folio);
+		__entry->purged = purged;
+	),
+
+	TP_printk("pfn=0x%lx nr_pages=%lu purged=%d",
+		__entry->pfn,
+		__entry->nr_pages,
+		__entry->purged)
+);
+
 TRACE_EVENT(mm_vmscan_reclaim_pages,
 
 	TP_PROTO(int nid,
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 1271d390b617..d075920cdd2b 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -608,6 +608,7 @@ static const unsigned int memcg_vm_event_stat[] = {
 	PGDEACTIVATE,
 	PGLAZYFREE,
 	PGLAZYFREED,
+	PGPURGE,
 #ifdef CONFIG_SWAP
 	SWPIN_ZERO,
 	SWPOUT_ZERO,
diff --git a/mm/mvolatile.c b/mm/mvolatile.c
index c111bc4f111d..aa532d72d81c 100644
--- a/mm/mvolatile.c
+++ b/mm/mvolatile.c
@@ -15,6 +15,9 @@
 #include <linux/swap.h>
 #include <linux/swapops.h>
 #include <linux/pagewalk.h>
+#include <linux/memcontrol.h>
+#include <linux/vmstat.h>
+#include <trace/events/vmscan.h>
 #include "internal.h"
 #include "vma.h"
 
@@ -261,9 +264,13 @@ enum purge_result __purge_volatile_folio(struct folio *folio)
 	if (!mapped)
 		return PURGE_NONE;
 
-	/* Only order-0 folios are supported for now. */
+	/*
+	 * Only order-0 folios are supported for now. Checked after the
+	 * volatile test so that the tracepoint shows large volatile folios
+	 * falling back to swap.
+	 */
 	if (folio_test_large(folio))
-		return PURGE_NONE;
+		goto fail;
 
 	try_to_unmap(folio, TTU_PURGE | TTU_SYNC);
 
@@ -280,6 +287,11 @@ enum purge_result __purge_volatile_folio(struct folio *folio)
 	if (folio_test_swapcache(folio) && !folio_free_swap(folio))
 		return PURGE_NONE;
 
+	/* Count before the freeze, so that a retry is not counted again. */
+	count_vm_events(PGPURGE, folio_nr_pages(folio));
+	count_memcg_folio_events(folio, PGPURGE, folio_nr_pages(folio));
+	trace_mm_purge_volatile_folio(folio, true);
+
 freeze:
 	/*
 	 * Like __remove_mapping(), back off on a transient reference. No new
@@ -292,4 +304,8 @@ enum purge_result __purge_volatile_folio(struct folio *folio)
 
 	folio_unlock(folio);
 	return PURGE_DONE;
+
+fail:
+	trace_mm_purge_volatile_folio(folio, false);
+	return PURGE_NONE;
 }
diff --git a/mm/vmstat.c b/mm/vmstat.c
index cb57714539fb..c2d4be97e0b0 100644
--- a/mm/vmstat.c
+++ b/mm/vmstat.c
@@ -1347,6 +1347,7 @@ const char * const vmstat_text[] = {
 	[I(PGFAULT)]				= "pgfault",
 	[I(PGMAJFAULT)]				= "pgmajfault",
 	[I(PGLAZYFREED)]			= "pglazyfreed",
+	[I(PGPURGE)]				= "pgpurge",
 
 	[I(PGREUSE)]				= "pgreuse",
 	[I(PGSCAN_DIRECT_THROTTLE)]		= "pgscan_direct_throttle",
-- 
2.56.1.839.g22a8290db9-goog

