Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797292844;
	b=IcdYT82w4aqNmetuqpi9EyDw88XRMMiznXOkk/yN6ImfVv2a0KFrJj4nbYjCx9SUWBi4
	 nFgtqWdqNo1/eVNAPyO/L4XtCrEBFcBCY9fuAJSNzDXafO5CXv0rJMVEZYVe6m0pBIkrD
	 skyhIbD6n4egLTu/Sou0amYT5Y6boGCWc4pvO3t6m9g6TKslnJ/cqENInuSFr8NGwfB6b
	 aKJThtc19/A/wO/Lz5fBhKoPubVpeCwDUexZFTnmMHxZ7qtff9Zv5L4EMES3NhZx5I6ky
	 vGh+6WeXg5CfykWEbppPXCzQRcQMZwY2aSvAHhv3QC74HOxf2sauluvAmISf+ZRwafw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292844;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=KrdL+c8X2eUeObmoih1SIExvIgRml14SQx5qoxO8BKc=;
	b=PRQpmZxDP4cOOal/AELcbqmbgLhjabgRAe4GOhha9aeeT8a1nlEjaKJfCeiwx9fJe9Bi
	 +NJ+a2BZQGoWBSB6gwhxIJ7/gOjibh1Z3yCKiLGVJlkzOomSOv0FnvLVhBfNCrWSRUYWx
	 ghUXJsTHjMhntzmU9dAN70EoYuY4fU3TlMdC5UUO/y0ejBavwGmWJ2SMDTBGNj3DXvUQ8
	 zrkm5F9DQtohswDoC7xWZqJf06u29YYEI1VtrUbJn74i/M6WmwhuHWroRoRmHckm89tIz
	 1y9qsPZtesR4ImI6ngg12WfQQn8JexnvdIpSb3DIeHQvtZzdW7h/TU6EHJtStnRr9eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Quk4eTok;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0CB606A682;
	Tue, 15 Dec 2026 00:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B0CB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Quk4eTok
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797292844; x=1828828844;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=IuQfmp+MPR5t2F6ASgwseAV5p5neHieunrQfVIqSp/M=;
  b=Quk4eTokYts8/wzXsbEnUBASdvLPY45nNWJWJV16AiVR0gH8KugqbBBT
   E9gi2HlQ3oXPh9SCWBcbdwceKyYKkJ2QKspPdGsT046mptbQxrEioVlF9
   twT+FlTMkjvZIyNG5kyrKAuQ/5OM7jHIlXQ/YPsDD8jGA3pUHcShEzYTQ
   VZzvSIxeBc+37wd1ztS4WVNhwV5+mVvi5TELth7gg4B0ys1ZF6RyjqtK7
   lRR1LcbR3ov2xu4waugaWsneP0H1eNeL1PFadE5G/5tiURT9p38/YESIK
   RIl6qTE8Y/c+1dLz7Lnme+Oa7ouoQ4HLuXqr1Gq9pJXX1VL6OZDDteETE
   A==;
