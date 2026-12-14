Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217497;
	b=dF6gq7pYhOEa23QnK7Cg0uxZT7ilrCmhqHHHeLw06eEwJUrQ5kRvidduBzwpOZyVSR6d
	 CejFzwV/VaJbSIFiXl28COlO9nr3aswN9U3USkp1yrfFqZRn0zivgvhwD4WmEuBSp5Y35
	 T0gEDXUtc1MaM88Wm4BB9XkQe6lK02tQh8M53Hgl3wD7xoRfQOhwnGDbhHAsRSYBhAxjr
	 0T7EoDp5X3A9nMCVWeUYhjQMjuj9FXPSvQ/i5Z88Htk4YyGHpYgoh5hpqvOcFnDTcurho
	 PgE/FQovOg6JmCc81ykIlEiyoIvvbMJj48Eo5RIfnTrMEesI/KwyUvqnn+yUYZowJLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=nOgoDnWS0MuYL/gPPqiIEOpfqPzT11+pS+mtPa67KyE=;
	b=b2eztYKAWT5fnildLO5QUvYAQ4972adv0WvpUf1sEd6JfT/9g83T9PkzJc+IJCsz4OtO
	 3RFpT7MD1Hya0j7Auo2afALTm+MKiH4Se6Zgm5ad9sET5Ij0TWczzJ0BoieXLdin17WuU
	 zRjkuDhEOzaHGq4sJtFGERjmzNJwGGIrOaf+MmwGajCBv4hnxjHkKd6zhDhpc3rhPXsn6
	 bphFmdwiKYpLnd/A6xBrqeoMALrNlJMqBAVBoLUG+ro2waQ3pLsjfOcWqGXt0qMdMetH5
	 ZDZo+cZqDU8mZlToNqWg4vLb2JIHLz/y524RVoVmHtEMHj7C9QMEI5SgNIWxrlCY6CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="c5/mlyZi";
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9FB360A261B
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 03:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9FB360A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c5/mlyZi
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4a41f46d629so4067779b6e.3
        for <linux-api@vger.kernel.org>; Sun, 13 Dec 2026 19:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217496; x=1797822296; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nOgoDnWS0MuYL/gPPqiIEOpfqPzT11+pS+mtPa67KyE=;
        b=c5/mlyZiRNbjBygbZYqI7e4arqadTOzOr5nEWN0BqF3p/sOkGhGyQi9mAwwftHMAAQ
         RQm7TrUUcyc12fQQtnIhpq7TsAeYR/Z942Sos6UQiNeZJ/MB2cvI+QtH56w4+zTdq++A
         hCAur/hI4oGVH1+34JCsBevU8qG0S/p6HXle7G3N1ITIJKMzUwXUtgykZrPTZC/12w3w
         QHVg+z52QskL4XlltGg0Mvrq1Y6KhZUORsvG8rt4gNks7siETv7F5OyUNxUICE+LTKSq
         X64z4bPosExOdre9A2OaQ61p7j7ZAeyFJbHhA9PDXI+74+DdccJY6VH/EMqnmuMiBHW4
         9aKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217496; x=1797822296;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nOgoDnWS0MuYL/gPPqiIEOpfqPzT11+pS+mtPa67KyE=;
        b=nPYx/GeaKti5OZvFPk/WgtdqCApdtGRa6Cyl/tIYlM4F7+nm2hR1NIHdNQbcDChjHV
         wBuYZtaV4s8jahVA3mfODx/mGT9QM/izTDN6sNZxR8OyL4zkpvBiy8HheTOqslexyoz+
         7d5jKOTZeY8pvZunWqDvsP9SZMuvj8UDh2ocIqSsdMB064tSnDeFyrklp97X/3lQHTj9
         3DbacIKYf2s6bDfw5kmEGVbo5fx0FigHbM9XwMIGwkgBoxshfrc7wZWp5o0RmRpV9iTu
         r6t+HWQKyI6IzkuCCcuUk2FFlSJZuBcSbNElnBBwrUU9xPyDe9yy/W81Kmqhbjrbn8ga
         425g==
