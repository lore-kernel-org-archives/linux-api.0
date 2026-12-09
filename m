Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841173;
	b=cg+OOowi5QVBkei/b0hMsIJ2EeIfFHQA2bvq9yhhmZMoeiZyT49RelxA9yQf0jz/y9M4
	 3remNJwxvx2jNdLQ1mIvf83AEjcPRLhCNVsgUvyVAMn1UVzkcoJnN6ZsYWocUjmXtxC13
	 Wba4Cv1c1+BrwnLuKMlmy07qAYitXw8fI49ekOMllMSMWScxKo3CDWSEUIkNVWpuppJ95
	 ZGy+WDL8V/Pbb8UF+g/8ag1fy1kO7zd+9Jb4eH3FJI0BcSsgeCGl0f5Lij70X4ACaFQ7/
	 n99qPxC9VF/F0dzUmRKOJiU5DrIBh0Hfg6nMupTkIqJnQFVp/fIGT/WTOWAJ9cH3o0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841173;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7BicL5vcSW1TrT+JfKfToLGr35hg571/i2Sp2/sbw90=;
	b=hfbNh6YTvVyACf50te9Hu5BxkR//0zMgWiZ1fI09QapNZaJL6yMdhYYCZKSug4PtmRvS
	 Tw0M1mwegi+f58MmzconiuTXegxssM0VwpawAIO7GKxUuJU8sQGTyJqkV61dvnaCSFRm9
	 DBFCsdWJ28IvfFEn0B3tnWXk+GaVL8McFGQGj8b9TrR5KxS1wT1bm58f8ZB15wuCsQ2TL
	 jA1HuJUgU25rMYpbzTk7ZIqHlOElwG3n5JnwnA89VeT7GCTKtz2LceI3B4uGFHNsnqtnY
	 XfOctw0G92KXE48frWnuJwYqnUS4Utt077mGdxYhvUiKLbpPUxd7V5iAghgi/2yUU1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D3YsCl1I;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FFC606A31A;
	Wed,  9 Dec 2026 18:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81FFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D3YsCl1I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=7BicL5vcSW1TrT+JfKfToLGr35hg571/i2Sp2/sbw90=; b=D3YsCl1Iy2cEQu3LTOJw1bVIjl
	Ph5/8nbmAYOtSev/UhcwMWmJYdNEBfyRyZad6GJcMjlT5qtck2XdhJqbpccb3H9aBYo62C1YuhdyY
	hhVqZjr7nXIzZ8bfrDqQ/VKccwyh1yl2xlqzJWOn03W1Tshw2SF8cb/olCSLyqGR3SRzzQChl7m7/
	d84O3ykLj/bvsWV1ebxfpYjM1l6UOm8t3JNx0Cm5ZOqQtNzvMzpDuazKOUc47LkM/dXjVhH8VgIvN
	bt5aBfXZmxyqidC2+BQS/ngWCMjUkDl204/9tBiGEnkK/Nvv8tR+CU+RzEKflSvWesGngPA6ZyeUP
	oxNxh2Gg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMTD-0000000CyJ5-3YtI;
	Wed, 09 Dec 2026 18:32:52 +0000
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
Subject: [RFC PATCH 1/5] mm/madvise: add MADV_UNFREE to keep what is left after MADV_FREE
Date: Wed,  9 Dec 2026 13:32:24 -0500
Message-ID: <20261209183228.1312235-2-liam@infradead.org>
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

A range given up with MADV_FREE can only be taken back by writing to
every page, which dirties the ptes and costs a TLB flush on the next
MADV_FREE.  Add MADV_UNFREE to mark the anonymous folios mapped in the
range dirty, so that reclaim keeps them as it does after a write.  This
is an alternative to the volatile ranges RFC [1].

All anonymous folios in the range are marked and not only the lazyfree
ones, since MADV_FREE moves folios to lazyfree through a per-CPU batch
that may not have drained yet.

The folio is marked instead of the pte so that the next MADV_FREE has
nothing to flush.  Setting the pte dirty took 38us instead of 99us on a
16M buffer of 4K pages, but 9.3us instead of 1.3us on a 64K buffer with
three other threads running.

The value 7 is unused on all architectures and sits beside MADV_FREE.
parisc defined it as MADV_VPS_INHERIT until 2017, but never implemented
it.

Pages that were already freed are not restored or reported.  Users can
find them with userfaultfd missing faults.

Link: https://lore.kernel.org/linux-mm/20261130083407.2669584-1-hiro@pisnp.net/ [1]

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 arch/alpha/include/uapi/asm/mman.h           |   1 +
 arch/mips/include/uapi/asm/mman.h            |   1 +
 arch/parisc/include/uapi/asm/mman.h          |   1 +
 arch/xtensa/include/uapi/asm/mman.h          |   1 +
 include/uapi/asm-generic/mman-common.h       |   1 +
 mm/madvise.c                                 | 105 +++++++++++++++++++
 tools/include/uapi/asm-generic/mman-common.h |   1 +
 7 files changed, 111 insertions(+)

