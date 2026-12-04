Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796405528;
	b=XmBI2AW19mBaPrEe60XItltjOHTRqQmY0fI5LGUMLBS1BRyuAWgAVpEP7LBM43CdUtuE
	 3TmV7SEVQ32ZRTAzXKhoTuZYYh8lCbi5p3jj7WjFHSjNVxoB4RzFhIZFj6AAhuev7IENf
	 1n8ia1xJBFXXJutalWNHtn6tcwDeWO1/sEClfjG7a1gR2m6VmujdyUtvemheii7dBPHf0
	 PKOgOzNwiKWmVYw24Z0yrW8J3jec2ZAeSV7uXNwhc0Y5TCTq0v29TLd2KkFGOcvIeDnAi
	 U3BgFnuao2RB3rUo7BAFKuEUcOMz89Wpda1nvxrVpAF+9wTeNZfpyr5ebvBFV4eL4EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405528;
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
	bh=ERC35eQ+4uRE3K9oLi43sw7veWR2ARcphPQf9e12sNA=;
	b=ivhCeNv1Tbc1PwIbz3HmmkB6Ov/DOE+T7+xWnTIoU+BSx33w1E8Xl0rz4iAckv7iVLI4
	 0r2fLBrg9G8dx4lrHWERBDQAokr8z07pHsdZVUdhPuGU1/POeXWw4UJTNUDqPo3n6AJNh
	 ihXz+BoHwOiMT4aNDNCazCcQZfPSBqqoo7Fi1DeKDnuDimi+j98Z7XHXWdlLFEIzwZJg9
	 1TEFDm8/pR20Gvx/bcmO4AM0Rt+UF2o1nuBQl0y+oFwnWBauW5/ce4zmLNVTQaXNoWfYs
	 07GDuVOJzPJe3sS8M1+bJcByak/opFAU7dj7hXIFZpSYum7dXxQVNzixi+gxMT5iaTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G4zpBdBo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333A9606A322;
	Fri,  4 Dec 2026 17:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 333A9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G4zpBdBo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796405528; x=1827941528;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=ERC35eQ+4uRE3K9oLi43sw7veWR2ARcphPQf9e12sNA=;
  b=G4zpBdBoK5HDfRA64FrJ+r4+0960zIEwjiqDWFBaX1F+e9vzMuDbhuF2
   DVgCVjeJHRezNtr6kV5k5UocPjQ1RliZO9+yF3idrfMQdfhZxLTE7Msx6
   dgPIjGnXz+ZnRjNtz241uXNd1VDX32SKgoZkO7CCHRE/blwLis8Z73mWa
   vMtGtBEbaBTb3BZHOBasSSTLzPAPk97B2ewZXWzzWT5j0i+O3L4r1vPEI
   i6lD9gviJfOceGR28aG7zVUF+mtw2kNmwej2oCQtOVIVock3vxkTaQmQ6
   4J5FETnDh60hT/2tNx0Ebyv+x/6///Dt9m2R8ArrFRBEdoIBBdVu7Qt7X
   A==;