X-Forwarded-Encrypted: i=1; AL+hErGjEEVWUYQZDuEeoYfkum5CK/Ti1plF3oRP3M0vN7I7saN2MWBA0EMY5IoL5epWXrsx/9C+7TQbRDw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9z3j4ddJD2BqLTlEIY5U5uEBiTNl3dDlv+LbsaakKbA3TLVYYf
	yWIzupy5wiYta4lb/C40eJcn4xV+fEFejgc7PKfUcA2H6uMN3+S0em7XYunFt3IO9qPa/hlLDYh
	ChqhfEbkjI4yPVekZIAE+QJLI+A==
X-Received: from jabkc9.prod.google.com ([2002:a05:6638:a509:b0:601:e61d:c88c])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:81e:b0:71a:e1a9:4b74 with SMTP id 006d021491bc7-71c6250a296mr5071792eaf.72.1797217495488;
 Sun, 13 Dec 2026 19:04:55 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:45 +0000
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
Message-ID: <20261214030448.2826328-5-souravpanda@google.com>
Subject: [PATCH 4/7] virtio_pmem: add VIRTIO_PMEM_F_DISCARD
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

A virtio-pmem guest can ask the host to flush the region, but it cannot
tell the host that part of the region is no longer needed.  The host has
to preserve every page the guest ever touched for as long as the device
exists.

Add a discard request, negotiated with a new feature bit
VIRTIO_PMEM_F_DISCARD.  The device advertises two config fields:
discard_granularity, the alignment in bytes that offsets and lengths
must respect, and max_discard_extents, the number of extents it accepts
per request.  A request carries a count followed by {offset, len}
extents relative to the start of the region.  The device validates every
extent before it releases anything and completes the request once all
of them are released, after which the guest reads zeroes from those
ranges.  The status word, so far only zero or non-zero, gets named
values so the device can tell an invalid request from an I/O error.

The driver does not trust the advertised values.  A granularity that is
not a power of two or is smaller than PAGE_SIZE, or an extent count of
zero, turns the feature off, both when features are validated and when
the config is read again in probe.  A discard status the driver does not
know is treated as -EIO.  Flush is unchanged and still turns any non-zero
status into -EIO.

Discard requests go through virtio_pmem_submit() like flushes and are
serialized with them by flush_lock.  A call with more ranges than the
device accepts is split into several requests, so a failure part way
through leaves the earlier requests applied.

The request is installed as the discard operation of the nd_region, so
device-dax can use it in a later patch without knowing about virtio.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 drivers/nvdimm/nd_virtio.c       | 81 +++++++++++++++++++++++++++++++-
 drivers/nvdimm/virtio_pmem.c     | 31 ++++++++++++
 drivers/nvdimm/virtio_pmem.h     |  5 ++
 include/uapi/linux/virtio_pmem.h | 49 ++++++++++++++++++-
 4 files changed, 163 insertions(+), 3 deletions(-)

diff --git a/drivers/nvdimm/nd_virtio.c b/drivers/nvdimm/nd_virtio.c
index b99679611f5c8..1b13d68f2ca0c 100644
--- a/drivers/nvdimm/nd_virtio.c
+++ b/drivers/nvdimm/nd_virtio.c
@@ -38,7 +38,7 @@ static bool virtio_pmem_req_done(struct virtio_pmem_request *req)
 
 static void virtio_pmem_complete_err(struct virtio_pmem_request *req)
 {
-	req->resp.ret = cpu_to_le32(1);
+	req->resp.ret = cpu_to_le32(VIRTIO_PMEM_RESP_TYPE_EIO);
 	virtio_pmem_signal_done(req);
 }
 
