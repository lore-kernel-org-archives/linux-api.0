Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702149;
	b=WzONv1JK90CtqPxkzHipRWfWOdzU1aJGDBSjzqjT8ky4ENHngPwoVKuP2whQ6mT0hp3v
	 9uK/IPJ13XYGTmvFqTt8kjhQX4q8hm4yAhdqUKdnkTCBJDpMiKOTpzyRJwKHuqIyM9Otq
	 4vmzhyWG9DnFaw+Pdw5tB5Bbjum/7ze63kTyWSKn+vwpoUzN5TRmqMUwrBaFdegDea0vk
	 wUfXPfj1xdlh+s64ao8GBaE5/fLM4DLtE5ssI1bwp8ZiqR4/8ZVpjn/M8gWr/CF6QUwCn
	 NO66CJA24eSQZYGjZOP+dvjw9BRd86Bf6IvEA//oyUAJwRbOQjDmxNRqp2EA2R7j6sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b1G/cArOSxyrq+fIxViXwLWA1Yo6KXdTrAIg8FA6YX0=;
	b=czeSMOLz9ACYaZbaczPuAK4660m8kVVqZ4G+Yf8KqCEcJy+3+kTpcEgetyeZoc6SnHum
	 MyhjwD3jGNJBbc5NShE74J4Mh0Y9nbtx5iCaFPebhUHq2zngf0hU7zNyIAB1/w/5x0j0J
	 Ge862fh+cz9FcS4ZagOJskqsurugxNuM+0Nbj6LHmLyJ1r98b6xpZWdF6i/BBrmfyFJRB
	 MmBBnWe+KEyyDm0gAlaQIgLOl4a2ZeaeioTABmP5bPZSTsJwcgyfjsCpdvYddu5/NSijc
	 jwNpUrhNPWW7geyRcEA/rp/RO83+sFZ6/2gUlbpuBDcNjP5eYvBlJ6sqe75KQqiFTqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FuQvZdV1;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D999606A32F
	for <linux-api@vger.kernel.org>; Sat, 19 Dec 2026 17:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D999606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FuQvZdV1
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f05b465cd1so16311775ad.3
        for <linux-api@vger.kernel.org>; Sat, 19 Dec 2026 09:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702149; x=1798306949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b1G/cArOSxyrq+fIxViXwLWA1Yo6KXdTrAIg8FA6YX0=;
        b=FuQvZdV1wMsFqM45YnJjJvmLaYb+NHjzgKOZieqPBjwyi0l39eHRz1l89CGrO4DaW8
         Ik64NyCz/EvnSuUckrUKBIYf6JMRt8O2xq5EG1NIagu7wDvb+g6jAGZdHExaR4c4qoSA
         yx0ScE+2uqSXiRT1iNknM/FJeuXv1dh/5zuAqjWYboShjkBgZf5DQ61ZgJ6NA0bm1+Y8
         AiNSCgA64MQqKdL+K1fhO7EJG3YKF8oseM9vGJiJIbKZYOOJhp2rWhUXbDwIaEq6YhnP
         6iMTwwYVZ6LKSDKUm73Y1jZf+CZaEcoMGssV1EBnDNVrggkJXH8Ps97sdI/hZentgdfn
         1aDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702149; x=1798306949;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b1G/cArOSxyrq+fIxViXwLWA1Yo6KXdTrAIg8FA6YX0=;
        b=FbfOC3ecyT9QlJ4S/4KtDbAhoRRJwRP6vpR3V/D7PwshlbOKfgUqTP2Q/wrL6iP7bC
         Yod0eOGkbChNqLvmViH1I1zqtYTMvpDMPojomDwvFTS9hVrRRPh5VNIixNctkaUI6A7D
         3ZH8Rs0LUM9/qw3XW89biygp7bsbWcBVVYHfXBzkgqzDDdi96h7G32ai0sYfn8nD5QdP
         JyOi1gwP0+n2p+ghat/viipqkVb1rUY8XQDisonmjwHm+L31mCa9whYc2rdvr+Eoqv++
         ZZ/VcQd+y07tzazrbTO/DRYTCh/Ts+zB0Q0ndpOZfYF4Vn6pYozXc2jcKpm8B7ou67Dx
         /deg==
