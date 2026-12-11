Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024865;
	b=T/U1Xl7IzfYbJeWCJJDkVg+GelpbOlhcff0HRQcHVjYuMXAr8UTe9a+55JCdS8TTJsAp
	 kHo0mNG1slXaKzdODCNoY/iAWKGxLSZ7F6u9s8LkywSMCxvF3Jx3SM3rMcldSbbcbe+wU
	 KOkDUuKkiRAU0SNrqFUBxtTFDwvU5ItQZCUKvkv/aG4giULkr8eKDSk2yiG/Pia6Zq72+
	 YeD6jBlJNRQBtpNacAY9/epx1QWoAV6vvxvE9A4Ib7nuyfOzbRotqewqGhBZ7i1qIvVyS
	 0pDeV5JVF2sVnOJCCu1O3TFSNY9TT/BJQ5WOQb+EIcCBojD7M26uszphVNszWNOcWkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024865;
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
	bh=IQvUiXV1Hq4CezcJdEY54UxkIKLn9f7sWiL23qYsUY0=;
	b=4ZQdWGI031+ddyEOhxmQvWSMglPjXBXCjB6furCvB1u30xb4CF1eXL/4U1lJiBjc346J
	 F6bIt48HoE/pCtRQ2OQyaqXzc1p4qRRFK3NYwmPrK120I6sH70zZOkx1wFdTwNJCyW7Kc
	 bbPmD1JjLv+o2s0hsFp3JMbw+tDtR26zuvCxJg+kMo8v6baf+aTsDlOZ4qbinnsmWllVH
	 ryvFGp0bYxa5SeqbXZmAn57RZCPZg9UbsrkQBc0WDApVjdHtH1zEwKC66FGExDiHUgI5p
	 uHxYJ9OtdzMR2TDCbsjDHe17yTD4uaT4OD9EtOY1NslKYOYLLhI+zI1fMMjRS8LP55Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="JzFkDU/E";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D37CE606A31A;
	Fri, 11 Dec 2026 21:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D37CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JzFkDU/E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797024866; x=1828560866;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=HO7R2p52jXT/0Ec/sVFPKtPxp3lNqTkc9G2dzobRJ+0=;
  b=JzFkDU/Ei5udq/iKfjBNVcalkoZ0Zs0jen0O5/L0FXj6UXDzFQ4mQhX5
   v600Aktgy4lRnrwbl3NqnJiOrnuvCAhO17+kjWtYnV5CycZUVhg7em1+6
   1uuY8GvDuRQ6ML/BnD8V/587h95hDsksHvYVwBEbUCwOeNmg6JxSHJagj
   2KPAs3lnKED6qURZx8cXWXI9e4664/PBNfXG2cuTcgYSc9VjXe5ecUwOy
   YQHcRkq/kx3USd5ZBfK0TaNcWBGnp15gSX3uT5zrqlwRmmbYhbXWYKjnT
   S6T7Tkzkah9DTA3fId9E8raTtkL7WJ0zlWhu4uk9Ps7LPvfTNE3+l2BFp
   g==;
X-CSE-ConnectionGUID: aj/0bNslTB6CxHnnGa8olA==
X-CSE-MsgGUID: RLWq5IKHQL6vBw5nvkOxqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="461465"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="461465"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:34:25 -0800
X-CSE-ConnectionGUID: tl5uMXO+TH29Be0rD6OuIQ==
X-CSE-MsgGUID: 8wi+TnPUToST+3FX31ELOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16034131"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:34:24 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:34:22 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 13:34:22 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.19) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:34:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WGkrchOydkr9ie5RMe3WKbI0jn0QsUdPWfktUg/PDDrEo1k5boHtLRwIZqbnBxFwJWLUzrRa+JAfbsxWGpJJO4dH05v0neNXOWVAMl0UXBmBG+p32Xug1ePdHG05PKwI9d9QKuz0SgD29G0ta5cHBvUnv6k+ATrCn4/whfsVJHKxsCFJYKCd8sYIILZSlViXJ5xZQuLA/n1ww2iwLznjtMwg6bdaRXHy+SNZcxfOHaP4bgxpI9Zce+gOSBdJIYQ2Tm+Qao/r8xoXmurwY0yWSUdWi97lNxkBSmz7XNLZ1pR/8CYTdFt1rj5jel7C9g2XXr8Hss2+rZXlnFrIscpydA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IQvUiXV1Hq4CezcJdEY54UxkIKLn9f7sWiL23qYsUY0=;
 b=TEUlv8vmn8RbFyZFXSYnA+7u3+YGJP3MtlLvELLfe2gPZ8xNy7ScWop0rFlPqE2IPcELCrS34mBZuZ5hHbmydyRZ1hRZCsPVGpbto/8R12FQvnd4VqG3440wv21D61erNX1H/3EWgP0fFvCj84K98MZpE3karZi5VYczFECgky0uj+dxHYDjGimF0/gbWOSyQMqbumjRbmEGwNDrQRu5y7TM9ULJudmfjrdtKPy2bNqoTJkJ6hME/8dx9syhJwv1TlFeHqrjhiHH/IK8daJZYCJbmwrBcaJZsrEDk1kcalFLT+Ic6eK8OFzshcv88J/dJtlJMP+ueVWR9HHCF7XI0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by LV4PR11MB9514.namprd11.prod.outlook.com
 (2603:10b6:408:2e0::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 21:34:19 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%5]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 21:34:19 +0000
