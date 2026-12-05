Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468164;
	b=uL9wNdiHH7rF919aJNMQ1hIzXuhdD6c+TqqEvev2j1qQ2pPb0Nl2yc3EVD4LMepo4XKS
	 gosrNFZABvbM6QZySn6vmUdOCBLn2sy1OYJGRiAXiNgtecO/dOH+m52KgjviwiR7yf0I1
	 7Bh9FE4bBlLcwGWCYD3NV8WIJFV0GHmnS9y+SqFhGp/zrk7c9qeA5Uhv8zq/m80M2bb1U
	 2krljJwPQ5s6y3roY37o1wl4YWxZjeTUxalKCsXF7++FCcUhVUBj6DMSuIEs/zaDr4vOw
	 wEZQYMvCOKHaM0OVQJlxuBfVQ2sakmNbFejvplX1nkv8fYP14ujNdVbsnEZb5B9Wbcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Hs7U08ZcaupYbwa9fWI3NR6GgMTI2YZnEuZNy7TPuY=;
	b=rST2oAWSzKOwXdJJFYft910o+0bQWqJ31NUhVrCev9AbCjh/dbImcZBYAzkZZ/5UVb8d
	 1t2//78urJzjJcDewO4yt7glqsDfc8aCuIsCRPy9teYo9wJzgsO2GQ8OPcgPIPxR5kIKj
	 MgUUjn2IxCFAj5liSe/xyNWDuVV+i+an/yQgRFex1OMy5vIF7L8mBhH2lqfBRFrFt+jQI
	 QZz6ZBWMB2MfJgFg2aX756uWUBjhgXvySfXoZhnVb271y8Oi8haTbdsVpyHXlsqUFdV0t
	 1a+B9Zhz9gRnqOXE5wmuda4IxeEXvGRbJFScUUNuYI6+1FN8RVipxy9fGzQsc/LFGVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pujTyF9+;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7EB606A33B
	for <linux-api@vger.kernel.org>; Sat,  5 Dec 2026 10:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF7EB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pujTyF9+
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387504e1934so1934235eec.1
        for <linux-api@vger.kernel.org>; Sat, 05 Dec 2026 02:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468163; x=1797072963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Hs7U08ZcaupYbwa9fWI3NR6GgMTI2YZnEuZNy7TPuY=;
        b=pujTyF9+6z2iYzfzI7ryNiEd26GEFls7PLaHm3Mdt8gTb+VtDlYa2DlkPmBYJB7l0Y
         fuo9nVOM87IxylOz5/aSQ8G3IfL6lwP7HpZwq+LhyXbQ1eiillFw7pkLlJJ19KwRlZ1V
         9QcIzevNYEdBVMQDOaV3WkupnjP5SMwcjHPbpaEWZXNcx+dAHh9kyHv7EP2NZ9MWWIvf
         sAYoe7sFN61hrA4vzAUCcpEni1uig/ZqpkTqV95izF2aiCZBwpaAGZPuz1x/y4BduDoQ
         Y9A6Az5mT8rQXuZnvyd4ebSukf25syQaYRSb8RhSzyeAe+on+VXXa5XKzcacoL7WMfBZ
         cWaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468163; x=1797072963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Hs7U08ZcaupYbwa9fWI3NR6GgMTI2YZnEuZNy7TPuY=;
        b=PoZTPQzzTkucs6fabvhiRZJxD3fZVE574deflfekPzLshGYlBgvK5Cz51jWBbZUTcN
         p5iYTrtTpyw2DYLptK0EhdhC+vOopBPdSQyE3zyUdXHpgEynHeV1yeY4Em7EMFDF4rvn
         uvoizvuYcDE4emanT6M+M/kfnFCZIdL6P9vD7jJNVGViFSezgn64deBIydIREpfLTrES
         m0v3YFKa/ozSIsZai37ZAia7IY3yQYGx7PBYiHDMINgmGilEOARkGrI7toJMZbht/RJy
         Uq1ZELZZ8P0PM4ACPt9XBi++TmHvJiKS8G8JNUC0xlxEIvzfrK/0IaCjwSwN5wNStxd2
         m8ZA==
X-Forwarded-Encrypted: i=1; AL+hErHyJEbecVVlG+U361PFmnbq0VM9HCgsLL4oSlOSkRtlZia1prXz67mVfBoL16TApyvchzzls5fQ1nk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcq4PqZPkAuU7MFVaLtfvMbi7V4wO9RBJ6/OYlfSUAj65UqzZP
	jaVDjWK5GW9oLqKsaoOdyF1DK+mBd6OpSQjpzPPuJJzQl2L12/O9sKdS