X-Forwarded-Encrypted: i=1; AL+hErGw9U0gVYiyD8Jvc4sHqK1cUxlM4BRp3mBkfaUZL4AZZFwYEV9RaAIVWSSpFzJT+ZdrrcI+arC3rVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKEu/HhiT0/5aMLaVaWT69IjntntpmFrRLfTOl2+75UlZAypfo
	J1pgtqCtJVFtEM6Jjqsihk0S7BSaGjdsN/R432u6kn1e8CknqMfhzqH2
X-Gm-Gg: AZFdTZedHiWt0d0Coolmypjq+dRrVle4tvjLb/3hgiv7qv+Jm3Gs1NkY5xHvQbSan9d
	cvbEGBtu0BO0xOdyUdORuwKY8NmPijqduAuxvNoyrRNvnxYXLEFF1Z5hG8gEgMnBo2n1P39HAcx
	0K0G7wD2fqNA79iGvSWjAbSuAyHRsk2P7TpAD1dsE1PqN9qkCfK7UmFk0XHB5u37KiDNW57L7MK
	hDFjEq5mMprW27oqeo7WUwG3FOvE+4Z4vmFt1+mRl5BvVTfAFVoQ6PWOueZxNFrmtC1mK56oxYT
	AZhpnUAn5pHXE3tkO8cPNSqLlGlHkV2kOJ3XtMRDrw8Gc6CiSEtGyPbW/+6oGqDbi5YoPmewAO5
	4ascqVWDu1ftOqqCSaVF6WjTuVjRHpWxPMFTaDRBh3LTOwVUk4bpbuslAFMtdTCVSefh0MSfv7y
	CVpTJJjmyBz4KzcuoXlTnXa5kkXyX7kf12XLt+nAcxtyS/P+x1oqgrYxrof7DVYgBxIggnaAzCN
	8UJZA/Qn/fUl/cN8yacWBt06OrqJsdcKE5HNMuLKa52PWKtdKApMiR9U7wW70WI1LCAR7UVJGPW
	gW9R+wnrbbmsTXZVpCL7C/GIrlw+6Kf3LEFZp9XHQ6UYkigt7THqlTtESjbyzf7oRsroF9FfzrM
	=
X-Received: by 2002:a17:90b:5107:b0:3b9:9dff:b5e8 with SMTP id 98e67ed59e1d1-3b9b3c23eecmr1658845a91.48.1797702148576;
        Sat, 19 Dec 2026 09:42:28 -0800 (PST)
Received: from IdeaPad.tailceb3a3.ts.net ([2401:4900:1c52:7e2d:ae38:cc9:dee9:6aea])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b2125730sm1667752a91.1.2026.12.19.09.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:42:28 -0800 (PST)
From: Daksh Sahni <swizzguy76@gmail.com>
To: karol.wachowski@linux.intel.com,
	andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org
Cc: lizhi.hou@amd.com,
	dri-devel@lists.freedesktop.org,
	linux-api@vger.kernel.org,
	Daksh Sahni <swizzguy76@gmail.com>
Subject: [PATCH] accel/ivpu: Enforce DRM_IVPU_BO_MAPPABLE on mmap and preemption buffers
Date: Sat, 19 Dec 2026 23:10:47 +0530
Message-ID: <20261219174047.135371-1-swizzguy76@gmail.com>
X-Mailer: git-send-email 2.53.0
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
using mmap()", but ivpu_gem_funcs.mmap is drm_gem_shmem_object_mmap(),
which never looks at the flag. Any BO can be mmapped through the offset
returned by DRM_IOCTL_IVPU_BO_INFO, or through a dma-buf exported from
it.

