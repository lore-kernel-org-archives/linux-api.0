Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797409984;
	b=KFbRT6xZTcJRqoXnLMYGpWe8+uwge08nQ/A7tO1Qty/RSwDb+OG3QZziUMwBUXHjSfFl
	 K2rWDBXu+k910UKotkHrICETqrtVMwF7yPii1l3F6qUz+yjQdSPSYmRhd//G3rUZ7Umyu
	 Uz52fpymsODxNZ5/vG3yhL/XSJANmAYNhn/e4m6ZUc9QK3AxjXUXozC1+Y0XWF52si0/J
	 5dI4Q2srTNpAHvH0USlrheVvNLLouTPvZ4MYB030PqgMThRgUD/8R3WoAZH3R21t8D1rL
	 OloSfx+v5oDJKDmL/zdaRE8yJ5vEn7PrR+QV3ei+fVOJhJK70ZSvuzApK9sbKSzgJug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409984;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=z8W6ca4d1OntNkYaVbX+NhnBZ1pwc3FaV01iJdQZG50=;
	b=wHZfcdeypWqN32ELXINzNIodm6qkBQGW2jg3z73+v3kKcvHoLuo47ZD9opXXGTQLENG6
	 IQsoArCFiWOElOXdwtPrnwvjJ+Z2nc8Az5UM4vIaa+Qkpz/bX4IbAcj1Txtind4oeRJ7k
	 ihTdRvBGYx3wh3fnDt4IyrDSMak0qyrqAS4y1y47EkaD5OBRDVRTkqomEhXQoeljQsgh5
	 NSni63NYlBLnbv5Tm7uH64ka9KDGQEf9HLXKaBRILe2MzKb+ugOQ5+7iTEu7Bqx0tjhVf
	 W3lvMFmKuY8pd+ra+KZVel6A4VmxYf3fjcjqA5R23/JjYKtDfRNpKUzPkA5YnD/JOWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=oZGdt95c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.52
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010052.outbound.protection.outlook.com [52.101.56.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCCF6606A685;
	Wed, 16 Dec 2026 08:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCCF6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=oZGdt95c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EiAv1FAYIghoob6VomTKid6RPvPPUWl5vgNNxNVoPN5UBqC7rwhva51Gex7oO51P/oK382h9z3T9StFsENAXDjef+a4lus6dNjQgm2rt+mRhdsetDoZ9hatiTQawMx47OJvGyoi7DI116mCRJYdjXQvwu/sDQEDCQ2mDw+d9D8mSwaI/CzXmjquQEszPqd7tqirlhzjzw4hjAOL+kLzrmNLD5RgZwQIBFl3Ah2yFJb2mAZmGZXdkvSv+vYfPkErJdUntM1ApJDiSPjkjIGghL3ckqATbW7BtSgOyqen6ZenDkkYZVkFtkM7Tl/fXSusjVumsji+wL1DO0mtOdGJMkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z8W6ca4d1OntNkYaVbX+NhnBZ1pwc3FaV01iJdQZG50=;
 b=iaYf1tfz2DkyLnhncafwosx3YV5SGq4lD5YmMYM7ZfjX2qE0jNludJcspvH3l5WWZKTVvtvXoFWJYj/cCnOghocR2mrkAlQX7FK7AHGEFzR3Hh1JT4uhXPNT8BvUym0JdWg9gF7uI6AgwjzPgIaeVmfcCxpfH3tFjK3ltEq6jLt0Qtx0EFfMwS88G/0ndsATthoD55Lv8tvQXLD5EDIAUK3ub0zJhcH8SoxfTYvqRiRT0UmVju987XhwNfoOF+lF0fofGfJAXy8M+gcStjw3EC4z9HcUIySt5OqLDSffzhN4Ff9zxSO5DVErhDx+pxxJhmxRuPkZcuBrvcj2prGPKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z8W6ca4d1OntNkYaVbX+NhnBZ1pwc3FaV01iJdQZG50=;
 b=oZGdt95cTPwZBrAns4OjIwgvj/R+Gb+oDqYaCO79/KdIhpvtEDspzw17JoX5LKs1YqyAFe7xTcbM7XYZ5PYDflnClfHlZqcCxby/rgdOtwE+fQuSiBM+qiwheSgdn4yZTk0+OBSbpG/aqHlZxpgcgYqbd7ZMV/B/lbDDYR1fiVpwlcs10ckE03upTShUsQlahA+MHxEulbznBYeXNGOaysV9fAMk330KC66zaXRyC2BsKmA/opjh6n1Ys/tiI8vL5IwIzn4eRRRljGrfimeSSBBf+hpzoTGSTqMkCmJxAk8Tt6DifoAze5/QOgj1vjFXg+zMkU4QSmghy4oTRREliw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS3PR03MB097838.namprd03.prod.outlook.com (2603:10b6:8:546::7)
 by CH3PR03MB724106.namprd03.prod.outlook.com (2603:10b6:610:346::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 08:33:00 +0000
Received: from DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59]) by DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59%6]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 08:33:00 +0000
From: hang.suan.wang@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	linux-kernel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sean Rhodes <sean@starlabs.systems>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Steven Price <steven.price@arm.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	linux-doc@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Olivia Mackall <olivia@selenic.com>,
	linux-crypto@vger.kernel.org,
	linux-api@vger.kernel.org,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	tze.yee.ng@altera.com,
	chee.nouk.phoon@altera.com,
	genevieve.chan@altera.com,
	adrian.ho.yin.ng@altera.com