diff --git a/arch/alpha/include/uapi/asm/mman.h b/arch/alpha/include/uapi/asm/mman.h
index 1e700468a6858..172833c81e438 100644
--- a/arch/alpha/include/uapi/asm/mman.h
+++ b/arch/alpha/include/uapi/asm/mman.h
@@ -50,6 +50,7 @@
 #define MADV_DONTNEED	6		/* don't need these pages */
 
 /* common/generic parameters */
+#define MADV_UNFREE	7		/* undo MADV_FREE for pages not yet freed */
 #define MADV_FREE	8		/* free pages only if memory pressure */
 #define MADV_REMOVE	9		/* remove these pages & resources */
 #define MADV_DONTFORK	10		/* don't inherit across fork */
diff --git a/arch/mips/include/uapi/asm/mman.h b/arch/mips/include/uapi/asm/mman.h
index b700dae28c482..c3774c960bb1e 100644
--- a/arch/mips/include/uapi/asm/mman.h
+++ b/arch/mips/include/uapi/asm/mman.h
@@ -76,6 +76,7 @@
 #define MADV_DONTNEED	4		/* don't need these pages */
 
 /* common parameters: try to keep these consistent across architectures */
+#define MADV_UNFREE	7		/* undo MADV_FREE for pages not yet freed */
 #define MADV_FREE	8		/* free pages only if memory pressure */
 #define MADV_REMOVE	9		/* remove these pages & resources */
 #define MADV_DONTFORK	10		/* don't inherit across fork */
diff --git a/arch/parisc/include/uapi/asm/mman.h b/arch/parisc/include/uapi/asm/mman.h
index aca942f1386ce..926ff824c3000 100644
--- a/arch/parisc/include/uapi/asm/mman.h
+++ b/arch/parisc/include/uapi/asm/mman.h
@@ -44,6 +44,7 @@
 #define MADV_DONTNEED   4               /* don't need these pages */
 
 /* common/generic parameters */
+#define MADV_UNFREE	7		/* undo MADV_FREE for pages not yet freed */
 #define MADV_FREE	8		/* free pages only if memory pressure */
 #define MADV_REMOVE	9		/* remove these pages & resources */
 #define MADV_DONTFORK	10		/* don't inherit across fork */
diff --git a/arch/xtensa/include/uapi/asm/mman.h b/arch/xtensa/include/uapi/asm/mman.h
index aa64ab9109c50..6bba971d48837 100644
--- a/arch/xtensa/include/uapi/asm/mman.h
+++ b/arch/xtensa/include/uapi/asm/mman.h
@@ -85,6 +85,7 @@
 #define MADV_DONTNEED	4		/* don't need these pages */
 
 /* common parameters: try to keep these consistent across architectures */
+#define MADV_UNFREE	7		/* undo MADV_FREE for pages not yet freed */
 #define MADV_FREE	8		/* free pages only if memory pressure */
 #define MADV_REMOVE	9		/* remove these pages & resources */
 #define MADV_DONTFORK	10		/* don't inherit across fork */
diff --git a/include/uapi/asm-generic/mman-common.h b/include/uapi/asm-generic/mman-common.h
index ef1c27fa3c570..8e4aa33773fcd 100644
--- a/include/uapi/asm-generic/mman-common.h
+++ b/include/uapi/asm-generic/mman-common.h
@@ -49,6 +49,7 @@
 #define MADV_DONTNEED	4		/* don't need these pages */
 
 /* common parameters: try to keep these consistent across architectures */
+#define MADV_UNFREE	7		/* undo MADV_FREE for pages not yet freed */
 #define MADV_FREE	8		/* free pages only if memory pressure */
 #define MADV_REMOVE	9		/* remove these pages & resources */
 #define MADV_DONTFORK	10		/* don't inherit across fork */
diff --git a/mm/madvise.c b/mm/madvise.c
index 66600e82605c2..35f2c7f2693c6 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -985,6 +985,105 @@ static long madvise_dontneed_free(struct madvise_behavior *madv_behavior)
 		return -EINVAL;
 }
 
