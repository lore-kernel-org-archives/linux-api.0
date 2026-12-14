Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217493;
	b=Xec4cmPK4/QrybfrGuIgBW1Tc6LWrsPpUhAW+VvllGe4Yk11hFaAiqmcD3DgY/eM43eu
	 Cizh8N/nYd90p0+51UzV3asN46ViXHEyAdd23cNIDU6fnJjtvd5Qzs9iz5DyIa4Bqbqnh
	 a0HF+hFlVzwUY4TsPmP2RY/YQvyGgZPDHWXXwQniBLFdiPKGDsyhCWng7kRxW2t6W19mI
	 mkobfETE4OjQPxUvP9+w3y8QbVR9ERxGQ/H0pQ9fcLcVTxNi1s+4D/PRSuC5uiUR02I0F
	 PA+iZvIM1hFEtbibWD4JUw6yjeVhELN01A1Z8GNErtZpdP0PPUgJWsbhW9TohDS+2aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cFZX/eiiSAhfoN840ahsJu0h8lzyFiThTx1ofl4LDvI=;
	b=m+gXjtxfZ9aP0apDhIzIRPWORxvPRJJspPDlelQpyh1BPUFxgBvzqM7OMohmlRmTKOp+
	 p5DW+4LetMPdHev3Ro4K9oddqLEauH69zbcnRUSeLzfuugzL5T4aoepVGogdgv/gdUgZq
	 f9Bhyn9xylZtROm9mHzMJtgzFwwWZb1zDTMfG8EYBpkSYz86tLiO5KWaLZDh7LYzNej47
	 nasxEI7oE/TvIs4hhfcdfk5LzduSWpVmwpWzag9kiWOWAdFjpoQ5JNWJPI8BHbkzLZYce
	 sq49ptbxqeW+AY0nuS1hyoftkmQonkoMnfn/ysVnfcMhLQI+a3XeK/dsk3l27PW11lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="c9Tq/Wmb";
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360C5606A689
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 03:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 360C5606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c9Tq/Wmb
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-492f39f29c4so2781836fac.1
        for <linux-api@vger.kernel.org>; Sun, 13 Dec 2026 19:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217492; x=1797822292; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cFZX/eiiSAhfoN840ahsJu0h8lzyFiThTx1ofl4LDvI=;
        b=c9Tq/WmbEUG8/3Gt3dJ+7ChP3ve+Rlxsu9Ievoo/I9I6AwBaAdUyFvwGdEnlPlhXz3
         jptCRgR3R8D8a0Z4++maaGYpKzXsH7XbHCFG4PEz2+2G0QX8+dndb818e8qL3gZ+D8UF
         wx/JFhJkFkaPVru/eXWIFTjDGqePfeeNvS2TvKZgUtG4iOngCfP83G3humhys2TBD509
         fiC1vu51X7Wm3kryLb2dvA3qvf5xIQkB2mujG9yOgGLnyaX3U89mf5yEQye2Ufz9Ycs5
         Jhwc65/YBSFV0KJT52+2Tsa011XxcRlfWceN0TSbPzGFY26csQFqJIjb+gFU9urIbYzm
         BAxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217492; x=1797822292;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cFZX/eiiSAhfoN840ahsJu0h8lzyFiThTx1ofl4LDvI=;
        b=1vcSkSRILv4s6k0yylSkhXBP7HDi6hvxrP98lYr0RbtrJmIR9n5SQa/QjIBZIz39+e
         NEJqzhow6pB/YZmcAXrJpglXj7jrRrHv6+2Lfv1IfoXSwIbweeEZ3D/sTi5K7uarJgQR
         rW4527Kyhpl3OE44rNLMphHpaBlNsiZVXHCSM4unAkA1wPWXPFEdCgiOD7zRb/sQwyBq
         fMRGYcvZdFDjqxugb2gEadZKxNUTaQ+zJKwhp0IIZn2ahvoiGI2QkT28O3KzwK8fMMdw
         lDgTEVaiF2HVGosZQ6R87Qayj4VCSI9c2o2OhtzP8mn7G4wOOPIlDVg8jA45+CRpwQKd
         5vpA==
X-Forwarded-Encrypted: i=1; AL+hErFQ0BzW8bZgokYXOK5oIxPGKTLweId8b6j7eiRYiOsy9GyPNG//IazX0DjcBUE8puermuX4CQKjoRQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YqoThLqmW3o0jWD2ysZ5caAitP+ftsAb0Yg7SPz+oRynhGZdB
	o4v53eoUTkHZyCCy+QqQ6tFXhdAZQSoah/rOQYsXgzqdUXmRZ+2V7+BHaL9fUaQLzvQRjPJwnG+
	CncTj71DUNjHiuWraizc/hCpwYw==