Date: Fri, 11 Dec 2026 13:34:09 -0800
From: Peter Fang <peter.fang@intel.com>
To: Jiri Pirko <jiri@resnulli.us>
CC: Jason Gunthorpe <jgg@nvidia.com>, <linux-coco@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <linux-api@vger.kernel.org>,
	<x86@kernel.org>, <kvm@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<david.quigley@intel.com>, <lukas@wunner.de>, <ksinyuk@kernel.org>,
	<rodrigo.vivi@intel.com>, <cedric.xing@intel.com>, <sameo@meta.com>,
	<drdeeglaze@gmail.com>, <James.Bottomley@hansenpartnership.com>,
	<aik@amd.com>, <jpiotrowski@nvidia.com>, <qinkun@google.com>,
	<pgonda@google.com>, <jic23@kernel.org>, <alistair.francis@wdc.com>,
	<ankita@nvidia.com>, <suzuki.poulose@arm.com>, <kas@kernel.org>,
	<rick.p.edgecombe@intel.com>, <elena.reshetova@intel.com>,
	<dave.hansen@linux.intel.com>, <sathyanarayanan.kuppuswamy@linux.intel.com>,
	<jarkko@kernel.org>, <zohar@linux.ibm.com>, <yeoreum.yun@arm.com>,
	<aneesh.kumar@kernel.org>, <dave.jiang@intel.com>, <nik.borisov@suse.com>,
	<sergii.dmytruk@3mdeb.com>
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axxsURu5RY-REPQq@intel.com>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261208201716.GA1125654@nvidia.com>
 <axkkAlhECrhp6HBX@FV6GYCPJ69>
 <20261209133339.GL139675@nvidia.com>
 <axlq9OdfXKPDN9LI@FV6GYCPJ69>
 <20261209151122.GS139675@nvidia.com>
 <axpjlc3AUmhgc-Ld@FV6GYCPJ69>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axpjlc3AUmhgc-Ld@FV6GYCPJ69>
X-ClientProxiedBy: SJ0PR03CA0088.namprd03.prod.outlook.com
 (2603:10b6:a03:331::33) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|LV4PR11MB9514:EE_