@@ -128,7 +128,7 @@ void virtio_pmem_host_ack(struct virtqueue *vq)
 	while ((req_data = virtqueue_get_buf(vq, &len)) != NULL) {
 		virtio_pmem_clear_inflight(vpmem, req_data);
 		virtio_pmem_wake_one_waiter(vpmem);
-		if (READ_ONCE(vpmem->broken))
+		if (READ_ONCE(vpmem->broken) || len < sizeof(req_data->resp))
 			virtio_pmem_complete_err(req_data);
 		else
 			virtio_pmem_signal_done(req_data);
@@ -138,6 +138,22 @@ void virtio_pmem_host_ack(struct virtqueue *vq)
 }
 EXPORT_SYMBOL_GPL(virtio_pmem_host_ack);
 
+/* Translate a VIRTIO_PMEM_RESP_TYPE_* wire status into an errno. */
+static int virtio_pmem_resp_to_errno(u32 ret)
+{
+	switch (ret) {
+	case VIRTIO_PMEM_RESP_TYPE_OK:
+		return 0;
+	case VIRTIO_PMEM_RESP_TYPE_EINVAL:
+		return -EINVAL;
+	case VIRTIO_PMEM_RESP_TYPE_ENOTSUP:
+		return -EOPNOTSUPP;
+	case VIRTIO_PMEM_RESP_TYPE_EIO:
+	default:
+		return -EIO;
+	}
+}
+
 /*
  * Submit one request buffer to the device and wait for the host to complete
  * it.  Takes ownership of @req_data and drops the caller's kref before
@@ -282,6 +298,67 @@ static int virtio_pmem_flush(struct nd_region *nd_region)
 	return status ? -EIO : 0;
 }
 
+struct virtio_pmem_discard_request {
+	struct virtio_pmem_request base;
+	struct virtio_pmem_discard_req dreq;
+};
+
+/* virtio_pmem_req_release() frees the allocation through &base */
+static_assert(offsetof(struct virtio_pmem_discard_request, base) == 0);
+
+/**
+ * virtio_pmem_discard - ask the host to release the backing of ranges
+ * @nd_region: region created by virtio_pmem_probe()
+ * @ranges: physical address ranges (inclusive end), validated by
+ *          nvdimm_discard()
+ * @nr: number of ranges
+ *
+ * Sends the ranges in requests of at most vpmem->max_discard_extents
+ * extents.  The host releases all extents of a request, or none if it
+ * rejects one, before completing it; the ranges then read back as zeroes.
+ * A failure leaves the requests sent before it applied.
+ *
+ * Return: 0 on success, -ENOMEM, or the error reported by the host.
+ */
+int virtio_pmem_discard(struct nd_region *nd_region, const struct range *ranges,
+			unsigned int nr)
+{
+	struct virtio_device *vdev = nd_region->provider_data;
+	struct virtio_pmem *vpmem = vdev->priv;
+	struct virtio_pmem_discard_request *vreq;
+	unsigned int i, chunk;
+	u32 status;
+	int err;
+
+	for (; nr; ranges += chunk, nr -= chunk) {
+		chunk = min(nr, vpmem->max_discard_extents);
+		vreq = kzalloc(struct_size(vreq, dreq.extents, chunk),
+			       GFP_NOIO);
+		if (!vreq)
+			return -ENOMEM;
+
+		vreq->dreq.type = cpu_to_le32(VIRTIO_PMEM_REQ_TYPE_DISCARD);
+		vreq->dreq.count = cpu_to_le16(chunk);
+		for (i = 0; i < chunk; i++) {
+			vreq->dreq.extents[i].offset =
+				cpu_to_le64(ranges[i].start - vpmem->start);
+			vreq->dreq.extents[i].len =
+				cpu_to_le64(range_len(&ranges[i]));
+		}
+
+		err = virtio_pmem_submit(vpmem, &vreq->base, &vreq->dreq,
+					 struct_size(&vreq->dreq, extents,
+						     chunk), &status);
+		if (err)
+			return err;
+		err = virtio_pmem_resp_to_errno(status);
+		if (err)
+			return err;
+	}
+	return 0;
+}
+EXPORT_SYMBOL_GPL(virtio_pmem_discard);
+
 static void virtio_pmem_flush_work(struct work_struct *work)
 {
 	struct virtio_pmem_flush_work *flush;
diff --git a/drivers/nvdimm/virtio_pmem.c b/drivers/nvdimm/virtio_pmem.c
index 3e06ff34c4afc..f654c4b0af283 100644
--- a/drivers/nvdimm/virtio_pmem.c
+++ b/drivers/nvdimm/virtio_pmem.c
@@ -45,9 +45,22 @@ static void virtio_pmem_del_vqs(struct virtio_pmem *vpmem)
 	vpmem->req_vq = NULL;
 }
 