X-CSE-ConnectionGUID: FFLSfyAwSEKtKWc+gArdwA==
X-CSE-MsgGUID: BU/Lck1lT+epsVtvu4c2cw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="1097586"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="1097586"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 16:00:43 -0800
X-CSE-ConnectionGUID: 7RWWEjiCRM+Qj0VOPSih7g==
X-CSE-MsgGUID: 2sgabvMCSpKSVnFwcRJQuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16979621"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 16:00:43 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 16:00:42 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 16:00:42 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.2) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 16:00:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GtCTsHNcAq8kiQW9cXWqZUU3yV/0SR4mel31EHygZm9kwuqgCgdrbEPSZF8NV6RmfPX+Jda5TuNahjK7B8QW4eBtH05AT9gIh27WR7ube09zoaTEer0YybLf2C3XhUt80Mm4ZT5UhHNa/F1TpAHiYFpU2XygAhkxWT9TY2QHETYwYX8fou5577ozBuOT5yop9K6k4Fuj4c2Ilg/vLH014OKkOKrq8tF1B2f2v4p5R2Mc7GoGeNj74Wj5xEX4O5f5OdOzlByppsZxZMH908FDSUqtNr0aTwPEg/p+jVH6VQL1fnB69kZET8a7YeNBDPczE6nnFu5Tv7ZkLRlRXdgTYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KrdL+c8X2eUeObmoih1SIExvIgRml14SQx5qoxO8BKc=;
 b=JvOx3fWwCvr1k64Zlr+TCc8Eqe3Cm04Wa51hZZRplC/6PQUDFuru9WfFZTlUykL4mnCxq5kV/lcJIvNa7YzFTqIMRvQAv8vpi9VlRMov+W9IZJFTpn1BfLMbeAqEpQ08eXv3ndf7WOdngiw9gOF4QG/0WIxrqhLNl8Gp7qOLrrT7KSyI6cLjoRTA47svhheyMnTKILkDuM6dZ03YWSQ3+3NUJyPDme8FA2XyFtLdi14CslMGEWMw847tnL0VU1kRIVSyGyMQg/oIe+37ieLmmFc85SROenQHDdBjZPBhYgAXOkhCylsNfLXursko7rr5JMc2vzyV/Hh7KxTbXTOMMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by PH7PR11MB6770.namprd11.prod.outlook.com
 (2603:10b6:510:1b4::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 00:00:37 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 00:00:37 +0000
Date: Mon, 14 Dec 2026 16:00:34 -0800
From: Peter Fang <peter.fang@intel.com>
To: Jiri Pirko <jiri@resnulli.us>
CC: Jason Gunthorpe <jgg@ziepe.ca>, "Edgecombe, Rick P"
	<rick.p.edgecombe@intel.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"drdeeglaze@gmail.com" <drdeeglaze@gmail.com>,
	"James.Bottomley@hansenpartnership.com"
	<James.Bottomley@hansenpartnership.com>, "aik@amd.com" <aik@amd.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>, "Xing, Cedric"
	<cedric.xing@intel.com>, "alistair.francis@wdc.com"
	<alistair.francis@wdc.com>, "linux-api@vger.kernel.org"
	<linux-api@vger.kernel.org>, "Reshetova, Elena" <elena.reshetova@intel.com>,
	"kas@kernel.org" <kas@kernel.org>, "ankita@nvidia.com" <ankita@nvidia.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "Jiang, Dave"
	<dave.jiang@intel.com>, "Quigley, David" <david.quigley@intel.com>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>, "x86@kernel.org"
	<x86@kernel.org>, "jpiotrowski@nvidia.com" <jpiotrowski@nvidia.com>,
	"suzuki.poulose@arm.com" <suzuki.poulose@arm.com>, "lukas@wunner.de"
	<lukas@wunner.de>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
	"jic23@kernel.org" <jic23@kernel.org>, "ksinyuk@kernel.org"
	<ksinyuk@kernel.org>, "sameo@meta.com" <sameo@meta.com>,
	"sathyanarayanan.kuppuswamy@linux.intel.com"
	<sathyanarayanan.kuppuswamy@linux.intel.com>, "qinkun@google.com"
	<qinkun@google.com>, "pgonda@google.com" <pgonda@google.com>
Subject: Re: [PATCH RFC 20/20] attestation: Add the TDX family implementation
Message-ID: <ayCDIjHKfWztvA9x@intel.com>
References: <7843a833723e3aad40f8fc4de3a83f5a5059280f.camel@intel.com>
 <20261103005851.GH3889730@ziepe.ca>
 <au5LCE1jau0yDo5S@intel.com>
 <20261109171236.GP663069@ziepe.ca>
 <cbef9bda9241ffe98652172edb67fab3eb1c35ee.camel@intel.com>
 <20261109234252.GR663069@ziepe.ca>
 <4c75b369b68c98c5c35e296895b6935342dc7dc1.camel@intel.com>
 <20261110131114.GV663069@ziepe.ca>
 <avNfZ0lLl-OrkCHs@intel.com>
 <ax5DREt0LSqhMPp6@FV6GYCPJ69>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ax5DREt0LSqhMPp6@FV6GYCPJ69>
X-ClientProxiedBy: BY1P220CA0043.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59e::11) To CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8)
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|PH7PR11MB6770:EE_
X-MS-Office365-Filtering-Correlation-Id: 09a03912-eb85-499f-30f3-08df5a3e72c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|7416014|1800799024|366016|22082099003|18002099003|261028144727099003|261026140227099003|10067099003|260925021311599003|260925022911599003|261009223027099003|261022115727099003|261021121427099003|261022075727099003|261022105027099003|261022113327099003|261026121527099003|261102123227099003|11063799006|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: BZIaMTBjhiTT4wK6kqrQNxNPvs0Yu4sQ9wm3r+sGbsMpxJKRh+QMdtuedAqE0XOoS/X1o0WjI93gUZSJ5MCoJA4oyirlavNst6lmcghOhdbFeoU6ROa4ICmzTc+EOrDS3b7fqch/+K4383XlafdV/G2JGQU3NltuQDuqXWc2vXIGyHqNwFedZk7s1ue7lm8yeYFXOACL0MlmoZ+Mb69sW98MxZatiuVyeAm1XBWibILoQfsJkroqHHtyep9GOakNBIRoez5kNOO3q9CIRly1piOpg5F4bM/HnCBGAQl5zyOlJP80Po3fWJZxQMy/u8eVcm0IrIwaxk6wCYC6qCstWclKs9nzNrPwLJV3InrfcXItQNyyk2JIukWznN/YNdWXu0KFu9mWyFFmsJFbzAaTEpD+IHXiWoPBLWvy14N7Xy+Hnr4C01yCF5bcFBIUpLjurJPVIXzqzXLD7XpLTu8gY1EpmNFQLNrZpzka9i54CJajtcqJ94Y78VI5OPxDEun422QKE8Npf7svpzH+CwiLFj/MLOZYm7d0NKNceI1WgqxoM52vCG5G1WlUKwzCkW93lFgATxixdYjjoM+pkXAaqW+DmbV9LDsliIQAtQA3JfBrD+n44DfWI0L483iefRhB
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(1800799024)(366016)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(10067099003)(260925021311599003)(260925022911599003)(261009223027099003)(261022115727099003)(261021121427099003)(261022075727099003)(261022105027099003)(261022113327099003)(261026121527099003)(261102123227099003)(11063799006)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ON5bjiKQlXyoTD1zUn3MzMU/G1eSqICM/ABNcUbZcAWioebpcaJx5iCyZgvI?=
 =?us-ascii?Q?yXH29DFD749JmZVRXiDzHatLpqBKTEyaqSU+VtfPJBlVKq6dwEjHXlcmZ4fV?=
 =?us-ascii?Q?oFddQiG/J3/eUIJyU3dJYc277gc7RF9J9iwEc1/XmvfzBEkTAK03/zycakrC?=
 =?us-ascii?Q?La/QivWSefqcWE8yUaX4drRw6UxTOan5YDPacxyy4GqDsdBAR1imrevTKLZD?=
 =?us-ascii?Q?jwGi5HSZq+Lw5sjVUnWa3Dg71B9pEv/YeYSfkwgTjv0P5FL1x1ERkYD1BZ5l?=
 =?us-ascii?Q?IAK5YubVsolv7cMMUdb6NV7TSmyqiMAblQ7WFN8rGAEjlHKfojUiMN0aU6Cs?=
 =?us-ascii?Q?NMrX7YY2xiC6ZnpzoUq7ZAmt/TWQwFOCMCHQ+cATzrpkuRw1Xe86KKJtf3rJ?=
 =?us-ascii?Q?ya3Kgtwx4GB4nPIgeiiZ85o/XUu/yXr5mPhV+NduKxJNn9ArbsehT3Kc5OfF?=
 =?us-ascii?Q?eviaU5C08AfFIOA12XP1Vdm0ALqDAoMX63CnNvhBVPS3sejoAKdsSowEdjUy?=
 =?us-ascii?Q?fIcuHV9uPUngUBHUQUCu/dxaY0nPljx3hzuNZ4MabF/jal8pwO52iel6ScK3?=
 =?us-ascii?Q?W7lRB5i0G8Pm9kpJ9IEBgLSW1AOBqGcSsMlIH0Ei/XLVjdljb7HkpNaZZMwX?=
 =?us-ascii?Q?9V62s87dXw0cDBG6v8keE63GBW4QArwkcfpwAgllR9mtQZC+CIGYzC0LZXCM?=
 =?us-ascii?Q?oLEdPC5fBuDQataWUVQtL53wkst6/RMvKpu7P7ufs10FzZ2QvzJeCjN5N3Gs?=
 =?us-ascii?Q?Tm+ZaBr86dcJ9CV+O5t2B/cM7G8lz0duHK30jioC2WvjFhr89DRQUB6YNwXJ?=
 =?us-ascii?Q?KlL0dmfeL+mMZVG4+wZb7DALKQ1LWiNHksFdVvbqYcBwYP2pk0mL/0k32kgo?=
 =?us-ascii?Q?OcbC/eqTTJzYbdXokxiXX6s+uwtXFs2Zu4UGlK9sN9EqIagNMnDEhcZAPY2f?=
 =?us-ascii?Q?XmeFSvKkqXIfbdCsWflq/6uHFgZ4IwvDfn0K7QXBrzdKvaD6wVKT5sAnM0+t?=
 =?us-ascii?Q?W46QqsWu9saX/Ut8+7mv924dP3DVB1pCZkThdwLn7FN/asRY21hFYTuMrnRD?=
 =?us-ascii?Q?rxq+5UWb3awySITfHd8gSgYoNB1hkuiWny0XB2gQuo/cI416n+2SNu756Ll/?=
 =?us-ascii?Q?WRvpqRsXlANpCUaZEZNJM0pCJ4q9C8TBPy/Mj5OIv4rtD5UR7+OcvA62FG7M?=
 =?us-ascii?Q?ifTZO+mr9gnNcoTvzq/uU9VSthy4AcPbf2KEquVej2hpJwlWsAngoXb0qnUo?=
 =?us-ascii?Q?TqZXwZmdzwBlXDZjXh4liQ7/rPK1HuH0s1VEX201hdOhIpWn7Z3fqaO0hM4S?=
 =?us-ascii?Q?jWrIZ49rLZmn6KW2KljaJvLnEVJc4ajTRmE/S8PMTz/Jqu/o+Z7c92M3cSTW?=
 =?us-ascii?Q?SINS3HLIbJVExO+uZ4j83+TflkHz5H37vb0R+pLDnAmrV6Axbu3pP1ktrIHQ?=
 =?us-ascii?Q?xEylankk+TuLsjaKPLG/ZuVsEnS8I8v6dIQ8IkpzsWSEojxQYgZGeW0QgWDs?=
 =?us-ascii?Q?ijZt1Vzv3UC8wYdQx606OvX4al6zK3P0uu9PPRYk4xnBGUrILZfloxEPi67N?=
 =?us-ascii?Q?fUQgmPa8sHz1cDgG0ooznOAOemoDYTXlK6VsbD2uG2Ud8/8J5v/OBjnUGmgV?=
 =?us-ascii?Q?8+mDwoJ84A2tNh1nWTN0+fVH7Q3Hul15wu4GW0sKI+TDCibfrRP2GLytzRe9?=
 =?us-ascii?Q?6lezRDoxGDRwUudrKX+w49gUcl2xxb+2rtM3pqX66cOd4DJqrwOwjV4/MU6F?=
 =?us-ascii?Q?bXlOqu7lAw=3D=3D?=