X-MS-Office365-Filtering-Correlation-Id: c4cc3124-5b1a-4f2d-af05-08df57ce8373
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|7416014|376014|366016|1800799024|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261021121427099003|10067099003|261026121527099003|261021135927099003|261028144727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: EsivxMY97ycDimLoTuZwGlxBe9zFncDnyNJ2m7Qu2MwjrFglSgfGHmLzgGF7qddvSfX897PH/3735xiDO8tLrpyx8oDJ9ET37CYLZ7fKwMi0D1tgc64cnJF5rutNAk0xR+vZaElOqzw9Q6m1OylwmhWR+aN+bK3NMcGHyd4ZAaZ77LJgl4CD6ERgx32N8LCCnxH4j4OlshPGisffetkyEfmBfy3NwwUwdEzP0qLqLiRW5sEjQka4UrCY2uxxwkl+XBHD55tqwTwwTH7HiHKA6ZXEazcjdAwOL9+SWasNHtX+dTNFADh/CiK1PC84CtdwcRRW5Oq99cdBOcc2DL9BndkITLLTKwn56m7SEZ3qS/GV87VekOSk58Il4qMhBfF1jMa/LCmaaOrl1VoPMP16djgyEgWZbLHqnpRZF/BAd2O7KseEHG0hj8Kh13jqyjqMwMNRlmx1jJaqguT56GYig67bc8G1GjAyD+9dsCOkZupkdc5nEzjhPmPSe9UzNPTVa8pRjJFj80gci4ysqpTiEEizF7nOrdc5XLWJXuFdNTNMzDmELI2fvBXwf6n+Pfog3Lp8NbG5M0PmwqPI1awlP+KQrRw95PpT8xFkdF/kVCOQxFghFbUPAZJ6T4MAKQ87
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021121427099003)(10067099003)(261026121527099003)(261021135927099003)(261028144727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fU0MNopybo3xKIVobT0TmkjOHRTP1yF/9iOtcvjftUT9SLUCQfZl4Mi9Ldxv?=
 =?us-ascii?Q?/bfhv1qyArikQ+0lfKn82CleGTwPmvlltI78C3hd07APtfUM0HbyqdjxbsA9?=
 =?us-ascii?Q?vXBfECfHjd9fGL2KXxu8F3YCA8EttjtRmGy6O2VyIKejk2RN4BZZKBoZHJNx?=
 =?us-ascii?Q?0l3jCR9sX26ZhKjssFJRQV7NAjDIVH8QdiefCFnFUr935OvRJAs3jHMSk/uv?=
 =?us-ascii?Q?NmmEat8vlP6CAy93DDRVhFCinsuo6qP55Px4fXtRfFOs7pBKxC54TC50Zzp2?=
 =?us-ascii?Q?uji7YErmd0S2WHZtApvFgdaJomhBhcQQrqo37imMdH6JM14iGrMivDahQUtA?=
 =?us-ascii?Q?bXTK3yXKiR1A61OBvhQI2By0BgMVHCBnU07ATfw9WPiSU48RFXqJCw6rRFhH?=
 =?us-ascii?Q?9D08sNbysVaa2VKM1vqSpdyCaOmMUeB8/OvrhR2AlJ57dxp7WDlgT/EPQX+7?=
 =?us-ascii?Q?TO7uDmiIkQgKAgI6OuC+STNdrGCpiCsB6TzdzVMY3xoAmfcUi4Bue+JrYIT9?=
 =?us-ascii?Q?YZoQPLRR0CO7tltBeoRkcZHSM3sMJPV8FzfCRit4C78Du/N51EGZhvd1K6eN?=
 =?us-ascii?Q?kWYKn0pwB4SIVokhITNu3lbdZSOJ2ttHJeRHo+Cd0Xjc8WIJWNphoTu/qxug?=
 =?us-ascii?Q?jdIAOnJE1lNjGm5KUIMNKCm+UuwEy2LwH2uBdw/6+OX2+mpOXeYDrM7VKWA0?=
 =?us-ascii?Q?PKJT8ByMaaoFcs8pi5SfF4ysQTERZeUX+wsVL4Av4vPsq9QjvSsYdBXlGiYC?=
 =?us-ascii?Q?OifVdwAh8Yv2BxqGl9+T89V7j8/05rS4BTqiMDijLItGftAarLWetWu/n6nS?=
 =?us-ascii?Q?Lbyosw3op0EVqcu3l4gCvb/ADhPqrfF61B0MimjmUUZ5N6+H2h9ey6fX7Y6S?=
 =?us-ascii?Q?2fPPcZRdNSfUQK/g7MXSICKEg9BHnXb2PGMlHMm2fUBma3+q1YTLdQJiwXc4?=
 =?us-ascii?Q?E+Tk3l0ZpzKpYT3BCdKrcwF3NNpy37Dbfnbl4hjPc8UGUwug+gJNSJYbND76?=
 =?us-ascii?Q?Wm8pNVY5jviLToU9WglXEC7/K0ksnEz4SybViozSr04SOrS54Wo4wVO5IwDS?=
 =?us-ascii?Q?HvOmrrS8Jr/pSIcTP9+Bu79MetHSvge5+CRx+kbv16s4fQiDcNupouIEe599?=
 =?us-ascii?Q?0DvJDudC/nHEyYxhgEPx6J5Dr8ZGe+VVjF3FN5g0YoDP3QhtVwj2IV9/er75?=
 =?us-ascii?Q?PisWPjrjwExoAM4mrSmwi9EjBfFp7eVNW8ruS3exp9NSTwl29ncgTdjaQn4R?=
 =?us-ascii?Q?q4PraF3NQ98O1KcYY5/tRabHPKeLNTZ3tmxnKpLG96YEuHrSItS2dng+rNaR?=
 =?us-ascii?Q?0VlanIDaRnc37Lbnp54gM7KjIeKhc5e4D5SBWDWNoCPS1Y9B5XH5GHiTM58o?=
 =?us-ascii?Q?bzVdvMhhjyo58KHS1FEH+lulTU3n6Y82SU1LzyRaG/scBLZpXOvxPk0aejah?=
 =?us-ascii?Q?yvwW43WAD1CIF+xQOHWXieJyosPW3pWxb8p0UnURE053smhpHWJ/DfOG0lff?=
 =?us-ascii?Q?O8/4JlHvBIo8sl9hICsdHKuUxh71CQV9XRMWWCHMlEAbkDrSmFnOQB5CMWyz?=
 =?us-ascii?Q?QlsBl36QeYSvq1+/EiRSdhE5n+0n34eO2ujfudkY0rF0aq7hhInF8hWbCCfp?=
 =?us-ascii?Q?mOyj77VyOIF3cBF+rub9QW0Gt2HvQPXUR/XJsi+imZKxJWaNVBq1jP4gVm56?=
 =?us-ascii?Q?SAIPgvihrkf3bg+/ag8gdNkcxCfz40JO6yFUjKi2DzgluYRylwFpfnpsyEgd?=
 =?us-ascii?Q?F2oeOelsCg=3D=3D?=
X-Exchange-RoutingPolicyChecked: Wkmd5BvapV2Kxutm8wUuLf3rhIDTMxYcz+tIi/py5mWbxA1GSBGenYssOgsapGGgqBrxTp6n3yCSzwZvQUFB5NUDdxTohz0X/QeXWTHiySox9ljXioTGGfZUhjcmBN0RqwYt3auoWBq/e1jDgKpn+IUwc66xeLZjAo/t++eao7HQP/zKPry1MiBpImugZdySRBXnLqZOCaKop5KnXwuP+NJQr16PqHn1JQ8UFoG9TStzjxav7o2ubwkfVG7PMd7bK/TnH4LKZChvewNFWtUIQZo8WpHwo4U2ECpDtCzgUdeyU1KIGqkTU5LqGbvH98ynTlRDdbjcLEgg0B+alOH0Qg==
X-MS-Exchange-CrossTenant-Network-Message-Id: c4cc3124-5b1a-4f2d-af05-08df57ce8373
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:34:19.2220
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m5kkHX9rScbq/uoy6npKf8BSY9NBv7RUQPyZtQNTOVSOoQn0C4qEwwnlh5td0C/M4eKCQLYWaNZ2l9gntXbyVA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV4PR11MB9514
X-OriginatorOrg: intel.com

On Thu, Dec 10, 2026 at 09:38:05AM +0100, Jiri Pirko wrote:

[ ... ]

> >> 
> >> Fair. I looked researched who reads these values today::
> >> 
> >> - Confidential Containers and Kata put the digest of their "initdata"
> >>   (agent policy and config) into MRCONFIGID, HOST_DATA or the RPV, and
> >>   the agent in the guest compares what it was handed against it.
> >> - Azure does the same with the container policy hash in HOST_DATA.
> >> 
> >> So on every platform it is one opaque value, 48, 32 or 64 bytes, in
> >> practice a digest of a document the host passes in.
> >> 
> >> The other two TDX values are different. All three are set by the VMM
> >> at launch, 48 bytes each, but I found no reader in the guest for
> >> MROWNER and MROWNERCONFIG. MROWNER is checked by verifiers from the
> >> quote, MROWNERCONFIG by nobody I could find. The same goes for SNP's
> >> ID block fields.
> >
> >Yeah, not sure about SNPs other stuff myself..
> >
> >> So I would do this:
> >> 
> >> - device-get of the base family gets
> >> 
> >>     # What the host set at launch, immutable since.
> >>     personalization?: binary(1..64)
> >> 
> >>   filled from MRCONFIGID here, HOST_DATA and the RPV in the other
> >>   providers.
> >
> >That seems a reasonable place to start.
> >> - ignore mrowner and mrownerconfig in TDX provider. A verifier has
> >>   them in the quote.
> >
> >It looks to me like the two owner IDs are also intended as
> >personalization information as well (and nobody used them). Why they
> >split them formally is mysterious.
> >
> >I think Intel should decide here if we concatinate all their values
> >into a giant field or we expose owner as say personalization_owner
> >with the two concatenated?
> >
> >Though given there doesn't seem to be use of it already maybe it was
> >just an idea that didn't work out and we can ignore it.
> >
> >We need to document the mappings for some of this stuff so admins can
> >figure out how to use it..
> 
> Peter, could you please provide feedback?

Hi Jiri & Jason,

It took me a minute to poke around and do a bit of archaeology on this.
These 3 fields came from some learning in the SGX era. Some SGX users
wanted separate identifiers for their environments. For example, in a
secure container type of use case, MRCONFIGID could identify the runtime
layer. MROWNERCONFIG would be for the workload running above the runtime
layer, and MROWNER for the owner of the environment. This was previously
discussed in a QEMU thread [1].

So in today's context, I think MRCONFIGID is a good starting point for
the common layer. I think not mixing all 3 of them would be better,
since they are intended to be used separately. Leaving MROWNERCONFIG and
MROWNER out for now sounds okay to me.

Thanks,
Peter

[1] https://lore.kernel.org/all/31d6dbc1-f453-4cef-ab08-4813f4e0ff92@intel.com/