+/* Read the discard parameters; false if the device advertises unusable ones */
+static bool virtio_pmem_discard_config(struct virtio_device *vdev,
+				       u64 *granularity, u32 *max_extents)
+{
+	virtio_cread_le(vdev, struct virtio_pmem_config, discard_granularity,
+			granularity);
+	virtio_cread_le(vdev, struct virtio_pmem_config, max_discard_extents,
+			max_extents);
+	return nvdimm_discard_granularity_valid(*granularity) && *max_extents;
+}
+
 static int virtio_pmem_validate(struct virtio_device *vdev)
 {
 	struct virtio_shm_region shm_reg;
+	u64 granularity;
+	u32 max_extents;
 
 	if (virtio_has_feature(vdev, VIRTIO_PMEM_F_SHMEM_REGION) &&
 		!virtio_get_shm_region(vdev, &shm_reg, (u8)VIRTIO_PMEM_SHMEM_REGION_ID)
@@ -56,6 +69,13 @@ static int virtio_pmem_validate(struct virtio_device *vdev)
 				VIRTIO_PMEM_SHMEM_REGION_ID);
 		__virtio_clear_bit(vdev, VIRTIO_PMEM_F_SHMEM_REGION);
 	}
+	if (virtio_has_feature(vdev, VIRTIO_PMEM_F_DISCARD) &&
+	    (!vdev->config->get ||
+	     !virtio_pmem_discard_config(vdev, &granularity, &max_extents))) {
+		dev_notice(&vdev->dev,
+			   "invalid discard config, disabling discard\n");
+		__virtio_clear_bit(vdev, VIRTIO_PMEM_F_DISCARD);
+	}
 	return 0;
 }
 
@@ -66,6 +86,8 @@ static int virtio_pmem_probe(struct virtio_device *vdev)
 	struct virtio_pmem *vpmem;
 	struct resource res;
 	struct virtio_shm_region shm_reg;
+	u64 granularity;
+	u32 max_extents;
 	int err = 0;
 
 	if (!vdev->config->get) {
@@ -133,6 +155,14 @@ static int virtio_pmem_probe(struct virtio_device *vdev)
 	}
 
 	ndr_desc.flush = async_pmem_flush;
+	/* The config is read again here, so it is checked again */
+	if (virtio_has_feature(vdev, VIRTIO_PMEM_F_DISCARD) &&
+	    virtio_pmem_discard_config(vdev, &granularity, &max_extents)) {
+		vpmem->max_discard_extents =
+			min_t(u32, max_extents, ND_DISCARD_MAX_RANGES);
+		ndr_desc.discard = virtio_pmem_discard;
+		ndr_desc.discard_granularity = granularity;
+	}
 	ndr_desc.provider_data = vdev;
 	set_bit(ND_REGION_PAGEMAP, &ndr_desc.flags);
 	set_bit(ND_REGION_ASYNC, &ndr_desc.flags);