X-Exchange-RoutingPolicyChecked: dtPSAmdHD3x3lSGflE8hwp9S4P2HFepNXum/Kdz4UVIpo2RoltlUDQEkyWfBUhc3XdHzuVhj1EeBUK0UFhH8q8NX7bvJTIEAlwl/sJItWWl9tKqSNMXbJDwkTBtnwJAXuAanu8/Pym0nPlp78+YQsXqMtLHH+XurHXwF2vHq0rnxrU96V1z4tGjMTvEi442Nd5e5JOT3RgIByGXYhEt+lGVY7B5Nd/Fd5Wv2aiDpD3omWxlx7qQ1Rbg/PR7nSfLNs04RCa82oJxQkgaTijzHTNbcYcM6SQ5h40sOSFKGyFIcjOvn/ZEReWTY9HrINmse5tHIBSK0/UJIy9+Ih8Wsxw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 09a03912-eb85-499f-30f3-08df5a3e72c3
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 00:00:37.1044
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: frgAFFY+IzAy3x6820+OcQFj8kqzZKfL5OLP8Bfz0GUaUhmVXr3N5JwOYvbW6WXuFQvw3JGJrc5meIRcyimEag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6770
X-OriginatorOrg: intel.com

On Sun, Dec 13, 2026 at 08:16:15AM +0100, Jiri Pirko wrote:
> Tue, Nov 10, 2026 at 07:16:07PM +0100, peter.fang@intel.com wrote:
> >On Tue, Nov 10, 2026 at 09:11:14AM -0400, Jason Gunthorpe wrote:
> >> On Tue, Nov 10, 2026 at 01:30:16AM +0000, Edgecombe, Rick P wrote:
> >> > On Mon, 2026-11-09 at 19:42 -0400, Jason Gunthorpe wrote:
> >> > > > So we have this SGX based quote format that is fixed because it already
> >> > > > exists
> >> > > > in the wild. Going forward we are moving to DICE, but that is a standard
> >> > > > format.
> >> > > > So also somewhat fixed. I guess the question is: is there some combo of bits
> >> > > > in
> >> > > > each blob we could check that could deterministically distinguish between
> >> > > > the
> >> > > > two? To do this we would need to analyze the quote formats.
> >
> >Yes the first few bytes of the quote are a tell. The SGX quotes start
> >with a fixed header (04 00 02 00 or 05 00 02 00). The DICE quotes are
> >CBOR Web Token based and start with the CBOR magic bytes (d9 d9 f7).
> 
> Getting back to this one. The TDX provider tells a DICE quote by these
> three bytes, and I can't match them with the only public sample I
> found [1]. That one is a single CBOR item and starts with:
> 
>     d8 3d    CBOR tag 61, CWT
>     d2       CBOR tag 18, COSE_Sign1
>     84       array of 4: two headers, claims, signature
> 
> d9 d9 f7 is CBOR tag 55799, the optional "self-described CBOR" magic
> (RFC 8949, section 3.4.6). The sample does not have it, at the start
> or anywhere else. The parser that comes with the sample [2] detects a
> DICE quote by "d8 3d" or "d2 84" and refuses any other outer tag, so
> it would not even take a quote with tag 55799 in front. The quoting
> extension document [3] only says "EAT encoded as a CWT" in Table 3.8.
> 
> So what does a DICE quote returned by GetQuote start with?
> 
> 1) tag 55799 and then the CWT, as you wrote
> 2) tag 61, as in the sample
> 3) tag 18 directly, without the optional CWT tag
> 
> Is the sample perhaps older than what you describe? And is the answer
> going to stay the same, or does it depend on who produces the quote?

Thanks for letting me know. I wasn't aware of that repo actually.
Please treat it as a POC thing and not a documentation of the quote
format. The "d9 d9 f7" (CBOR tag 55799) byte sequence is the current
plan for Intel's DICE-based quotes. The plan is to publish the official
format soon. The attestation folks just did a redesign to better align
with industry standards.

> 
> [1] https://github.com/google/go-tdx-guest/blob/e38a164ba10ea0d4f8ec5411e121fca73c8c47e7/testing/testdata/quote_sample_dice.dat
> [2] https://github.com/google/go-tdx-guest/blob/e38a164ba10ea0d4f8ec5411e121fca73c8c47e7/abi/dice.go#L175
> [3] https://cdrdv2-public.intel.com/874303/Intel-TDX-Module-Extension-for-Quoting-Service-874303-0001-26022026.pdf
> 
> [..]
> 
