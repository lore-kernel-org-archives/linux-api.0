Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797409980;
	b=DxNFl1gj+ovfd5XjrOf9vgL6skQwiHaaDOYU6CVgNa3rOV4oXxRmFu5pCuC3LtV5lrLM
	 Tf87KxAUQnuKbHp5BXX1WlrlFQAAqNCtbbwm8q3MjrYxn/fsyVKUE7YYC6Kqf8IClHiEd
	 n26lgIze6Ndc7aEioNKf7V+tEyKlDvNU7IZBSUY7OsIPOKfixpQvjRbEpXCJuwMHw4CTX
	 6VWLEUqEB3VPocxZ48zyMhRfm2i5mYIC63SlEvu7u1sRtNvQeVwaZiaTEc3jaB5oneiAA
	 VQ/O76fi8T5NB+WAhOxqzLHTm7vFv2ZcFDI2dHJ8jewdEmnJcjg6eNR8nG9np8z4JLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409980;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=WTsdVPKuWxpjFr+dqXsIFLy+rpNqGHLisJWwVax2m3E=;
	b=OLzemEWOH3ml3eRIMV/Z0vSIu8UJ/tmRzUEY6Ygcc9VusrGXwXa5Ea6rtTezd9/WznvU
	 nL9UZHmx1+PhXutWGbJdzdBSw8Xbyn8RWjpVuMMN+aqdvIiQvKMcc1qWV5vdL9aHuHzTZ
	 OpboLgz3GBN+/w2Y1PILcxf5MCk69vfnWzXHIYqSPI5ktdtc/Y4ZHEna1dgLdSBU54T5g
	 Z77ez2U2r7rAack2M2rQVKTU4wtCo+uToZ1fdJw5C1XthcvML4IbFGXZfLBSt2JnbSjBz
	 Tf/NkD4GwlJriMwkPrNoT9nVBXpeuQGQQFNc1XWZOyH2zMYy9DMMzJkr5HR9ORkuYHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=RHCY+Oms;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.8
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012008.outbound.protection.outlook.com [52.101.53.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534A3606A31F;
	Wed, 16 Dec 2026 08:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 534A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=RHCY+Oms
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XpTUYyCZ43KvE92Od+jxGoGehYenAm+Le/4zB6pG1xNEoMx1NeF8gDq8IAL6UHGxuSvyMmiNbOb3THbOOy43IyPhQM0oNdLVlaEGo7zLBKK5Dyb83Bjfyv82kzERnI92iYZYCvX9XnuTz2JOB0ay66heNF+qlo0hvJ7QMAThZOYZUS2kKfQjgtqwKyUA1V2aEMuehFhSlqitdnJdZI1DU7m5M0d7i5pBI+xLKhp26GmYBU6xou/h0E0DrHdgnyRUY+oGtzjp0oJzUWSSiWtpbjFx2z7fuuMNYXv1bvt7rZu/hkdF9LD7iS+5V6kh66G9aLHl6O5JgpXIfuYVgv4QLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WTsdVPKuWxpjFr+dqXsIFLy+rpNqGHLisJWwVax2m3E=;
 b=XUtY7Vl4TksnCp8NZJ7+A00/x/CFfBIqdQQsVEns14fzSmO9/cuWXvV1E6houhRrY/6p2qXXW0WxQaQoqKeLuV9GFrPv3Q9zHEDtZf9aTALs13kWiu44Jl2qSUkeNhGbmytBS1A0+PoaVFbFvmQP92O8SUOGeQs1ilKygUY/+sLXcPMi6PFddh2gEOI+HF5c+OWzpmCTVupXog9X5Wvdsicc5OqdBuVzg9sIehEcqrJcQU+6ucDdCsxaA0Tvl8Tk8FICF7Fd7+XZfKQBf1Pt4mfJUt6iZWHnRGFDvtihjqWsZKddKt0rZ9TMx7H5kvVk2WGGQB0dthniDLODfFH2+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WTsdVPKuWxpjFr+dqXsIFLy+rpNqGHLisJWwVax2m3E=;
 b=RHCY+Omse2yoHynX4lqguqR96M8SjJp/uUWZrZ86Hfwtqnq1wHoYz/pfeWin1S4Tlv7owV96DjmgRhrrILKQUk5DopmBznAtzAB8ElYHWqutWXBRLl6hrfkTuEhBqnz/+gnDRyDlluJFWjvvGn7UMnZm0LxJ9xCMRGuT/lcVIaocrcXC+dbECEMuKHmXz2ouBddkXIGn5zMxv9tkU5/wmk0pVXCEb+aUYwwLE4dsY9P9PhBih7fEliP/MD9Zc0VaUvfVX2fEdggMzrZCkONPzTVKDRQlaSkekfkRB3ydjQwVxRv+ehQmzufgq3XU1bbBKfB0A7ZGI1oeWzIcespa6A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS3PR03MB097838.namprd03.prod.outlook.com (2603:10b6:8:546::7)
 by CH3PR03MB724106.namprd03.prod.outlook.com (2603:10b6:610:346::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 08:32:57 +0000
Received: from DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59]) by DS3PR03MB097838.namprd03.prod.outlook.com
 ([fe80::fa39:2c18:c265:1d59%6]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 08:32:57 +0000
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
Subject: [PATCH v4 0/2] firmware: socfpga-fcs: add FCS random number ioctl.
Date: Wed, 16 Dec 2026 00:32:52 -0800
Message-Id: <20261216083254.417890-1-hang.suan.wang@altera.com>
X-Mailer: git-send-email 2.19.0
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
X-MS-Office365-Filtering-Correlation-Id: c0b40e65-4b37-4f59-ff86-08df5b4f2ffd
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|56012099006|11063799006|261009223027099003|6133799003|55112099003|921020|18002099003|260925021311599003|260925021911599003|260925022911599003|261102130727099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261022075727099003|261026121527099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vT4M59OgrtYen496OCyxelCOHyY+5XuDkPJEVeCkEJE8wvS2Xqeq0GAiDuFNe2WD+YHoc6MnUn97oWDDc1+mVLjjjFxi1oahty8ZqxGcmtfut3s210VD/18/c59J07fm0GbzJSicXnr0U8u/A94XFsy6S5ma5lMxHTQsIsTNuYGi0NDTcpmOV1xfRovo1DLj0HhRgTXneoXXJEmHE1AEhqorUuXZmiASf9RNqsAmF/ls4QykTmrwnDQgrV87kkthOnHWcGcgKxNDf36yJOj4Aag3TWqihWafEc4Dl/Jzmm94kEcV06pBUL1Vgki5hoeOntelbajivAENxNXQNvSTyJLlLoOSjbJrzvXyIesBKwmuCgC8K0TY5q1OsYxTVxbFJ51kacQsVpquBjHFaHueawKxWXWtBBq7gh/5HR78TFAXMCicer+Vlr+0n644t3r6JgY2PofX6USWBRtuw8/PzYttadSZT0xnhpD/ZmAP2enhAEua97O6JmeRGkEFX3+Ip3438s0QxcYKfdVQZdl+7wQjgAkr2vVWbciqcChOBaGyqIqlba3iHvgHM1u7pTXpTEjKiWRbIoPRCJfz2T7k9jeqE1ta0dboGf0P8LiujuxcXantVFF8d/lL+tvJf2PiUOBP+705ETLgJ3UBND/R4KlEretiZ+d/5YuxbkzsGNw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS3PR03MB097838.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(261009223027099003)(6133799003)(55112099003)(921020)(18002099003)(260925021311599003)(260925021911599003)(260925022911599003)(261102130727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HHH2KGkS7GZnV5kEdovt6/bW2BGmfoMTOWxZDejqETqrmRr2nOd5Nn4u81EQ?=
 =?us-ascii?Q?ig8BR0PeCBQYE6cgM2ZPdxLF9A1bILzQd5JcKfA9MxhdrwpZNRDEzWsHf66S?=
 =?us-ascii?Q?QpuLaIPTzR5Ns7fRVAaRHZ67TS5+IHj0SgDBekFOh1mdYg3B8vCdLeXJg8TL?=
 =?us-ascii?Q?3oxgM/pWAb9KunNM/CsDT3Bvq0DoRYBpAIyoq8eukbn/TM5g6essgHuMDCH4?=
 =?us-ascii?Q?RtfpOkU+qoUFxdVQxkgs37lODirQH0m87+Echal/zqcZzlJldLCpJiecFXv5?=
 =?us-ascii?Q?4RIg/uPOSdIGYDO6AOFOyq7eJJhcbgLx+fBr6BSyVDEPH1XWXAC7tIXKeHTW?=
 =?us-ascii?Q?KxUxegOtVAm1vRO8MB246tJ9wn7wZzL7Akd8DVBZQprLj6DnFgM28lQcqtD8?=
 =?us-ascii?Q?hrQlKjzSyM983sOr0sOzLwcWleG+GUKAUDEQJHCjQfy3g7Q5UYyv6cXgy9MA?=
 =?us-ascii?Q?EU/8XZl7qVuq7ZPup0N1mAxOVSOa6X9LnlAtDYcck9kdJPO/ujGMeT9Yp/2J?=
 =?us-ascii?Q?DKb4isYNm0fCq4Qv1mE9tAbA5gzdT5PoslFWeXKLLjTH6DQN0BK27LlvCKc6?=
 =?us-ascii?Q?17c8brgsyPs0sFTfSAFTAkBooX3b9H7QG4yAz9p9Zibp3gfGAeJLvRn0IBoY?=
 =?us-ascii?Q?jptIz3lpB7PI1s3o3b7zaGC6NL1P+GdmwUMKxFMXVNINm0gQsccqP2G8Gje1?=
 =?us-ascii?Q?ZNSTmO+2/aXRcsXjfJcSH5HlKcmW7zUclKM6H0iu0IZYTHFIh25jEM7lU5o3?=
 =?us-ascii?Q?jMDc+dYGfB3zqgoaLUjjd/EeUo2nlv1gZCGjh2/L2Iv92HxhP+EZJLR8d6j+?=
 =?us-ascii?Q?Hp2x3JVM/J+6nQJ3Z1BnTerjBNskwHkoJiWw3PiRgisbh0btmlSa0TnwapWn?=
 =?us-ascii?Q?OL48sX/t7QDtgVAcDcawf4JTnG6Hstt5LXDP3gP86jx1fLUaXX0oh/hB8NfI?=
 =?us-ascii?Q?z271Bm/Jv9ljH0tQVO4/a0gKa4nF+2w3hIKL9K0noRO4jd+7PPyst+pyqA+R?=
 =?us-ascii?Q?NJXDa9l/UuMj+Pm+BxyueC2F98FEaaGDMhkzM6oB/Q9YLhsRmwj/RIxA0KxL?=
 =?us-ascii?Q?lIJ+H1F9vxJzytcrhuz1dvSqSvl5RrgnP+7+HrRm64UQwbsZiOqOtGxHUJZa?=
 =?us-ascii?Q?5CoKXGZGv6FSW+MoY4CX6P44QGGQ5l9hZtJz7Z488UfPUoBZkfYxJbMEPvU5?=
 =?us-ascii?Q?NwlGLySXq11rfkI46jJ8WXDCyxM3E2mFZiP+QpKHAbtPK1yn5LIDUM9M8Xho?=
 =?us-ascii?Q?8KT8PDb2Lkhv5CX5AVT5tFIlQQRqWk3gmzuUF9EHeSliKXrT4jsHXUtCGnen?=
 =?us-ascii?Q?/oPDM/uVX6aMuJhVPkrF8wr+tCmD53rrUWImVcLV7AVSBOs6Pp2noq9VoBcU?=
 =?us-ascii?Q?M5mg5D/Aq1hpOF7/5zGI7EsVd3FIGqZKGwI/MzwDOpTpT4VOBd2GpobXZQ5M?=
 =?us-ascii?Q?txHIFYbRBqsQGfDVTDHg5VBIj1Hwccr4FOYgBXI2EER1CkPPv7AbW2eZSfXu?=
 =?us-ascii?Q?e7RGexCJ8f3N6gL8DQws3OJfU4W4bnLGVplsRluqFzkoEOMwAog4Jb/aziky?=
 =?us-ascii?Q?wXGo6VXMXo0tksH9ZBAUXHcXzKWRtVF6f7Ub+0sG/m37DfUbXUYwihU431gr?=
 =?us-ascii?Q?BuB6onJTl603szpTIKC/o/ywvY6aUZhKu9GdmFNTMCFZ9dvxkgFAOHFavpkc?=
 =?us-ascii?Q?XtaGniayuSuVA4muylSI8t83bpNHpm6iEyvNoEZF/Nyh8mwkbuFuAsKQsP7X?=
 =?us-ascii?Q?rzOHc43pS6RdUi8EuMngJuWhR623Z+U=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c0b40e65-4b37-4f59-ff86-08df5b4f2ffd
X-MS-Exchange-CrossTenant-AuthSource: DS3PR03MB097838.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:32:57.6516
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MHRq2/5AWJhjow3mZwpTvQ3nvT603kj2fTaL7Wbi7Ud7xmeGMw8xBN7zcoCh/94BZ1aDgeGQXlcNubGvjXIIA8zbXVorrhaNvsDIP4Fl5xs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR03MB724106

From: Hang Suan Wang <hang.suan.wang@altera.com>

In v3 of this series, the RNG was a hw_random driver ("Add FCS Random
Number Generator (RNG) driver"). Following the v3 review, v4 drops that
driver and exposes the random number service as an ioctl on
/dev/socfpga-fcs instead. The SDM RNG works only while a crypto session
is open, and that session belongs to the file that opened it, which
does not fit the hw_random subsystem.

The SDM is the hardware security controller in Altera SoCFPGA devices. Host
software reaches it through the existing stratix10-svc mailbox, which uses
Arm Trusted Firmware SIP SMC calls.

The Agilex FPGA series generator is an SP 800-90A compliant DRNG hardware
block in the SDM, in particular, Agilex 7 is SP 800-90A compliant DRBG
generation flow and is seeded with the TRNG hardware block.

FCS_IOC_RANDOM runs on that session, next to FCS_IOC_SDOS. The same file
must have opened it with FCS_IOC_OPEN_SESSION: the call fails with
ENOTCONN if no session is open and EPERM if another file owns it. The
open and close session ioctls were added in the previous series:
https://lore.kernel.org/all/179492434088.3111216.6016447945055810112.b4-ty@kernel.org/

The ATF accepts only a non-zero, 4-byte-aligned length, from 4 bytes up
to 4080 bytes per request. The SDM writes a 12-byte header in front of
the random data, inside that length. The kernel checks it and returns
only the bytes after it.

The series is organized as follows:
Patch 1 (prerequisite) extends the stratix10-svc service layer with the
FCS command codes and matching SIP SMC function IDs.

Patch 2 adds FCS_IOC_RANDOM on /dev/socfpga-fcs. The FCS core learns the
new command and passes it to the SDM.

Testing:
Built for arm64 (defconfig + CONFIG_ALTERA_SOCFPGA_FCS=m).
Tested on an Agilex 5 SoC FPGA board
root@testsocfpga# ./fcs_client -R dbg.bin -j 64 && hexdump -C dbg.bin
00000000  b3 dd 35 1a cb 62 9e af  7c 18 66 a8 51 fc f0 15  |..5..b..|.f
00000010  92 79 c5 04 81 3b a4 b3  8f 9f 62 26 e8 9c 71 fc  |.y...;....b
00000020  09 e1 41 e1 7f 72 b1 bb  08 db f2 0c cf cc 92 d0  |..A..r.....
00000030  ca 3a 86 b6 a9 5a 5a 41  f4 c9 ff 40 24 ab a0 00  |.:...ZZA...
00000040

---
Changes in v4:
- Drop the hw_random driver. The Agilex 5 SDM serves random numbers
  only inside a crypto session, which does not fit hwrng:
  https://lore.kernel.org/all/b15fe1d0-5666-4d93-85b8-63f6ebe90421@altera.com/
  The design for single command that call open, enquiry for random number
  and close session is also not approachable due to the session will destroy
  other crypto keys in the session.
- Expose the RNG as FCS_IOC_RANDOM on /dev/socfpga-fcs, next to
  FCS_IOC_SDOS. The caller must own the session, so the NULL-owner
  exception in the FCS core and the symbol exports are gone and the
  session ownership rule from the previous series is unchanged.
- RNG code lives in drivers/firmware/socfpga-fcs-rng.c. It built into
  the existing FCS module, so there is no new Kconfig option or
  MAINTAINERS entry.
- Document FCS_IOC_RANDOM in socfpga-fcs.rst and reorganize the page
  by operation, with one userspace example per ioctl.
- Drop the unused synchronous macro INTEL_SIP_SMC_FCS_RANDOM_NUMBER_EXT
  in stratix10-smc.h. This driver sends
  INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT.

Changes in v3:
- Patch 1: add the missing kernel-doc description for
  COMMAND_FCS_RANDOM_NUMBER_GEN_EXT in enum stratix10_svc_command_code,
  reported by Sashiko:
  https://lore.kernel.org/all/sashiko-outbox-236995@kernel.org/
- Patch 1: no change for the Sashiko note about the unchecked
  svc_va_to_pa() return in stratix10_svc_async_send(); see my reply
  on the v2 thread.

Changes in v2:
- Rebase directly onto
  git://git.kernel.org/pub/scm/linux/kernel/git/dinguyen/linux.git
  branch socfpga_firmware_for_v7.5 and include the base-commit trailer.

---
Hang Suan Wang (2):
  firmware: stratix10-svc: add FCS random-number command for Agilex 5
  firmware: socfpga-fcs: add FCS_IOC_RANDOM ioctl

 Documentation/misc-devices/socfpga-fcs.rst    | 251 ++++++++++++------
 drivers/firmware/Makefile                     |   2 +-
 drivers/firmware/socfpga-fcs-core.c           |  24 +-
 drivers/firmware/socfpga-fcs-rng.c            | 118 ++++++++
 drivers/firmware/socfpga-fcs.c                |   2 +
 drivers/firmware/stratix10-svc.c              |   8 +
 include/linux/firmware/intel/socfpga-fcs.h    |  18 +-
 include/linux/firmware/intel/stratix10-smc.h  |  24 ++
 .../firmware/intel/stratix10-svc-client.h     |   4 +
 include/uapi/misc/socfpga-fcs-crypto.h        |  47 +++-
 10 files changed, 403 insertions(+), 95 deletions(-)
 create mode 100644 drivers/firmware/socfpga-fcs-rng.c


base-commit: aa5611f356a3615f6828737043ad91106aa7529f
-- 
2.47.3

