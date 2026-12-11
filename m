Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989622;
	b=cM7W4KidJDzOLzdLwcQRph2sy3nI6twrMse7H8XfgPmf77WHfNi4DtVqQ1/2j/IXFNfb
	 lw6oFIINgtJYUklSpmK09/gOb5RHRIaiG1i1wNpTfpiqn1EKtjqJY7jXrjf7MBkDiMf0R
	 pmSyDAS7QE2TDJzaH839QNY5rydF6rtBZR/6RhjkGzpWvJync+8Y9yF3zh5qrYN65l39e
	 Zapr2+wJJljSU0UaliXewr8A9hDXMU4WSDQHNtQD5O8kUtHEVzMCbb3TVC+SFTX69U7nY
	 AfNwSxOVBtNojZzIXy0d7nPK9Cw8JHZGuUmHgQwkO5XxavIOXaAE9EhPt30Ye/mWERA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989622;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ffisaq3QOAZElY+G0/JM9Vr2hGyCkQULN1CvzY6/Wc0=;
	b=kFoNbdm0P5MYLU5Z1ZQdxhWQQTOO+5YhSfwHWmBhMOqyWxUYz1YC7dYGSMjNME57WrWV
	 4pDCrvAFy6eD6iD+w+dzmzUBVjflBWm5qWOrAxIp9EP2HhWx9Ngp8aKzS352H6rqUC8hS
	 woWf9GJZ4E5XVTwjT4t9eI0HoDnsNSBw5HxBCF+pAGNofvJseBKZ6S7mcNl8zUkte9Gk/
	 inkc9EghCt01riW1EgFpMpL+PMjo71+9zTv7N9b1qDZn0JWB3HN4orDCGO4mCi2ZekNhg
	 JSIL/c6PMpnbV1DOelRKJ8x8G5yx8naFKT06aTat+rKsUb1rQOHtvepJVfv3Sknc9HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LChO+6Bx;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D62E8606A31D;
	Fri, 11 Dec 2026 11:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D62E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LChO+6Bx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796989622; x=1828525622;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=ffisaq3QOAZElY+G0/JM9Vr2hGyCkQULN1CvzY6/Wc0=;
  b=LChO+6Bx+0owDbPwcwwnKo80Y8PsBRvct7QRSZCn+I/G1LwzPVK/vOZg
   V1eF0Je7USYEHPjSVa0hlmf/E+MRUhuoacQgH9OorluphgyLEALr2Sl31
   zmWIaU98seUtAmaC18Sb1Zd99LB4vC5yZ8hrZM7Q9eeBR2bnSN3WaXEWN
   M3McWeIaR4hpdKpwH0muRKl+RH7nZsFpqhXs9kyH0aPCxdH/975UZojMO
   LPEoP6FpiWA16P8/fI6byJrCREq437OqhcvnU2P8SJrf7f+MauNnO5Y80
   9CyU2jBOewc3oRE+nVK31Al6VPFxc/IMhFrQ/9XzD/LzvGKzISTiws1ZO
   w==;
X-CSE-ConnectionGUID: /870wsoaR22xLJxuzDRG4w==
X-CSE-MsgGUID: YXS+e/CeSeyKMB2vQtRliw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6080925"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6080925"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:47:01 -0800
X-CSE-ConnectionGUID: XCZC9UHyRg29nUGEF1mUCA==
X-CSE-MsgGUID: +QfVKTqsRpamQSSURRPoMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17542063"
Received: from jsowinsk-dev.igk.intel.com ([10.91.49.233])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:46:58 -0800
From: Oleksandr Shulzhenko <oleksandr.shulzhenko@linux.intel.com>
To: alexandre.belloni@bootlin.com
Cc: Frank.Li@nxp.com,
	linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org,
	dawid.glazik@linux.intel.com,
	maciej.lawniczak@intel.com,
	iwona.winiarska@intel.com,
	Oleksandr Shulzhenko <oleksandr.shulzhenko@linux.intel.com>
Subject: [PATCH 0/2] i3c: Expose GETSTATUS through sysfs
Date: Fri, 11 Dec 2026 12:56:00 +0100
Message-Id: <20261211115602.3334952-1-oleksandr.shulzhenko@linux.intel.com>
X-Mailer: git-send-email 2.34.1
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

This series exposes the I3C GETSTATUS CCC through a read-only sysfs
attribute, allowing userspace to check whether a target responds.

Together with the existing do_daa attribute, this helps userspace
manage discovery of I3C devices that do not support Hot-Join.

The first patch adds GETSTATUS helpers; the second adds the sysfs
attribute.

Tested on the Intel JNCRP BMC platform with an Intel host CPU and an
ASPEED AST2600 BMC. Reading the attribute returned a status value
when the target was available.

Oleksandr Shulzhenko (2):
  i3c: Add i3c_device_getstatus()
  i3c: master: Expose GETSTATUS CCC via sysfs

 Documentation/ABI/testing/sysfs-bus-i3c | 18 +++++++++++++++++
 drivers/i3c/device.c                    | 27 +++++++++++++++++++++++++
 drivers/i3c/internals.h                 |  2 ++
 drivers/i3c/master.c                    | 23 +++++++++++++++++++++
 4 files changed, 70 insertions(+)

-- 
2.34.1

