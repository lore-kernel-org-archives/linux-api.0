Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841189;
	b=QtMciEB+Cko9GxtdTMpXXhzOmbmrlIaA+94JTg8TNZbXCoZ2wWqbfJEkbT7jdu12WRn2
	 hRqiKbCfp4gXcwm3WfqFTLoVPwh2OTuYjUfJ5UGK40yERjU+84r7BZohqVcg++OX3Rdcq
	 VWAKcHKUoq/dQxQzF6TI6IZoRrqeOBJO1ut+Vck7TXNEeivo+cp8WC1Dx6wwpXn2dE1lj
	 FICET5go24azn7JhRcM/icy/SLPQxmiG5tZ5vr7mgXyx4SF0OkqUNdlBRr+VL8jWs3Kyj
	 RDs9ZlmvrYt25jkMDiIEftnZNL7yvTk+kD+7qlQ/y0SafcpjwGmPa3pzVsmjqBlVYmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841189;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=47zqIpMfA+T0C+/e9wEI/sk4hPtV3uNS12hUlPbXdAk=;
	b=kYiO1gJbK/OeD/To+LOqGGcHIaVQhSXLPCkzS6+nHwqu+/k26Mqlld13OsJNQWCqLURN
	 YAPJNOMJgRX0f3NBFQMfZ4VCNv//xX5aqpSDvvszWWR+SAB3LcOLg0jAqheYhYzKG2ol4
	 nmrPyc/zh/E4fMZBoROry2BHrnwbwFSxufAU08FV2QYFOxufgcA2xKH/F+doCqa2ohah0
	 JpcgLsuYwcfdvwaUXksts+rI6FkDnfRUkbHTaK1DlnKw8bErir/kFAZXEAmrkWj63eNBU
	 kWFTolaYctJo6cvl69RTMQvCxQEt2kboTJWZ1O3toa6l2Baq9tYNn6l4UQjFD+eE+XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="qLrxN6/1";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EDB60A2626;
	Wed,  9 Dec 2026 18:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34EDB60A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qLrxN6/1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=47zqIpMfA+T0C+/e9wEI/sk4hPtV3uNS12hUlPbXdAk=; b=qLrxN6/1ojxCYcyaW2rRukkw+x
	6BC5/Wcn4AnDgJAZY/lWVa6OUthVzJjM7Gur70LBmoIDhp7DS9wsh6pUbrMomVlnZydv5jp6bCDcB
	DoeGdvGzAGl8mL+KlA8VBLAom7hEmFMrt98NsrHKZFBMTwUtAbX48DaUgz0Db5Ps2Jh34M3MmPuYs
	+xbBhkFSUX4DiXea5R3589EU9N9sqDzyVlOwxwZu8OR0yZgZeed/Oj6I0NcWwbgqi+7ZhYRtVFeGL
	EaCD8b0ZuxltI7P/QhUxlifKwj3R+pb2TjazC+VkfN1KoohrYeCO4oskrOHOL2WQ8XDr3zLCpH6Zi
	DX9NL6JQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMTS-0000000CyLc-0xMa;
	Wed, 09 Dec 2026 18:33:06 +0000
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
Subject: [RFC PATCH 4/5] mm/madvise: keep the vma lock for MADV_FREE and MADV_UNFREE under userfaultfd
Date: Wed,  9 Dec 2026 13:32:27 -0500
Message-ID: <20261209183228.1312235-5-liam@infradead.org>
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

madvise() falls back to the mmap read lock for any vma registered with
userfaultfd since userfaultfd_remove() drops the mmap lock to deliver
UFFD_EVENT_REMOVE.  That only happens when UFFD_FEATURE_EVENT_REMOVE
was requested, and MADV_UNFREE never calls it.

Keep the per-vma lock for MADV_UNFREE, and for MADV_FREE when the
context has no remove event.

With three other threads in mmap() and munmap(), MADV_FREE + MADV_UNFREE
on 64K of a userfaultfd range drops from 33502ns to 1467ns.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 include/linux/userfaultfd_k.h | 18 ++++++++++++++++++
 mm/madvise.c                  | 26 ++++++++++++++++++++++++--
 2 files changed, 42 insertions(+), 2 deletions(-)

diff --git a/include/linux/userfaultfd_k.h b/include/linux/userfaultfd_k.h
index 2005d99e14d8d..76c6865857402 100644
--- a/include/linux/userfaultfd_k.h
+++ b/include/linux/userfaultfd_k.h
@@ -254,6 +254,19 @@ static inline bool userfaultfd_armed(struct vm_area_struct *vma)
 	return vma_test_any_mask(vma, __VMA_UFFD_FLAGS);
 }
 
+/*
+ * vma_has_uffd_event_remove() - Check if userfaultfd_remove() sends an event.
+ * @vma: The vma
+ *
+ * Return: true if the context has UFFD_FEATURE_EVENT_REMOVE.
+ */
+static inline bool vma_has_uffd_event_remove(struct vm_area_struct *vma)
+{
+	struct userfaultfd_ctx *uffd_ctx = vma->vm_userfaultfd_ctx.ctx;
+
+	return uffd_ctx && (uffd_ctx->features & UFFD_FEATURE_EVENT_REMOVE);
+}
+
 static inline bool vma_has_uffd_without_event_remap(struct vm_area_struct *vma)
 {
 	struct userfaultfd_ctx *uffd_ctx = vma->vm_userfaultfd_ctx.ctx;
@@ -398,6 +411,11 @@ static inline bool userfaultfd_armed(struct vm_area_struct *vma)
 	return false;
 }
 
+static inline bool vma_has_uffd_event_remove(struct vm_area_struct *vma)
+{
+	return false;
+}
+
 static inline int dup_userfaultfd(struct vm_area_struct *vma,
 				  struct list_head *l)
 {
diff --git a/mm/madvise.c b/mm/madvise.c
index 35f2c7f2693c6..0940f28db71e1 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -1730,6 +1730,29 @@ static bool prepares_anon_vma(int behavior)
 	}
 }
 
+/*
+ * uffd_needs_mmap_lock() - Check if a userfaultfd vma needs the mmap lock.
+ * @vma: The vma
+ * @behavior: The madvise behaviour
+ *
+ * Return: true if the vma lock is not sufficient for @behavior.
+ */
+static bool uffd_needs_mmap_lock(struct vm_area_struct *vma, int behavior)
+{
+	if (!userfaultfd_armed(vma))
+		return false;
+
+	switch (behavior) {
+	case MADV_UNFREE:
+		/* Nothing is removed */
+		return false;
+	case MADV_FREE:
+		return vma_has_uffd_event_remove(vma);
+	default:
+		return true;
+	}
+}
+
 /*
  * We have acquired a VMA read lock, is the VMA valid to be madvise'd under VMA
  * read lock only now we have a VMA to examine?
@@ -1743,8 +1766,7 @@ static bool is_vma_lock_sufficient(struct vm_area_struct *vma,
 	/* Remote processes unsupported. */
 	if (current->mm != vma->vm_mm)
 		return false;
-	/* Userfaultfd unsupported. */
-	if (userfaultfd_armed(vma))
+	if (uffd_needs_mmap_lock(vma, madv_behavior->behavior))
 		return false;
 	/*
 	 * anon_vma_prepare() explicitly requires an mmap lock for
-- 
2.47.3