+/*
+ * madvise_unfree_folio() - Mark an anonymous folio dirty so reclaim keeps it.
+ * @folio: The folio
+ *
+ * Note: MADV_FREE may still have the folio in a per-CPU batch, so it is
+ * marked even if it is not lazyfree yet.
+ */
+static void madvise_unfree_folio(struct folio *folio)
+{
+	if (!folio_test_anon(folio))
+		return;
+
+	if (!folio_test_dirty(folio))
+		folio_mark_dirty(folio);
+}
+
+/*
+ * madvise_unfree_pmd_entry() - Mark the folios mapped by a pmd dirty.
+ * @pmd: The pmd
+ * @addr: The start address
+ * @end: The end address
+ * @walk: The page walk state
+ *
+ * Return: 0
+ */
+static int madvise_unfree_pmd_entry(pmd_t *pmd, unsigned long addr,
+		unsigned long end, struct mm_walk *walk)
+{
+	struct vm_area_struct *vma = walk->vma;
+	pte_t *start_pte, *pte;
+	struct folio *folio;
+	spinlock_t *ptl;
+
+	ptl = pmd_trans_huge_lock(pmd, vma);
+	if (ptl) {
+		pmd_t pmdval = pmdp_get(pmd);
+
+		/* A huge page is kept or freed as a whole */
+		if (pmd_present(pmdval)) {
+			folio = vm_normal_folio_pmd(vma, addr, pmdval);
+			if (folio)
+				madvise_unfree_folio(folio);
+		}
+		spin_unlock(ptl);
+		return 0;
+	}
+
+	start_pte = pte = pte_offset_map_lock(walk->mm, pmd, addr, &ptl);
+	if (!start_pte) {
+		/* Raced with a collapse or zap, retry */
+		walk->action = ACTION_AGAIN;
+		return 0;
+	}
+
+	for (; addr != end; pte++, addr += PAGE_SIZE) {
+		pte_t ptent = ptep_get(pte);
+
+		/* Nothing to keep */
+		if (!pte_present(ptent))
+			continue;
+
+		folio = vm_normal_folio(vma, addr, ptent);
+		if (folio)
+			madvise_unfree_folio(folio);
+	}
+
+	pte_unmap_unlock(start_pte, ptl);
+	cond_resched();
+
+	return 0;
+}
+
+/*
+ * madvise_unfree() - Keep what is left of a range after MADV_FREE.
+ * @madv_behavior: The madvise state
+ *
+ * Return: 0 on success, -EINVAL if the vma is not anonymous or is droppable.
+ */
+static long madvise_unfree(struct madvise_behavior *madv_behavior)
+{
+	struct vm_area_struct *vma = madv_behavior->vma;
+	struct madvise_behavior_range *range = &madv_behavior->range;
+	const struct mm_walk_ops walk_ops = {
+		.pmd_entry = madvise_unfree_pmd_entry,
+		.walk_lock = get_walk_lock(madv_behavior->lock_mode),
+	};
+
+	/* Anonymous memory only, the same as MADV_FREE */
+	if (!vma_is_anonymous(vma))
+		return -EINVAL;
+
+	/* Droppable folios are freed even when dirty */
+	if (vma_test_single_mask(vma, VMA_DROPPABLE))
+		return -EINVAL;
+
+	return walk_page_range_vma(vma, range->start, range->end, &walk_ops,
+				   NULL);
+}
+
 static long madvise_populate(struct madvise_behavior *madv_behavior)
 {
 	struct mm_struct *mm = madv_behavior->mm;
@@ -1398,6 +1497,8 @@ static int madvise_vma_behavior(struct madvise_behavior *madv_behavior)
 	case MADV_DONTNEED:
 	case MADV_DONTNEED_LOCKED:
 		return madvise_dontneed_free(madv_behavior);
+	case MADV_UNFREE:
+		return madvise_unfree(madv_behavior);
 	case MADV_COLLAPSE:
 		return madvise_collapse(vma, range->start, range->end,
 			&madv_behavior->lock_dropped);
@@ -1573,6 +1674,7 @@ madvise_behavior_valid(int behavior)
 	case MADV_DONTNEED:
 	case MADV_DONTNEED_LOCKED:
 	case MADV_FREE:
+	case MADV_UNFREE:
 	case MADV_COLD:
 	case MADV_PAGEOUT:
 	case MADV_POPULATE_READ:
@@ -1803,6 +1905,7 @@ static enum madvise_lock_mode get_lock_mode(struct madvise_behavior *madv_behavi
 	case MADV_DONTNEED:
 	case MADV_DONTNEED_LOCKED:
 	case MADV_FREE:
+	case MADV_UNFREE:
 		return MADVISE_VMA_READ_LOCK;
 	default:
 		return MADVISE_MMAP_WRITE_LOCK;
@@ -1979,6 +2082,8 @@ static int madvise_do_behavior(unsigned long start, size_t len_in,
  *		so the kernel can free resources associated with it.
  *  MADV_FREE - the application marks pages in the given range as lazy free,
  *		where actual purges are postponed until memory pressure happens.
+ *  MADV_UNFREE - undo MADV_FREE for the pages in the given range that have
+ *		not been purged yet. Purged pages are not restored.
  *  MADV_REMOVE - the application wants to free up the given range of
  *		pages and associated backing store.
  *  MADV_DONTFORK - omit this area from child's address space when forking:
diff --git a/tools/include/uapi/asm-generic/mman-common.h b/tools/include/uapi/asm-generic/mman-common.h
index ef1c27fa3c570..8e4aa33773fcd 100644
--- a/tools/include/uapi/asm-generic/mman-common.h
+++ b/tools/include/uapi/asm-generic/mman-common.h
@@ -49,6 +49,7 @@
 #define MADV_DONTNEED	4		/* don't need these pages */
 
 /* common parameters: try to keep these consistent across architectures */
+#define MADV_UNFREE	7		/* undo MADV_FREE for pages not yet freed */
 #define MADV_FREE	8		/* free pages only if memory pressure */
 #define MADV_REMOVE	9		/* remove these pages & resources */
 #define MADV_DONTFORK	10		/* don't inherit across fork */
-- 
2.47.3