Subject: [PATCH v4 2/2] firmware: socfpga-fcs: add FCS_IOC_RANDOM ioctl
Date: Wed, 16 Dec 2026 00:32:54 -0800
Message-Id: <20261216083254.417890-3-hang.suan.wang@altera.com>
X-Mailer: git-send-email 2.19.0
In-Reply-To: <20261216083254.417890-1-hang.suan.wang@altera.com>
References: <20261216083254.417890-1-hang.suan.wang@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR04CA0329.namprd04.prod.outlook.com
 (2603:10b6:303:82::34) To DS3PR03MB097838.namprd03.prod.outlook.com
 (2603:10b6:8:546::7)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS3PR03MB097838:EE_|CH3PR03MB724106:EE_
X-MS-Office365-Filtering-Correlation-Id: 95d6e4ef-411c-4cbc-57ea-08df5b4f31cd
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|5023799004|56012099006|11063799006|261009223027099003|6133799003|3023799007|55112099003|921020|22082099003|18002099003|261022115727099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261022075727099003|261022113327099003|261026121527099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	kb3kpuT2Sw9AYvV6xrvqpAvoJVOqDRLdyoSkJg6PDWmPbLABHwjGxpjkp3/nVyYQGcqKbg6kJkhhk/0HzIEqv4HKsfkd8aZfWCqMqp8ZcEmpB5UQhsugQyIh2w+ylDXr7ck6Ro+DIoOn5wEkH1mqvJ+Ru1kBe9PKfS7llPEbjKzNte1HwKS37ExmBmU9qceXyaxAx5GkJ5cpneOHqV5Tx5QL/FEAmS4A4sQZGD8PONojXb3chqjoMmAKFI1Jjpq2pb0/bQArfeWK+3rEWoNtP1gmF2gT0WDnh8WfHSbrf42pyjN3c3fnzWQRsDWlibvuYNDwBjYWZxJbsVvAXSLEzAjZnP4CH9KyBhRhi7qqf5kHSVlppMPXStsdAwNAyzYGw08Yizguaow0SchjHZJf6XMJuuq/Q5+IybEWPy1MpFBKm0pn3IXqfSl0QB90jD/DCXP4kGQQdtxKinwqMxH1eM0En7whT5gkCnvOuFAjoH+DxZhlL1UBbiovuEBYUXlio/KvMbHf6tUfWyuE6VBiMsegfl19qB01Bmbj34S1fam0OGQaUVurqHrDegPNLINO3ULicsNWqyVLzNtkDaFjEC/akIby+ICjvRMcF21aSNzvI7mMKJIZ14P7V8Y76gbB4jt0dvnAQ7ILB/p+BopEPtdStAfF+YhsypM539rMdwg4C3kJAL16FmlMv2DH9fz4E9UXqoVfRbM+SJXWaDrc0A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS3PR03MB097838.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(5023799004)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(55112099003)(921020)(22082099003)(18002099003)(261022115727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261022075727099003)(261022113327099003)(261026121527099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zF+Ux04dT9MuEtYy4znQAD4r0ycDrUyzMjMBBEvScmqUKHakCv4uZUktiCXd?=
 =?us-ascii?Q?FucmWgUyJvlUQI4ZJJDkbrbIhtll0dIrzE7ZJPES2GQVwHnU1zsNgCjU6nUx?=
 =?us-ascii?Q?1JR2CiOurzA+kCRKXPLnFqUSi7dNmlR7PsGRcrYvZRrUDoV41sEjmJktpNnC?=
 =?us-ascii?Q?U+eyuwlzlgFHJxS3/Bs5CZPm9HWE18EKijNbC8lBJZCx2qmDMxmceJot3KKK?=
 =?us-ascii?Q?RvTmuWXkS9z0upAVxvvNrlQo/V/lA+56cHqN3Fii6GJB7oXk5fed7x3k84+1?=
 =?us-ascii?Q?Le04LQTRMqbmW7icnjxN2kMNaXbzlzX3oxLSwkD28GGFlTcw3LsRgm0OSk9K?=
 =?us-ascii?Q?pLtixL08IbRNbpo9/77U3GQl5A/NUhy3zA4KQGuqKsa2IvcAgCNAhEAPVAe2?=
 =?us-ascii?Q?L8LULQgTfdkz+aXSlMvD1GVkZFkzFY6sFKxRQ7H8AGd101FCwlKMj3Yi8OFy?=
 =?us-ascii?Q?CoC0oMs0pPXJuwooezgMAmiOreIOv+63P7EkYsxumsFl7JLbZStIAKknETA1?=
 =?us-ascii?Q?u7sCHKG/jKqSiZk5x4VJfB/r6LO8fFbfvdiXkGWhmXpEovGQI83fGB6hRBjs?=
 =?us-ascii?Q?k95krrIsir/aORS21ELwTH0khKWOadDOjjUtVfKc/yzcm7ImLRvNhlLOG9OC?=
 =?us-ascii?Q?hnSLA3htcifnL9SIz2qPhCPMW/0TjgFKKMtxIRMXXf1XzQJjBP9kva5N35S4?=
 =?us-ascii?Q?3qkThOAPnCIvwl64rDa1FE2dLKNTSB6GjUD+Ydfb7PWCeiClAGpYCbjwfPkB?=
 =?us-ascii?Q?JRFfr3+JgKabP83uejNi8E5MH3Fnt4ENGXzW9boTEB0tpy3969G6LYPKHGQT?=
 =?us-ascii?Q?7rqAYyg08Z0sgadyB5d9RRoqpO48B8FjdDw4MEKFBPQUDIoKA/abkQEnUGxE?=
 =?us-ascii?Q?zSZ+YpyOr9b+U/68AL+PuHlf1ApHjkCHcsA+UpjrdiUeWsxuTfBHT8dcY3VM?=
 =?us-ascii?Q?fGqleg0IK/0UlbSZBx3qfs4nIaE1PoWWrW9IKhCfSae90bl75xn8mQ1zw6Vd?=
 =?us-ascii?Q?mzO/sTzwm2p031pt8o5xZuiIp2TBy2bv7iJmeHcJtb6zvnPnDWYGrwLqftrh?=
 =?us-ascii?Q?Is9xZVImXt/d/qjPN9+IuliOpyceOO3KkrGE2HaY9vxnuDFkwu4aPz/1uOjs?=
 =?us-ascii?Q?7us9NXOOZuAIRJbM1n4j6jq5K41eBKqhY58NDbeB3UJuzAVBG1p9B6SH7q4p?=
 =?us-ascii?Q?+p1CDlySQkjyYqMHzW4TOf3QWNUqClS90K9rZ04YABlFBNTi4logcM93LQjF?=
 =?us-ascii?Q?X8WD3C/gg84dPVN0aV4hDszthLtD/Fwy+gLGTlJJQwyLupMFXA9N+ObePo8C?=
 =?us-ascii?Q?gq2nRJQeCj0APqV1Yih5Mx576+o6pYHYa1rXZdidE8+jGCwaN9dkJ+PK01sX?=
 =?us-ascii?Q?2apkO9Q4CIvg+AUbepoWfqezBGpiuLy4S9IAsPpDkwAUFML53gnGTFJOIFB7?=
 =?us-ascii?Q?IVJEXcrKSyQfMLLt7VjH+GuDQNpL0Dixzh6AzjknDDgqANeKt/pZE0lBxoGd?=
 =?us-ascii?Q?y7Xa4tkCfMllCg6QbFZ6c7m4oW2t6C2Hg26gnB1nv7iTehS2u6krgAcq8P2i?=
 =?us-ascii?Q?w8tN4SYUs1WKMlbiLwIGzrCHYyE+Tkr9BurmV17TR97U3ofxpuqoSWA98WTh?=
 =?us-ascii?Q?Ywdz6DCJv5YbrQcpDB63ZWI1OPf/THaIbP3ZGpJregPtw+XuG2OuitP4wXOp?=
 =?us-ascii?Q?bmvP/44yBCtpk/MarrKrUzVYLz2q9I5iuVefvFh3CNxEFSmTwrUc6zBKAR7r?=
 =?us-ascii?Q?JjQ5pOrODKWbkFAMKrc6FZRb9o5poZI=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 95d6e4ef-411c-4cbc-57ea-08df5b4f31cd
X-MS-Exchange-CrossTenant-AuthSource: DS3PR03MB097838.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:33:00.6982
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ofLmKbp7He9gex1Uf3XbNhgM37+KEmrSRZQ1YbTpl/p4KgnrRFfXi6Am1Ch7Kw/1+mFfAFY3YRQ3Dvi8+9xfOZguRWR2F4CWwYw7XW1y3I8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR03MB724106

From: Hang Suan Wang <hang.suan.wang@altera.com>

The SDM provides random numbers from an SP 800-90A DRBG through the FCS
crypto service. On Agilex 5 the request runs on a crypto session, the
same single session used by SDOS.

Add FCS_IOC_RANDOM on /dev/socfpga-fcs, next to FCS_IOC_SDOS. Like SDOS,
it requires a session opened with FCS_IOC_OPEN_SESSION on the same file:
it fails with ENOTCONN if no session is open and EPERM if another file
owns it. The session ownership rule is unchanged.

The RNG is not registered with hw_random: with one session per device,
/dev/hwrng would work only while some process held the session, and
holding it for the hwrng would lock out SDOS users.

The request length is capped at 4080 bytes and rounded down to a
multiple of 4, which is what ATF accepts. A length that rounds to 0 is
rejected. The SDM prefixes the random data with a 12-byte header; the
kernel checks the context ID in that header, strips it and returns the
remaining bytes. The SDM status is relayed in error_code, as for
FCS_IOC_SDOS.

Signed-off-by: Hang Suan Wang <hang.suan.wang@altera.com>
---
 Documentation/misc-devices/socfpga-fcs.rst | 251 ++++++++++++++-------
 drivers/firmware/Makefile                  |   2 +-
 drivers/firmware/socfpga-fcs-core.c        |  24 +-
 drivers/firmware/socfpga-fcs-rng.c         | 118 ++++++++++
 drivers/firmware/socfpga-fcs.c             |   2 +
 include/linux/firmware/intel/socfpga-fcs.h |  18 +-
 include/uapi/misc/socfpga-fcs-crypto.h     |  47 +++-
 7 files changed, 367 insertions(+), 95 deletions(-)
 create mode 100644 drivers/firmware/socfpga-fcs-rng.c

diff --git a/Documentation/misc-devices/socfpga-fcs.rst b/Documentation/misc-devices/socfpga-fcs.rst
index 97c66421aba4..c540986db0ed 100644
--- a/Documentation/misc-devices/socfpga-fcs.rst
+++ b/Documentation/misc-devices/socfpga-fcs.rst
@@ -23,12 +23,15 @@ or ``dup()`` refers to the same file description and therefore shares the
 session. The per-request context ID is managed by the kernel internally
 and is not part of the user ABI.
 
-This driver exposes one FCS operation: the Secure Data Object Service (SDOS),
-which encrypts and decrypts data at rest. The SDM derives the working key from
-a device-unique SDOS root key that never leaves the secure boundary, so the
-host never handles raw key material. A primary use case is black-key
-provisioning.
+This driver exposes two FCS operations:
 
+1. The Secure Data Object Service (SDOS) encrypts and decrypts data at rest.
+   The SDM derives the working key from a device-unique SDOS root key that is
+   provisioned in the factory and never leaves the secure boundary, so the host
+   never handles raw key material. A primary use case is black-key
+   provisioning.
+
+2. The RNG reads random bytes from the SDM SP 800-90A DRBG.
 
 Why a dedicated ioctl
 =====================
@@ -40,6 +43,12 @@ than a generic AEAD output, no key is ever set from the host so the crypto API
 has nothing to bind a transform to, and the SDM returns per-operation status
 values that must reach the caller alongside a valid result.
 
+On Agilex 5 the random number generator uses the same single crypto session as
+SDOS, so it is not registered with hw_random. ``/dev/hwrng`` would return data
+only while some process held that session, and holding the session for the
+generator would block SDOS. ``FCS_IOC_RANDOM`` serves the owner of the session
+instead.
+
 Device node
 ===========
 
@@ -48,12 +57,36 @@ The driver registers a misc device::
     /dev/socfpga-fcs
 
 Opening it takes a reference on the driver state. If the driver is unbound
-while the file is open, ``FCS_IOC_OPEN_SESSION`` and ``FCS_IOC_SDOS`` fail
-with ``ENODEV`` rather than tearing the file descriptor out from under the
-caller. ``FCS_IOC_CLOSE_SESSION`` does not return ``ENODEV``.
+while the file is open, ``FCS_IOC_OPEN_SESSION``, ``FCS_IOC_SDOS`` and
+``FCS_IOC_RANDOM`` fail with ``ENODEV`` rather than tearing the file
+descriptor out from under the caller. ``FCS_IOC_CLOSE_SESSION`` does not
+return ``ENODEV``.
+
+Session Management
+=================================
+
+FCS_IOC_OPEN_SESSION
+--------------------
 
-Buffer sizes
-============
+.. c:macro:: FCS_IOC_OPEN_SESSION
+
+.. kernel-doc:: include/uapi/misc/socfpga-fcs-crypto.h
+   :doc: FCS_IOC_OPEN_SESSION
+
+FCS_IOC_CLOSE_SESSION
+---------------------
+
+.. c:macro:: FCS_IOC_CLOSE_SESSION
+
+.. kernel-doc:: include/uapi/misc/socfpga-fcs-crypto.h
+   :doc: FCS_IOC_CLOSE_SESSION
+
+Secure Data Object Service (SDOS)
+=================================
+
+The SDM derives the working key from a device-unique SDOS root key that is
+provisioned in the factory and never leaves the secure boundary, so the host
+never handles raw key material. A primary use case is black-key provisioning.
 
 An SDOS object consists of a 40-byte firmware-defined header, the payload, and
 for an encrypted object a trailing 48-byte HMAC. The payload is between 32 and
@@ -63,118 +96,117 @@ for an encrypted object a trailing 48-byte HMAC. The payload is between 32 and
 ``op_mode``         ``src_size`` range  Maximum output
 ==================  ==================  ==============
 ``1`` (encrypt)     72 .. 32712 bytes   32760 bytes
-``0`` (decrypt)     120 .. 32760 bytes   32712 bytes
+``0`` (decrypt)     120 .. 32760 bytes  32712 bytes
 ==================  ==================  ==============
 
 Size the output buffer for the maximum shown above. On success the kernel
 writes the exact produced length to ``dst_size``. On failure ``dst_size`` is
 left unchanged.
 
-Data structures
-===============
-
 .. kernel-doc:: include/uapi/misc/socfpga-fcs-crypto.h
    :identifiers: fcs_ioc_sdos
 
-Driver ioctls
-=============
-
-FCS_IOC_OPEN_SESSION
----------------------
+FCS_IOC_SDOS
+------------
 
-.. c:macro:: FCS_IOC_OPEN_SESSION
+.. c:macro:: FCS_IOC_SDOS
 
 .. kernel-doc:: include/uapi/misc/socfpga-fcs-crypto.h
-   :doc: FCS_IOC_OPEN_SESSION
+   :doc: FCS_IOC_SDOS
 
-FCS_IOC_CLOSE_SESSION
-----------------------
+``FCS_IOC_SDOS`` returns ``EINVAL`` when ``dst`` is NULL, ``src_size`` is
+outside the range above for ``op_mode``, ``op_mode`` is other than ``0`` or
+``1``, or ``flags`` or ``reserved`` is not zero.
 
-.. c:macro:: FCS_IOC_CLOSE_SESSION
+``EMSGSIZE`` means the output did not fit in ``dst``. The operation itself
+succeeded and ``error_code`` holds the SDM status, but the result is
+discarded and ``dst_size`` is left unchanged.
 
-.. kernel-doc:: include/uapi/misc/socfpga-fcs-crypto.h
-   :doc: FCS_IOC_CLOSE_SESSION
+SDOS status values
+------------------
 
-FCS_IOC_SDOS
--------------
+``error_code`` carries the SDM status. Set it to 0 before the call. The
+kernel writes it when the request reached the SDM and leaves it unchanged
+otherwise. SDOS is the only command where a non-zero status can still mean
+success: the two decrypt statuses below are successes with a warning and
+are handled like status 0, so ``dst_size`` is the produced length and the
+plaintext is in ``dst``.
 
-.. c:macro:: FCS_IOC_SDOS
+======= ================================================================
+Status  Description
+======= ================================================================
+0x000   The operation completed successfully.
+0x102   Decryption succeeded; reprovisioning the key is recommended.
+0x103   Decryption succeeded, but not with the latest key.
+======= ================================================================
+
+Any other non-zero status is fatal and the ioctl fails with ``EIO``.
+
+Random Number Generator (RNG)
+=================================
+
+``FCS_IOC_RANDOM`` reads random bytes from the SDM SP 800-90A DRBG. It runs
+on the same session as SDOS: the file must have opened it with
+``FCS_IOC_OPEN_SESSION``.
+
+The SDM puts a 12-byte header in front of the random bytes, inside the
+requested ``size``. The kernel checks and removes it, so request 12 bytes
+more than you need. Every non-zero SDM status fails with ``EIO``; unlike
+SDOS, this ioctl has no warning status.
 
 .. kernel-doc:: include/uapi/misc/socfpga-fcs-crypto.h
-   :doc: FCS_IOC_SDOS
+   :identifiers: fcs_ioc_random
+
+FCS_IOC_RANDOM
+--------------
 
-Return value
-============
+.. c:macro:: FCS_IOC_RANDOM
 
-On success 0 is returned and, for ``FCS_IOC_SDOS``, ``dst_size`` holds the
-number of bytes the SDM produced. On error -1 is returned, ``errno`` is set,
-and ``dst_size`` is left unchanged.
+.. kernel-doc:: include/uapi/misc/socfpga-fcs-crypto.h
+   :doc: FCS_IOC_RANDOM
+
+Common errors
+=============
 
-``src`` and ``dst`` are input addresses. The kernel writes back only
-``dst_size`` and ``error_code``. Set ``error_code`` to 0 before the call, and
-set ``flags`` and ``reserved`` to 0. The kernel overwrites ``error_code`` when
-the request reached the SDM, including when the SDM reported a failure, and
-leaves it unchanged otherwise.
+On success the ioctl returns 0. On error it returns -1 and ``errno`` is set.
 
 =========== ================================================================
 Error       Description
 =========== ================================================================
-EINVAL      ``dst`` was NULL, or ``src_size`` was out of range for
-            ``op_mode``, or ``op_mode`` was other than ``0`` or ``1``,
-            or ``flags`` or ``reserved`` was not zero.
-EMSGSIZE    The output did not fit in ``dst``. The operation itself
-            succeeded and ``error_code`` holds the SDM status, but the
-            result is discarded and ``dst_size`` is left unchanged.
-            Size ``dst`` for the maximum output.
 EFAULT      One of the supplied addresses was not accessible.
-EIO         The SDM reported a fatal error after the request reached it.
-            For ``FCS_IOC_SDOS``, ``error_code`` holds the status; a
-            transport failure that never reaches the SDM leaves it
-            unchanged instead.
-ETIMEDOUT   The SDM did not complete the request within the service
-            request timeout. For ``FCS_IOC_SDOS``, ``error_code`` is
-            left unchanged because no SDM status was reported.
-ENODEV      The device was unbound while the file descriptor was open.
-            Returned by ``FCS_IOC_OPEN_SESSION`` and ``FCS_IOC_SDOS``;
-            ``FCS_IOC_CLOSE_SESSION`` is unaffected.
 ENOMEM      Staging buffers could not be allocated.
-ENOTCONN    ``FCS_IOC_SDOS`` was issued with no crypto session open. Open
-            one first with ``FCS_IOC_OPEN_SESSION``.
+ENODEV      The device was unbound while the file descriptor was open.
+            Returned by ``FCS_IOC_OPEN_SESSION``, ``FCS_IOC_SDOS`` and
+            ``FCS_IOC_RANDOM``. ``FCS_IOC_CLOSE_SESSION`` is unaffected.
+ENOTCONN    ``FCS_IOC_SDOS`` or ``FCS_IOC_RANDOM`` was issued with no
+            crypto session open. Open one first with ``FCS_IOC_OPEN_SESSION``.
+EPERM       ``FCS_IOC_SDOS``, ``FCS_IOC_RANDOM``, or
+            ``FCS_IOC_CLOSE_SESSION`` was issued on a session owned by
+            another file.
 EBUSY       ``FCS_IOC_OPEN_SESSION`` was issued while a session was already
             open. Retry once that session is closed.
-EPERM       ``FCS_IOC_SDOS`` or ``FCS_IOC_CLOSE_SESSION`` was issued on a
-            session owned by another file.
+EIO         The SDM reported a fatal error after the request reached it.
+            ``error_code`` holds the status. A transport failure that never
+            reaches the SDM leaves ``error_code`` unchanged.
+ETIMEDOUT   The SDM did not complete the request within the service
+            request timeout. ``error_code`` is left unchanged because no
+            SDM status was reported.
 EINTR       A signal arrived while waiting for another request to finish.
             Only one SDM transaction is in flight at a time.
 ENOTTY      ``cmd`` was not one of the ioctls documented here.
 =========== ================================================================
 
-SDM status values
-=================
-
-The ``error_code`` member carries the firmware status. Set it to 0 before
-the call. The kernel writes it when the request reached the SDM and leaves
-it unchanged otherwise. Two decrypt results are successes that carry a
-warning: the ioctl returns 0 for both, ``dst_size`` is the produced length,
-and the plaintext is in ``dst``.
-
-======= ================================================================
-Status  Description
-======= ================================================================
-0x000   The operation completed successfully.
-0x102   Decryption succeeded; reprovisioning the key is recommended.
-0x103   Decryption succeeded, but not with the latest key.
-======= ================================================================
-
-Any other non-zero status is fatal and the ioctl fails with ``EIO``.
-
 Userspace usage
 ===============
 
 A sample userspace application demonstrating these ioctls can be found at
 `Git Repository - altera-fpga/libfcs <https://github.com/altera-fpga/libfcs>`_
 
-Decrypting an object:
+Each example opens its own session, runs one ioctl, and closes the session.
+Add a further operation as another example here.
+
+SDOS Decrypting an object
+-------------------------
 
 .. code-block:: c
 
@@ -229,3 +261,60 @@ Decrypting an object:
             close(fd);
             return ret;
     }
