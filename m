Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651729;
	b=MpIc6v8/c+nswPUjSRbPwFWKQx4J/TC621579Bjh8RbxvuCTnQ0dES4J4GbWufrzp9t0
	 qsfIsGO4zNVniL3TNFeDz9lRvt1fpRMXpt/ZvWlIJLMORLDLaFsWoWIqievPlR9Gugl/P
	 2mCqjMpKw1MuktclBHUt9bea4jOcsF9N6JWbOJ3O4WC8uzDPqJ2a1Tvc1PByIB1Sg24cP
	 vOo0SOgFUh8DZtledlL6ItCj5cjJoSe+lYYtuaNzq7a6a+lmuG8BELzKDAf/pxXXcMQd1
	 2g7OyE8SPw5Jm/av5yiCij/wQYs14IAcn1qfcshX/xq5gwF4POyNLyalWHdJ7XN07HA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651729;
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
	bh=enFHZG4lPIWwRKNztFwvwtTa1z0eAIK6rTKDfQZZKTw=;
	b=nxfFGDn0KRo0QNsg/bgz9LHoB7sMKDSNdykoqe16GkV0Fquk3vCBqgd3OWxe4+ZM5QQX
	 P0kChrh7v2K1M8M4Sg2KndIRoH14pyDu1EfWeStxariT1PvoC06pmXSOetD/vme84TKTQ
	 Vr1gnT0b7BjL3/TtRuXwGM8flOHqZutDy84OW+SPpsB+PXLAVnMYj0hR82i/1lLVM7CAk
	 qdjkjWds5k2ZcBsihNJ0HXwLfy0bLBScQruElRCFFdznJj+sXhwTYr9YM1y95xvMvwkd1
	 Fr0dzutYpKHZKhlNR0Wr6/7mZxIEFAjwwz9qCHEn2Tp4VxQ7c2D+/6ZUFKOHfIEO8TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kLIcLbyw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.9
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012009.outbound.protection.outlook.com [40.107.209.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAA4606A31F;
	Mon,  7 Dec 2026 13:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AAA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kLIcLbyw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sXPA2wtQTsA8MMHM3e33MZ4DJHbBXC3Ab+2oSawbtzYQt5bFuMPjXKNobee1tkwp/Iuv4pDR+cG7NJaPngEU1nAMSYPKhzYtOETJ6DI4eNq7rvjkNG5NmUCD2+2sO4F4jwGHWPDPrx2cFdG3uvw+6e8HkGI04cW+XOh294RQsI+FQCkSokhH/+PEMxnDXjrs7ztDNpUiisdazyG/1wx5Qkx02lybIBkrYNV66nZQ8DYWR0JKwr3gIDcVzQTt4aCrI3MIlQDPytOWbvTPdsU3DdapQ9D8UTlT5mbRwrjhmBuzxOrlaG8WG7bB/a1RnkrvDXa4cfn9HT4QO6nh5KVmvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=enFHZG4lPIWwRKNztFwvwtTa1z0eAIK6rTKDfQZZKTw=;
 b=MseDIQCkqhd8ElaEdWvvN3dGF8BliUHEiZkniQVyJOsMk36qMyhCUrbzT0B86wMWnWHecYI6A6k3DxJuT5AGRNsX+NpVmDAXTVOIf5qIeEUN26IB712vm/1cdCI62cjnIxbUMujZenXViGtsE1nVBGU+xozwfuygMlHU7t3n6eh19O+/1ckR0dEXpU57LgnruVtdWGmyr7IWFnXpQL9PEkI1Fogg2kiKktF27s4s47GUQimVxvgDl58uwpTDYTMc9BqaEgFk3tmGfdLZ+wJTdsay8MurT9324kd8VIng63d8qKe2C2clAGR1HNLRD9oS1HWooL2lFT2ihKosbHpOdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=enFHZG4lPIWwRKNztFwvwtTa1z0eAIK6rTKDfQZZKTw=;
 b=kLIcLbywF4osmdsOguVhUqSwBeISKzP1AQ7IBRh2x+tt//CDEZuk5EbafeRfKQTG2+hieHOfSRN4zZtU1pqqZuXL5al5A2nKwHhXGvwHhynepn6S+VtTInaVnldzDNh7cP9EmToo3DxNIo4C87UKT2g+Fw8qrsQjhPEV7wJf3nG/Gd65FBufTa1NbbUQTOFUeurf+qcI7Rufayso1xJSx6ctChnFRmOEhOWMvs0IQd9VxCTE6ZwQT68CQakm9PUM2BEAas3yQD0uABmnMMeFgOj4o8HLgEhd9Y9zSw3GvK8PMmiyVARb24XGaZd22IsTL3gEDq6/RgCKsF7VviM10g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by SJ2PR12MB7962.namprd12.prod.outlook.com
 (2603:10b6:a03:4c2::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:55:23 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:55:23 +0000
Date: Mon, 7 Dec 2026 09:55:22 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Jiri Pirko <jiri@resnulli.us>
Cc: Peter Fang <peter.fang@intel.com>, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org,
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org,
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com,
	drdeeglaze@gmail.com, James.Bottomley@hansenpartnership.com,
	aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com,
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com,
	ankita@nvidia.com, suzuki.poulose@arm.com, kas@kernel.org,
	rick.p.edgecombe@intel.com, elena.reshetova@intel.com,
	dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, jarkko@kernel.org,
	zohar@linux.ibm.com, yeoreum.yun@arm.com, aneesh.kumar@kernel.org,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <20261207135522.GA4186851@nvidia.com>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
 <axKOsolwxcVp0oxE@FV6GYCPJ69>
 <axL5AoaIN8KYeaT8@intel.com>
 <axa5KNdTgiGop9RV@FV6GYCPJ69>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axa5KNdTgiGop9RV@FV6GYCPJ69>
X-ClientProxiedBy: YT4PR01CA0349.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:fc::24) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|SJ2PR12MB7962:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f6e25be-c8f2-4484-36c1-08df5469bcfa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|4143699003|11063799006|6133799003|18002099003|22082099003|56012099006|261022105027099003|261102123227099003|261022115727099003|261022075727099003|261022113327099003|261021130227099003|261021123027099003|261026121527099003|261021121427099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	BORBiykUTCEG3EX2cdg5eOmmiVsV5eMp8BXr5hQSjTTxeMATRay1pNm39J6dryHT0yUr+rj+tBX9A64JTIfr7HvrYACsM9o4WImARQm+hZrqh+bMIxSzot2pWUZjKv/f2uga3gr6R968DrsIL7Bb0mrVPKk39qo7dntWJRJa11alS/F2ET/jjb7nM8uz9XQvOz484A152zSmiKlb9w4KDpZAZUWqM2CYgRR+Pn+4FwJzGegGnVyjN6pbxIE+tI7m7sjinziHtOZ0Mj42kDWz1JW+vIA/OQccEM82D9e/WCCPXEZ6YCmg7KqKMepCpQtjZP0TA0HPOoNglcoRhdGuTUWmePQd9hkPXgdxa/szuDH/5miHVoyWQx6pWllK4nUhG58PtHUuEgj068Q75NZff4qPJGQ1VF1n9Kau7onNea7250r4Ol3CuBo7gwhFyZ/PjOdqVC7rOTRCLXOYjEdicVd/L4oafURDkEDRVDnrUZJs1wrpqDkdsDDLWLcjVKnWUSvIFWlIY+i2qSe+EXZJXXBAVbgd2GWVbSVIFUMhKJAcaUByUCULQW1HuuVn6UfgeTs6V5s9VH3m7IzEtt8fbRh8d9a60ykHQ2tioopx3zg+tTc58l5DXy0dMzvm2qsnjYWPK8gTFhNdJkwjLs2o+tEew0vP/eumF4zLLODKNiM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(56012099006)(261022105027099003)(261102123227099003)(261022115727099003)(261022075727099003)(261022113327099003)(261021130227099003)(261021123027099003)(261026121527099003)(261021121427099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CkvNqi0Y7W/Sj3K/yYIzhM7MKt61y7GVIKqdJ32Er/gETd/hFkoryF4gFyvJ?=
 =?us-ascii?Q?oXZSFlzRcz5ShRxq6SwgzqN/wiNRORfZvARBIwO3m1d797aS9Pf+qaqlXCrH?=
 =?us-ascii?Q?GCI9bSJ927ZMQ7+A5pwbMlgBACt38XK2/BK5M42o8nzEUu34e29B9XfAg4uv?=
 =?us-ascii?Q?18lynmxSZtSJVme+BRDspV13aIlvrE+HNbhyA6v3CqqDsNA4XDXJUVRogTSh?=
 =?us-ascii?Q?ZU/0ZDLjlcJk3h9AUQLyl5wDRv9YIlrR2lCgujp6K+Wdv34T/M+48I+eQ99f?=
 =?us-ascii?Q?P9Wp+vrm6rF+DpOFLnl9XQzRWYSx84s9jfvTCX+pOMLOovwsYJ8Hsu/aNwno?=
 =?us-ascii?Q?C3ZXd+W9OvMEuBqdsF6tRMuvsLH77oUa4QytFgVLstOo8qO5aikEEFDZhXw/?=
 =?us-ascii?Q?Ve/vMQ70q36iNTyrJFmau4W9BeFJm9x6gPL0hXKMz8WopyWH+fchjcKXLai8?=
 =?us-ascii?Q?/YGnnzFBesnec5Lh6jBIEpvT0oHE08sUHzJaS0sk8zXbUcrT2GbdAjhmXd9r?=
 =?us-ascii?Q?rBhyyR8dHjEquU9ayAhYef6BHy1nh0pKJDXt5To144HYbJzrNB3HBZTTWt/L?=
 =?us-ascii?Q?/EvNLUy9bHCx5MV2rocpknLxDk0K0AWSpxd1pYS3Yol7hgeTgYK27ANHnSiJ?=
 =?us-ascii?Q?8ASaBf1tYfCy9+T7P/6H/BA+zNXVt1cKHBaM54L83GfRxxHQCl8Y9/16UiiM?=
 =?us-ascii?Q?j0cVjvEJt3oHTMkY5Otkyo35Z58wjNnmOhJ92xaepwfdV+WGkNjpwVzRmMtH?=
 =?us-ascii?Q?Y7elvFLHVk00yw1TitCrQ/oeuZFmSbvKsScbyYEs7FhTUZQyqNMl4r3Jrfj4?=
 =?us-ascii?Q?P4d6yFcXoUFuFI+Ci4dcjmV/jVVhWIsCr9i84kxadq6nKTxlMfd2xc7RAVz6?=
 =?us-ascii?Q?n+xF8b4rG3vBKXyDAdrCG3LstUp6aK6jNzyvEtgh7kNrQ9wJz9lkbc6Zxi96?=
 =?us-ascii?Q?qSGdRBezSslelvmgtxGvT2oJ4dQXo4FdM6APSqrXZmYLexHY9Ez1Ols7ry5I?=
 =?us-ascii?Q?WNfptpo5zIqNDxpJSRsqZ0et2ep3OQYb23Ii5gTjqFBqjrjF3f2594GYre4z?=
 =?us-ascii?Q?73coQm2BLB1J4p0ugu9u+RvExucCD7VlMctJzf4NNaoixIJtBlPkjnnMQDdi?=
 =?us-ascii?Q?Q8KFfY0mGFXs4XoSPht1o7B3p9dHTv7y7SRoM8+k4P0rERf3gMRZkL0OrMC2?=
 =?us-ascii?Q?ghwHcpmgURQs6hZoWXiHdmCxgKYGo4UGKGTkumL1nVnOli2mshpbir0LJE7Q?=
 =?us-ascii?Q?s8ptePRzgQBR3D4LP4rJfIwwcW5siLqEtuDs15akb+opDgsaZ94h3peCGXQR?=
 =?us-ascii?Q?jjeLXNeMFEgEdZVGMFZ0haEqUNXhYNP/FGpBgtgiOfjWFh9EZJ978q7eMl0r?=
 =?us-ascii?Q?vBTfAvl21UzyGJrO80OFUeTvv6eJd6zjeGRqzKC1gS7pPFKjMmQp5WNNtTY5?=
 =?us-ascii?Q?Hy0fvh7QRUgJ6Lc+Kp+flFA9zYd4vFsQuBem+xpZRjccP/ITStGfzdMsrBTT?=
 =?us-ascii?Q?hmzWSNZ+G4VgC45D8gNun0O8Un+bnONJeqo5I0nray4X8HhPhFrW8Ih6N8vk?=
 =?us-ascii?Q?kU9G7KGmCnowDHtH3O31fb0D8f1Ikg2Zr9JhUv6JFYtoECcmxA/UB4nKBJSI?=
 =?us-ascii?Q?ZyPmlDUR5vzjoKg5xS8BbB0XCTyUVvHmZkdr4pfHFM/mA5YZwU6ik6NtYlG9?=
 =?us-ascii?Q?NHp2L5Vscy46k3ifW4qIFtpzeVvlHCwSC0kD2jZrBl1nISQx?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f6e25be-c8f2-4484-36c1-08df5469bcfa
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:55:23.0651
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: shLQDJ9R+WVO89TG+ngs65VN/Z+3chim7CUmpVAnX2xTHBe5TVRrL2odHkCEavsU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7962

On Mon, Dec 07, 2026 at 02:49:22PM +0100, Jiri Pirko wrote:
> Fri, Dec 04, 2026 at 06:31:46PM +0100, peter.fang@intel.com wrote:
> >On Fri, Dec 04, 2026 at 11:00:51AM +0100, Jiri Pirko wrote:
> >> Wed, Dec 02, 2026 at 03:01:58PM +0100, jiri@resnulli.us wrote:
> >> >Mon, Nov 30, 2026 at 09:25:39PM +0100, jgg@nvidia.com wrote:
> >> >>On Fri, Nov 27, 2026 at 01:54:49PM +0100, Jiri Pirko wrote:
> >> 
> >> [..]
> >> 
> >> >>> >The comment should be improved to define what consitutes a 'format'. I
> >> >>> >was advocating that the format should define enough to check the
> >> >>> >signature and the challenge universally.
> >> >>> >
> >> >>> >Like Peter described the new TDX evidence as "tdx-quote-eat-cwt-1.0".
> >> >>> >
> >> >>> >Poking at the IETF RFCs with AI a bit I think it should be described
> >> >>> >as "CWT EAT" in this language. The EAT RFC defines the location of the
> >> >>> >challenge and uses the CWT packaging which defines how the signature
> >> >>> >is placed.
> >> >>> >
> >> >>> >I think ARM uses this format too, IDK what AMD uses.
> >> >>> >
> >> >>> >The EAT itself should have information inside that describes the
> >> >>> >"tdx-quote-1.0" idea, so we don't need it externally.
> >> >>> 
> >> >>> Perhaps we need 2 attributes, "evidence-packaging" and
> >> >>> "evidence-format"? This is a bit unclear to me to be honest.
> >> >>
> >> >>I think for now we can just have the packaging, the "CWT EAT". It is
> >> >>supposed to be self describing so userspace should be able to
> >> >>understand what it is after looking inside it.
> >> >
> >> >Okay.
> >> 
> >> Actually, how do you know that quote-dice is "CWT EAT"? I wasn't able to
> >> find this anywhere. Could someone from Intel jump in and point me to
> >> where this is claimed? Peter?
> >
> >Hi Jiri,
> >
> >The public documentation is not out yet. Intel should publish something
> >in the near future. The DICE-based quotes will be in the CWT EAT format,
> >but I think the exact details are still in the works.
> 
> Okay, thanks for confirmation. I will make this a generic cwt-eat format
> then.

But just to be really clear, use of the cwt-eat format would require
that the eat be self-describing, ideally in a consistent way.

IIRC there is a standard locator in the EAT that you should be using.

I'd really be happy to see drivers come with dumps of what are in
their tokens before we allow them to use these generic
interfaces. Just so we know it is being done properly. Maybe that is
too much of a dream..

Jason
