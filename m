Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796829091;
	b=1wvNZ9l5CzySeWoeZEuXn8CvduNjglfuqEv0O9N/Ao4QWBiHlKOosEHf7qgv+nDtVBZ4
	 K1jESLDtDtTMzpueqE2IYX6rG3f1VExDDgvaTSJojTDhGngnjtUwd/KcoESsz7xP//3VK
	 Y37e+npDAEX4aU0xpkrOgh9ko+yqa8twkPVSIc2LJjL6tkKIyFoB2peeHAvAtDFusiJsZ
	 IfaqAGXhe4N6QbGQWf+t72HFh8u/m2tWRCZ7OpfN9TbBbmgOBCefK2IMXxWHv3Zrqwx/Z
	 +DCRQMkIpYEHnjLvsJYxA009vzgQIMrEK5/oLlJJbhlNvpK6ppGpWl4J5UZdDTzLRrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829091;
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
	bh=zN3OzYE3OcfOh0/+nF3aOndhlyoNrOeZYmjSLcfMiZA=;
	b=fkLipHclS5DcVST0mEm7KIuYI1n5J1pRP/7xA/DTcIozkjVHJHw3vLBRuvLT8yP1J03B
	 GCptmW3vKuPGuBMnnz0r5G7t0+RXiAOYaBDpnqfARD5ZT2LR9miMs69t8P3kJpTKGogg+
	 2raAAKvE4XEKnbreOCTUJwsHu/V3h19Yyh+jlyB+R/7OFnqy6I/TyByp68PoLW/dUd77T
	 bBJG9ohVIvyCAN9hfr6dpstXU8QMbLri5R6nl/8Ye9Q5ApptUREzIkANPqOw/td5BiHrm
	 zN7pj18e0qkR3tANfquXVzNfd6UA5vZkGUSw4nB58WWjTZoNXiwTIV28eAyIISeMY7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=V32E0vdw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.29
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010029.outbound.protection.outlook.com [52.101.61.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5BB606A31D;
	Wed,  9 Dec 2026 15:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA5BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=V32E0vdw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=us/Q/zaQ4hvdenGasnpgGn55Gn38nrk0/Ln2kxWo/6/r0TM1xTIiQ/F9kVmoeWnwJjcu21eRvpSwptVdSIq1pWRymB9OI32j69n3wtdJw0VUe9IeSVELWobIfusyefqrK8ou9fMm8ybaUie8sNGtWHX2KupPltDeteZ0yjvIAez6J5pIe6QzHzXL0AP+npX5YBud32nmF6gQUOPO8xzPunTxQ/Qy8LH7OsoI+/WeinfXnEppO7bCtSMHFxMyhYjZW5vLToIrwe4f/WIDGCiYlq/l7hhMnBwtJAfJK1sTDRLaICwEWLnO6Aodnxn+tYUQEWvTocQymQFZg5qwdcTXZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zN3OzYE3OcfOh0/+nF3aOndhlyoNrOeZYmjSLcfMiZA=;
 b=IG2k0Qa1UaQXVfpU4VfydrMEWwiugT9bH44L1v/NNZJnY432rl2K7Rhoi/5lNubZNeTDUHDShC+rxn3ZfylHwXNy52PCMSCte02BYJa1f4hezwWG8Rh5M6QhdLKxKZu3fb/f33nXqfAeVm/JsOb4G+lHGTSf6kdw5MwDfacja4lmtZyoGicKxjfSHVAYZX7jfqsjkQMWgk6JH7x9bNIXXgjcYbgndFwuXpalGJ68LMlBzAfVVzle994bTsn4cadKkvpBNeLfK5SZ5NgxksqvToSRlx78cK4eQLtf1cynUBEQICBzsr0z6Wl8RMsrNw9Pg0Nk3MjYFVfb+QgWAlAz5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zN3OzYE3OcfOh0/+nF3aOndhlyoNrOeZYmjSLcfMiZA=;
 b=V32E0vdwEtttpI9+bAiWhguy/bAUcJSnlfC0gCzeeLhv2fG31ChrKS/qfAR/XKPdUSM6HwHYFFrKbEOlySzwHjLxlED1HdkFjNgnVqBCvHP3QcoAm8rTyU4fJPIDIvK5tj03zv/4JaSbCeT6eIYlF0MqSNHeRZJa5c5xhWd01Yqw04vlCf2Cy1tvu6FS6G4qVsT3rohtovjuGw6VtqmW2L8n/lzkkezud9fpW3M8Ljcq/VunrLjBI0aW8vIx8taVTruLzTN4YWwKBAo2vwRYfUNV0qiwjhyvYHZfk82iVaWLfuxGcHjvaN4ex2aFpjpsnchOa3Z9GAeqS66uyR30Nw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS7PR12MB6357.namprd12.prod.outlook.com
 (2603:10b6:8:96::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 15:11:23 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 15:11:23 +0000
Date: Wed, 9 Dec 2026 11:11:22 -0400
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
Message-ID: <20261209151122.GS139675@nvidia.com>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261208201716.GA1125654@nvidia.com>
 <axkkAlhECrhp6HBX@FV6GYCPJ69>
 <20261209133339.GL139675@nvidia.com>
 <axlq9OdfXKPDN9LI@FV6GYCPJ69>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axlq9OdfXKPDN9LI@FV6GYCPJ69>
X-ClientProxiedBy: YT4PR01CA0320.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10a::13) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS7PR12MB6357:EE_
X-MS-Office365-Filtering-Correlation-Id: c2d94c1d-cf7a-4242-8952-08df5606afcb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|18002099003|22082099003|56012099006|10067099003|261026140227099003|261022105027099003|261022113327099003|261028144727099003|261022075727099003|261021135927099003|261021121427099003|261102123227099003|261026121527099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	bCcQTojWIxuod6tK/BtJ8RsvDJqh+4rEV9xgInXdCV0L0a7vm1pElkqFL+G6eWc3EIHN8AGi0Lpw9qAOWKsvt7TUEkrYgIVsVjL5ud2d2K93QT77hRu5aIqTedCM9Ugc4GHqSJb5jgk/oCc8d3fKNf2iXiZlIbMIk56wn9Vdz+4Y8/3bpSfR4Ps9bIWSoJX6WddipsZJddbOGbqI5UfKKSmdZOWLhi0oBmuKdPLBYE1IGEqRDOXxxaRuUwyblSC4cY4dUFfFnFg89wX+YWNhi90LsgP+pAG8R3VI6To5LN7XQlJCtp3g88q/eO+MBi0l+AnhPrrFUSm7XUSmFJ4Z51hlnO2n1qhLHuFSSAAPqMDXZoBSWBoqyxrLfBYqRwXqH3mzdE7LJpCpK3E1gBkzSrBG9YODezUpKPBXMrz22Fjsfl4pYcQFG2JDwNVGrXhg0wB0bwa49+W1xf9vWZkhyhvCok1oaq7SSZIjOKs8uFKuzQ/71qlPgxA+Jrin2pPPKMRUmRJKCr1iyzYmS5aa5JC3oZc0yVBdOs1i0eW05cygN+gGNZZo7FoHqTWF950/5Q9O8wt2mOOcFLX14K3szrqfH+UGAOpXA5DmPxYadl6nExe8INT9jAJFiZ20hCyaoTaNAcdkst2ru2+VUm2W/LandQAwH7s1BoZlSPJKYmA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(18002099003)(22082099003)(56012099006)(10067099003)(261026140227099003)(261022105027099003)(261022113327099003)(261028144727099003)(261022075727099003)(261021135927099003)(261021121427099003)(261102123227099003)(261026121527099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jFwQ9ZMDZBzntuR3Ep6zdTPyASCUnc1uXbKSryxVfzbjJ57ZFEe4KZCHTzyd?=
 =?us-ascii?Q?qEZh+8ORrtFdY9uj2Mx/sY62mZw+4hmpF6ChDsppUM4ulzu2O/Rll2kVXcYV?=
 =?us-ascii?Q?D7/fpKEnmH+7teVqd2/+GiZhCDuP62ya4S9yABk8qU+QO3UOV98UKNJ17DfO?=
 =?us-ascii?Q?iBmRPcZhsyhxOs3UnWtTdrwzGYkwbx+m56XeHOeb53A8pEv0iRYY3rcLELXU?=
 =?us-ascii?Q?aTP7D29LyPU5HViC6+3RtMMKDRKhFC4PzvOG2G+f1o94fWkRR0a4R/QCdfTQ?=
 =?us-ascii?Q?V/QZDS53ByEZTXvM8OXjH2fYOzgxfe5IeNMbGBTn7pLLhCAL65SrWN+eckX8?=
 =?us-ascii?Q?48He8LbTznUqC+620580J8YYXhM6L9uCxrkWe93tfVwS6PfBrYnynfTUcLMf?=
 =?us-ascii?Q?2yIx8E9x7YMuUPFZHaFVOdP+BbWKcLnYX7sR8d1bMvFg896eiUZe0kgbXMEO?=
 =?us-ascii?Q?hUrt96VXF1NzMGNF958EzA5k/WDmKUmf3lR8foe8kN46Z1ynXZ7bRVJ33Nci?=
 =?us-ascii?Q?vZHCvRh3q0SNBsgxf515OJ4DQpnTtjvMeYab6kC1IE+u9qvzG1Xo8o5RVow1?=
 =?us-ascii?Q?K3okmD/ik7aIsN2afJkAm8RjLzeqvSHsKJP7qCrueJr+4UbRkNHASRZz/kWl?=
 =?us-ascii?Q?j2seN+W5ig8utpHn6GOLUZCYJmKiHylQ/cBQYVNJM2s/h9rOGQsvLQMeGzS5?=
 =?us-ascii?Q?zfCTPAc+H3QeDz9Cyy1LVE0C2UzWTeUEtyEPjo0nT9vuxwNzc/eVw9B3uHVo?=
 =?us-ascii?Q?FMw/r8qD4iB0KTTXVR6t5vUo3+gF0FcEQoXGqFQN9HA94sxk8TziWyPYTBsX?=
 =?us-ascii?Q?KXFkITFmo2Mo0mgYm2Gp8/mZEYvrdjNwaVh4lzv5fiDGjASHZyxmtAbbkHaR?=
 =?us-ascii?Q?Ocw84ZIUUfbI3Gt+w04fCtiqvLyu6fBZSay+1tunHTto0ym29tJ5lYV9HDNH?=
 =?us-ascii?Q?5i8GOVNmHVDhnDcdJQaNWpuhZbcEgG26t1U8HIYApyQoiSjmoad2iIMw+gLU?=
 =?us-ascii?Q?rVePP1pqzyKw/8wC4udqRqPyzmuc9c9h7iur6o9i1KJREqtm4GLnbZaixZue?=
 =?us-ascii?Q?FKJs4Zfa9HJy/Ce6bGHx8DY2hS701J46T+34+/cBjt5HPSqlk3ndeuSGQc48?=
 =?us-ascii?Q?zEWlqTM4QEPARih0sWJ3SY2KG3L8L2v7nO6Na+m6Y55HImf9PccTlOqpgLhU?=
 =?us-ascii?Q?JGueoelngrezMSGp0KI/y3FvjIlKbevkOo93DkkA0VLu2NVMJuruTbcUXCHx?=
 =?us-ascii?Q?05K4xtvSZ+ctqedDXa1Qg9S5HC/2pHX/7eW7UhYMu6vQ1UCUYzXES7Gvj4cz?=
 =?us-ascii?Q?vTxFtYN9yCAdRQsz+tE4FLvyW5lGbAkvo+UsRMPMfCXinu/E0HZYyF20rkVq?=
 =?us-ascii?Q?HspSg6wwKo5SbwE5MNE7QFYzZg9hBKu7umDQyc31XY0WPYSsDiTYSggDvosB?=
 =?us-ascii?Q?ebfR4MgV9YmMyIIfe7gDrCAjwmvJWc4liyHtQgNAcMkMVg61TUF10j9+E1zo?=
 =?us-ascii?Q?h6Hxot9YazrD5Dro+jNLo/uHlex9Qu+md8X7VhczfMDM7v30Wsr33QaP7i3D?=
 =?us-ascii?Q?Ns5h1u/x5gWSbmvNqnFe81qVELC86QWbyxrGSZioVo34NhosgP7c0nRjY3HR?=
 =?us-ascii?Q?ltLdPEpbgFvrf4yikeGwCSi/6YKKe4yOgGj61XzGr13mRM6aNiKOfguUdVHy?=
 =?us-ascii?Q?pKFh9UGFlX4plItUmVj+vuFPS+jt3p6IKkIPeopwmGoX2oJq?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c2d94c1d-cf7a-4242-8952-08df5606afcb
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:11:23.0372
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F48c8NOJLIGyOPJwzW7gXcOGewzAIemuu+D0mVHOv7UzRtSG2Lx5XZvl1DUbhNpZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6357

On Wed, Dec 09, 2026 at 03:54:54PM +0100, Jiri Pirko wrote:
> Wed, Dec 09, 2026 at 02:33:39PM +0100, jgg@nvidia.com wrote:
> >On Wed, Dec 09, 2026 at 10:50:34AM +0100, Jiri Pirko wrote:
> >> >In all three cases the values are reported in the signed evidence, not
> >> >sure the use case of exposing them separately to userspace..
> >> 
> >> Exactly. What's the reason for exposing them in parallel? If userspace
> >> is interestested in them, it can collect the evidence and parse it out,
> >> no? Why kernel does need to do this job?
> >> 
> >> I'm inclining into just don't expose this "personalization" evidence
> >> part.
> >
> >Well, AFAICT the use case of the personalization is to allow the VMM
> >to inject configuration into the boot process of the VM.
> >
> >So, logically we'd want things along the systemd path to inspect the
> >value and take different actions. Parsing 3 different incompatible
> >token types to extract it is not reasonable. It is why all three
> >arches gave a way to retrieve with a direct call.
> >
> >It should be made easy and uniform so personalization can be useful.
> >
> >I just don't know if we need a sysfs file or if a ctlv is good enough
> >because I can't guess how people even intend to use this in Linux...
> >
> >But at a minimum there should be a uniform ctlv, I think.
> 
> Fair. I looked researched who reads these values today::
> 
> - Confidential Containers and Kata put the digest of their "initdata"
>   (agent policy and config) into MRCONFIGID, HOST_DATA or the RPV, and
>   the agent in the guest compares what it was handed against it.
> - Azure does the same with the container policy hash in HOST_DATA.
> 
> So on every platform it is one opaque value, 48, 32 or 64 bytes, in
> practice a digest of a document the host passes in.
> 
> The other two TDX values are different. All three are set by the VMM
> at launch, 48 bytes each, but I found no reader in the guest for
> MROWNER and MROWNERCONFIG. MROWNER is checked by verifiers from the
> quote, MROWNERCONFIG by nobody I could find. The same goes for SNP's
> ID block fields.

Yeah, not sure about SNPs other stuff myself..

> So I would do this:
> 
> - device-get of the base family gets
> 
>     # What the host set at launch, immutable since.
>     personalization?: binary(1..64)
> 
>   filled from MRCONFIGID here, HOST_DATA and the RPV in the other
>   providers.

That seems a reasonable place to start.
> - ignore mrowner and mrownerconfig in TDX provider. A verifier has
>   them in the quote.

It looks to me like the two owner IDs are also intended as
personalization information as well (and nobody used them). Why they
split them formally is mysterious.

I think Intel should decide here if we concatinate all their values
into a giant field or we expose owner as say personalization_owner
with the two concatenated?

Though given there doesn't seem to be use of it already maybe it was
just an idea that didn't work out and we can ignore it.

We need to document the mappings for some of this stuff so admins can
figure out how to use it..

Jason
