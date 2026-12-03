Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796305437;
	b=LRhmlOGjJZGRi+TRf7hoXdV1TEbBv2kM4gLzicNmupjbS6qdVSzYclgW/FapA7npTmOx
	 ah31BLlxz5hMDqhXOYFoPBcK97qPdzyM3LJtk7TaRytC7nioKnJK1MQ1RUX4Nlpmqz9Xn
	 xaP/T4bjrJo5lGxLCCcEr+c+NPREgqHI2IdIXVKmbtK5huTx5qIzmFAqnZUKUuac+PvAX
	 4yZ+vm03XRkWbePjXuNxJaU3hjrDX/genbYcJJtHdljLCL/Uz/v+65tu5Xw6IuFVosU2J
	 cGtJhfaum+GaHb+nXT0q+I0yHLk7K5u5wHWAFL7FeL/1he8du5pRGV9+yXiRcuPPVGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305437;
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
	bh=nd8GVx/QMPrAt+6/9TP1dnha0+lRyCJVurZfT7/HT94=;
	b=sMCbwHlHqfDEl/yVl40bN6WjgYsThgqEpVlEhn5981s1k0VSAU/ptRuTX4d2v4f40RmK
	 ONi4p3TpBam4z9pBtfTMAXDbQVSlz99xOf6DPjABjayUm6FaVjFm8HWnJ/C1EktBTsO8f
	 fW9TGgW6izyabK7NX2AHbfi9WMx+WvxIxg03yjk20+Pq+WPYAY2AN+7xMkmtd8zUNq8vq
	 VeG2T+DCWd4+yY/pJFYL6BhC8BzFFs6hluWDW773N9T2SPEpQYPs3JxJwpQw2vIo2hw02
	 sHsd+cjnz8Hzgx9QNcP7YAIQambe8naCeSU4dJCymUZUVOzA+CBHHLmk6ZZp5yG7UHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qCYDyIGD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.40
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012040.outbound.protection.outlook.com [40.107.200.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08CE606A322;
	Thu,  3 Dec 2026 13:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C08CE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qCYDyIGD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tV8helC/cVEgIQgVA8amEcCEgoVvHIKv6vnjyvlUrt0qS/PrxGJdGX8MkC85FD1GT2+a/bmyS7iDtB0N0wQYsU7chkpXLLlT2PwaCKVcV3IRQoIdC6yAXe+D1wBf6Saa83JrHA1+o5Ydn8Rsg/Wv5QYh8DOY/GHyGyDDm9sE47erKNS+AbIvHFFaaOS1e4+pZ0mKIqdsKVSbJcbRcSJQGFcmxsDxBNLzM8w4DFvAWT0JTIhZ/HzbaCbzc61zp18SWglMCtDC7p2EvH3YxkK85tvcXNIEGV5DlYjVHn8sDZxsNHozHamSLQhucrnPRF2JA3uVLM95rArkuBkdQp/4vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nd8GVx/QMPrAt+6/9TP1dnha0+lRyCJVurZfT7/HT94=;
 b=GPGdbHQNAnDULwMfmkC6JnnUJN1bmR1KbFfj5eDbxN/w9+f30TT5JJrXMInZ1IxnmtWLDh9Lh/5U/pGXEK705R/QwOYsFTE/wvX7BX8XxMgHuoTJGAeNMhIvXVTvBdOnQg3JRbroa027S97osyeAPepP3vIb9J79Ua9alMHyCkb9LpjGjJioSCyWzfZIt2mBGdpyo/mCDPG31RHJijHabRKQunBcEnweGYOjgBwPkZIiMgRDvm9rDKFrXERjDhG3PV1hPPrnPW+4vSW6dYZrXE/pSKTO3hU5dqbzN4iocUxwnoeBZ+WaQ7BuIsNRrRcIfvZJ9SXw3xb4pziR/cWb9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nd8GVx/QMPrAt+6/9TP1dnha0+lRyCJVurZfT7/HT94=;
 b=qCYDyIGDaCVAXJU7jJgHzW+1MzJNJzowgAUwOff7rFmZ0hZO4yjXz8FVxYROzIcooPNBC1DibafHSboXyUnh/fQauSZgVAN/50drpN0+frsR4vkELA4cTorfbty5jWQt6ovYRPQ3W5I12wIX762mJRhYUjVBjgnUUUBizO5ysQjc5Ldt0r/wqXD5KfMe2BA/OFZlmuHsLi/+/H5mr1L0PhoTyjiVijUH3d6xGYmDoZMp8ihdduzlY9xzIWmzedxox4CqhAT4XtlP2FbRbMetw+6wAsg6xW4edGX1k0YAuRYmE6AYYQczzFSS1c4R4WjsOKMHhWLiZSm1gc4LVowRHg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by SJ0PR12MB6879.namprd12.prod.outlook.com
 (2603:10b6:a03:484::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Thu, 3 Dec
 2026 13:43:46 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 13:43:46 +0000
Date: Thu, 3 Dec 2026 09:43:44 -0400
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
Message-ID: <20261203134344.GJ868208@nvidia.com>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-4-jiri@resnulli.us>
 <179573913907.519186.16798649738277789303.b4-review@b4>
 <aw2B8Bz6hClyrtUY@FV6GYCPJ69>
 <20261130203738.GC114472@nvidia.com>
 <axE8zBsGqfXQjBtA@FV6GYCPJ69>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axE8zBsGqfXQjBtA@FV6GYCPJ69>
X-ClientProxiedBy: BY1P220CA0042.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59e::17) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|SJ0PR12MB6879:EE_
X-MS-Office365-Filtering-Correlation-Id: 95f974fd-5b8f-4acb-323f-08df5143741f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|11063799006|4143699003|6133799003|18002099003|22082099003|10067099003|56012099006|261021121427099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	3ld0DpAav+F/WaTbfTfF5v5o4ERBaW1VEv5b6iyHxaBFeMPfqCMsGq0Rd8BELJ31BZ6gXbEK2QsVnwXKNk2h4UN4upyoPrLaLBgeAt4AEjUGKEkHUQ3QY6GSSuaMhK6B514F23EBMNjW+/eMgje14ibnlHGElvJfSA25yy/3W9NW3sHOjuvIDTy66QNMshOOcQ0c/yAWx4g4ePcuSu48rolbh1Fj4nSZDCBlikKcEWO14PrNoxIYOTX1+7it+k/Fhjc5FDqL/I4w3UZIxvlykW6f3M5/E1WDsFAAo6XZqXOutweXMLpNM0KO4rrMED0aVl6b4rBJKYnuktGX/xFA+bH1OfoSR2IjO8hKDEWOANoZ9ydPTM1JRYBWQeDcm+RTxEW9p7P0+9zyIL5Qu0SXWszVXoEwwJNoBLC1dr9dBHZVYBrhyapLBxTEQ5Y/gJf8sXhfE/h97fNA0ggz7TLTjEMZN6MkVJ4LVfXvjUtnrRlo6NhwWXlgi4mqU50biBCICw63Bh4WXNzWhDzdOz+WysUAMfPZMcT8GKZm92Y2HHRJvVkuMPVnj0odRyEr/QDsShbjTdza0YBxv9V3oowWHZriHvqCYVF2G4glOWr4D3S8+ZTkkTf8zOLbo2kC3Vb3M7aic6MdYIn2NJy5P1lp8DBYFQY8MQYwKuI4js/NQZc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?F07rOeuVrnaR/OOZPlD9MJfcoAix+ZrqmQrxWE5o+rqdU8QcCOT8tvAk4OfW?=
 =?us-ascii?Q?43LwS00qfgN8H4AkTbrSnLgzUD11+ZLCR5D/LnNHiJ8E9TKesarrA0hbLhwb?=
 =?us-ascii?Q?Q7AK21tRFFg53dKQ/l6IlGZ06krNOlJMoCGRdOEcBEJ+MzpPvQkydUX38uqx?=
 =?us-ascii?Q?mF5ywQKohF2I2AEjliBQ1op1Sgp4P96R4A1R7tpRBvCDGE0hxg0Lsc+xDGNz?=
 =?us-ascii?Q?ZUIsyuMGJQ7FjdKw+wVeHUMn8gQZzmVczKIh/JHtms8G9eEkUeMlrbE9py7n?=
 =?us-ascii?Q?9mTfU7GvtTG6yabVvgIwcqrJKSFLst2TTyuqBauU/boxW61SV+4JTJJT8o5Y?=
 =?us-ascii?Q?iLtucNhmZm0skRAR9t7LtaWekMYRFIXwowSJfHpiAhAsQxkazB3mNrTmVdN3?=
 =?us-ascii?Q?FaYCB81z9swD9to0P2ZRZMF0NA+U0l6zy5C1Hx6xQaKSXy5WXHL+9qkGrLKH?=
 =?us-ascii?Q?NURbZfIWMnKTLoEjgAFnNgRd1WRbmBsKi2bJUVV+bwdEn+Htg9xsTA3Yu3kg?=
 =?us-ascii?Q?2XILtyXT1PST+DHmYeUAnk5C1dX1SjtjUa4Vl2Od8mu7zVYJCwqs73/4DoTq?=
 =?us-ascii?Q?rTGuPJgLr5X9jaGPJBYxWGZZ7uZ+LRVVzHUUZTh2z0ek5n20DarJGwLAa13p?=
 =?us-ascii?Q?Q8cJxAoUziwKmhZpf0v2LLGH/vbgebxcu2A6JjEWWzX5nSqVjwh6gV23OaIL?=
 =?us-ascii?Q?ty8mzpemiM5iSdWhM3EIh90Q6sL8rSnlC4rDhbXshbV71uiPnv6++C0A0zXc?=
 =?us-ascii?Q?kRT3IPvEx1mzX8q0FMQsP4PWUMLxNlK0l8IcfrBeTRzlPArtGI/ak6qxuVuj?=
 =?us-ascii?Q?asUMtCsGsm77ZnWF6veP89V8AOsCW/nSBlSJ3hlYJ/8vLNsvP25YvaiJPcTK?=
 =?us-ascii?Q?aIlSXPjPbjN6xR8ZeOrqr1ov+ANeA5/KbbkoCxplnbup44CNUdIWBH6ru7Dw?=
 =?us-ascii?Q?fVMktZJPpfkPBMeRWvM33BaWD29CYq+7MoWbmdCBI6voJyVGRLKv1qAnUCGm?=
 =?us-ascii?Q?s8UY14xysZya3JIxERjn/CQRaAz6VrpjdXW+G4vOe3BTeYRi+rArNgLxlQ5N?=
 =?us-ascii?Q?reD9yQAnD/tEdvanMq7jn2wTKPYzUOcxsSReibtI0eW9l39Jm0L8imZ+Nmnf?=
 =?us-ascii?Q?MKlRNFwbjeuE46eQReuPI4V9mFzn+nd1+gTAjkf2nEyLqdSkGWlLibSSAbvZ?=
 =?us-ascii?Q?ROVQHt7FX9HjpuBZ7416+dxz0apiMbRh3HaIiXrf+iTR68Pz49QhFanOJda5?=
 =?us-ascii?Q?RH8iVEuJbtbD/ZyhmqyEQ0ygHnmQVRd5bIHIWLUW+GGaLvWR9w16sG7RGEtj?=
 =?us-ascii?Q?lHHr0h11FGp7qAaPr1WGENglmQRS5f2bztF77yMM2DKVhIYO0/NituLOnYWA?=
 =?us-ascii?Q?qAxo5isMw6ssW+Ku/TGsp8kajaKO6LhDUPJL3h/ch4dnmevehkjv6m0tknGD?=
 =?us-ascii?Q?eq7W7xujIiNIxsZeMKcdFwKBOHBhoYuskVd9aIS7sdGL/056qZCBLLtk9SWe?=
 =?us-ascii?Q?PzbrObzGu/2IcIKIqXFQjWZfizcJ4lgQ3yMjK/EfvzzMEJv+0ufkJa+S59mE?=
 =?us-ascii?Q?sOP6ZjwmXNd9BQZULFELz/YqRgVeK84CfyuB8266/HLTJWqZt1MdjyHhMjOc?=
 =?us-ascii?Q?8S6zaIkBxZj+gbupNojvBgz1Lc+mhABr52T00YMbHtX7bYdeO5+c0LcWLdv7?=
 =?us-ascii?Q?fRjJbIrhLd7pXNt+/+IM36fyQoZDC51kpB2K98hD/5kXXp3R3LyI3rjPz0GC?=
 =?us-ascii?Q?Z0Nk0kH6/Q=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 95f974fd-5b8f-4acb-323f-08df5143741f
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 13:43:46.3795
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ivWjcf0WD8Kobmt6WrO711bJC2PdJUq+pwMnh4lvSteVFOAFH+tSubK4JDl/SZDA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6879

On Thu, Dec 03, 2026 at 11:16:43AM +0100, Jiri Pirko wrote:
> Mon, Nov 30, 2026 at 09:37:38PM +0100, jgg@nvidia.com wrote:
> >On Mon, Nov 30, 2026 at 03:19:54PM +0100, Jiri Pirko wrote:
> >
> >> After IMA is work will be posted, I'll look at finding the instance
> >> through the class device instead, so there is one ID and no limit on the
> >> endpoints of a parent.
> >
> >Yeah that makes more sense and more broadly we should have some string
> >based way to identify the ROT for IMA to use, somehow. I don't know
> >what that will look like but it can come in a later series.
> 
> For IMA, I have following identification in mind for now:
> 
> kernel parameter:
> 
>   ima_attestation=<family>:<mr-name>
>   ima_attestation=<bus>/<dev>:<mr-name>

We probably want an option to select a "pcr policy", which defines
both a ROT to host them and the way the PCRs should be assigned in the
system. Overall, in a way that effects all the kernel users and is
visible to userspace too.

Like tpm-non-drtm and tpm-drtm both specify the ROT and the MR # to
use.

Most liekyl bus/dev is not that useful because we probably won't see
two ROTs of the same type in real systems.

In practical cases this would be selecting between FIRME and (firt)
TPM, as an example on ARM systems.

It probably makes sense to offer a fixed MR option somehow, maybe that
is defining some policy on the command line instead of subsystem by
subsystem, I don't know.

Jason