@@ -219,6 +249,7 @@ static int virtio_pmem_restore(struct virtio_device *vdev)
 
 static unsigned int features[] = {
 	VIRTIO_PMEM_F_SHMEM_REGION,
+	VIRTIO_PMEM_F_DISCARD,
 };
 
 static struct virtio_driver virtio_pmem_driver = {
diff --git a/drivers/nvdimm/virtio_pmem.h b/drivers/nvdimm/virtio_pmem.h
index 81082a4a215b3..82377a1ffe902 100644
--- a/drivers/nvdimm/virtio_pmem.h
+++ b/drivers/nvdimm/virtio_pmem.h
@@ -68,10 +68,15 @@ struct virtio_pmem {
 	/* Memory region information */
 	__u64 start;
 	__u64 size;
+
+	/* Extents per discard request, set if VIRTIO_PMEM_F_DISCARD is used */
+	u32 max_discard_extents;
 };
 
 void virtio_pmem_host_ack(struct virtqueue *vq);
 void virtio_pmem_mark_broken(struct virtio_pmem *vpmem);
 void virtio_pmem_drain(struct virtio_pmem *vpmem);
 int async_pmem_flush(struct nd_region *nd_region, struct bio *bio);
+int virtio_pmem_discard(struct nd_region *nd_region, const struct range *ranges,
+			unsigned int nr);
 #endif
diff --git a/include/uapi/linux/virtio_pmem.h b/include/uapi/linux/virtio_pmem.h
index ede4f3564977d..2698f7a7410a2 100644
--- a/include/uapi/linux/virtio_pmem.h
+++ b/include/uapi/linux/virtio_pmem.h
@@ -17,6 +17,11 @@
 /* Feature bits */
 /* guest physical address range will be indicated as shared memory region 0 */
 #define VIRTIO_PMEM_F_SHMEM_REGION 0
+/*
+ * Device supports VIRTIO_PMEM_REQ_TYPE_DISCARD: the guest can ask the host
+ * to release the backing store of ranges of the pmem region.
+ */
+#define VIRTIO_PMEM_F_DISCARD 1
 
 /* shmid of the shared memory region corresponding to the pmem */
 #define VIRTIO_PMEM_SHMEM_REGION_ID 0
@@ -24,12 +29,29 @@
 struct virtio_pmem_config {
 	__le64 start;
 	__le64 size;
+	/*
+	 * Valid when VIRTIO_PMEM_F_DISCARD is negotiated:
+	 * @discard_granularity: power-of-2 byte alignment (>= PAGE_SIZE) for
+	 *   discard extent offsets and lengths.
+	 * @max_discard_extents: maximum number of extents per discard request,
+	 *   1..65535 (virtio_pmem_discard_req.count is 16 bits wide).
+	 */
+	__le64 discard_granularity;
+	__le32 max_discard_extents;
+	__le32 reserved;
 };
 
 #define VIRTIO_PMEM_REQ_TYPE_FLUSH      0
+#define VIRTIO_PMEM_REQ_TYPE_DISCARD    1
+
+/* Host return status (struct virtio_pmem_resp.ret) */
+#define VIRTIO_PMEM_RESP_TYPE_OK	0
+#define VIRTIO_PMEM_RESP_TYPE_EIO	1
+#define VIRTIO_PMEM_RESP_TYPE_EINVAL	2
+#define VIRTIO_PMEM_RESP_TYPE_ENOTSUP	3
 
 struct virtio_pmem_resp {
-	/* Host return status corresponding to flush request */
+	/* Host return status corresponding to the request */
 	__le32 ret;
 };
 
@@ -38,4 +60,29 @@ struct virtio_pmem_req {
 	__le32 type;
 };
 
+struct virtio_pmem_discard_extent {
+	/* byte offset relative to the start of the pmem region */
+	__le64 offset;
+	/* number of bytes, non-zero */
+	__le64 len;
+};
+
+/*
+ * VIRTIO_PMEM_REQ_TYPE_DISCARD request.  Offsets and lengths must be
+ * multiples of virtio_pmem_config.discard_granularity, and @count must be
+ * in 1..virtio_pmem_config.max_discard_extents.  The device validates every
+ * extent before releasing any backing store (e.g. fallocate(FALLOC_FL_PUNCH_HOLE)
+ * on the host file) and only completes the request once all extents have
+ * been released; subsequent guest reads of the ranges return zeroes.
+ */
+struct virtio_pmem_discard_req {
+	/* VIRTIO_PMEM_REQ_TYPE_DISCARD */
+	__le32 type;
+	/* reserved, must be zero */
+	__le16 flags;
+	/* number of valid entries in @extents */
+	__le16 count;
+	struct virtio_pmem_discard_extent extents[];
+};
+
 #endif
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

