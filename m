Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152660;
	b=1o54s/eptVSDwjhjm97ZuoG+3L9jJvRM3gVVB4KKde0Waiw52IAh2vUzLF0LSLxuc1jx
	 nYe8OxNc1XLJE1oJ1ZEKhwJUocrSpFizwd2xHCAEKBFiwylzdxIKLd6cb9kgCCFerFXLL
	 3pPzbRqishmeveNCTk2sxEaRPY8QQBlILBiKgN+9fDXgHd1HZ7CXT35QyYsjmgsuW4uKz
	 B9qUWDL3gL83ivKNv/RRMXE7G5ph0Weqj+JZVszusHaAynWs+0VOQGGRm9XBttKPJYrx8
	 EfkTPD8m0H8Vucj0OLffLmmoD9E6BMpKVKbB8iqhJWn9ABlmo3NM/dnP8nbr77mc+Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152660;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:
	 X-Nvconfidentiality:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=MzMn/8CUF9vQcEdasuXg965+rIOmDreq50Ucq+ddqaM=;
	b=dicSyiG3aco9AhY+Htof0o2R92Cfocrjc2S0Z00PevWFQEHhwUgnq23S55ZU3Bddv/re
	 5UmM3+zfgjwkOXIJ/v1g/GSQ2dWoMF8s3vRPqX1y/r9oakoysYo00EBb5L4qhSQfmLHtj
	 3f8Dr1BA9k6KZYclwhq9xQ0OrRBs0t+EMLbEV6azn74Ea+E89qp+wolD2ikvt+ToGfeYJ
	 8BC2bQnLz/pw7WaVsHFtUHVgHBO5yCyd4znMaMUSU27vMfmaB1skSbXrIdZS0IO8Ni82G
	 3hCt5fMi5do8Crc3iKWg6xhDiEDKhHF2dFsVp06/JYPW+sUTlX7MTgDg+H8wV39BlEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="ZeDr/oyA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.19
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010019.outbound.protection.outlook.com [52.101.85.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E6EA606A31A;
	Tue,  1 Dec 2026 19:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E6EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZeDr/oyA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gpXirfY955IO2eMsA2AB9Av61sZp5SrbrT8ZmdfBxymxZAsbS7xTvI1DUBYC15pejSwR9Ag4OLyrDOSOTQGyb/6/uSb2n8qEzIdo9gihje+fb3bCcGWEJ3A4+HTWpbUjnB0UyaffUt6yORghcAMq4CM3Q2x7ZHGVRPGtZaKpN+ZUI0tYcOFUxjHX2AuOCgIu2JSW37EUXZdbfAW7CBtKITToH9FeoJsYs7pIGAIL1pER4CzXNsDhkd8y5cyA8y5Cb8qb3Qxh01C+KHROw7YGhstw6K9GwrjeWCa4kn2YUcxf/1t0RA4IDexlemgCHFvD+Wap1YmSEcsdYnh1STtB+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MzMn/8CUF9vQcEdasuXg965+rIOmDreq50Ucq+ddqaM=;
 b=BZADre1Ri/NBAIc+KZ+gTRMEwO2m55JuCwNXFKO9OL+Etgz8bUcc3I8hbKcKm5mWphirUo4DtmVAjOagr870lphVY+/LUUVIkA1OVDJYVLcjdX2pq1f5BgLeaUtGU0LAfJcjSLXPx45HPwyGmutF/ZuQkGcMEsB3i8hJKyYyB+Wgaqj1ftvT5YN0kyXgoEcjjr6OJzLqJM2RWYQ+3T2Vo64BI/pzXRgMgVBl/wHnLrF88hSXLiZ5BLdZTkQxZv7I7D7Y9UvvPn58akDfWmR8A5OVkG01md/+ov4E/Ev+2jtV3PZNQn7zq2+mq7MW0ZJ/3S30IKkTv5YGRgNkUQ6SEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MzMn/8CUF9vQcEdasuXg965+rIOmDreq50Ucq+ddqaM=;
 b=ZeDr/oyAzrNMOBIC7R/0YpVq86ylvLN4vCLHHdPBlOHrCFn6Q/8yujUIXX/hdxDXGQ0pI1lEg5fHhK/v4OmI3itPMiGDb5voOAEfavnEVipDnqemCGgN6qpPEWVAf48/SKaYw2wGOt+tI1z0kxuMalCp5K+nPqVpFzLwEI1nstSq0EDAJ5SwUkFRfZZzODBmAa8qNXyWEOqg2KBTJhUnwsAkqiPK9EY0F+uPWO4lwdcYqOMZ2aDUkJa7C3tf/lhXOuV5Xi5DBpvFp0Eb3bH74hjjqOdUU0CgNcjGFYMtzt3NonwAI21EqV6lvd52o2kjVIBEez1A3Omwo1SFbKKCVA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BY1PR12MB8447.namprd12.prod.outlook.com (2603:10b6:a03:525::13)
 by CH3PR12MB7740.namprd12.prod.outlook.com (2603:10b6:610:145::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 19:17:33 +0000
Received: from BY1PR12MB8447.namprd12.prod.outlook.com
 ([fe80::94e9:f081:2413:1038]) by BY1PR12MB8447.namprd12.prod.outlook.com
 ([fe80::94e9:f081:2413:1038%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 19:17:33 +0000
Message-ID: <1f9fd410-9126-4feb-8ea7-57e3c77d7ead@nvidia.com>
Date: Tue, 1 Dec 2026 11:17:30 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] hte, gpio: HTE timestamps in CLOCK_REALTIME on NVIDIA
 Tegra
To: Eli Gavril <eli.gavril@gmail.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>
Cc: Kent Gibson <warthog618@gmail.com>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, timestamp@lists.linux.dev,
 linux-gpio@vger.kernel.org, linux-tegra@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-api@vger.kernel.org
References: <20261130142435.1292201-1-eli.gavril@gmail.com>
Content-Language: en-US
X-Nvconfidentiality: public
From: Dipen Patel <dipenp@nvidia.com>
In-Reply-To: <20261130142435.1292201-1-eli.gavril@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0390.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1::35) To BY1PR12MB8447.namprd12.prod.outlook.com
 (2603:10b6:a03:525::13)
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
X-MS-TrafficTypeDiagnostic: BY1PR12MB8447:EE_|CH3PR12MB7740:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b7fddb3-b5ee-4815-8c32-08df4fdfc013
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|7416014|11063799006|261009221227099003|261009220027099003|261009223327099003|261009221727099003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261028144727099003|261026121527099003|261022105027099003|261021123027099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	ZVRL4k4yp5sAq5RkC8IBxs1LVDprC5YhZFGOIlbAiv4MbjCab0BBJ/Tba/QbBPqejDTNsc5GlItVLyO7FT/uftVcu/OOUYd+7EHj+ye78imTlRxifzk6NopwAuXQMUZoVuwVMQFV7CJZR9PZhKONvR6oJ5H4SCaKCllfRGfUK+88pFgJuC8HNSFHRF6R6AJoOcCKCg8c2IxQzIcrz9T0irHC5Z2EddboUO854OhDTw72PXR0c685vxW/eBuA1hA8uhwGwtIP2VBc1y+UP+JGb6wgIlyvq3ePt4Q7p/JPQKmDPlqlnd4Qxw9z3TlKMu9zUXvtC11L2/NBK3re0BtPbJRX94f9w+pLIQFAPZsv8cIi7fydxvyJiTBJ6jHXamTYQ4KPD3aRB5qk/+yUxYHylNvZVRRdUfTNCRRWdKa2QOuTvuzB4ojokWH2N2I8LuSgjS2lS3BeTF+dmU+ZsLE/SVdw/pASzNoFjLgiTjpGrY3+qxU441kOJRvPvgzCV4KJf92xzSCiqtGTiX0ApO3yfGr7eaB+VWhIEZ+pJs2tCxoNPc1ck/7Jta99c1S4LSL6FA6xJ2qhpO9gzksXn4mAV3yDpQKMTpWCFWqA++7nkXjzQV1jKoTL6ZRd6qiS0YdFQ9eI4J0NpXpfVvYI76nppancZjr3612b9rwhYKRQ59c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY1PR12MB8447.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(7416014)(11063799006)(261009221227099003)(261009220027099003)(261009223327099003)(261009221727099003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N3AvRlpFaXRpN2hiczlmd1FSV1FNQlJKR1o4bERTSTMyUHZEbC9zTmI0VkdO?=
 =?utf-8?B?aitWZHNNL1IyR2wydi9renNXYjM2OCtIY2FMYUN1NWVhTmlaK1hGVzljZDU4?=
 =?utf-8?B?N2lKZFJHenhUYjBxT2RFQ3lLbVdGK0gwaXJsdXdiYUJxK2hFSzlVWk1IczlL?=
 =?utf-8?B?ekZENHI0YWpmSUxEd3k1SkIydkYwd0tBTG5CcURMbFJ3KzdzMnQxOHFHaXhu?=
 =?utf-8?B?RG1MblBVV2ZDcTB6UXB4NWNwdnZadWZsUlRqODhSZmlxQUxtSE1yK1VkRXRC?=
 =?utf-8?B?bGFoY1NkNTBxdzhCOHJxNXFQMWRZZTBFanBmVjVTdVBQbEF3WXZkTGFod1FL?=
 =?utf-8?B?MWhsMkFkdG5LZDdsQVVhSWpUTkNDK0xDTUppRWVHNjVMVnk1U0VPaWR1eU9B?=
 =?utf-8?B?SEUyZ0tsQVNVV1NpcUVwczZGYW9URFU5Y1lQRzRSaU9PSHhqanM4Ty9pWEpv?=
 =?utf-8?B?Z1V4ODhERzY4OWVoTWVURGFibTFkNGtUWkN5bkN0RzU0d3JYdGlycCs5WXNw?=
 =?utf-8?B?LzlxYjBLeDRrbjNyVjExK3FaSDExR0lobnN6T25iaUNveHU0aFJLWHFTRmdv?=
 =?utf-8?B?bnllUjRBMEZMWG53OVg2N0ZIckVRdEs5VFZqTmhHU3FWa3pyMnE4ZldNbncz?=
 =?utf-8?B?V0ZkK2VqejY2bEpxR1RjdXhJUWdEaCtWR0JJaGRYZk5tQi9WMFJwUU04ZlYz?=
 =?utf-8?B?dFcrRXZMajNyR3FrajJQK0RBczVJSkU3cUhXYVBITFhNOUVRNndWNGczei9S?=
 =?utf-8?B?WjBDMTdjZXVBdnBoUGYwSlpELzZMcStFMjlCNWhxUENPUnl0RElGZktlcWxn?=
 =?utf-8?B?YjBVOVQ1bzlLKzFKeVliZDl3ZmFMOUNVSVFmbWt4TnZ2QkJRbTF4Z1AvSTA5?=
 =?utf-8?B?VTh3ZzBJSWpBRzZTT0tqcHdTcHhrMGxNbFl5ZCtwSC82MFd3bVA2eGVUOEI5?=
 =?utf-8?B?MldsOVBWOHMweGMzQW81VG84RlFWaGF4QnNqV0szK2t2U0hFcGk3RTB5dHRB?=
 =?utf-8?B?dWlCdDl1ejRYQUNrcHdFc09ZbThkd2FZU3daOW96dTR5dEo2SVk3T2tJNXl0?=
 =?utf-8?B?U1BjWDVLZ25XWWlmWS8wdlovQ3pTUXIzNzRaUndpTWpSckxmREowTVlDZmZ3?=
 =?utf-8?B?K1lhY1hLajVia012MWZqQjVUOWZjem1panQwWlh4QmxUTTlXR3VUTGdMMWN6?=
 =?utf-8?B?bTl5RVJUZGppTndDWm1taDRUWGZiWk9zdWZ6TDRrblNrbHJCdkhFV2xiVG5T?=
 =?utf-8?B?UExUamQrMVA4anlXaERadUlhU1B5RUUvd1MxZ2l3UTFUQzQyaHh5L2t2Z3Fi?=
 =?utf-8?B?OWlYWHZkTHFHRnVScjFjd2lzVUVNSkI4NkpNTHBuT1JmUkl3RCtGUVA3SmhO?=
 =?utf-8?B?WFFaT2s1a3I5TTRGaHdMdnQ1Z3VoMG5nSk5wZ2l3d05xZVE5T0VZV0JVaStk?=
 =?utf-8?B?cHJIeTN1bGxGeVhoY2x6Mk95V2p5NnMxOE1iYmtpSW1uSVhpekprcm10d0ps?=
 =?utf-8?B?QUhKclhBUGs4eFdOMUwrRkluQ25ZamFZdUlzejFZSkQ1aXhpUGVZSDFrT2dJ?=
 =?utf-8?B?bjZyT0dDMXAwWXdaL3pMdTRtbmFTKzJ3WVlGTngvQk1RbUpGQ0ZuNG8xMFJJ?=
 =?utf-8?B?RTNKWmpZbm5YOWpYUHJxdEVUVVJwT2QrWEVzd1J1cS9XbjNTdWIxVHV6SEVl?=
 =?utf-8?B?ZmsrTzB4UGtQTHhUeFpxMTJUTlJPMEFlT2c1SU1ubDhrZGVqTlVNbWpyamxy?=
 =?utf-8?B?amFuZmpLMUMyeGtWemU3dDdKRjExWVdwSHZVbm1qcitlaG05MXdSa1VFOUZq?=
 =?utf-8?B?ZFBUNmRLRXl1ajZRdlhocHVjNnZjSjRxTENvWTgxNEl5UzFtbXNWT2hLVkEv?=
 =?utf-8?B?Z0swZFlVWDdFT2tPRXFiN2t5MUNTemM5aEVCQytkNHdNZ2ZIZVRCN3gxYWsy?=
 =?utf-8?B?R0swQ3hDbnJxU2M1N1lySE1yYTlqMFZ2a2JmMWFpMm53aCtMNndJNi9UazhS?=
 =?utf-8?B?ZDgzd2FCL1YwNEh4b3N3K1JjQkE3OEhpdFl0WlZGRCtkWFcxeHFlMTNsUG51?=
 =?utf-8?B?ejF0d0l2U3EzOS9URWZ1NE02ZlNZaVJ1SDQ2ZG5EazNZTUlBS1BaR3VvK2tU?=
 =?utf-8?B?N0hyKy83S2ZZNkxBNkVWSkQ0aWJ1T0ZCUmYzcWM3UkZ6Q2JlbHhkRFVHWU5R?=
 =?utf-8?B?SnowSVByeVVMeVZQM2tFYnRhUVl1MDBud0UySldYbVFrUGEyQWwvRlNpajN6?=
 =?utf-8?B?U3FuK2RiK2t5TlJWdXlIV3p1S3d5YjdQOXlwSXVGbWVVQ0JRcTZrZkdxYnk0?=
 =?utf-8?B?VnNEZ1NnWG1scUVMRTRWWjhjcUoxYmYxK0VMLzNUODFOWk00MnpRdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b7fddb3-b5ee-4815-8c32-08df4fdfc013
X-MS-Exchange-CrossTenant-AuthSource: BY1PR12MB8447.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:17:33.0080
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NOgWYlcbt7pIYlNmNf1vP+5OVUBfwgHiN5J72nqYY9/LP+fn09yk5rasTVl36ZvRCXHXm2NoHqnwki4JXPjDWg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7740

On 11/30/26 6:24 AM, Eli Gavril wrote:
> HTE supports the NVIDIA Tegra Generic Timestamping Engine (GTE), but
> only in the GTE's own counter time, not in CLOCK_REALTIME, so it cannot
> be used as is to timestamp a GNSS PPS. NVIDIA instead uses its
> out-of-tree nvpps driver [1], which reads the GTE through HTE but
> reports through its own character device rather than the GPIO API. This
> series adds CLOCK_REALTIME timestamps to HTE and the GPIO API.
> 
> Patch 1 adds a CLOCK_REALTIME-correlated time to struct hte_ts_data,
> patch 2 fills it in the Tegra194 GTE driver, and patch 3 returns it when
> user space requests HTE and REALTIME together, which is rejected today.
> If a separate flag is preferred over combining the two, I can change it.
> 
> Tested on a Jetson Orin NX with a 1 Hz PPS for one hour, on 6.18 with
> this series and eba302268a01 ("timekeeping: Provide
> ktime_get_snapshot_id()"): no pulse was missed, and consecutive
> intervals differed by at most one 32 ns GTE tick in 91% of cases and by
> at most 96 ns overall. HTE alone, REALTIME alone and no clock flag
> behave as before, both there and with gpio-sim in QEMU.
> 
> The series was developed with an LLM coding assistant (Claude Code,
> model Claude Opus 5.5), which drafted the code and messages; I reviewed
> and tested all of it.
> 
> [1] https://gitlab.com/nvidia/nv-tegra/linux-nv-oot/-/tree/jetson_39.2.2_GA/drivers/nvpps
> 
> Eli Gavril (3):
>   hte: add CLOCK_REALTIME-correlated timestamp to hte_ts_data
>   hte: tegra194: correlate captured timestamps to CLOCK_REALTIME
>   gpiolib: cdev: report HTE timestamps in the CLOCK_REALTIME domain
> 
>  .../gpio/gpio-v2-get-line-ioctl.rst           |  3 ++-
>  drivers/gpio/gpiolib-cdev.c                   | 21 ++++++++-----------
>  drivers/hte/hte-tegra194.c                    | 12 ++++++++++-
>  include/linux/hte.h                           |  3 +++
>  include/uapi/linux/gpio.h                     |  4 +++-
>  5 files changed, 28 insertions(+), 15 deletions(-)
> 
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

I wanted to check how inter-dependencies work? I mean, for example nvpps locks
the ptp with tsc. The clock_realtime itself periodically disciplined with
ntp/ptp in which case it can drift either directions. Overall, I like the
extension and will review closely by end of the week.

Best Regards,
Dipen Patel
