Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823229;
	b=u3vfQwgzF750KoHcOaXmNMGBdrtU8n3Dwop1oSTyWmfRfWz8OUEMFEg6pq5C9lxfA2Db
	 8Id0EK/F8VZCPKyGEPoCc6t7+KSLP3K7Nt/3TSReO/e9F8oWhMBCtfcFgkHujP6wVLG15
	 Ytoq5Exggm1a3m8ojQuo3H1n6JB+Iv4wB24P+9/9u9U+ao9c96N409784lIfRl8lArDY7
	 +ELE5xT89ZKscF+DvhUgyNjtNTQCxbhUs9Z+OnYtrb6OjaxLLChrCptufsYBZp1QbVwpE
	 C0bRumm1fODHvqlTwJYXFUnyj/sO8rC3z1/ZPT7sjQD6EvSVijabFw+M5O7HVSMZQqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823229;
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
	bh=2vg1SwLeNTGguj16XGcgMmvhXiLm6jNeB18Z2XKW4wc=;
	b=u/bHuD3ylWIohcErosJcCITa7/pRtuCfwAqaMhUk8QzfPpldSctGli7uvI/o7XoP2kQr
	 pRmxHmKEAazYlbzUvOEyz4bGRJHhjTuw2BrO46FCoZmJGezqAXfZXIw5YJrwFHsWtmACq
	 P13ZP0DCTuOfjpVV8fTlhFjl5SppYy1aV5cgjbYljQYncVHOBY+vBnEbk67NNQBwUQBjA
	 YFy2533CqBtQe9uTFz1t/X7JOA/6UEP3WeCL0Ar88hbMrvqEeDONB4sIrzvx9EYG2D115
	 /C6qIt9wUznFTyfbvGihdZYfhMJ8T59w8ltOw4NnFrZodz92+IRsaHRG3+1IcAlDKmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nVkaKD+l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.20
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013020.outbound.protection.outlook.com [40.107.201.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6267C606A32F;
	Wed,  9 Dec 2026 13:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6267C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nVkaKD+l
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T1XOsxPgHYyBb+dqYh/sam/7iHxe4gZXHFxu/OzjjPmrfCA1nUB8hVX7oh06Ntq+WqAQDe4nG0llBpKyafW9RV0IWwW9w4A4tkGsua9L0iUAZrSfxIRH9UEIN44kWjT0Q2YGFISQDaF0C9A82sgwGbw6rYuirft5E07NTi9+56MxuSly37H6Zt17IhyZSYLO+n+FzvIKGotMqaJgrnAn+5yyzGE9V0vG8Otyea9Jb7/mxtnmnvLwiAZF7oW9jJBK8FtHwHL5jcs4J+X4IrIVnmypgQZlGa0Loe9U4hm/ctKj/E14JLva2U1DAn18ka8GJ3pC9zuLpT10u9Qrrv5rRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2vg1SwLeNTGguj16XGcgMmvhXiLm6jNeB18Z2XKW4wc=;
 b=hXDq3siyKsBLdhSnmbVQECcfICUsDuwJATLZ12z7NJX7mBlC4E8SUZuAEx4NLS89GmUZwet2z2SrIC+S5u9P9wLytfYmpsFSlvrF/QbhnVc1u1s/PyeQJystXFaj2pKsSR4+IbZ42+685YprJW55+uYPHJ9AqK6o20nwPb5qylFopYuwDcBjHajm8Nh5pq/WaYLKfkS71N0r4zzTR+GXCLY/hVXyiqhSG/EzCFVXzTDbosxYXArJ+GmT68UAet8eMkZfCtOtDkgmyDdkdgUe9bxmELUM/ql7Ap5YiU2Ks28vYMakbncABTIr/UIWjE3+k3MHuIMtDtDS5JI8uHKkzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2vg1SwLeNTGguj16XGcgMmvhXiLm6jNeB18Z2XKW4wc=;
 b=nVkaKD+l1X8AeItMtDGKE17K7WtE5J8dQtbFykxE8NY1PzzFtS4+7BK1Po8nKQGHK2JOfyXVX2wJ4jUlIl859+uqDbHcx1AUzKCTKsxFCZhZJMLpl3kWLaA57SnlWV3B3JDZZV2vnyDB3cvzPsz9UGHt/XuC2BDeXDZsgUoyW1iH4uYAa5HTtud9BraCvEOfFaKCAtS/KardsLrxV9AJIndj2jrq7v6nMG/b74noMJc9Vb8hX0eWBaR/s9WJvyKwodby1IRO/vspI9Lkti5B7FdwgCodydkPwGw3unEM4easFmnHxKopFg6WgDgFcEr6GdaaVUOBoXzTjrOS16uzRQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CY8PR12MB7314.namprd12.prod.outlook.com
 (2603:10b6:930:52::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 13:33:40 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 13:33:40 +0000
Date: Wed, 9 Dec 2026 09:33:39 -0400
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
Message-ID: <20261209133339.GL139675@nvidia.com>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261208201716.GA1125654@nvidia.com>
 <axkkAlhECrhp6HBX@FV6GYCPJ69>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axkkAlhECrhp6HBX@FV6GYCPJ69>
X-ClientProxiedBy: YT4PR01CA0364.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:fd::28) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CY8PR12MB7314:EE_
X-MS-Office365-Filtering-Correlation-Id: e2fc408f-d7af-4fbe-c1e0-08df55f9094a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|56012099006|4143699003|11063799006|18002099003|6133799003|22082099003|261026140227099003|261028144727099003|10067099003|261021135927099003|261022113327099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	+APgzmscQWTegCDLE3LfmQKlG/xuJzWMhQhabnT1K1bvH+wYmBxq/NeNkwUQFzuWGr5aBfpXFGtO5CDqBB9oUbypyUBT0TGhVcUvhoiBtXfJaj4etUNXyGoY5TjC9GQky/t85u7uCySLGaTo0sYaSEu8MXlguIgvULErHAbfzYtuawSzLeq3Sm00Rg710ts+tWFlyhNmL6X7Q6yhQ2NNqqTZ/GupaxZlK5yxljCQtodgWjv4rGHyUyLp81xKTbjywahMyqf/vMZRnZdNuv6ptkrKC5bqz9UeQjBVfu8mcZ3tK33EnU86GhRb9y1vKOrZY7OkgfJl6OaoWZmIoUHY5sdxH6VtaEAGLTLXopLFA5mkJvT16Pzx8NNpqm8C7hYnGglPw49TLvC9ZJEg3clJMDr/GNYWaN8lCxnWCS25ic2sjwlqwYzzL/UKC2UQusBszomS8CHljzNqobcXuNtLE1F5t21uyv8zLerMSpIq5C12A1WcFmiUd84qnznYfYz6a2Xvs+e/TMjjMFwfLpYBj3mR0+3Ne0C1M6CbkaztTuTHOcoHQzTo0oXixx4ii4KUpYLPGBZE/tmswbzj1VBuWdFDJoqbXj/jbdxsh0ExF41NxBvy3Vg1gGy1Jn7y1vFrf3mgqkNzUXdP8sDWY+C6OcYISq+Vyv89tz5ox7fXNLI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(56012099006)(4143699003)(11063799006)(18002099003)(6133799003)(22082099003)(261026140227099003)(261028144727099003)(10067099003)(261021135927099003)(261022113327099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?M3AiCoAwc+wKegEMq15CPsWY842VMvLHwYizZUbeUxu8aVVeV3Nt18lA1EEH?=
 =?us-ascii?Q?QYgQx88KRFcPjDCXVMsz4PK9Min8ulFIkS3k3GnwLJjlSHSlqFOEO9U2UgMp?=
 =?us-ascii?Q?RFH75qLGWf10gjHuiDxJHEErPPDZ0btN+sdLvsWD2ebGgHPYvN07XvwoceCu?=
 =?us-ascii?Q?1/IOWe4AjWskQRR5R9WMCD1hxi9TvI5Bmcr7W6BkF1D0iCuIBKkxAYZTXhhh?=
 =?us-ascii?Q?Whjb4c/YDn5mtxQvxZYeRe75zO0Cc7S3p4g/dd6hDvM3pShXsQF/O6E5Bz8/?=
 =?us-ascii?Q?DmjZfJKNWadI0OePjFLfp+cBQ3IwtLKgCBgJEQdNeuTkN6xAphINxewt/TCX?=
 =?us-ascii?Q?aKLWfdhyAkVe9cYFVGYIOAEVN3W8/GQXr5irBwYGrPzh3OwYtApH9m1+Asek?=
 =?us-ascii?Q?/X2yX8AuHGY4GcY3C8frGPNnP/6UCB98FWGRaxRbd4U5llPC1Qe0gyfIshV+?=
 =?us-ascii?Q?5fFUoqALcJN61rvJpniyfSPcp29UmsOWDtY52m6thoNy6768fH2AY2e974rR?=
 =?us-ascii?Q?2yHZmQ3+dtAdCe0UlwlPJrXwcHpT+KrsNg9WRQRrXRQ9xLOSyxkotl2IlbWZ?=
 =?us-ascii?Q?4cYatGb0sACA3yx/twpgVV1tFd1aUeX+ed4CT0Lm944CP8Y2ZCLVhkeELEO1?=
 =?us-ascii?Q?T00n7A80yQc7NZWelqmZoQX1eE7uNsSi//e+X/M2SJiuy56lZ4CPEWhxkDmi?=
 =?us-ascii?Q?bKbB2Zo+m5IJkZEVCAaj5Li6iFfU++bJfRNDpBrFsYXqzJAKgcsaxx9sd3jr?=
 =?us-ascii?Q?RZPBwyW7brWGoVQpNfcWqcP3fltdXW4s1KZJzMM6itqM8y7YJb0IB5s+xGJL?=
 =?us-ascii?Q?tz9YWm6S0ZIfJUZjjaVS4+hgcPmtuwjBJXeZ9eMvEpAjZKwNhF8+N0Slab9i?=
 =?us-ascii?Q?TRzHCE4KpUto/H7pRZoxVrGtKi/wFqSC71VsS+8HhFJ9bW1jDxOy6bEmMCXl?=
 =?us-ascii?Q?yixHTcFxUngr7dZoVvJIqcw/81fTQz9HvT/Gy1q/iGVdBs3oUfSIBr/20RSP?=
 =?us-ascii?Q?qOEbI2bte7K286ifFjVzpXxA9VJHlBSoZnBRhrbo+s76fvbpeZ1UNAF05ZC/?=
 =?us-ascii?Q?+DfEbnYpQAyIFVk/Xja+LvJj9ewNuBaLIKWxHWm7DKBIVIfDrqf4XlXTCNX/?=
 =?us-ascii?Q?8/+hp6FtWysyLi5tT3tDXJCrD4HmcZUywHl9kgxa0by8ORo1ZYBiSfuIR8xA?=
 =?us-ascii?Q?P7/iu8LgH8IptaNOja/wlsn+XkdAvWyQ4dTVO4ZVjoCSnlfm81agFtN2Rluf?=
 =?us-ascii?Q?z1QLamV1bGV5LSdHwsO7GVROq65awLOFGQYbVkro4Akpa36Dtbd3NlTmYRq2?=
 =?us-ascii?Q?rmuAVR+qM55dJTCLqMC9aK1Q0eps0gE+qRnIi63PsVDbD3jVgqqtFpMWIDDm?=
 =?us-ascii?Q?T1xEEgghv0daMAhb70Zpg0x0QsuFzLEkyVzyLeJzifW/2AzMmp9v/uz9M9gZ?=
 =?us-ascii?Q?ecV70KAHsgynPwu3RxbhHDm5NHIpFrBnUPTmw/xyBQ7a7/xyus+aOKMmr82A?=
 =?us-ascii?Q?P22Ils5JieG9yzsE8m3WXcRroEG4su/Y23Yybt2725Z3D0EESqtHeojeDIHU?=
 =?us-ascii?Q?ZEeJMn9nm6oJNRW9FZ0uGdIrOd3/qGHINdpvKFlUiDrQ1u00nf+5UqPkH2l3?=
 =?us-ascii?Q?efhtbg1L+ha9JF4sUnvYsZ4X6dXhaELDlELSv9Tb5K5x7GHXN8qADUiSqoHp?=
 =?us-ascii?Q?wvqOIGikbfT2wnf1jsLTLNPuAaZxVcKBmEaWGoRUrrCYKop+?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e2fc408f-d7af-4fbe-c1e0-08df55f9094a
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:33:40.2131
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W4+p7+uBbTDRw7qvbywlodoxrrE1s1E1HjtGMVfHTrwzSyknt0T/VB/F4r3O8eTa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7314

On Wed, Dec 09, 2026 at 10:50:34AM +0100, Jiri Pirko wrote:
> >In all three cases the values are reported in the signed evidence, not
> >sure the use case of exposing them separately to userspace..
> 
> Exactly. What's the reason for exposing them in parallel? If userspace
> is interestested in them, it can collect the evidence and parse it out,
> no? Why kernel does need to do this job?
> 
> I'm inclining into just don't expose this "personalization" evidence
> part.

Well, AFAICT the use case of the personalization is to allow the VMM
to inject configuration into the boot process of the VM.

So, logically we'd want things along the systemd path to inspect the
value and take different actions. Parsing 3 different incompatible
token types to extract it is not reasonable. It is why all three
arches gave a way to retrieve with a direct call.

It should be made easy and uniform so personalization can be useful.

I just don't know if we need a sysfs file or if a ctlv is good enough
because I can't guess how people even intend to use this in Linux...

But at a minimum there should be a uniform ctlv, I think.

Jason