+
+Reading random bytes
+--------------------
+
+``size`` includes the 12-byte SDM header. On success it is the number of
+random bytes written:
+
+.. code-block:: c
+
+    #include <fcntl.h>
+    #include <stdint.h>
+    #include <stdio.h>
+    #include <unistd.h>
+    #include <sys/ioctl.h>
+    #include <misc/socfpga-fcs-crypto.h>
+
+    int read_random(void)
+    {
+            __u8 rng[64];
+            int ret = 0;
+            int fd;
+
+            struct fcs_ioc_random rnd = {
+                    .dst        = (__u64)(uintptr_t)rng,
+                    .size       = sizeof(rng) + 12, /* header plus random bytes */
+                    .error_code = 0,
+                    .flags      = 0,
+                    .reserved   = 0,
+            };
+
+            fd = open("/dev/socfpga-fcs", O_RDWR);
+            if (fd < 0) {
+                    fprintf(stderr, "open failed: %m\n");
+                    return -1;
+            }
+
+            if (ioctl(fd, FCS_IOC_OPEN_SESSION, NULL) != 0) {
+                    fprintf(stderr, "open session failed: %m\n");
+                    ret = -1;
+                    goto done;
+            }
+
+            if (ioctl(fd, FCS_IOC_RANDOM, &rnd) == 0)
+                    /* rnd.size random bytes in rng */
+                    write(STDOUT_FILENO, rng, rnd.size);
+            else {
+                    fprintf(stderr, "RNG failed: %m, SDM status 0x%x\n",
+                            rnd.error_code);
+                    ret = -1;
+            }
+
+            ioctl(fd, FCS_IOC_CLOSE_SESSION, NULL);
+
+    done:
+            close(fd);
+            return ret;
+    }
diff --git a/drivers/firmware/Makefile b/drivers/firmware/Makefile
index d52cb48c9f38..46020fd54ed7 100644
--- a/drivers/firmware/Makefile
+++ b/drivers/firmware/Makefile
@@ -3,7 +3,7 @@
 # Makefile for the linux kernel.
 #
 obj-$(CONFIG_ALTERA_SOCFPGA_FCS) += altera-fcs.o
