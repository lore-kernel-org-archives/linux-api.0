Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989640;
	b=MW1TTecne88ucycZXW4bkJXdyl/tuttjAlnGh/PKAX4oTxeFJs/t4OBFPw9xgsO8UG5m
	 lj/aegkGh+sciVnXkvdEoIVVIBnIcaLs8+m1nkf+jtOdtSbfGhu/owMMJfiHDk3w7x8sR
	 rYW+cfxGaijWPGjokw7JRC4oB03mKBDBsRNbMrUN/e+SDRIFTzE5WxpM7lqeUW244b4lo
	 EZr8Qi0lA1Suzt5cjR/7rmgLoPImaPxB/bb8f982DgbyEy4wkjvuwOE88mc5HGzyaw5Tg
	 3L/X1K1JRwc+E43oVbSO7/SBITikp/+bf+KL9DXu/oVuCLjujhMrJfbK9rRbT1uu1ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989640;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3wrru3sLUmCeMEmUCrC2sf5dGsssCVqvRug5cctUaIE=;
	b=4XhYcKWtso7RljpfFu0bkSG6EuJ9X+BDdpU9MfCN3LbLOtG2iyiWH23eZL3z7u6iZ7Vx
	 dqjpDtArF6woUTw9bGmf43I6qAE54eoVGT2ULgiMeatfj+KusYfKfsI/Q3m631e/Zdbn2
	 OuOeLPn4B3K48iMqcCviGuxV/A/TJWpwuLHQRCwPOyMGRRzepeW5Mc75Gbj3iFu/ultVn
	 e8W6E0Psoef+cnJ9MD2ZqZORU4kO0imEiHPGlU8UUkuDidFhDjZtt5EoAZekKBP0KuKT0
	 0cYSHvmdHyP3vJ9sBQC8hbD2P6SKMJ6fgZ+XGr5+J/aKB2VdOUrFjYZdkQcRjkM887Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cYlzd4QA;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EABCE606A330;
	Fri, 11 Dec 2026 11:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EABCE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cYlzd4QA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796989640; x=1828525640;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3wrru3sLUmCeMEmUCrC2sf5dGsssCVqvRug5cctUaIE=;
  b=cYlzd4QArKbUOFq1gDXOFdjj1dC5uA8WeakJ0W0Dlfyi1n4rMMxFXuti
   72lNoTrGZ4MyGwy3X2t6ha1I3d166hpduJ+O+AKFzNXjzLqUjIGtiJrk5
   aLp0DTFa/U7eOYEmZJj4mKuEP2c5K+70l4H+EkIFn2MlDfMMi188f9dTI
   YUbuIQ3owHiF/cCk8zKj0DaL9Q9sjA/bLCo8yKmxN6N8EMvolKCmcN9uN
   F/p0ttkZQ1mb1RzhU7JJCNGnPfm/z83o8jLK2/Lpg2TCe8KO1mx6fKowi
   PDhq/jqSYIwHngqlBNyq8KxbDks04cmfBIxUGZF7dktYUdBEgV+nrDR5t
   w==;
X-CSE-ConnectionGUID: UxFUCYovScaYeH/+ij4sYQ==
X-CSE-MsgGUID: 4Xvrh8JDQR6gZoOlnhEtqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6080999"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6080999"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:47:19 -0800
X-CSE-ConnectionGUID: rpZcWd75R0SC+/i/zA5Gow==
X-CSE-MsgGUID: nNcY+7ldSUOKb4gT8qUEog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17542133"
Received: from jsowinsk-dev.igk.intel.com ([10.91.49.233])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:47:17 -0800
From: Oleksandr Shulzhenko <oleksandr.shulzhenko@linux.intel.com>
To: alexandre.belloni@bootlin.com
Cc: Frank.Li@nxp.com,
	linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org,
	dawid.glazik@linux.intel.com,
	maciej.lawniczak@intel.com,
	iwona.winiarska@intel.com,
	Oleksandr Shulzhenko <oleksandr.shulzhenko@linux.intel.com>,
	Oleksandr Shulzhenko <oleksandr.shulzhenko@intel.com>
Subject: [PATCH 2/2] i3c: master: Expose GETSTATUS CCC via sysfs
Date: Fri, 11 Dec 2026 12:56:02 +0100
Message-Id: <20261211115602.3334952-3-oleksandr.shulzhenko@linux.intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211115602.3334952-1-oleksandr.shulzhenko@linux.intel.com>
References: <20261211115602.3334952-1-oleksandr.shulzhenko@linux.intel.com>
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

From: Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>

Userspace may need to know whether a target device is still available
on the bus. Add a read-only "status" attribute to I3C target devices,
which sends a GETSTATUS CCC to the device and reports the returned
Device Status. The read fails if a response to the CCC could not be
obtained.

Signed-off-by: Oleksandr Shulzhenko <oleksandr.shulzhenko@intel.com>
---
 Documentation/ABI/testing/sysfs-bus-i3c | 18 ++++++++++++++++++
 drivers/i3c/master.c                    | 16 ++++++++++++++++
 2 files changed, 34 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-i3c b/Documentation/ABI/testing/sysfs-bus-i3c
index 19f5cf8b1b11..90ef1fe4a6cf 100644
--- a/Documentation/ABI/testing/sysfs-bus-i3c
+++ b/Documentation/ABI/testing/sysfs-bus-i3c
@@ -155,6 +155,24 @@ Description:
 		See the I3C specification for more details about these HDR
 		modes.
 
+What:		/sys/bus/i3c/devices/i3c-<bus-id>/<bus-id>-<device-pid>/status
+KernelVersion:  7.4
+Contact:	linux-i3c@vger.kernel.org
+Description:
+		Read-only attribute that exposes the Device Status of device
+		<bus-id>-<device-pid>. Each read sends a GETSTATUS (Get Device
+		Status) Common Command Code (CCC) to the device and returns the
+		16-bit Device Status it replied with, as a hexadecimal value.
+		The value is not cached, and the read fails if a response to
+		the CCC could not be obtained.
+
+		The Device Status reports the pending interrupt, protocol
+		error, activity mode and vendor reserved fields. See the I3C
+		specification for more details.
+
+		This is useful for checking whether a device is still present
+		and responding on the bus.
+
 What:		/sys/bus/i3c/devices/<bus-id>-<device-pid>
 KernelVersion:  5.0
 Contact:	linux-i3c@vger.kernel.org
diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index ec171c41f7f3..6ddbeadd0384 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -304,6 +304,21 @@ static ssize_t modalias_show(struct device *dev,
 }
 static DEVICE_ATTR_RO(modalias);
 
+static ssize_t status_show(struct device *dev,
+			   struct device_attribute *da,
+			   char *buf)
+{
+	u16 status;
+	int ret;
+
+	ret = i3c_device_getstatus(dev_to_i3cdev(dev), &status);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "0x%04x\n", status);
+}
+static DEVICE_ATTR_RO(status);
+
 static struct attribute *i3c_device_attrs[] = {
 	&dev_attr_bcr.attr,
 	&dev_attr_dcr.attr,
@@ -311,6 +326,7 @@ static struct attribute *i3c_device_attrs[] = {
 	&dev_attr_dynamic_address.attr,
 	&dev_attr_hdrcap.attr,
 	&dev_attr_modalias.attr,
+	&dev_attr_status.attr,
 	NULL,
 };
 ATTRIBUTE_GROUPS(i3c_device);
-- 
2.34.1

