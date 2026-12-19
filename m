Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797705119;
	b=GUqKqWZpHMvRBKpO65VUWSW+d8uTk7D4nEo4BwMYezqXHL+F3vrxhWqzGptpq1QGJoji
	 tYs1WVuOLUCEq53OGCpEZq4bbXZ0K5tjAhH0JTXPOeFAcv59/QPDYy95f3I2sUIiLEZvC
	 b1rBAX7Rm5c4ETJWPzn1iNlUCdDwnucnuUAwc+p83G+Tuqip9Qaa/XbWosgFqvYOc7JAJ
	 RleS6fVrYK1C72u3bsOBUvAjGVGnm0jovVG2ci4/UXZ+81MkJ3IAqfM9uEXiUIzqejN1l
	 AJjtR/8KPuf97nb8l9wMmw18j9o5E4U+BGiHQmQue8aVjl6SqK56OdM/3/gCZHuL6MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QrfwWXMaMsXZ3ZCOYRMQ3SM4ePqjsG8N8cBBtepjaTA=;
	b=u8nNyVB35aNkDx0lrGV++VqvamD/X/RH2HTv8MVc5ppFghAo+jE3Ifkf5AnvbptkKhDa
	 jYniLttcBnTflqALTgCGijs+Gr5YuJOtqL6BKilh7HOGIjFwxj7WgtpJe3bRgGt88WO5l
	 Y3gr1z6OpwZVQzz/pB5TL9tlfkQOKjeSqvVde2KqH1nx/7K0Ufvs+B0/wTAswtwaapy8b
	 j0EAwl2F9FQeSIt/d6DVJvR5HXupy5o3Ldlo1D7Gt3I+NXaKpTGbwTd4hl26Jm7QXpXj8
	 xmL9D0BFcNWeYzH70DC5XUuTEd35LXMs1hwuYMc/HmoahJ22mxQtxCD9plFiuEKFHJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Atgvzr3s;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1295606A32F
	for <linux-api@vger.kernel.org>; Sat, 19 Dec 2026 18:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1295606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Atgvzr3s
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b9ad194012so305648a91.0
        for <linux-api@vger.kernel.org>; Sat, 19 Dec 2026 10:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797705118; x=1798309918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QrfwWXMaMsXZ3ZCOYRMQ3SM4ePqjsG8N8cBBtepjaTA=;
        b=Atgvzr3sT7sOWvvz8jWUcNZ6RWounQGzFcMuM7U3iv2MJiG8Z0/jpUl1HVNFw84Hcb
         2tO2Lrx98Ay/phFluaOSirpPJzhknDJBJB+fV0ddgUDeUlmufsJwvuU/FMc5SzENtO8F
         85sy12qyeAbnqLnmuBxVjt9jxvOF032/u8SnsGcSn34CYGaJ4697Aaa78NAlXssU/biI
         HucV4ckPeo32gc0ttCB42JBUTC2sS5stuFJKgnt2+QHc30Y8M1m4vu71ey71e5O5bDB1
         HS4h16a+oLTCGxgXlRdGH91rV1elONNzGPoJQgq1Db4b5iOlXti/QoXfGA2jLIXXwWAl
         TVQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797705118; x=1798309918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QrfwWXMaMsXZ3ZCOYRMQ3SM4ePqjsG8N8cBBtepjaTA=;
        b=0cGJ4uH2kPNjuppYo2IrsjCJn93EoTPUu35zZIObpsbto1218F7T1211BrnR8PO6d+
         eCo2hVlTj/PXU/nao68WdBE2+OcK8FS9MC4lFIoglPxrzDaEPXLpyynfNXQQaenXdCMO
         qO3VPmMS/rBVjiSI1fG6PzdtQxg1h+OfxCxHmpyUAMDyx+vYhYdGcss6Wfify32wGMho
         x09DkFqOpt5KYFKOl5mG8Inw+EuLmdf8071BPXQMkP1dX8HVy6wks8ZKFvSv8gyZFEw3
         DT5ODO8Kt6LUyxQa6gI/6TjUI6QGgst8NXizNaJ+noxSQLmUQCxJrMxe7Vf9JEGFp9Po
         EH7A==
X-Forwarded-Encrypted: i=1; AL+hErENYWBRu9F7aoHWiBDIPluHI33RGwWACpeBiOg67WGuWqlqsi5dQZ//HWgFOAbnEYftZLzMPscIn8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVD8sZesLr7lL6unY4pJx7K6+Vo8eXlvgVGVOoPyLQC7V6Gf1B
	AIkF/zL3qndxk5WKrBNhVz4g475biQgwIER0imMRdGOW3EkueAmzRLRc