Commit 0bf37f45d5c4 ("accel/ivpu: Add support for user-managed
preemption buffer") relies on the flag to keep user-supplied preemption
buffers out of CPU reach: ivpu_job_prepare_bos_for_submit() rejects a
preemption buffer that has DRM_IVPU_BO_MAPPABLE set. Because mmap
ignores the flag, the check is bypassed by creating the BO without
DRM_IVPU_BO_MAPPABLE and mmapping it anyway. Userptr BOs bypass it too:
DRM_IOCTL_IVPU_BO_CREATE_FROM_USERPTR does not accept the flag, yet the
backing pages are the caller's own memory. In both cases user space can
modify the state the firmware saves to and restores from the preemption
buffer while the job is preempted.

Make mmap of a native ivpu BO fail with -EINVAL unless the BO was
created with DRM_IVPU_BO_MAPPABLE. Imported BOs keep going through the
exporter's mmap, which owns their CPU access policy. Also reject
imported BOs, which include userptr BOs, as preemption buffers.

User space that mmaps a BO created without DRM_IVPU_BO_MAPPABLE now
gets -EINVAL. The Level Zero NPU driver only mmaps BOs it created with
the flag, and allocates its preemption buffers without it.

Fixes: 0bf37f45d5c4 ("accel/ivpu: Add support for user-managed preemption buffer")
Signed-off-by: Daksh Sahni <swizzguy76@gmail.com>
---

Notes:
    Tested on a Meteor Lake NPU (8086:7d1d, firmware vpu_37xx_v1.bin
    20261028) with the patch applied to the v7.0 driver: a BO created
    without DRM_IVPU_BO_MAPPABLE could be mmapped and written before the
    patch, and mmap fails with -EINVAL after it. BOs created with the flag
    still map. The preemption buffer check in the submit path is not
    runtime tested.

 drivers/accel/ivpu/ivpu_gem.c | 15 ++++++++++++++-
 drivers/accel/ivpu/ivpu_job.c |  5 +++++
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/ivpu/ivpu_gem.c b/drivers/accel/ivpu/ivpu_gem.c
index c521a53f89bb..bdba23c3cc6b 100644
--- a/drivers/accel/ivpu/ivpu_gem.c
+++ b/drivers/accel/ivpu/ivpu_gem.c
@@ -344,6 +344,19 @@ static enum drm_gem_object_status ivpu_gem_status(struct drm_gem_object *obj)
 	return status;
 }
 
+static int ivpu_gem_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
+{
+	struct ivpu_bo *bo = to_ivpu_bo(obj);
+
+	/* Imported BOs are mapped through the exporter, which owns CPU access policy */
+	if (!drm_gem_is_imported(obj) && !ivpu_bo_is_mappable(bo)) {
+		ivpu_dbg(ivpu_bo_to_vdev(bo), IOCTL, "BO %pe is not mappable\n", bo);
+		return -EINVAL;
+	}
+
+	return drm_gem_shmem_object_mmap(obj, vma);
+}
+
 static const struct drm_gem_object_funcs ivpu_gem_funcs = {
 	.free = ivpu_gem_bo_free,
 	.open = ivpu_gem_bo_open,
@@ -353,7 +366,7 @@ static const struct drm_gem_object_funcs ivpu_gem_funcs = {
 	.get_sg_table = drm_gem_shmem_object_get_sg_table,
 	.vmap = drm_gem_shmem_object_vmap,
 	.vunmap = drm_gem_shmem_object_vunmap,
-	.mmap = drm_gem_shmem_object_mmap,
+	.mmap = ivpu_gem_mmap,
 	.status = ivpu_gem_status,
 	.vm_ops = &drm_gem_shmem_vm_ops,
 };
diff --git a/drivers/accel/ivpu/ivpu_job.c b/drivers/accel/ivpu/ivpu_job.c
index 3d1ba1aa7eea..8a866a5b9860 100644
--- a/drivers/accel/ivpu/ivpu_job.c
+++ b/drivers/accel/ivpu/ivpu_job.c
@@ -874,6 +874,11 @@ ivpu_job_prepare_bos_for_submit(struct drm_file *file, struct ivpu_job *job, u32
 			ivpu_dbg(vdev, IOCTL, "Preemption buffer cannot be mappable\n");
 			return -EINVAL;
 		}
+		/* Imported and userptr BOs stay CPU accessible regardless of BO flags */
+		if (drm_gem_is_imported(&preempt_bo->base.base)) {
+			ivpu_dbg(vdev, IOCTL, "Preemption buffer cannot be imported\n");
+			return -EINVAL;
+		}
 		job->primary_preempt_buf = preempt_bo;
 	}
 

base-commit: b8aedefa151e1ed1e9bfae116f751307173fa179
-- 
2.53.0

