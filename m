Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761048;
	b=Fu3bL9I6CZNb/SwVM9IowFBbYizz5tUdiz1z3v+S0sq1Vawd3+SsaTMheDtGTG8WVL1W
	 XLuovQh3Elbts7GVyLfRzQewKK1JFOyx9IdOJTamlfJ551KI0+yl+59tLq3Ym2HABc1kX
	 9oav6xqA5SeYwWd76yLadK8oJm6vz0nmau8y+NhkOcs4EePU0zzRFIolZM1Gc5esgwNBg
	 ir0on4R2d64bBPs4UQNXtP3XnEm7bgEMEduHRDW1mZrpBhLWYXUJgKbaybB9Ki40E6kxb
	 r+zKD49Snq9WX8OGnc8Ni4RFVQOiId3fAf0GKEEJMPTgFOLyJjLIO+3IewV0VKQvGPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761048;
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
	bh=n+W1jg2c47Z0oP0hOdMaW0NX6zxokKyI6gLsbLAFEy8=;
	b=UilKdCDryRyj5HjRO0tdyxnJ0TWh1piipEAGm69W/gi/O1GLBfPYo6pCeBG6lFEHcoJX
	 EZsjTy9uCHiP2wTGdBsMU6AOLAAZB3kvsFBg4M0hj+wHYUT8y9mHKIFtD6570rktUf6pn
	 fS3hcruRQppmws4Is/fBygdClwdHCNijD9wTTzAJc6XI8+8NME9cr8tlkEE7hSQPQYQlm
	 K6I6Q3DtVqayEeXC1wbHbYkExHnHagOZJJULMZfEFNVE7l2+sO705AR93/KxeTyHrD3ea
	 QFiqQ8iiUx6rnbGCIm1sdY/dN8lnO9ISI3JX2MB31qYtMDN9lj1wnuHchZuTkNjoGmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GdRmg9iO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.59
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010059.outbound.protection.outlook.com [52.101.193.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B098606A32D;
	Tue,  8 Dec 2026 20:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B098606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GdRmg9iO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CTdxJnNTwMNseIwhT3goPBuG35RLvZqYrCoqZElbLW1FConxLvTY33FKQ5sSHv8x9mBcddAUdz+bUfPMzAGsa7K80O5L5alR4Wmg5ZSm2fyL0JfysL7id2VQjSzl5JX+2H6F8fipHi8Geuf6Bzd2o1nfLa5D3INjZYUX4srYmlQkqcENv6Ls7CSmPjjpD3paqfWfRRvaGfGtZ6u/XzcHWTpPbuXkS1u6YVQg8PC5An+HTyhAdKXBua7FYlApgWUvnfhXBkz6sze2gy5OCfjzGYicXh2CU7z64oO5nwLZr05zgmcBTBxmgz7uHXCBOECi5klvJZCFHC0gin4fBtjngQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n+W1jg2c47Z0oP0hOdMaW0NX6zxokKyI6gLsbLAFEy8=;
 b=P1F3F9FrSmSCJy26qBClsjZFvftFXt7FQpZnBHDCoRqZbwbsoBTyaQFouElWYjXayGGXStNp1OYas0JGselm/BYlNV5BUjoGw9WhrqY+5/KJdG+yrOFNwjrgJauL0XJ5vHP6d2X82OxKaSS3lICOi7Bej28coqNHfzPeechRex8Cv472pS7IGT4lTt7CIRSO9VVYOq8qvqoSUJiPmaflcqcw6yKZw44rH4zlyBjqkvywZcnnfscNzlpTnWP2mp94+URcIQsSKrgjcYYe7FqmEt3c682eVzg3iC1iF7AMJ0taTG5JSy1Zp+FwXDwiko3qXkQpSJuZI3R41VMXfbAiYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n+W1jg2c47Z0oP0hOdMaW0NX6zxokKyI6gLsbLAFEy8=;
 b=GdRmg9iOvYmaFhSmDbYNxKmLr3GbO7Ae6Q2Vzx1S8LRoxKpATYZjEm/yRs/R/Ax8JSQERWsRUFQaQb6jcwNfTrB7u1UK6419RHeuXpP81RXaSkVyDNf13Hi4CfD4iz5Rzawt2Dq2w1WayiEQoguOsmv9pjta8Z24rwcFTJV9WP3TYiUDdFTVSgPyDpk/obOhzJf5+XJAYjib/u+h8nlR0/VUIdnyshKOXcWwy1MWxn/o613EcDQz4x8b7jfHACOqOdocMgA3KKIjxNVLoTx7DvWPQQP5LAu+v9KdTrpFVfUThjY8GzAa5OIfoZNNPLZS0Amtwt5atvG8yDYn4hDF5w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by FT1PR12MB183566.namprd12.prod.outlook.com
 (2603:10b6:170:2b::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 20:17:19 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 20:17:17 +0000
Date: Tue, 8 Dec 2026 16:17:16 -0400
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
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <20261208201716.GA1125654@nvidia.com>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261113160838.2512652-9-jiri@resnulli.us>
X-ClientProxiedBy: YT3PR01CA0144.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:83::30) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|FT1PR12MB183566:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b2d9aeb-578c-4ae1-f3b7-08df55684194
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|5023799004|11063799006|4143699003|6133799003|261009223027099003|261021121427099003|261021135927099003|3023799007|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022115727099003|261022105027099003|261022113327099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	bkGpiTgIaVMe35fGw36F2iOS1NVVrlFGSb/O7sWacwZqeUrHmKThunxW8BrJvjwmPg8ninXAv24RDUE7eTXX0qDFcY/9mpZZCLNPeX4KSjdCK5znyTN8LGRMVkFnsYZ+RCIv9QmRh+vkOTt+ewU1EeZ2qGhjOucfjfAr9pfktKeI3yxyDD5mZtPHrr5VVa7RqrafPri+6NdGimQh0bYe503uTA48/2Oc+SbCmVrc1mDURc1UD+o9gxJyX1irAN26BnA/8q6Im7PGAG5h6YAixcSxfY1avYwjeGFpp6rJgxEDHjmqwlaI203UJHYTx73rk6/PgRKqjzrdM9ZCn5g9ixMclP6YJKH69D/4EFWtck6RFnO8XWa320PfQLU2EvWfenObmdfoQFRlLPF+RMsavO2bbJAFKDjeMoXBre7PAs2u96oeCUkQwhO8SFlzpSIAWHy/6cZrIl5Iro7sKx4mXhWlAfPFii+62HGdYjXZmHwLWPu7QoZeRb+2HivTYCF0Xu93A4qo8/U4+eIFcoGtJUYBLsGbu5nX3obQacc1ifDG142lm2vX6MvMJAb16oPw9hJTrKLpgwxMS9hhZA/Aw3x146BT0Ei4h7JwsI0NVP8dmbEZBsHABiKG5FOMiwg4gV8yRGPEDO5sGT/2RDagcoJ8EQ8L4e/YhRHtl4aO1bg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(5023799004)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021121427099003)(261021135927099003)(3023799007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022115727099003)(261022105027099003)(261022113327099003)(261028144727099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?C20Q2AgB2wuYEjINwrGdheUgMwsonamEDkr3f+E5WRhFKOpkk5ClEGaPIdzc?=
 =?us-ascii?Q?5nFbSWDQ47uXarKgnXVvw4uKLUfPa6phbqwRfcs8tpZhkldVmRJzGDWFbbuS?=
 =?us-ascii?Q?kfXwFGdA+1PIl8cG/lgUYkhUdtL25f6ZZo7scO8ybiQH5C6QVl9vsp5Kt1pm?=
 =?us-ascii?Q?ISrcbMfJRGSQ/3pNIm8k4dU+x3bh2lfvHdPaWKZTEL30QzB8s9x5HXcUI3Ho?=
 =?us-ascii?Q?dUVG+tYdbqddJcvBTO1Mzxn2GE6HhfQnH+Sw9ZY5rp8l0d1QB6DAQTdmN203?=
 =?us-ascii?Q?BWHZ/QTaAPAdgsShFDS2eW4WjKqHSbPnEN24ruqCs9xc5iBRDPQGBEnk78bb?=
 =?us-ascii?Q?lq5QFLhuq2KjZsyj2R6abiQ6eM7wvT874UXJdE4CK6dmyTfb8C+wmRe6orUA?=
 =?us-ascii?Q?tmYc8a5uCKRpcJFDnd6mMPM8aJuwUrFfZrOx9/DsMtpUgMmURjMCa4jSXgJN?=
 =?us-ascii?Q?/82zciqrFW231Ae72W5cuUDb0gCKeWw4VmGV1tU+RgkE++AKSx65Bhhv1jcf?=
 =?us-ascii?Q?54V1OnFwJHNEdqKcmA0QVMB6p2t+Bs2zdaQ3XcPxq7+rtOAZSCNX6CjgWJqT?=
 =?us-ascii?Q?sjhnZBZjA8qGeii6oLWG/JaBi8VDhRORli4DATsk0uRZmCjFV4htFtUbjDfs?=
 =?us-ascii?Q?7Os8ir5q5jbmB3gliRMRRDfWO4A9uz+Sj0lZx6sFWzNnIcr1xOJxkSRzP7FI?=
 =?us-ascii?Q?8l7X1q5eJMeplex+QV8LDjptEAMLNExd6bRXa2Xo+B7fUDW7gbqhtLsjNdzp?=
 =?us-ascii?Q?BDUes4Z47Ky+wBLoz8yL6DaVOjlAxPj1iKvf5wXeOIfqEFtwNmgIbe4Zlerx?=
 =?us-ascii?Q?5b70p66b5qw5grdDHYIuUn09noc3jpGFlsx8KGQWao/JC95Lek4L+DBKSc5P?=
 =?us-ascii?Q?bXTSPoST26scpkAC5PSyemurYOKHxbzvCXwsASLMefBcVvU8DMBlkWs8vf7+?=
 =?us-ascii?Q?FOcUoVMT+lVIEdn8vThAHYrQTel76q0mDYWWfRbGXH2ogLCGG+N8pu3wUHRm?=
 =?us-ascii?Q?EbTifG0Wu56aQankG4r6Nq5We2l+6jBppqr3Tg91e5iE0VwCqe+D7GVVwLzf?=
 =?us-ascii?Q?AZQrsSwi19NTpLL3i8KOrDizbfBS/yBfAPwVJn34MFu35Thi6oSE28qzPgYt?=
 =?us-ascii?Q?D1bgzBrQFTgPI1Q15QaOCqaj6DxPyfFjGFojXB+OJbrg5GpGnmRiy5wezOUh?=
 =?us-ascii?Q?I9PkAjtaO8352k0eBncWAbdWiWXWB/MJ4znhrdRNN2TJgC6X4C8wLpRrqBO6?=
 =?us-ascii?Q?DmMlihtCf3VPpQYM9iWqX4NpP2GQc4BuR2PjGuxWphWF6Le2vvgUqEDmUw0N?=
 =?us-ascii?Q?STMDd85uSYxQGgSe+w15IDobecdsRkzaEDs9/R1ZKV8BfcXDe17xpLVqdcVS?=
 =?us-ascii?Q?Q6TRIVZqTnI/dy+Q3XKtY3F2mjggOYsNjHpnzj1duVNqKQpGWB6BBgmV+5Ru?=
 =?us-ascii?Q?v5X75+Yaq/uSx7GyJsozH3Zp4R2HCTP7hTb28RcsSntDWg+C9n8x5XT0RXVG?=
 =?us-ascii?Q?myf69Irv6czMwTGyEhKmehZQZg+W/KdBJvlfIkt02lKqFrHZcGWTdW0qtu6+?=
 =?us-ascii?Q?3YbPSlPKYbE96Rpg825bVl1OSBokybvzGqY2Efx9892dbaeQVZI4GX6At1Eo?=
 =?us-ascii?Q?w73LkzjhNZvsYMnw6bps6GvoiNHziSVHHoJDPy8pUx2wJzNfr7FM347GE43W?=
 =?us-ascii?Q?a2ft4fmmR+NAiCrUpH7xMLOaRwa4tybYigsAVdwkgQ0SJVcC?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b2d9aeb-578c-4ae1-f3b7-08df55684194
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:17:17.7219
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GuMwzEEaHSX87s1yMc1W0oSmzaIe1JzthKwpVVSWh5h2cCvt1ZyCSPMCJ5h0lA0Z
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB183566

On Fri, Nov 13, 2026 at 05:08:37PM +0100, Jiri Pirko wrote:
> From: Jiri Pirko <jiri@nvidia.com>
> 
> Define the TDX attestation family and reserve family ID 2. Add its ABI
> snapshot, registry entry and generated kernel and UAPI files.
> 
> The ABI is intentionally specification-first. The generated descriptor
> is linked with the provider implementation in the following patch.
> 
> Assisted-by: Cursor: GPT-5.6 Sol
> Assisted-by: Cursor: Claude Opus 5.5
> Signed-off-by: Jiri Pirko <jiri@nvidia.com>
> ---
> RFC->RFCv2:
> - generated the kernel files into drivers/virt/coco/tdx-guest/
> - dropped the family's priv lifecycle hook
> - generated an extension fill in place of a stub fill
> - wrote the spec as op trees and records
> - numbered every enum member
> - moved the generated UAPI headers to include/uapi/ctlv/
> - documented every item of the spec
> - put each field's doc above its generated helpers
> - gave the legacy and DICE Quote formats as evidence-vendor-format
>   values
> - said message instead of wire
> ---
>  .../ctlv/abi/ctlv-attestation-tdx.yaml        | 21 ++++++
>  Documentation/ctlv/abi/families.registry.yaml |  1 +
>  Documentation/ctlv/families.yaml              |  1 +
>  Documentation/ctlv/generated-files.yaml       |  7 ++
>  .../ctlv/specs/ctlv-attestation-tdx.yaml      | 25 +++++++
>  MAINTAINERS                                   |  1 +
>  .../coco/tdx-guest/ctlv_attestation_tdx_gen.c | 65 +++++++++++++++++++
>  .../coco/tdx-guest/ctlv_attestation_tdx_gen.h | 44 +++++++++++++
>  include/uapi/ctlv/ctlv_attestation_tdx_gen.h  | 42 ++++++++++++
>  include/uapi/ctlv/ctlv_families_gen.h         |  1 +
>  10 files changed, 208 insertions(+)
>  create mode 100644 Documentation/ctlv/abi/ctlv-attestation-tdx.yaml
>  create mode 100644 Documentation/ctlv/specs/ctlv-attestation-tdx.yaml
>  create mode 100644 drivers/virt/coco/tdx-guest/ctlv_attestation_tdx_gen.c
>  create mode 100644 drivers/virt/coco/tdx-guest/ctlv_attestation_tdx_gen.h
>  create mode 100644 include/uapi/ctlv/ctlv_attestation_tdx_gen.h
> 
> diff --git a/Documentation/ctlv/abi/ctlv-attestation-tdx.yaml b/Documentation/ctlv/abi/ctlv-attestation-tdx.yaml
> new file mode 100644
> index 000000000000..f8dc3c085c71
> --- /dev/null
> +++ b/Documentation/ctlv/abi/ctlv-attestation-tdx.yaml
> @@ -0,0 +1,21 @@
> +# SPDX-License-Identifier: ((GPL-2.0 WITH Linux-syscall-note) OR BSD-3-Clause)
> +%YAML 1.2
> +---
> +# Checked-in ABI snapshot of the ctlv-attestation-tdx family, from
> +# Documentation/ctlv/specs/ctlv-attestation-tdx.yaml, written by
> +# "make -C tools/ctlv regen".
> +#
> +# Updating the file is how a UAPI change gets reviewed; an update that
> +# removes or renumbers anything, narrows a bound, or makes a member required
> +# is an ABI break, whatever the file says afterwards.
> +family: {name: ctlv-attestation-tdx, id: 2, inherits: ctlv-attestation}
> +enums:
> +  evidence-vendor-format: {quote: 1, quote-dice: 2}
> +records:
> +  device-info:
> +    id: 0x00010000
> +    fields:
> +      mrconfigid: {number: 1, type: binary, length: 48}
> +      mrowner: {number: 2, type: binary, length: 48}
> +      mrownerconfig: {number: 3, type: binary, length: 48}
> +fills: {device-info: device-info}
> diff --git a/Documentation/ctlv/abi/families.registry.yaml b/Documentation/ctlv/abi/families.registry.yaml
> index 7a5c6af29565..0f55cc4f2e35 100644
> --- a/Documentation/ctlv/abi/families.registry.yaml
> +++ b/Documentation/ctlv/abi/families.registry.yaml
> @@ -6,3 +6,4 @@
>  families:
>    - ctlv
>    - ctlv-attestation
> +  - ctlv-attestation-tdx
> diff --git a/Documentation/ctlv/families.yaml b/Documentation/ctlv/families.yaml
> index dbb0243b873d..27bafae3ca66 100644
> --- a/Documentation/ctlv/families.yaml
> +++ b/Documentation/ctlv/families.yaml
> @@ -16,3 +16,4 @@
>  families:
>    - ctlv
>    - ctlv-attestation
> +  - ctlv-attestation-tdx
> diff --git a/Documentation/ctlv/generated-files.yaml b/Documentation/ctlv/generated-files.yaml
> index 00a56634805d..e78997f13334 100644
> --- a/Documentation/ctlv/generated-files.yaml
> +++ b/Documentation/ctlv/generated-files.yaml
> @@ -23,3 +23,10 @@ families:
>        uapi-header: include/uapi/ctlv/ctlv_attestation_gen.h
>        kernel-header: drivers/attestation/generated/ctlv_attestation_gen.h
>        kernel-source: drivers/attestation/generated/ctlv_attestation_gen.c
> +
> +  - name: ctlv-attestation-tdx
> +    source: Documentation/ctlv/specs/ctlv-attestation-tdx.yaml
> +    outputs:
> +      uapi-header: include/uapi/ctlv/ctlv_attestation_tdx_gen.h
> +      kernel-header: drivers/virt/coco/tdx-guest/ctlv_attestation_tdx_gen.h
> +      kernel-source: drivers/virt/coco/tdx-guest/ctlv_attestation_tdx_gen.c
> diff --git a/Documentation/ctlv/specs/ctlv-attestation-tdx.yaml b/Documentation/ctlv/specs/ctlv-attestation-tdx.yaml
> new file mode 100644
> index 000000000000..0093015b4991
> --- /dev/null
> +++ b/Documentation/ctlv/specs/ctlv-attestation-tdx.yaml
> @@ -0,0 +1,25 @@
> +# SPDX-License-Identifier: ((GPL-2.0 WITH Linux-syscall-note) OR BSD-3-Clause)
> +%YAML 1.2
> +---
> +# The attestation device of an Intel TDX guest: Quotes of its TDREPORT, the
> +# CCEL event log, MRTD and RTMR0 to RTMR3.
> +family: ctlv-attestation-tdx
> +inherits: ctlv-attestation
> +
> +enums:
> +  # Fills ctlv-attestation's evidence-vendor-format.
> +  evidence-vendor-format:
> +    # An Intel TDX DCAP Quote, from the host's quoting enclave.
> +    - quote
> +    # A DICE-based TDX Quote, an EAT in a CBOR Web Token.
> +    - quote-dice
> +
> +records:
> +  # Fills ctlv-attestation's device-info.
> +  device-info:
> +    # MRCONFIGID of the TD, the ID of its non-owner configuration.
> +    mrconfigid: binary(48)
> +    # MROWNER of the TD, the ID of its owner.
> +    mrowner: binary(48)
> +    # MROWNERCONFIG of the TD, the ID of its owner's configuration.
> +    mrownerconfig: binary(48)

I think we should do something more standardized for this.

In ARM land I think these three are combined into the Realm
Personalization Value (RPV).

AI tells me that AMD has the same thing, it is called HOST_DATA.

The general concept is the "personalization value" which is
information the VMM can set at startup and remains immutable, and
reported by the signed evidence.

I strongly guess all of this should be made trivially visible to
userspace via sysfs or something so that scripts can see the value and
change what the boot does. But I really don't know what people imagine
using them for in Linux. We can defer deciding on sysfs till later

But for the yaml, I guess these should be their own evidence kind
"personalization" ?

Intel, why did you make three values? ARM provides 64 bytes, AMD
provided 32 bytes and TDX provides 48 bytes, but weirdly split.

Would it be reasonable to concatenate yours into a 48 byte
personalization value so we have a fairly consistent uAPI?

There is a similar generalization, in the next patch you added the
non-extendable MR "mrtd" but that is the same thing as ARM's RIM
and AMD's "LD"

In all three cases the values are reported in the signed evidence, not
sure the use case of exposing them separately to userspace..

But if we do then they should all be exposed and I think we should
mark them in a similar way so a userspace can uniformly discover the
launch digest. Maybe they are evidence not MRs..

Jason