X-Gm-Gg: AZFdTZcoJvOnxiS8w1q+070bQdJGm/AH673oZZardnC8wfZLhOesjUPQDRU/uuNMXsE
	dBhDlZBwrYQIOJ5AYvnCgKw1RBq21D39hPG2J5RDqxaut26yqRthMZjtPWTOM0tH7Gk/nbZ0+pB
	oemhYZhdid2U5AKIQUhWbYKlcI3Ua5XWqYHi9fLZLPQdgGC1scn55s65m0EyRqP3YhhiA8TRDod
	P4SnQrPfYXuHCSD/ig0YuZHzuFoU22n690tEN4/yEd/BuLqAfZ5ntr+I6hmaeyVDMimU4K3tCHp
	FE7KUXLR4pQkMdOB9SaOeFBTVMI2ITh+p9zFMpnJzzd50ARzE1NfIluFEHJCLJJKM9wQ887qT2z
	iDJjraoAfl6uNVBLAWGjcLLY4TTJO/b4KzA4D0+QwV0WtpJv7R7ZLjThx+J4tsoUmu2ilZNS/+1
	6kcaE7QJEiiy+aLBSb19NyPyM5MkbqtlKJsJUB0OpJS9kF1byZc/BWPZpg6iyLrN63HGPlIWHQ1
	J4iM821z7FiJJeHdy2DoX0S9LCqWc+KYcxd+nmkTLC1yYC7VtowqzYIOwjZjo27M+vlRTRNFdVo
	xBpetsslImFtJJLdUAuHrHxaa8M/mleEW6eJfTNEhmtGVGOgmdE3h72Pm3TGghmmC6wfNo5ShQ=
	=
X-Received: by 2002:a17:90b:5903:b0:3b9:7cd0:2eac with SMTP id 98e67ed59e1d1-3b9b3878b13mr1956614a91.9.1797705117552;
        Sat, 19 Dec 2026 10:31:57 -0800 (PST)
Received: from IdeaPad.tailceb3a3.ts.net ([2401:4900:1c52:7e2d:ae38:cc9:dee9:6aea])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9bd24664csm1524579a91.2.2026.12.19.10.31.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:31:57 -0800 (PST)
From: Daksh Sahni <swizzguy76@gmail.com>
To: karol.wachowski@linux.intel.com,
	andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org
Cc: lizhi.hou@amd.com,
	dri-devel@lists.freedesktop.org,
	linux-api@vger.kernel.org,
	Daksh Sahni <swizzguy76@gmail.com>
Subject: [PATCH v2 2/3] accel/ivpu: Restore DRM_IVPU_BO_MAPPABLE enforcement for mmap
Date: Sun, 20 Dec 2026 00:00:14 +0530
Message-ID: <20261219183015.155097-3-swizzguy76@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219183015.155097-1-swizzguy76@gmail.com>
References: <20261219183015.155097-1-swizzguy76@gmail.com>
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

The uapi documents DRM_IVPU_BO_MAPPABLE as "Buffer object can be mapped
using mmap()" and the mmap_offset returned by DRM_IOCTL_IVPU_BO_INFO as
"0 in case the BO is not mappable". The driver used to implement this
by creating an mmap offset only for BOs with the flag.

Commit 8d88e4cdce4f ("accel/ivpu: Use GEM shmem helper for all
buffers") moved BO allocation to drm_gem_shmem_create(), which always
creates an mmap offset, and replaced ivpu_bo_mmap() with
drm_gem_shmem_object_mmap(), which does not look at the flag. Since
then every BO can be mmapped, both through DRM_IOCTL_IVPU_BO_INFO and
through a dma-buf exported from it, and BO_INFO never returns 0.

Commit 0bf37f45d5c4 ("accel/ivpu: Add support for user-managed
preemption buffer") relies on the flag: a preemption buffer passed to
DRM_IOCTL_IVPU_CMDQ_SUBMIT is rejected if it has DRM_IVPU_BO_MAPPABLE
set. A BO created without the flag passes that check and can still be
mmapped. This does not cross a privilege boundary: the preemption
buffer is mapped read-write in the submitter's own NPU context, so the
submitter's jobs can already write to it with VPU_CMD_MEMORY_FILL or
VPU_CMD_COPY. The flag is simply not doing what the uapi says.

Treat a native ivpu BO created without DRM_IVPU_BO_MAPPABLE as not
mappable: refuse mmap and report mmap_offset 0 for it, as the driver
did before the switch to the shmem helpers. Imported BOs keep going
through the exporter, which owns their CPU access policy.

User space that mmaps a BO created without DRM_IVPU_BO_MAPPABLE now
gets -EINVAL. The Level Zero NPU driver only mmaps BOs it created with
the flag.

Fixes: 8d88e4cdce4f ("accel/ivpu: Use GEM shmem helper for all buffers")
Signed-off-by: Daksh Sahni <swizzguy76@gmail.com>
---
 drivers/accel/ivpu/ivpu_gem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/accel/ivpu/ivpu_gem.c b/drivers/accel/ivpu/ivpu_gem.c
index b62c9dd00504..009af74b7382 100644
--- a/drivers/accel/ivpu/ivpu_gem.c
+++ b/drivers/accel/ivpu/ivpu_gem.c
@@ -353,7 +353,7 @@ static bool ivpu_gem_is_mmappable(struct drm_gem_object *obj)
 	if (drm_gem_is_imported(obj))
 		return obj->dma_buf;
 
-	return true;
+	return ivpu_bo_is_mappable(to_ivpu_bo(obj));
 }
 
 static int ivpu_gem_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
-- 
2.53.0

