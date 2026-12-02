Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796221694;
	b=FgSikfNUwa4u+c3FighiMzVH2SDEFt5wWU0zEozg48n82YDgjNap7Zwx0RJHnZMIdqxg
	 LK08cTBoOCfj9zF4FlEM6mm6HKX54n6E29/Z8G/i3ediqom7dSUlt9AE/P9ZiJOhXsHUZ
	 uacmxv8xaG5HAXx12V2oJISY0Gex6OTQsRas5vJGVE5+/7INWT46SZXSuC7IwpRb3SAKc
	 1AEGQmsuhGEUk1eRnye+bFT2Uw0Ko2uTT8aoxez4S9AaIwjm1uWq0yjfTLqqDRuyHH9nx
	 LFB0D1ZR4YRSxSL4LAJAPS1arLWOP0n2aFUs1I7pqi0ptlXPLmLqRIU1rDgHXP2aE6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221694;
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
	bh=QjwtXP4HhyQD7kDyL3rKaQZfWDdu+Ua85jrlDGzCnvM=;
	b=vYi2AN4r3yX8ogjSiQsntmji9mI2lGNaTr26zu5YPk1hZQ/5dlEMjf85/H8l7Witam2y
	 C+zUYNdRvjp409be/8O8KuSaF0nVhlC7Jeqse/x8fk+CLlZMs9BIO2aBXE6+4bEMxRAgL
	 bCoEPhXH8Cb3VDeMO20lqjBfsCKiCXEFvaPXZo1V8F3EEIUdhPYOJWOPqyMlWyNwa9DDP
	 eKbU+aFkkJ3njBQXyYo1W1XnO78/j8WQ8iFUf4CgcrINOs68BAsYpfRKpb1+UPiWlgwII
	 gl3iyUaYA2muqTereGsh0G5dQkk5Pof/ASJysOMPc8gzRg6rfT//k55w+jdlQoJwi/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=t7W+2UIc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.16
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011016.outbound.protection.outlook.com [52.101.52.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557BD606A31A;
	Wed,  2 Dec 2026 14:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 557BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=t7W+2UIc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ijCAp+HBjTFEv+4gQZdjnYPIJYruBdHZkjQsnc9cw3PDkTdPZnOLu2y5e+40c4UIczM//Qcve1hTmHoaQiPwEVAFdNXArmC2hLCTc/fTWOzFkcYjZ79hGiveEe+Xpys5FAToQI87F04lIX5s5cTq1p3GzcqrJyqhIWIIjbDLFqLv74deXEGpAb5gPLnEUyzmWMO5TBjPCcI0vvu/nFN9MnpEaEXt3PabgAYtYF/BTK1TWL7PyA7hE176ibAjtZ0JZQ0HeejMpTXy8HfkID/m7cm+MalluO6x1xBLkVx1Wsxeu8I6P9xuSz8WHbHnc3XEpV9zE6U6SzDasSFAVDDv8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QjwtXP4HhyQD7kDyL3rKaQZfWDdu+Ua85jrlDGzCnvM=;
 b=AzVRxnaJ2W7zG0yXnn+DqafFIKneamSasB7IJpOSlePG1IYH1SUL8ZvZYVIJAmiSirwLdA+MaEzCK/QHtttt9XL1oF453ZQXWMh081kbyae7xXCrKxN6ZEVtC8d9gojZzyz8y8A8HGbj3kRZiOwvJyslIsvXAeYIKKNX4EUDk0vNuNqtoFKkgGClwqTqtpwqRzt25VhUeCfHZvMhMkRbIMLbuSD6evsq1ibJ1nYri98ElH+L+3CV/xvrEihiSWY0rheIdY54OLHDzzDdWuS8/D3SKr9TNwJM8trJKLHA9Lwe1o8lOikSw38wAGOIIiTo/w9/PKUPZ3tK9dAtp6H13A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QjwtXP4HhyQD7kDyL3rKaQZfWDdu+Ua85jrlDGzCnvM=;
 b=t7W+2UIcnON3f0LuXy9JnJ8TNrNYwT0l45wD7a6huYbsQ0CDRzgXfM/nNMfoyxcDOIUcaBMrhWRYm8wtwTbsHyQgo9JRiaqsxza8h9Tm7D8QD+ey/WONehLk9UaRDP1TyCpgS8Lo212RG/Dtp5Tr25DibivO7aVwXKxHO7Sjd4yxkplahuKTYXeCyxuQCD+VZTjEz2y+RXer5hop1DPklG/nyov+txvKNVJotQ15opIlb4NDL9U04OKM4ioUlRIpjZEvMe4LXFseOgxbBjmVAqMYSoN2HFZE9I1yaTdHf7w2V/eo3lMRcatoutueU5xDCd5hQi4qsocbz335khzGWA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by IA4PR12MB663679.namprd12.prod.outlook.com
 (2603:10b6:207:12d::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 14:28:11 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 14:28:11 +0000
Date: Wed, 2 Dec 2026 10:28:10 -0400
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
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <20261202142810.GB868208@nvidia.com>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
X-ClientProxiedBy: YT4PR01CA0214.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:ad::21) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|IA4PR12MB663679:EE_
X-MS-Office365-Filtering-Correlation-Id: 39397006-4b40-4112-257e-08df50807e14
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|22082099003|18002099003|10067099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	uN8JhXkww/s62q34YPpSvJBeyaYbaI6X1HgsDmFGm8cswdf++X0OP8DgdUGem4gwSbOW7/VqFtMoquEhZraB4MOLbQqclCZA5lBdjsrmSqmpap9Bm9bGp+47hSwJ2SXqCGX3kSChzE+ypMw+jtvj5AlXjrlbMKnKkEmXW6ldbNpotuGjF87JQc52tf7iqekh3n2OsA7BA4+upLvf3SBKn19802ZtrU7thqL9JJVqFsfYiv69A3QksFpMvu0CFi0ILLH7uq0GRhF4bGg9hzMuMJCZV1EU9dQGU2NOuPQjJvxebmeMu5LPEVt/OMr6rq4uYRmJVa0XZVUO3i2BaOT6BbV3GpGPvu6yZFSAPyCOiLq+32l5q/ZGlPWcQyqCIzUU4yODvsNh+FqhlrIKAkFjnTn2TniIPiXfE5i4kRR7pXQDla7YvnAEPOG3EEUVqJWW9DTcCV2Ex2ukwt1kcla/8oS4pnDMIueEKVkQiG+J2d9VR4r2XHIw54DP1rKRpECdoXijbPUPgI5IYHiwYpbmkkuzdEMesUBRMWfquVsh/6hxHfBzNG93G2UVvyumOio2J0Hy85qJBnkwbOplumWSlJLGhcH+rLbZPGXJ60C9mgXKeCkca9V0eT0pBTenDAtn3TRL1zo/1zjkIptc3xrM9PlN2b+pxNrXNlf4ZD5osbk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hXGCjpqeSZS3jyK0tbP4JMatKy+hgQ9gRSTCREnMBnR33pUnmMrQNtVPuWY2?=
 =?us-ascii?Q?K2jt8P3st1xc9EPEQXF2926pbYxyw/1q2Fg5e/rRtQoIQ/unz4o+bnqWe/48?=
 =?us-ascii?Q?uoJuKDFMjYjlFRF8FtiboEG5Fr/BJJRLtaAmiwy4+OxGmzYYufwk+Fv1vSA2?=
 =?us-ascii?Q?1rwNMVur7bYXW0dzAtoI4q0YI/PZK9QqRy/eXHIbEPWtwiHaEN+xTvYRuw0G?=
 =?us-ascii?Q?F+1Dto+8huRTMcJPWLGXm5O1KTRTfpBmKZIrvPMyt2X0kacGgIpl07IO5N9W?=
 =?us-ascii?Q?8LQZddOI6QBDXLDBEKeaNrFKdWTTR59pKnAH1DRZGlaJSIP8GUmVyqNjbIYA?=
 =?us-ascii?Q?DlPUNpoum/qI676HnxyWhmD9jeH4aWpDCoRwBfiXY0VSrgckE/Bzz4mhoAXs?=
 =?us-ascii?Q?QiwExviY/xQ7Wmsj9wk8YN6Csjf8lU4/v5jTL9IiW0svX18jPPtgQg1bRDYV?=
 =?us-ascii?Q?0+lK11JUor+oF6UN9oVA/XenC/+VooyUkdE6jiFeF1VxGAxwUqzL1OVycFyZ?=
 =?us-ascii?Q?0PI3rA5ZMc6fvPzgEGjVyfLT4oD47wFchKxzUQkurdzRSYNKNzbdD1aBtlWu?=
 =?us-ascii?Q?KaMYemmsmE0P5g7IoNk6LKW8Kk47s9xH7AUYQIdwaJuh64pwlddTXkpYttwh?=
 =?us-ascii?Q?KvZj9x+XqvNZCkjqE2eFhVwgc9E66TkaLSVx1S+kxuzetBDR5sTSBY/ch1Qt?=
 =?us-ascii?Q?9A03c/FyE4GH7FB96Q9nRqOrZ1h4NGaR37s2TamPVfNbh9PvxrRbSGSKjct/?=
 =?us-ascii?Q?yb4gM9PJiGFSXAzE8Sh+0OH9vh6SHizdtGaD4Nzx622N6zNd+9gG0Jpwe7Lk?=
 =?us-ascii?Q?SXmkxOyAZ+5gs7t2Vgms4yXeAm2U+0FpF6ca05UpF6HvNw80qZ4+3fwpUH5g?=
 =?us-ascii?Q?sjvMeS/lPuWFWw/6lZtxcGCHHXk0FfaoB3l8agMjfj+WpiKd6DJtLgquaFc8?=
 =?us-ascii?Q?iJtvghQyLpC0SSpMFGz4Lu2jU+6dSZ4+fj+kjqqtf53YCQl4+/Nw8bZUq8l9?=
 =?us-ascii?Q?PbKcdg7FhY1/o35edcEE7sVGNXVbtdMLIIUpMNGZa2Lc5zXEUofCu0nOuFqQ?=
 =?us-ascii?Q?wxlVEdMgVWg104/BAs+yIe++GsJDfwsUvRZhtpRAhP0uWptisNTGM5SyRL23?=
 =?us-ascii?Q?neOxPyZ1HYMd+FL5t7VRKy/SvQVuPSpQravoc8QlJc7cQsARC00jMrWpIfbs?=
 =?us-ascii?Q?9nqeS31WBgNakiLm2rmjsEVtVVncon5mz8dAQKJippdE4WHm4RsxxTK/8aG/?=
 =?us-ascii?Q?2DndCwIv1ues6H0hcC69z9crfy9+UuEKj2E5FOZmEpqMkW2ItyROe5XL655k?=
 =?us-ascii?Q?OmHecdh6v4OdW8RU9kKV5ig0bwdz9W4gkBX1M4GmmW6ZguBlHvCO1JmrkzUq?=
 =?us-ascii?Q?QRePzerqz6wPZgzQaMRto81C9mUw5Ruz5YaQeqItpqMGUautb4A7Y5Fcm1ol?=
 =?us-ascii?Q?ls9N/RYcsAi/5nqCRU+hEHbQJ9PKEvakXPDGPVfH/6UBMCLjJyKcy+xvATJP?=
 =?us-ascii?Q?geQSbVX/86xHvsJPzeRYkmV+jciWhxT/w3JpkmhHPQn3ApjUr7iljJSG9mLl?=
 =?us-ascii?Q?N0E1bt4ItygG9Zl6um0eDj7W4RjRZtBuC7NDGwU1caf61NVP83OpxW2WX2nM?=
 =?us-ascii?Q?lswxGwgPiYh2x5neZbHHWyDJjleq1n1V7TwBmgXyfeyVb39e+tVcUnaIn0Db?=
 =?us-ascii?Q?2hhO+JbuLFsQmfK8CrLJjlMWdp2XQsHKUISjKvlvP9KjM5qv?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 39397006-4b40-4112-257e-08df50807e14
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:28:11.2073
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XcNvb2AADOAdcUJ5jzqO6zzUSllYxNDOgLc51355cDW8sExSfLuZGemiPQPfUNKF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB663679

On Wed, Dec 02, 2026 at 03:01:58PM +0100, Jiri Pirko wrote:

> >I would just do the dumb simple thing, if we put something in a driver
> >and realise later it was really global, then have some syntax like
> >
> >  xx:
> >    - new_global = 0x1212342345
> 
> Ugh, hate this... Will try to figure something else up.

I'm thinking this should be pretty rare in practice.

> >> >Just to be clear about exactly what is being extracted from
> >> >hash_algo.. It is the total number of entries, not the maximum value
> >> >or something else.
> >> 
> >> I already have this changed in my work tree as:
> >> "supported-hash-algorithms[enum hash-algo]: enum hash-algo". I think it
> >> is enough, what do you think?
> >
> >I still look at it and wonder what value is inside the [], max value
> >or total number? Here we want total number
> >
> >The enum is certainly helpful though
> 
> the docs define it as "up to once per value of the enum". So it is the
> number of values,n ever the highest one.

I guess my point is it should be clear enough without having to
consult the documentation. IMHO this YAML is not a good place to trade
succinctness for readability.

Jason