X-Gm-Gg: AZFdTZdQWMtxBrZ7ebpnfdA9jCRS327S/XmNMr6sXBfd8XvifvcdlwsKvie5feHYM/V
	JhEP6EvnQF93MZnSM/nxGjF7KUaaGEzHNTbwpTtSbFXQ5HfdvS84ppvU/pXKbbxqmNB9ht7iX/1
	kEL/sMoX3CFevKqGpEdBrpVQZyOvXnVHCDhIMb7x6/pfU9/NW5SUfzbgZYtAVxP8CTT0kjri9YT
	1OuO4Gr6Yq8ouDziqkFsngU8HWj6vmtSXXedSCipjcJNzEb+pEaluKkJzL6qkn2A3AdGHKH0zCF
	T8WwLOPjyKMSTCZD6oeD7ZB/HptoQlJgZJ0Ps3xN4qksPAtS3WAbKWaRM10tuJEOIvQ6ZOOutQB
	JR6E30K/ONIQ79oQRwJFwwsgJD7DroUct7hMEF/RTERRzFg/SLoL5Z30HVfuc1Su4KptPScW9Pk
	nzOIuyU2suOf+CfLzm4oWtVmvQUd5bOM/cmeMG+KYulKHd7nte5k1ue0fYwE4e5uVwFnZEN8Ncy
	9++BaXhq/79SCEaIPvGNS45wKGTo6cXQEdMyB3JBUGbIOA/weqtr6bT8CbPRefLM457mFXaF8Oa
	aE4gfsh2CSPIdrBOyOiGKIx+E5+xHq9XIDt5rptXIH686irABcpns3/bpDMgUP5DLIKN
X-Received: by 2002:a05:7301:f23:b0:386:d310:4c1c with SMTP id 5a478bee46e88-3875216e25dmr4900564eec.21.1796468162668;
        Sat, 05 Dec 2026 02:56:02 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm18084565eec.26.2026.12.05.02.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:56:01 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Kees Cook <kees@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Gregory Price <gourry@gourry.net>,
	Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Florent Revest <revest@chromium.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] exec: don't honor PT_GNU_STACK PF_X under MDWE
Date: Sat,  5 Dec 2026 10:55:46 +0000
Message-ID: <20261205105547.1251214-2-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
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
Content-Transfer-Encoding: 8bit

With MDWE (PR_MDWE_REFUSE_EXEC_GAIN), mmap() and mprotect() refuse to
make memory writable and executable, and MDWE is inherited across
execve() by default. But a program whose PT_GNU_STACK has PF_X still
gets a writable and executable stack: setup_arg_pages() adds VM_EXEC
with mprotect_fixup(), which doesn't check map_deny_write_exec().

Under MDWE, clear VM_EXEC for EXSTACK_ENABLE_X as for EXSTACK_DISABLE_X,
and warn once. Don't fail the exec: the marking can be an accident, as
in the first example of commit 47a2ebb7f505 ("execve: warn if process
starts with executable stack"). A marked program that runs code from
its stack gets SIGSEGV instead.

Fixes: b507808ebce2 ("mm: implement memory-deny-write-execute as a prctl")
Cc: <stable+noautosel@kernel.org> # code run from the stack gets SIGSEGV under MDWE
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 fs/exec.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 8d2b14e1d455..d23f87301abf 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -660,12 +660,21 @@ int setup_arg_pages(struct linux_binprm *bprm,
 	/*
 	 * Adjust stack execute permissions; explicitly enable for
 	 * EXSTACK_ENABLE_X, disable for EXSTACK_DISABLE_X and leave alone
-	 * (arch default) otherwise.
+	 * (arch default) otherwise. MDWE refuses writable and executable
+	 * memory, so under MDWE treat EXSTACK_ENABLE_X as EXSTACK_DISABLE_X.
+	 * The marking can be an accident, so don't fail the exec.
 	 */
-	if (unlikely(executable_stack == EXSTACK_ENABLE_X))
-		vm_flags |= VM_EXEC;
-	else if (executable_stack == EXSTACK_DISABLE_X)
+	if (unlikely(executable_stack == EXSTACK_ENABLE_X)) {
+		if (mm_flags_test(MMF_HAS_MDWE, mm)) {
+			pr_warn_once("process '%pD4' asked for an executable stack, not granted under MDWE\n",
+				     bprm->file);
+			vm_flags &= ~VM_EXEC;
+		} else {
+			vm_flags |= VM_EXEC;
+		}
+	} else if (executable_stack == EXSTACK_DISABLE_X) {
 		vm_flags &= ~VM_EXEC;
+	}
 	vm_flags |= mm->def_flags;
 	vm_flags |= VM_STACK_INCOMPLETE_SETUP;
 
-- 
2.53.0

