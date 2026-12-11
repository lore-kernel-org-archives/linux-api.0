Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989633;
	b=mZHSIAXLoa1gcHafD0aRcUF5VEgHMaECLXIl1zGG7Y9KsbGI/l58VVRdml1NVTmGemDZ
	 wjXhjjTptWfjypviu5I7CTjyHLmpBBcmRAE6n8TOcFFcOyPE+wLQQArH6py46uVsKXmCF
	 R0/yv6hG8D5Ltk4Peo70ZYY1Yh0H/Z8Aeusnp2CwMUur+Kr/5lR0FYqdTEa1EozSLIO7o
	 pwmZUfsZ2nu35O1ur4A5LdwV2wZ1dKIUy44taW4Vp8Mfs1kDuwvY/Y6q2YDhe/VsiqBOn
	 C9KJsKAHo32Wy8NPkL8gTJrxpqlMbzy07oEVrvz1To5/mReWIzH/kBGY4uCipUknDqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989633;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jQXt0nV+W7HupXD3EEcAXaYB4DdPsHuKklzk1s1nfmE=;
	b=VSMlF4KFlhuL5ZsVpeiOudoZUCcaQxQmnCTJgc8Dr39VG7mj+eSZKnwgl+JHdVEVUJ0q
	 L2cavamH2x5KwzeT88QGzUOaD1AlNewRyVwKUIwrXfcAZowIu2ZPsqTY1lkvkiwaG3ZpV
	 REgS6Bo8dCCMvJ4OQKSRfdeyyPKgFt1RH7d7bWG8TDHJ2bQowla4hRAB1R5M3bSiBVoRj
	 slS80WKgkcFLMqv9IOA5CGy7Rkt12wQmjt1201a+GurvD/eU/GHH3xxAxoCilipSmuwny
	 wa+zCd1BfgH4tgFtrKdKPvuJF7STsWs01n8mb/QlQcvlLrOVndOo/7M8mF5LsKr/aKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Srg3ALZ6;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DF4606A31A;
	Fri, 11 Dec 2026 11:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8DF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Srg3ALZ6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796989633; x=1828525633;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=jQXt0nV+W7HupXD3EEcAXaYB4DdPsHuKklzk1s1nfmE=;
  b=Srg3ALZ6RuWAAuWWt+KOA92oJScx5NcYgiNS2bufEwueotPQRmN7bQxA
   GIVDs2JCGAjO6wa1C+zoj9zXimB3aqSozayENKLWkS6P5Iuk/BVUAR7ZH
   rqwSAeB0yUPdlcokUWXXhVRopph+7wXor67rgZZXNZGCODHQe5+sv8jqF
   XSHWDOxytn1IHSs+BepsGZCSGE3MXydTQKIfGJ/p+rSl0vZPuvZr9Qpyp
   iURj9k8bGU3ey8LwkwRlG/AdhovZ3qZKYycjxkhmgLJdJ6xBBi1/Mf0A4
   yjO5tB+fIfaN6krh6Df5EXpiuNvTVOuUlwZVgk7TL5k1sJVy/w0mdX2an
   g==;
X-CSE-ConnectionGUID: LMJpKaP2R3CBf72eeMv/Kw==
X-CSE-MsgGUID: uvimFXTDRUyyXi7HcFf5XA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6080959"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6080959"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:47:12 -0800
X-CSE-ConnectionGUID: 3wFw+DnoTbSjzU1VXKPnzA==
X-CSE-MsgGUID: LqwDTMzwR027qundzHR3Tg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17542105"
Received: from jsowinsk-dev.igk.intel.com ([10.91.49.233])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:47:10 -0800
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
Subject: [PATCH 1/2] i3c: Add i3c_device_getstatus()
Date: Fri, 11 Dec 2026 12:56:01 +0100
Message-Id: <20261211115602.3334952-2-oleksandr.shulzhenko@linux.intel.com>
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

From: Oleksandr Shulzhenko <oleksandr.shulzhenko@intel.com>

i3c_master_getstatus_locked() is private to master.c and requires the
caller to hold the bus lock and keep the controller runtime resumed.

Expose GETSTATUS for external usage, such as a sysfs attribute to check
the device status, with a pair of helpers: i3c_dev_getstatus_locked()
sends the CCC to a device descriptor, and i3c_device_getstatus() wraps
it with the bus lock in normal use mode and a runtime PM reference on
the controller.

Signed-off-by: Oleksandr Shulzhenko <oleksandr.shulzhenko@intel.com>
---
 drivers/i3c/device.c    | 27 +++++++++++++++++++++++++++
 drivers/i3c/internals.h |  2 ++
 drivers/i3c/master.c    |  7 +++++++
 3 files changed, 36 insertions(+)

diff --git a/drivers/i3c/device.c b/drivers/i3c/device.c
index 93adf4c74004..c11d9fbcd0ad 100644
--- a/drivers/i3c/device.c
+++ b/drivers/i3c/device.c
@@ -87,6 +87,33 @@ int i3c_device_do_setdasa(struct i3c_device *dev)
 }
 EXPORT_SYMBOL_GPL(i3c_device_do_setdasa);
 
+/**
+ * i3c_device_getstatus() - get the status of an I3C device
+ *
+ * @dev: device to get the status of
+ * @status: where to store the Device Status
+ *
+ * Send a GETSTATUS CCC to @dev.
+ *
+ * Return: 0 in case of success, a negative error code otherwise.
+ */
+int i3c_device_getstatus(struct i3c_device *dev, u16 *status)
+{
+	int ret;
+
+	ret = i3c_bus_rpm_get(dev->bus);
+	if (ret)
+		return ret;
+
+	i3c_bus_normaluse_lock(dev->bus);
+	ret = i3c_dev_getstatus_locked(dev->desc, status);
+	i3c_bus_normaluse_unlock(dev->bus);
+
+	i3c_bus_rpm_put(dev->bus);
+
+	return ret;
+}
+
 /**
  * i3c_device_get_info() - get I3C device information
  *
diff --git a/drivers/i3c/internals.h b/drivers/i3c/internals.h
index 24f67fef65bd..26c918abd9c7 100644
--- a/drivers/i3c/internals.h
+++ b/drivers/i3c/internals.h
@@ -21,6 +21,8 @@ void i3c_bus_normaluse_unlock(struct i3c_bus *bus);
 u32 i3c_dev_supported_xfer_modes_locked(struct i3c_dev_desc *dev);
 
 int i3c_dev_setdasa_locked(struct i3c_dev_desc *dev);
+int i3c_dev_getstatus_locked(struct i3c_dev_desc *dev, u16 *status);
+int i3c_device_getstatus(struct i3c_device *dev, u16 *status);
 int i3c_dev_do_xfers_locked(struct i3c_dev_desc *dev,
 			    struct i3c_xfer *xfers,
 			    int nxfers, enum i3c_xfer_mode mode);
diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 2bd1bd25c674..ec171c41f7f3 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -4124,6 +4124,13 @@ int i3c_dev_setdasa_locked(struct i3c_dev_desc *dev)
 						dev->boardinfo->init_dyn_addr);
 }
 
+int i3c_dev_getstatus_locked(struct i3c_dev_desc *dev, u16 *status)
+{
+	struct i3c_master_controller *master = i3c_dev_get_master(dev);
+
+	return i3c_master_getstatus_locked(master, dev->info.dyn_addr, status);
+}
+
 int i3c_dev_do_xfers_locked(struct i3c_dev_desc *dev, struct i3c_xfer *xfers,
 			    int nxfers, enum i3c_xfer_mode mode)
 {
-- 
2.34.1

