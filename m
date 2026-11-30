Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796071064;
	b=e4uk4OYMJML2OrEpouwV75f6XLINc0vG3dC+WsWNbigkEeWg13wNIYyi+U88hWwxaK32
	 BRkFl+XwxMD4FYSfPxGNrsXiH3Hwg2/5C0ZJoo1yY67IXcETkphmUckimgno4GnAO8S2U
	 va6lkkhVN40GbUBcFXWBuQCrl69hC9npuN9yHef00h1mb5tJDo/rlf8NFeIiCdnNikxpK
	 z6JRrskNQhdCF8MdN5hn0IDpbJeRjw+SX+fPgETQHMY2ow/tvnL/3LD9GaiaTdCHzwYGO
	 blYxDNE+lT2QNv9Vk3JsmfMa9RFN3RHpdW1ci7+7wnCiL6oDxUHZJw0yBgzkJoxOHkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071064;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=yUMGe8QAAKxZPqNv8FX5Y3eXTq4ul5Q7UMhRJAg/zKs=;
	b=SJ5jUY8rIyOnQxhLFJ/RBuoyg2rlXrO7EhWVqIPDabO1z+JfaQCBbWfY90YtqygJjPID
	 TobEWoF4Uv+THbotciyuIso2xGiMGZYx4SWMf4fLacZkGwVMUURiA0RkImTLZ+arrDfpP
	 nusIILuQGeYtZfCxn5gvQThXzB4ywrs7FgJfSAJQ+rlf9sel/YrGCtJZ03w5JX/O8M266
	 cKhe2fRF7k17O4FuUci/hwK5JVufN15lObMDnunN5bagfloiBgWuZebFSnrl6PscYK79j
	 UHTAFnXjen+b4IgXkuS+w2aFvmqkOz2dKbEAj6Z/hPBDUdP3j0C592SIscvNU0deZ3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n5OOvEY+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.66
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011066.outbound.protection.outlook.com [40.93.194.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C83A606A31A;
	Mon, 30 Nov 2026 20:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C83A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n5OOvEY+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f+8aOCZv8yq9ZhWF16SGBYhlcPBleMQoKkVCUNYeKaZEnKg+6mKSQmer6xj5TNURhodBLQL1OXnSO+/8NrRy+AqnDHxWN9aV5/SJ7hdeNbgFXNcyQznX+ZQd0bXmZd9TxKxEuTIw95hYj62QDnBQmW3c1HxbTxKguKRgb+mwQTk1ybDEs7ChiDoUac9GC2noNAdy3r+mYj1grSkVIIChqVTS6mWnMEjURXdEKEB2FTiP3MjVnh9bO1aotrw5ulYX71BMwpEy4Khu8pPJBhgwQ3a8TTXd/Dh/WwkLpWeVj8iXAR3NKrXkUusmR+HQjFFJFVPYYn0Ln0hSRm6Q5u2UcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yUMGe8QAAKxZPqNv8FX5Y3eXTq4ul5Q7UMhRJAg/zKs=;
 b=BRb7Exi0FducFNvoPskI3U3lCSdTrM9s6+yKFJhV0Eo6FAqMGM5fPdrZAzTdqw24LOzlobiyY1mO3LGvIXt0e5nIpAyjLMFXHDELwDZC3Suf3bHH/FiIJESf1CY6OQhAbXFOp1if5trPfUIqEcExL9DxgFafRMDu4vbbDqCa3hGFU3jC7Oj0pwIBL/k/XFuyla4zlQLfNBufYrXgd+sfyU2m9rNE/2yF3S3DW2ncHBko9lTNvKJzsVncHAhoWDmtAelNn0Ztp5sGO8Y9KVbdCMh9YmIYsq1KAy59wRVDMyWcIIEHyPabGciW6WLl5SK00ARU6BOp/qLLyWLk2zIFVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yUMGe8QAAKxZPqNv8FX5Y3eXTq4ul5Q7UMhRJAg/zKs=;
 b=n5OOvEY+Djiiogqj0d8nx23P/0zKkZR8X6Sb/UFMYTORjNV6WpSeMcsooA5fWtdL9AsaV7vlybYQA6sBfS8Z+Cx+XJvwNzbvy7SlAifBeKguvKlBoz02SY06KRNylW1VRdtNxcbef/UvcXz5ZR/pW8YJuralIDyqBMIqws0z3mnlSg8o0hTe3DY6z4YJWdGQQAdRzDlxqqEoDPT8OIhdT/F62KvgOWRy9Zj0pcwP8MEwsTkKlClBcdSiqB/UXoedivgidx7X0L3EUyKmrI+Ez2K/4XNYBZcNKgafB4NU1QaolSFA22aoS3TNV3Bcv3W+g8NuQw+QkjajNN0tjMdIrA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by MW3PR12MB4396.namprd12.prod.outlook.com
 (2603:10b6:303:59::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 20:37:39 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 20:37:39 +0000
Date: Mon, 30 Nov 2026 16:37:38 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Jiri Pirko <jiri@resnulli.us>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org,
	linux-doc@vger.kernel.org, david.quigley@intel.com, lukas@wunner.de,
	ksinyuk@kernel.org, rodrigo.vivi@intel.com, cedric.xing@intel.com,
	sameo@meta.com, drdeeglaze@gmail.com,
	James.Bottomley@hansenpartnership.com, aik@amd.com,
	jpiotrowski@nvidia.com, qinkun@google.com, pgonda@google.com,
	jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com,
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com,
	elena.reshetova@intel.com, dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com,
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 3/9] attestation: Prepare provider and instance
 core
Message-ID: <20261130203738.GC114472@nvidia.com>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-4-jiri@resnulli.us>
 <179573913907.519186.16798649738277789303.b4-review@b4>
 <aw2B8Bz6hClyrtUY@FV6GYCPJ69>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw2B8Bz6hClyrtUY@FV6GYCPJ69>
X-ClientProxiedBy: YT4PR01CA0109.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d7::29) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|MW3PR12MB4396:EE_
X-MS-Office365-Filtering-Correlation-Id: 554fbcab-c445-4691-478c-08df4f21c6a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|376014|366016|1800799024|10067099003|56012099006|11063799006|261021121427099003|261026121527099003|261102123227099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	Syauu78etBCqqPTeghR+c9x9tQzOw+Rcvrwwoy1r2Oz3w85s/o9XuT6dXE8bPpgRv0xaHNO3uHcf0yAJio4HzCQQ7ni+o+lKZS7uOHIT7sgYuTpSnHDoNRmcdVrWxBtLYwXmeuoDhbTU2TUowAysgWJTPZT2q1fgHlwG+DAcGY/338JKa5MgZOdSBwTE397B55uYdPmnBu8hs3MQ9pa7TbcRw/YxT+krkDR0g0gJgKqSkckzzhREfIv0EIpnhO/2o02WCgaEyrLV99ZO8gnAlo922tylE/pZipBbP10ulbcjTqd/p+xzQECBXo2t4sMc3XqH/9/8Cw5kZ8O5JNU3WWG8WOyx/YNfgUrSBVgZNTtlZ6KiflEDhShqv8smhMjgDPsFvr0gK07veUYci8pcgThuogxKegz3RvIYycr0Tfg0AsVhoK59t5PuuWIj8rduWAke6nZdYFEw+/QNQCAG1aD55XyPw0gkl3TOEqurykqtC4T5f1UFqFBaPalKNiyxcI8DUPw0/otHQ0xYuBuPnRTgAUIHxB5+EZ1LGkSrBlqdBtO3wj2YIy7h4c2g3rCwdIchmYZsGEU8UT3b6FBgzIPvTUC7nf/Mp1elT1Kb6QxJGdwsBqZ1D31zsnl0/+xgz1iULBNScL2j7Eix/HfLxzxeUZveTPlHq3TWQQ9tM0w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(366016)(1800799024)(10067099003)(56012099006)(11063799006)(261021121427099003)(261026121527099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rll0yawy1klStB5kojECzU6j2OdojZQiwRHWqXezkiE0rg4S0/sLdMsee5rw?=
 =?us-ascii?Q?w3R6JJhBKHoDToFgCE0XKVXFgu2xJb6sMRsDDs8bsUivXWP/EW5uPjj04f6n?=
 =?us-ascii?Q?EHxl0o1cLVbbaP+Taasn0qOnU0KH2PXqmmZLeIlnlb/ZOQY5BzrmXX3eoMzy?=
 =?us-ascii?Q?7+t9C+6oOBXX3Tbf+hLu6K7f8ZUmKAWYrQmDG3WNe6bZszPbiROWV6y7Do1g?=
 =?us-ascii?Q?QSf6bWqGUL2DRNm/jpEgBa5+J2uIrDLojS+a5Vhc2pPl+hxZNtgiLNX3LmE1?=
 =?us-ascii?Q?0PIF8ijjHK9EErU0kiCCpt4KicZdOdRXmcYwp6QgffnAa+zuHvtu7cQdvz1J?=
 =?us-ascii?Q?zVJkVq1sE6/zJp91mo7G7V8m+IpfY9jLL5oZixZ4UYkcSWC6aM8HRKAy/pIA?=
 =?us-ascii?Q?POuJkt2ChsVbnsEXpArIPOhCbHiLZ5ddfrinXctNR/CojoqPzjFxnfxoQreW?=
 =?us-ascii?Q?V+ea1yqZXqSDYLzK2m/uxAHpwEZii4YkMqjOT+OqAgPv+J28KGozcTyogRlV?=
 =?us-ascii?Q?ZaaqcIlTflOe4Vb/ZnWi8ySJmQs1wOQNdvsECojm+55VXndQY8e33BOOQSf4?=
 =?us-ascii?Q?iauRY1mtldNNucWJat8aaCPMTBa7J5Tp8WEs/cAPH0S2x//sUpdkzMrILM48?=
 =?us-ascii?Q?6WDXPgKvfo5z6KT0lLLUJk1VNh3b7OprJDOpPXGeP/769SEWC/m8198pij4C?=
 =?us-ascii?Q?wmZW9/99qO49y5gilmMcPEO8Ud3Rfach6apyEys/JyOVVOV7TwFv0YhAa2S1?=
 =?us-ascii?Q?vtpB+B6bbm0plA0mwT5jUaVPqjEfBlXPWlkpf6swpSnXKygfAY1NLC3DRSCd?=
 =?us-ascii?Q?5M0ufMskkQn4NTiBX5C3FMlQ9SWTYS28PdyF+FWYwGXYIA+YWXljentCK0C7?=
 =?us-ascii?Q?Djg63E6r2P0VLZbBJZ5XurAsmASv7VNQ91NHPV9a3oYDzgZMDBsPk+aXFlqr?=
 =?us-ascii?Q?fhqEwK3gtvJ0g56T8XUoMhFYhK137wU5FIIiEzNaRfm8ByRvbp5js/KNhrdQ?=
 =?us-ascii?Q?KmxiQgvHX9j1G6qsEx1e8xN9bL4imGOrPREIJaoy2Wj/c565mk9iu2HT/v8j?=
 =?us-ascii?Q?D48kkEp44P7UBLDJ5KIkWhb16Wo+gxqjAIDYKrO8h3xqMqNXGDgM1gavVvYf?=
 =?us-ascii?Q?uTQ9OvK0TP1aW39P0LSWEU8EJY9RFGTC0cgE8f6mopEbJhIB6lMSS9/HacP5?=
 =?us-ascii?Q?1/QHnPFLKvKNXT5kvwItvJXAQJPfMBXAF8pC09LxlVCEbvXonT5wzCYaLEX+?=
 =?us-ascii?Q?nIipmzeuxk+ia6qbWYneid+Ege16JuMpb0TGSFQnYJ81svE6JvMjMjloNZDM?=
 =?us-ascii?Q?kfDz675b9oDbeNmkquQyDt70RO7LKMI7tgNDxvtDmkgjlK2Ejw5z3MJDOB/g?=
 =?us-ascii?Q?Jtx7rJbLA8yjJRQ0w3iFM/qiXaC0esISdSKYtI0F2MjOfd93gP2Ux3AKvBgm?=
 =?us-ascii?Q?4lhfIR0P6fhNHC/jLenWktYpTubzspfqsxi951yGK0fYc0PrvMzJcQQC2tTN?=
 =?us-ascii?Q?GkdjIO589MrC4rMWftqwf4sweLkg0JbjdOUeV2aHRGUYVOaRokrl+JnqHP4z?=
 =?us-ascii?Q?m9zB0YzF/hQ+hiJJMBGa5/T7wX7WkgypFxPwT3OI+JpO89JzmBzHI5inpUpP?=
 =?us-ascii?Q?Z369I9T/myXiO8cooOXSH/wTo5LBgnwz7mNTc7aNtB0dOUpVdpFHCEsyu5Mn?=
 =?us-ascii?Q?06vaSXL3G2pKDHcjEZUEo2nMNBAoB2IU7xmK+L6/vN+Ztmqc?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 554fbcab-c445-4691-478c-08df4f21c6a6
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:37:39.6408
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qoZmHUonlH7gZlS59SSi6tmlfBob/UG/DdoScajInS8Hmtj3ioBEJF+qV8jj8SxY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4396

On Mon, Nov 30, 2026 at 03:19:54PM +0100, Jiri Pirko wrote:

> After IMA is work will be posted, I'll look at finding the instance
> through the class device instead, so there is one ID and no limit on the
> endpoints of a parent.

Yeah that makes more sense and more broadly we should have some string
based way to identify the ROT for IMA to use, somehow. I don't know
what that will look like but it can come in a later series.

Jason