X-CSE-ConnectionGUID: tgH40uXXTzWtgMwQSthY1w==
X-CSE-MsgGUID: 9xVx/0WmS1C2pyLSd1+jHg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5368225"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5368225"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:32:07 -0800
X-CSE-ConnectionGUID: aD/eOfzFQdqE2HhY3Cr5Zg==
X-CSE-MsgGUID: Z6S/RgzFRKyIn68SGr4ZRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13927966"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:32:07 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 09:32:06 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 09:32:06 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.31) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 09:32:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ug8uBQnFrc9uYApQexj5KvNxzfETl9914rx0zgTTiJX3W/oT9P56kgA8Y1skXiqStGS9mIv8gjxXVgQNV5FK73YjomqpM4ZTTgq0mCTUjnhPlwsjLiPwnPhVCqjqK1AsVoKUEOAxNI07vqVptzEj6ZHnIXexe55wYwLgi51NvIiJxvaPwxqiTSfDC5VvByBMtZHdezovaZwr1GO9tWZUh+9poGKSEE/x75wBBf8DVJ0xMtRcv5i+2L9qZy0QSRnL34OyejCtaGOoh7W7FDYL+13CYJCxfIXjPkU+sePdbKFOd3rMSBaHZyBqavSzl/YKTGNkn5oakGrfbvYLcCJlVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ERC35eQ+4uRE3K9oLi43sw7veWR2ARcphPQf9e12sNA=;
 b=mC4aXcmEkNC5okwjZ7CFTd33vgYjLSVXXATi9hCCMG9F1uXZbKMYqzwbo6dk1mDeMET+XCHE3E8KZFBUrAN0w9f/uotPPTfw18b0n7CDfh46qWZUKdLzqWT0JPEWoKowimr8+IW9WZNlLq9kOeH6A/Vs4yyk7jefMuV3DT9ZqN8XoJAFacmD4hyKecsk0pd4a69ov0wfZhnip0UjaCgs/hp3oTMcVN0RFvK0EVx5vYXWAEozOrn/NhlHa2TFoqObZcZ9qoP9uYNXQOPm1dVUwv4GfyYf4y4peLfeTmLGLa59hmKauN34hoNY369LF0e1EAUpjesk2rnQOS8gnequlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 (2603:10b6:610:34a::8) by PH7PR11MB6449.namprd11.prod.outlook.com
 (2603:10b6:510:1f7::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 17:31:54 +0000
Received: from CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd]) by CH3PR11MB435924.namprd11.prod.outlook.com
 ([fe80::1696:c90e:60af:a0cd%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 17:31:54 +0000
Date: Fri, 4 Dec 2026 09:31:46 -0800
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
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <axL5AoaIN8KYeaT8@intel.com>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
 <axKOsolwxcVp0oxE@FV6GYCPJ69>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axKOsolwxcVp0oxE@FV6GYCPJ69>
X-ClientProxiedBy: SJ0PR05CA0207.namprd05.prod.outlook.com
 (2603:10b6:a03:330::32) To CH3PR11MB435924.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR11MB435924:EE_|PH7PR11MB6449:EE_
X-MS-Office365-Filtering-Correlation-Id: 57140192-810e-4c26-9a5f-08df522c7d03
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|4143699003|11063799006|22082099003|18002099003|261026140227099003|56012099006|261022105027099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: fgivRN/9FvzzG3FFutwqEhFYhxvgWUX2wtphM36pw6UcAC2HBrzkZLbCK+droEThPM7qlukM1ddlXSqPN7cjB3wMsOHPAUrxnc8zqIMnleDDy/KTvs/g0v32rrZcVOAg4hS0Dj/g2Ht21kmbokTZM5LwAXcCswbYmXP3zt4ioMix0Gey4XrBGRuOtu8AS4CC2+N+vYQcLiMYmGIAsxXsE/gXn0WtUr2Ucw3FkrQZ628lXrQCmfoufSIo+c28v6ygSZ8oYrBzVahUDdLAcd1lkVyjeM95nv9peEDhcyvIVTSVlSeQ1CKl99t+HqIM4Li2dVjkpp/fB0ScZmLaBgR6qwOr5pNrumO/CmePdk7rinbw3yy7xs+KGjmdQV2z+8cHPsPg5V+kugBZjm8LmciRjHkEmDb28ngeocZuwUntEn75Y/OgBUfmTOEycbYqybL5o/p30kDBCH4BMe55yZJVJvQclcz+bX8LcmAsvrLpa5xIYLYYzaYJ83M1bdOP3yetS+C5bIeWvNNp0DOX2WWIZEjntn9g5Mfk5L6OEx68C+oi5amHN0Y7xn96odnkrr2L1mMuYEX9vdehtUQdUfRSF/RgzL4BEW2KQpQNaWTd3CtZjfN1f9BhoPSsT6oXw2kK4vEk6vkC/AMqFSrUk5IJiCm51PkO3I2JOL/9H966tzk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB435924.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(4143699003)(11063799006)(22082099003)(18002099003)(261026140227099003)(56012099006)(261022105027099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vbeXsdHumHLaCWo+XplYTi1z6sLmyOp3dM2sH/FKtllp1qHi4X7VnEYbdenI?=
 =?us-ascii?Q?mlqahyuHFxqkgpiWIDV48wu1V+txMXH1eiMO4tyPJ2+k6dwQeXD/vJqoX+Q/?=
 =?us-ascii?Q?B5z/Q3jUxWnSbrx5C5p06GzB3uhbkQEFr4SSg2w5KjKKKgpQJe3UK9YdIBxC?=
 =?us-ascii?Q?jl/T5QgHSVjxOtI8uPK1y/NJlYmZ9wa5cFoMvrNoATM49buIuLLOnA2KVuYN?=
 =?us-ascii?Q?/SpOtuEGCXPfs2dLNJNsSu35LBKs6dpHh2HR1ihVXGvWBHGSAGo3hxbcRNbt?=
 =?us-ascii?Q?MehuO7kmKlYGntlWBhfldeAK1rZR1ljqSlD45En94eScD7R6ZcBqAaStqUZH?=
 =?us-ascii?Q?4o7GQljkMxv46uSyJq1RtRZe8LGTzqpLU/ZxuJpe8DPqPPPzhSoLzemOa0ag?=
 =?us-ascii?Q?n5xBYTLwSE/SnAYGvEZQ0fDl+22JdU0IxWCrXwVQa35sQMn0etKBggg5XXCm?=
 =?us-ascii?Q?o4n3fh4T7UqvF7fwau/EpLid3zG/O6yoduTBTl5XccNru5Gt7ekX7pjusvIY?=
 =?us-ascii?Q?qe6ihBjTUQ5Ys9fV5F2QzY27mXBcMX59JFvMnkNoutuMD7nIfYVEJaWoGSMz?=
 =?us-ascii?Q?SDNwQ78SWetyjVByUpWZXzzjheoZe5bR2C0KFwo66ZiHYj7gWpDmGu73SVGr?=
 =?us-ascii?Q?j8G1lnfMLFFvVdxh/JMe3lvw8vUZ/H/PgpkdLgz/Na5Nv6t7ldaBz9pqxObt?=
 =?us-ascii?Q?budNEsdoKqLiGeS5JBs0mQy9oKXr0qAjiOz/bMQlVFqJPnBP87xbI4YPSwes?=
 =?us-ascii?Q?fEJ+pN7nvaEdruYaPMpGUpHarrvxM2sv5uTlIIj6JFY6ejCKV07c6GBuhi5r?=
 =?us-ascii?Q?g81s2UdfMQkYViups9pk+7/sU5diAqEw+oUWdcWrS+cpsUfCW4LuwP94uSDG?=
 =?us-ascii?Q?1vsYRBnwruVOaEUO6U1VdhFAHB3shhMIKPei7TPipOayUXAvVz5lE5Y5LUlG?=
 =?us-ascii?Q?INqqr4ZB9rRYqRfkk23N3JDrcGwsQ605t30RBzfYooqVkex41RiCQRMjHJKx?=
 =?us-ascii?Q?CqO0TzgjjcEvoEt0YmA1tb98jr+b8RQc1Ly0I0Tk50DgaqS50cOz9ramczO+?=
 =?us-ascii?Q?4bVWJHOca7UO7WZAMU+mYHiXN0GMdztpfDVLsFRXOLhNytuV3fXmMkcfTF7R?=
 =?us-ascii?Q?r56fOdN88QyKVrU1qAHXqtEeBLbR51vo1+HODe/Eg/nIdUw1WiIEHSlF3iOF?=
 =?us-ascii?Q?ljDv7PTOLSRZ9YN+nJYX0f/0xULUmnk3mV4fPgb1MJk811maEYOzbVO9GIBh?=
 =?us-ascii?Q?mYWBHhVioQXrUxpgJVI20vxLJH9+zOzQtE5yRdoJVq7BDNs+Rb1KDRfvbwM+?=
 =?us-ascii?Q?EVXimlb4fZlStbOmCNL6sNf/6Fl6a+wSD1cLtg2jrLpV7pJPYlTWxpotaioG?=
 =?us-ascii?Q?0P07P/zTSVbSzZNkUEdqevlHBMSO+iIKkOIufvtcTbx4s9C17R1CEIYXjpG2?=
 =?us-ascii?Q?aSF8ZyOg+rrZ4LDAYpdlCdG9Qt1R6cj5IfWZLT971FqKjtpJ2Pm4xVfc0IfR?=
 =?us-ascii?Q?a34bs3cemDch5ZSKf7rlouekOg6xOxXppcqbuUd0dvN2hLZLgdczcax+GEW+?=
 =?us-ascii?Q?quE8gd8fuMKU7pah/JV/ZCOLrMKItkAkcRfxRiagSh0tMOXDdgbkLDBul031?=
 =?us-ascii?Q?/ZW5zLvGHqmNQA3xPqeurSY4VmSDiza0WlmHNTHJE6QzQIkEsOW1OK7laVF+?=
 =?us-ascii?Q?7kY/GA09UcBfyOu2orRILmLPxDUyTv2eup9Ajq6F6b/apoNSD/3a8hHm/+jV?=
 =?us-ascii?Q?VCW8uL3NKw=3D=3D?=
X-Exchange-RoutingPolicyChecked: Kzkd2VaxtTsa2GA2jWxvhGhndfsWme7C1SK8S7S2ttB+fv2zc5lG1i5zDaYiL2+EFwAXGFJLG0iM8tib0ilXauV7uW7XArf59SaVnMDLjCvw7oqNhXhO7gAPXGyDukGUKTtkVtfUlRuZWeyUvh+4dTq9lp9Ec12fwPXk54f70UgPTm/zagvNvGnU3lQZr9GoAgAiYX9FcYefsxmZovsFJfDPT5mNil92VDAJVsZ5NosV4Nr5XK0bU3Jw6g0PmJFfu/yUDS/DYTWrSJ91+uoxHRX8vWBxDB8k9pqShN9WPopIhkgynUN7jVs+egDQ0F72bHQaeIzru50lCR2ANVwScw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 57140192-810e-4c26-9a5f-08df522c7d03
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB435924.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 17:31:54.0735
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nuW8ijv0k+Nw+Q0Qgi72S5Iw+D0J2BphCJI9kVnsx3IYm4Q1t4j8DpqysEagPMs9VDfJD4DG3uah/jO30kte0g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6449
X-OriginatorOrg: intel.com

On Fri, Dec 04, 2026 at 11:00:51AM +0100, Jiri Pirko wrote:
> Wed, Dec 02, 2026 at 03:01:58PM +0100, jiri@resnulli.us wrote:
> >Mon, Nov 30, 2026 at 09:25:39PM +0100, jgg@nvidia.com wrote:
> >>On Fri, Nov 27, 2026 at 01:54:49PM +0100, Jiri Pirko wrote:
> 
> [..]
> 
> >>> >The comment should be improved to define what consitutes a 'format'. I
> >>> >was advocating that the format should define enough to check the
> >>> >signature and the challenge universally.
> >>> >
> >>> >Like Peter described the new TDX evidence as "tdx-quote-eat-cwt-1.0".
> >>> >
> >>> >Poking at the IETF RFCs with AI a bit I think it should be described
> >>> >as "CWT EAT" in this language. The EAT RFC defines the location of the
> >>> >challenge and uses the CWT packaging which defines how the signature
> >>> >is placed.
> >>> >
> >>> >I think ARM uses this format too, IDK what AMD uses.
> >>> >
> >>> >The EAT itself should have information inside that describes the
> >>> >"tdx-quote-1.0" idea, so we don't need it externally.
> >>> 
> >>> Perhaps we need 2 attributes, "evidence-packaging" and
> >>> "evidence-format"? This is a bit unclear to me to be honest.
> >>
> >>I think for now we can just have the packaging, the "CWT EAT". It is
> >>supposed to be self describing so userspace should be able to
> >>understand what it is after looking inside it.
> >
> >Okay.
> 
> Actually, how do you know that quote-dice is "CWT EAT"? I wasn't able to
> find this anywhere. Could someone from Intel jump in and point me to
> where this is claimed? Peter?

Hi Jiri,

The public documentation is not out yet. Intel should publish something
in the near future. The DICE-based quotes will be in the CWT EAT format,
but I think the exact details are still in the works.

Thanks,
Peter

> 