-altera-fcs-y := socfpga-fcs.o socfpga-fcs-core.o
+altera-fcs-y := socfpga-fcs.o socfpga-fcs-core.o socfpga-fcs-rng.o
 obj-$(CONFIG_ARM_SCPI_PROTOCOL)	+= arm_scpi.o
 obj-$(CONFIG_ARM_SDE_INTERFACE)	+= arm_sdei.o
 obj-$(CONFIG_ARM_SDEI_NMI)	+= arm_sdei_nmi.o
diff --git a/drivers/firmware/socfpga-fcs-core.c b/drivers/firmware/socfpga-fcs-core.c
index 365cafb46545..56c08df528b6 100644
--- a/drivers/firmware/socfpga-fcs-core.c
+++ b/drivers/firmware/socfpga-fcs-core.c
@@ -238,6 +238,21 @@ static int fcs_svc_send_request(struct socfpga_fcs_priv *priv,
 		msg->command = COMMAND_FCS_SDOS_DATA_EXT;
 		break;
 
+	case FCS_DEV_RANDOM_NUMBER_GEN_EXT:
+		if (!params) {
+			ret = -EINVAL;
+			break;
+		}
+		dev_dbg(priv->client.dev, "Sending command: COMMAND_FCS_RANDOM_NUMBER_GEN_EXT with session_id: 0x%x, context_id: 0x%x, len: 0x%x\n",
+			priv->session_id, params->context_id, params->dst_len);
+		msg->arg[0] = priv->session_id;
+		msg->arg[1] = params->context_id;
+		/* stratix10-svc sends msg->payload as the SDM destination. */
+		msg->payload = params->dst;
+		msg->payload_length = params->dst_len;
+		msg->command = COMMAND_FCS_RANDOM_NUMBER_GEN_EXT;
+		break;
+
 	default:
 		dev_err(priv->client.dev, "Unknown command: 0x%x\n", command);
 		ret = -EINVAL;
@@ -328,12 +343,11 @@ static int fcs_engine_step_locked(struct socfpga_fcs_priv *priv,
 		return -EINVAL;
 
 	/*
-	 * Copy-out below treats the firmware response value as a byte
-	 * count, which is only defined for SDOS. Reject
-	 * an output buffer for any other command instead of silently
-	 * misinterpreting that value.
+	 * The value returned with the reply is a byte count for SDOS and
+	 * RNG only. Refuse an output buffer for any other command.
 	 */
-	if (params->dst && command != FCS_DEV_SDOS_DATA_EXT) {
+	if (params->dst && command != FCS_DEV_SDOS_DATA_EXT &&
+	    command != FCS_DEV_RANDOM_NUMBER_GEN_EXT) {
 		dev_err(priv->client.dev,
 			"copy-out not supported for command %d\n", command);
 		return -EINVAL;
diff --git a/drivers/firmware/socfpga-fcs-rng.c b/drivers/firmware/socfpga-fcs-rng.c
new file mode 100644
index 000000000000..4239789eb9d1
--- /dev/null
+++ b/drivers/firmware/socfpga-fcs-rng.c
@@ -0,0 +1,118 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 Altera Corporation
+ */
+
+#include <linux/math.h>
+#include <linux/minmax.h>
+#include <linux/random.h>
+#include <linux/slab.h>
+#include <linux/uaccess.h>
+#include <linux/unaligned.h>
+#include <linux/firmware/intel/socfpga-fcs.h>
+#include <uapi/misc/socfpga-fcs-crypto.h>
+
+/* Largest request ATF accepts, in bytes include header. */
+#define FCS_RANDOM_MAX_SZ			4080U
+
+/*
+ * The SDM puts a 12-byte header before the random bytes, inside the
+ * request size: session ID (4), context ID (4), crypto parameter size (2),
+ * DRNG output type (1) and process stage (1).
+ */
+#define RNG_RESP_HDR_SZ				12
+#define RNG_CONTEXT_ID_OFFSET			4
+
+/**
+ * fcs_random_gen() - request random bytes from the SDM
+ * @priv: FCS device state
+ * @owner: file that opened the session
+ * @params: request; the caller sets dst and dst_len
+ *
+ * Sets a new context ID, sends the request and checks the reply header.
+ * @params->status is valid whenever @params->status_valid is set, even if
+ * this function fails.
+ *
+ * Return: number of random bytes, starting RNG_RESP_HDR_SZ bytes into
+ * @params->dst, or a negative errno.
+ */
+static int fcs_random_gen(struct socfpga_fcs_priv *priv, const void *owner,
+			  struct fcs_cmd_params *params)
+{
+	const u8 *buf = params->dst;
+	int ret;
+
+	params->context_id = get_random_u32_above(0);
+
+	ret = socfpga_fcs_core_engine(priv, owner, FCS_DEV_RANDOM_NUMBER_GEN_EXT,
+				      params, true);
+	if (ret)
+		return ret;
+
+	if (params->status)
+		return -EIO;
+
+	/* The reply must be longer than the header and carry our context ID. */
+	if (params->dst_len <= RNG_RESP_HDR_SZ ||
+	    get_unaligned_le32(buf + RNG_CONTEXT_ID_OFFSET) != params->context_id)
+		return -EIO;
+
+	return params->dst_len - RNG_RESP_HDR_SZ;
+}
+
+/**
+ * fcs_random() - handle FCS_IOC_RANDOM
+ * @priv: FCS device state
+ * @file: open file; it must own the session
+ * @uarg: user pointer to a struct fcs_ioc_random
+ *
+ * On success, copies the random bytes to dst and their count to size.
+ * Writes the SDM status to error_code whenever the SDM replied.
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+long fcs_random(struct socfpga_fcs_priv *priv, struct file *file,
+		void __user *uarg)
+{
+	struct fcs_ioc_random __user *uioc = uarg;
+	struct fcs_cmd_params params = { };
+	struct fcs_ioc_random u;
+	u8 *buf;
+	long ret;
+
+	if (copy_from_user(&u, uarg, sizeof(u)))
+		return -EFAULT;
+
+	/* flags and reserved are kept for future use and must be 0. */
+	if (u.flags || u.reserved || !u.dst)
+		return -EINVAL;
+
+	/* ATF accepts only whole 32-bit words, header included. */
+	params.dst_len = round_down(min(u.size, FCS_RANDOM_MAX_SZ), 4);
+	if (!params.dst_len)
+		return -EINVAL;
+
+	buf = kmalloc(params.dst_len, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+	params.dst = buf;
+
+	ret = fcs_random_gen(priv, file, &params);
+	if (ret >= 0) {
+		u32 len = ret;
+
+		ret = 0;
+		if (copy_to_user(u64_to_user_ptr(u.dst), buf + RNG_RESP_HDR_SZ, len) ||
+		    put_user(len, &uioc->size))
+			ret = -EFAULT;
+	}
+
+	/* If an earlier step already failed, keep that error. */
+	if (params.status_valid && put_user(params.status, &uioc->error_code) &&
+	    !ret)
+		ret = -EFAULT;
+
+	kfree_sensitive(buf);
+
+	return ret;
+}
diff --git a/drivers/firmware/socfpga-fcs.c b/drivers/firmware/socfpga-fcs.c
index c4a0c96ccca9..30a929297434 100644
--- a/drivers/firmware/socfpga-fcs.c
+++ b/drivers/firmware/socfpga-fcs.c
@@ -184,6 +184,8 @@ static long fcs_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 		return fcs_ctx_end(priv, file);
 	case FCS_IOC_SDOS:
 		return fcs_sdos(priv, file, uarg);
+	case FCS_IOC_RANDOM:
+		return fcs_random(priv, file, uarg);
 	default:
 		return -ENOTTY;
 	}
diff --git a/include/linux/firmware/intel/socfpga-fcs.h b/include/linux/firmware/intel/socfpga-fcs.h
index 4d2d9f538b16..3d032ad2349c 100644
--- a/include/linux/firmware/intel/socfpga-fcs.h
+++ b/include/linux/firmware/intel/socfpga-fcs.h
@@ -2,9 +2,9 @@
 /*
  * Copyright (C) 2026 Altera Corporation
  *
- * SDOS-only subset of the SoCFPGA FCS (FPGA Crypto Service) interface,
- * shared between the driver front-end (socfpga-fcs.c) and the command
- * engine (socfpga-fcs-core.c).
+ * SDOS and RNG interface for the SoCFPGA FPGA Crypto Service (FCS).
+ * Shared by the ioctl front-end (socfpga-fcs.c), the RNG feature
+ * (socfpga-fcs-rng.c) and the command engine (socfpga-fcs-core.c).
  *
  * The command engine deals in kernel pointers only: front-ends own every
  * transfer to and from user space.
@@ -28,6 +28,8 @@
 #define SDOS_ENCRYPTED_MIN_SZ	(SDOS_PLAINDATA_MIN_SZ + SDOS_HEADER_SZ + SDOS_HMAC_SZ)
 #define SDOS_ENCRYPTED_MAX_SZ	(SDOS_PLAINDATA_MAX_SZ + SDOS_HEADER_SZ + SDOS_HMAC_SZ)
 
+struct file;
+
 /**
  * struct fcs_sdos_req - parameters for one SDOS encrypt/decrypt operation
  * @op_mode: value 1 for encrypt, value 0 for decrypt
@@ -57,8 +59,9 @@ struct fcs_sdos_req {
  *                         socfpga_fcs_core_engine()
  * @src: kernel input buffer, or NULL for output-only commands
  * @src_len: bytes in @src
- * @dst: kernel output buffer, or NULL for input-only commands; only
- *       FCS_DEV_SDOS_DATA_EXT supports one in this series
+ * @dst: kernel output buffer, or NULL when the command has no output.
+ *       Only FCS_DEV_SDOS_DATA_EXT and FCS_DEV_RANDOM_NUMBER_GEN_EXT
+ *       accept an output buffer
  * @dst_len: on entry the capacity of @dst, on return the bytes produced
  * @context_id: SDM context ID, generated by the caller
  * @arg: per-command scalars, passed as message arg[2]/arg[3]
@@ -126,6 +129,7 @@ enum fcs_command_code {
 	FCS_DEV_CRYPTO_OPEN_SESSION,
 	FCS_DEV_CRYPTO_CLOSE_SESSION,
 	FCS_DEV_SDOS_DATA_EXT,
+	FCS_DEV_RANDOM_NUMBER_GEN_EXT,
 	FCS_DEV_ATF_VERSION,
 };
 
@@ -165,4 +169,8 @@ int socfpga_fcs_core_engine(struct socfpga_fcs_priv *priv, const void *owner,
 int fcs_sdos_crypt(struct socfpga_fcs_priv *priv, const void *owner,
 		   struct fcs_sdos_req *req);
 
+/* FCS_IOC_RANDOM handler. @file must own the open session. */
+long fcs_random(struct socfpga_fcs_priv *priv, struct file *file,
+		void __user *uarg);
+
 #endif /* __SOCFPGA_FCS_H */
diff --git a/include/uapi/misc/socfpga-fcs-crypto.h b/include/uapi/misc/socfpga-fcs-crypto.h
index 1bfeaeac1bc6..0971a93e111a 100644
--- a/include/uapi/misc/socfpga-fcs-crypto.h
+++ b/include/uapi/misc/socfpga-fcs-crypto.h
@@ -9,9 +9,8 @@
  * Only one session may be open at a time across the whole device. The
  * per-request context ID is managed by the kernel internally and is not
  * part of the user ABI.
- * The driver also provides an ioctl interface for the SDOS
- * (Secure Data Object Service) for encrypt/decrypt operation using SDOS
- * service root key certificate.
+ * FCS_IOC_SDOS encrypts and decrypts with the SDOS root key.
+ * FCS_IOC_RANDOM reads random bytes generated by the SDM.
  */
 #ifndef __SOCFPGA_FCS_CRYPTO_H
 #define __SOCFPGA_FCS_CRYPTO_H
@@ -58,6 +57,33 @@ struct fcs_ioc_sdos {
 	__u32 reserved;		/* must be 0 (in) */
 };
 
+/**
+ * struct fcs_ioc_random - argument for FCS_IOC_RANDOM
+ * @dst: user address of the output buffer, stored as ``__u64`` so the
+ *	 structure is the same for 32-bit and 64-bit callers. Must not be
+ *	 NULL (``EINVAL``). The kernel does not change it.
+ * @size: on entry, the number of bytes to request from the SDM. The kernel
+ *	  caps it at 4080 and rounds it down to a multiple of 4. If the
+ *	  result is 0, the call fails with ``EINVAL``. The SDM reply starts
+ *	  with a 12-byte header, which the kernel checks and removes, so at
+ *	  most the rounded size minus 12 bytes are written to @dst. If the
+ *	  rounded size is 12 or less, the call fails with ``EIO``. On
+ *	  success, @size is set to the number of bytes written to @dst; on
+ *	  failure it is unchanged.
+ * @error_code: SDM status. Set it to 0 before the call. The kernel writes it
+ *		whenever the request reached the SDM, even if the call fails,
+ *		and leaves it unchanged otherwise.
+ * @flags: must be 0 (``EINVAL`` otherwise). Reserved for future use.
+ * @reserved: must be 0 (``EINVAL`` otherwise).
+ */
+struct fcs_ioc_random {
+	__u64 dst;		/* __user ptr to output buffer (in) */
+	__u32 size;		/* request size (in), random bytes written (out) */
+	__s32 error_code;	/* SDM status (out); set to 0 before the call */
+	__u32 flags;		/* must be 0 (in) */
+	__u32 reserved;		/* must be 0 (in) */
+};
+
 #define FCS_IOC_MAGIC		0xA7
 
 /**
@@ -133,4 +159,19 @@ struct fcs_ioc_sdos {
  */
 #define FCS_IOC_SDOS		_IOWR(FCS_IOC_MAGIC, 3, struct fcs_ioc_sdos)
 
+/**
+ * DOC: FCS_IOC_RANDOM
+ *
+ * Read random bytes from the SDM SP 800-90A DRBG. Takes a pointer to a
+ * &struct fcs_ioc_random. The same file must have opened a session with
+ * FCS_IOC_OPEN_SESSION. The call fails with ``ENOTCONN`` if no session is
+ * open, and with ``EPERM`` if another file opened it. A failed call does not
+ * close the session.
+ *
+ * Return: 0 on success, -1 on failure with ``errno`` set. If the SDM returns
+ * a non-zero status, the call fails with ``EIO`` and the status is in
+ * ``error_code``.
+ */
+#define FCS_IOC_RANDOM		_IOWR(FCS_IOC_MAGIC, 4, struct fcs_ioc_random)
+
 #endif /* __SOCFPGA_FCS_CRYPTO_H */
-- 
2.47.3