X-Received: from jabgn16.prod.google.com ([2002:a05:6638:2c10:b0:620:1b60:b872])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1c84:b0:70b:af3d:2b4d with SMTP id 006d021491bc7-71c5fc15ff8mr5665179eaf.22.1797217491846;
 Sun, 13 Dec 2026 19:04:51 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:42 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-2-souravpanda@google.com>
Subject: [PATCH 1/7] dax/device: validate mmap offset alignment against dev_dax->align
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

__check_vma() requires the start and end of a device-dax mapping to be
aligned to dev_dax->align, but it never looks at the file offset.  A
caller that supplies an aligned address, either as a hint that happens
to be honoured or with MAP_FIXED, together with an offset that is only
page aligned gets a mapping.  Its PMD and PUD faults then resolve to a
physical address that is not aligned to the fault size.

Reject offsets that are not a multiple of dev_dax->align at mmap() time.
Also make the PMD and PUD fault handlers refuse to install an entry for
an unaligned physical address, as a backstop in case an aligned offset
still translates to one.

Fixes: dee410792419 ("/dev/dax, core: file operations and dax-mmap")
Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 drivers/dax/device.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/dax/device.c b/drivers/dax/device.c
index e52f4886fbaa4..9c956085d9122 100644
--- a/drivers/dax/device.c
+++ b/drivers/dax/device.c
@@ -14,8 +14,8 @@
 #include "bus.h"
 
 static int __check_vma(struct dev_dax *dev_dax, vma_flags_t flags,
-		       unsigned long start, unsigned long end, struct file *file,
-		       const char *func)
+		       unsigned long start, unsigned long end, pgoff_t pgoff,
+		       struct file *file, const char *func)
 {
 	struct device *dev = &dev_dax->dev;
 	unsigned long mask;
@@ -39,6 +39,12 @@ static int __check_vma(struct dev_dax *dev_dax, vma_flags_t flags,
 				mask);
 		return -EINVAL;
 	}
+	if (pgoff & (mask >> PAGE_SHIFT)) {
+		dev_info_ratelimited(dev,
+				     "%s: %s: fail, unaligned offset (%#lx, %#lx)\n",
+				     current->comm, func, pgoff, mask >> PAGE_SHIFT);
+		return -EINVAL;
+	}
 
 	if (!file_is_dax(file)) {
 		dev_info_ratelimited(dev,
@@ -54,7 +60,7 @@ static int check_vma(struct dev_dax *dev_dax, struct vm_area_struct *vma,
 		     const char *func)
 {
 	return __check_vma(dev_dax, vma->flags, vma->vm_start, vma->vm_end,
-			   vma->vm_file, func);
+			   vma->vm_pgoff, vma->vm_file, func);
 }
 
 static void dax_set_mapping(struct vm_fault *vmf, unsigned long pfn,
@@ -148,7 +154,7 @@ static vm_fault_t __dev_dax_pmd_fault(struct dev_dax *dev_dax,
 
 	pgoff = linear_page_index(vmf->vma, pmd_addr);
 	phys = dax_pgoff_to_phys(dev_dax, pgoff, PMD_SIZE);
-	if (phys == -1) {
+	if (phys == -1 || !IS_ALIGNED(phys, fault_size)) {
 		dev_dbg(dev, "pgoff_to_phys(%#lx) failed\n", pgoff);
 		return VM_FAULT_SIGBUS;
 	}
@@ -194,7 +200,7 @@ static vm_fault_t __dev_dax_pud_fault(struct dev_dax *dev_dax,
 
 	pgoff = linear_page_index(vmf->vma, pud_addr);
 	phys = dax_pgoff_to_phys(dev_dax, pgoff, PUD_SIZE);
-	if (phys == -1) {
+	if (phys == -1 || !IS_ALIGNED(phys, fault_size)) {
 		dev_dbg(dev, "pgoff_to_phys(%#lx) failed\n", pgoff);
 		return VM_FAULT_SIGBUS;
 	}
@@ -283,8 +289,8 @@ static int dax_mmap_prepare(struct vm_area_desc *desc)
 	 * fault time.
 	 */
 	id = dax_read_lock();
-	rc = __check_vma(dev_dax, desc->vma_flags, desc->start, desc->end, filp,
-			 __func__);
+	rc = __check_vma(dev_dax, desc->vma_flags, desc->start, desc->end,
+			 desc->pgoff, filp, __func__);
 	dax_read_unlock(id);
 	if (rc)
 		return rc;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

