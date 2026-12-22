Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797914135;
	b=dfLyX4eo5/oMTCR5+4zpGdQooV19Yx6Rm1uu1QmSk3pDfb85fzvtGqy08AaPZUYZ8K00
	 gayxJPu1nMg56356WMegknEbYGeV0GXrWq4igFrjxh72LTmYm7g9TfhbthHX/gijFNaDo
	 oVm/J9wzEkhBTtllgEPRyvZlAAotfFTNQsEq5Dp6syTn/zDlDNyE35DnDzViHXxbcNlhB
	 ZsxGCSGvXunOb9ZLxy3usEzmziSSWwItI6Uf7niephFglLuMTJA24RfiL18KXGaVl3KPn
	 Z6vjWGfRmap3dK6AZ20IMAy+jpOphOd+lVzs8VBfn/OurjR+bPJbsxWyAu3v92jTBBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914135;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:To:Cc:References:Subject:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=MFXjn70dtynrUtL2PAdTz4v1QmuF84kcPU3KYMGCei4=;
	b=GvAXljUrmnBbOpIhmMhNXeitU/YMHx0KgFc6tY3LMPhzjKnhKp675KgFOUbUjO1dnVhn
	 dx1hKPDWN8EZRzeNkpDGvBQ1zJlfOhavfNY0CktkYkFgwVgSiYXY0vIGAUSj8ax/OJreb
	 FWWnXFf4OqVxw9NGXkFu10msFBPnlxmVY4FbLKV3Iksxig/eOgkonD9MY8GEX6+jNflFu
	 ADl1P+xhrKB47OAm5qs3QVdEU80zgmhymjm9551xSu8LFzvW6TsQvqYT51NaJDNrbGuUj
	 7t3VIttqVzu63eywMEociO66MY5v/CZlupE8UPFJ0Qez6QkdqlPtQ8LfzSnOyA0c+/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=HfInnJ1Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.58
Received: from SY2PR01CU004.outbound.protection.outlook.com (mail-australiaeastazolkn19011058.outbound.protection.outlook.com [52.103.72.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D37606A31A;
	Tue, 22 Dec 2026 04:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=HfInnJ1Y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZRnEZ5BsXb5BH8/pAaE1PUy0r0c5B+BPw21ZVClTmeIEMgYgdm6trYVs2hNXBS66+NLBGHaQ5BMJjuQQjDQpeCIZ5BAlb8MzZvXGc1NhN9Hvw2rvHWLhknbRko49g/q2GJcYD7mlYTiUNb2ffYCRGdr0hrC/j5IsJj+BmPfN9htMHLDbeQ/Ho7Lcr58l4kD9NkVo0JDrwDccuYujJ3D9F6Ai5btk4agftaJDAU/YfxPxZylWQCXku/1goeomYiyqFMH1At6rEQLVlJnVaquT7F8c/aPYe+vUe2l8ilmo7eTzDVod/XAIo0joFht4zcExIvIXBXZxaYcOHAvrwoNrsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MFXjn70dtynrUtL2PAdTz4v1QmuF84kcPU3KYMGCei4=;
 b=urR1t4yUpetzl5GCb3Z8rq7W+6KBdHXxHrwt62f4aGK2OLOd5+EhGtklGdSN62S7nfT8RFexom8iggkDLdxZKMMEYkaLRT2Itq/tDBX5Qqr7BsTTGvbjJ+FwD+QK89SV2+9Yn9h5KKRDtdajg8vz/GiE1HvRiTMN3n6dxvqEFmmEm9NEoDcPBZICABsGzqQ9VB/5i4zGA87peIuGTGU2XRslhquf+sCfTDYIZujwUVMUvaqxJM+x2MUqu5yO5PrX7EktDQIwtzXCf0xjV+5QWGTi0FXJsRsv/t2wG6tTrU8koZ6g2bcqukh4+bKBkhJw06doF3KzKgGJ8Akub/HRvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MFXjn70dtynrUtL2PAdTz4v1QmuF84kcPU3KYMGCei4=;
 b=HfInnJ1YrI08zirK6AG35AGgxJd5o82DT7S4DIcwuVCTLnTCAgxNqlDa/OGQpXvyVwHvphUU64StvbnrxbyXp49H2mh8f7fvvz8mF6mO/SCeQKTdhpej2qkTNVJ06eKUqQO52NEnuEqQrxBGQxz5BSSZsoKl6I5FLPl0WD1AiXds6g5gRaEC8T+B57arPZleCPfBM9gCflOAIPBeQIq6GFSJXnYGqK7B3knWqEyUIsTjixeIKHGl9TTaHfVv4oQRH5jR7CnKp6hnLXVI4iHPewt5Q7Lycg2HZi73jdjH2Jhyofbup39vNMDjGK4w3MWgdvj21slNkyr/RaAU9ptrvw==
Received: from SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:235::14)
 by SY7P300MB049345.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:375::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 04:35:27 +0000
Received: from SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM
 ([fe80::6687:6015:33c:1d3]) by SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM
 ([fe80::6687:6015:33c:1d3%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 04:35:27 +0000
Message-ID:
 <SY7P300MB019881A0702F3C98A2D86084C158A@SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM>
Date: Tue, 22 Dec 2026 15:35:24 +1100
User-Agent: Mozilla Thunderbird
To: m@maowtm.org
Cc: amir73il@gmail.com, brauner@kernel.org, gnoack3000@gmail.com,
 jack@suse.cz, jannh@google.com, kimjuhi96@gmail.com,
 linux-api@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-security-module@vger.kernel.org, maxime.belair@canonical.com,
 mic@digikod.net, penguin-kernel@I-love.SAKURA.ne.jp, song@kernel.org,
 stoianstelian33@gmail.com, utilityemal77@gmail.com
References: <20261221145202.843816-1-m@maowtm.org>
Subject: Re: [RFC PATCH v1 00/19] Landlock: mutable domains
Content-Language: en-GB
From: Heath Luke Sims <sims39@hotmail.com>
In-Reply-To: <20261221145202.843816-1-m@maowtm.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SY5P282CA0052.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:20a::11) To SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:235::14)
X-Microsoft-Original-Message-ID:
 <ead31cb6-0651-472c-b820-ea14ccbf4394@hotmail.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY7P300MB0198:EE_|SY7P300MB049345:EE_
X-MS-Office365-Filtering-Correlation-Id: d94451cb-6f35-4597-65ee-08df5fe500bb
X-MS-Exchange-SLBlob-MailProps:
	30ekHghIwFoGqEgxaY/OAvK55SjXyV7lRSpaMN5lpB5YMvH25ea8iWhaWmcR8/Uvu+C+tEQOvPED+VZ5DxVkQxN8zwhU6os7GaaSZxV0OCG7BPOYgRKcJ038T2UXDcgQRKChjLgXN8xGtklRBCqn/IazPSRh+QjHScDhA/3fYBlB1g5O6chWLd2nKk5daIPcam9XPyPyxkR4j5w4zivMEzVbhXHzPyt1QunlaNxqSXWv6EwvIX0d5OCWgERC0jUrVw/DrCqct9jK4Zx9bCDASFv/mao2BAX+TE5du5CADmAwZfUCVY/PN/kfX36IT7mvFsBSIgpUsPFepBt/QFF0pye63WCsbkCRYxKhj7NGTUwuz82bTqq78V1nre1tceek1Scf8YOQ5m7Xxw3bxy/rBOaree6sgb8Sc4qWejFkckRFRvAJX49qrXhv5/7GQgTg0s+4oTPfRe58DJkif8kp+i+nVAdovwao0SECKMeg4Bse1qQMLDAsXH0AkF9sLbkLCY0hoe2UMMplahOSHlgJnjLkX4oRedKhAi5s9r1t0uTJmkeS3Tfx6Mjs4paV5vh6VDnodB3J0oaKerlKgDtLYu1b9vXcoMpHVL1j/YxzaYaBb2tIPl2gz2yIc/VfNR0R/l/oyrYlauvN6aioYmGgfdfHqXy9TgyWNSYi3djPsBDgBzRf75NV4DeLspdewcN3NGvVOUd+ceUS0gWL1I02VcgWAi3Gdw/AFkvLdSgjNF+m3vIjgYj0qdlXbcTvxRa6
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|51005399006|19110799012|8060799015|41001999006|5072599009|23021999003|25010399006|55001999006|6090799003|37011999003|24021099003|15080799012|40105399003|440099028|26104999009|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?cG9EdzFaZ25CWGdjWnVESEhSa0RpV2lnK00zZ3A2VDBVcWRBdVlTaDFKTmdZ?=
 =?utf-8?B?Y2NBQW5mV2NvUHdlcFoycTNqUDJjdFMxeDVqQUZ2M253ajFqTTBORkY4VjhE?=
 =?utf-8?B?OGJ1c0I1cEsySGxma0Y3cXRnWi9ZNXZuVnpkbzVaZkUzWTVESjRSaDBYR0dN?=
 =?utf-8?B?dHdPZjBvUFpsMXYwT1J0THdydUdtOWUyemxZRm5peE5NT2JsNFZqODcvVGV0?=
 =?utf-8?B?YzZpNjhVakpyVlJhOVV0eTIxdzFsSTdkZHNCTXhncmNwNm9IenpqT2xacHNH?=
 =?utf-8?B?MkxkRVNidG9qMUtKMjZqWmR2Y1hNcDF0ajhFanM3VlB4bEl5bUVyOFJSdU1p?=
 =?utf-8?B?RWpMR0xBZ00xWkJSa05RMmV6dTNYRkpURVdNOWorUzkwY3hQSVBucDBEckt4?=
 =?utf-8?B?VE1YMHZrOVd3QUJyOUJhdi9LdzR3bm5ybjhUZW1SWVF4YVhCYXNnNFlGZHFQ?=
 =?utf-8?B?NHJNLy8zZkJ3Y3c2UWpwZDRVNlNIK1NGZGJJbXFjckcrMHBsQ3NzaGhnV3kv?=
 =?utf-8?B?OEFJQUovRlJOK1h1MGgveEJWRkFnZHpIMjdxcXpxR01oZTk0cUdUWnAvbGdN?=
 =?utf-8?B?RHpDeE1tTE0wYXRNdFZ5dHpINlRmeHkxdlFXbFplQnI4M2VBQ1ZsRWZnRzda?=
 =?utf-8?B?R1dObHRvNGFrVkpSZ1lXYkF0VkljclFMcHZHTXllVUlxWENpV3hnc0JHOStr?=
 =?utf-8?B?ME9ZeGtySHd1V1Z3UjB6MjFyUlROcWJ0K09Rb1NjZmdPZFcyRnhJaWE4eEsv?=
 =?utf-8?B?NXN0Wll6SlVzMmJQNldlUXgrenNwOXlIUTRtVTdDMTMwK3dFSmpoRGlwRkhF?=
 =?utf-8?B?Y2NyaHI1ZlJKQzB0bmtXOTU1SDFpdzJCV1JCT2NxOUdDQmlNTy9uMXNIejdH?=
 =?utf-8?B?aG11L0QyblBkWEs1OEE1bldhbDJZNFduVWxBbzkwODZmV0RJb3dzRVNoTGV0?=
 =?utf-8?B?TDMyL3FrNTM1dnBtN1YwS0U5ZVgvakJQUEZKMWxqcUVRdGNJR0RKOE5pWHo4?=
 =?utf-8?B?SGEyMmJRTHlCSnRhZUZ4RUZmUEljdWF1blh5UTEybnlFbnFEZ0duZ1Zab0J5?=
 =?utf-8?B?TEFMa3FISFNJcERhL0g4eG5FVFJ0Zmo3WHZ5WlNvV3RRdlpESzlSWWhpTWxt?=
 =?utf-8?B?eklaZHBnenJiK1B6NGJMbVNsQ3h0S3BKdk9MMDlZK0JpZ05ta1VyQzdEL3BM?=
 =?utf-8?B?YTFMejlXWTVabDFrNlFhMHVIWGRhcUVoNlo4REpkME9KZlk1SDZoaUdFU3BL?=
 =?utf-8?B?ZFQ5Z2RqdjZWcnkyV1drTlhGOTRzV1YwTElnb0dsb3d1cUdpUGhrZE5DTmRS?=
 =?utf-8?B?U0tYY2FYZ21qaUdqdzZwTjkwcSs2Vi9QQmJlRVJuOWZwallXMFRWWlVyaHRj?=
 =?utf-8?B?ZW5WK1M0QWJCL2RmUVNZaTlXSzFkcThydVRoNDM0N1FZN01NTjRqSngvVXZt?=
 =?utf-8?Q?E6+blQJS?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WHRJenBIcmhNbldmczNuWEpESlhYZm5kL1crUC9xME9qRlpyWUFkNGR6cmVL?=
 =?utf-8?B?aUhpUzNnNUQvOWRIWUtJR1JqZDFPWmNva3RtUFkwRHA4QUNLeEVuRWE4Ti9S?=
 =?utf-8?B?SXI4ZmxMTzdyWThqdEd3dHZVMFRxbUJiNFl5cFcrOHpCV2VsMzJGTXNqSDc5?=
 =?utf-8?B?b2RlZ2JWZ09pQ1FLZERmZTlYMWtmWFB2K295VzNVdnpRMExQQjAxZzdsSmww?=
 =?utf-8?B?MUxjK0tPU0hldGJadXV5N2h6Q1o3aThqMmJ2LzY3cllRdi9GWDcxZW0vL1ht?=
 =?utf-8?B?R2lqS0ZYZG9mSWZUY1VxZ2hsd0tyaFhKaGk2L1A5ZEg5V2poMHdhdUwxdlQw?=
 =?utf-8?B?S0JxQkd1L2MzNVVabHBrNzhSQkxvelJud0ROL2xYTkRKcTAwSS9uVC9CWkR6?=
 =?utf-8?B?Yi90WElyeVRzcDdTYkZBT0Z2dkxNRlZ4RmFSeFVWUGFlLzNrbGFIbHdMbWQw?=
 =?utf-8?B?YlFnWXgrenFQVHNZQ1JWc1hpdmxTZ0t6aUVYcVlkamtVVVJ4djc1ajdodlU2?=
 =?utf-8?B?T2ZDSTJqSUwwN2hidndtK2RWdjBmSERhMVdVcmhzdlROSHZRK2FFbVF5YnpD?=
 =?utf-8?B?ZHdsaTJMdUNxL01abmZWbkJFRm0rK2dnbUhZNGQ1dkg3RG40QzM1N3JDTDNX?=
 =?utf-8?B?Y2pHdVJ6V0YySUYzZDh0dS9CaldiN1N1cnplbC9mN0JpOWt5Ui82UTY3VDR1?=
 =?utf-8?B?bkRuelg2RDE2d0QzcnpjSnVNd2dpOUc4TFRLek40RmhzQ1FuMGJuYWJjZEtk?=
 =?utf-8?B?VVJIZC9JTUE4cXEza1lvMzUxeW9ZNGs3N2RIeUlSZEV5TkE0OVNnUWlpV0N1?=
 =?utf-8?B?aHdlTWlOV21QcVl3OCtxMkZ1aDFoUkU1ME1wQ2lvNFdpZ3dmK25xQmp5Mjht?=
 =?utf-8?B?eHFNSlJndzJrK2FMTjhteWwwMDRSRlo1bGxuT0pyeDAwbzJoTHJXMmFPWXFz?=
 =?utf-8?B?aGppS0t3c3E5RFlNSitIeXhtT3ZXY2RrMmZLaXdWdkNXazJsV0JZVDhmUmR5?=
 =?utf-8?B?Wk9MQmNzR1Z2ekFPTm9yVGNjRUdVR21jbGl3cGFNUVUwNEdzMno1cDc4KzJK?=
 =?utf-8?B?TnU3VjIrTXJUZ2E0R2dEK1RHMldrQS9EU3VySC9zOER0cFBFRi9jcmpQMnRU?=
 =?utf-8?B?eXcwa1dBYkJYSndteUlYTzljbFZVdUMySGxaZkEwdlJ5Y0o4YTQ4aTVYOXdK?=
 =?utf-8?B?K0xaWXp3WEFiOUhYS0hZY1Y1UG02YUNqOGdVWjYwT1pnd3hDR3M0U0x3akR4?=
 =?utf-8?B?ZjJRNXk0QngzTm9XcnAydThOZHppOFkwQyt2bmNiR1pQS2xPRkZid1FubmFN?=
 =?utf-8?B?UHBTSlk0QTVzZ1ZzbDNNcWR4S2hselFtQlVJUGFWNkNqdjFnUXBmTEk1NEZM?=
 =?utf-8?B?cHZ6TmtidEE1TU9jbVJzQnlpcUoyNDZnSEVMTE1BbVhwbjllZE9VWThmRFVp?=
 =?utf-8?B?SVZwOVZKaEpWbFJiTEFHOXk2T0FlQ2hwSHVpTVNzY1RwOWw1Wkx0K1ZCQVpj?=
 =?utf-8?B?STNrR1FuQXc2bmExNVZSSmJPU0Y4TzRIV3ZiNllrVVNpMnFTMEF6c1VvRGxQ?=
 =?utf-8?B?OXlDNVhWNlZ4c3dGV0J3TnE4SGk0c25iOSsxWXpWbDdKTDRBU1pDaUtOd2NI?=
 =?utf-8?B?K3hJbStNRWtkZGZ6VjVtV01pRUhWTFBLUE9HZTk2R1QreEV4MUVwSGVPWE9w?=
 =?utf-8?B?S0NBM2Q1enZyczdOcTVQNFFkSEcrMThHYVJkWlBONXFZcXU2L2lvK2JZSWtK?=
 =?utf-8?B?RHVrMjBDTDVHRUZLMHZHUm1wT2RuNmJhUTZFbjFOSWRFKzRqN01JYWFIOW1j?=
 =?utf-8?B?bm53Tk44MGhSZHE0bVJtWFRFZDh2V0d5WGQrdzlVRDZDMFEyaVlrZmpBUXRF?=
 =?utf-8?Q?XEN4KTcCbsxqC?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4606f.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: d94451cb-6f35-4597-65ee-08df5fe500bb
X-MS-Exchange-CrossTenant-AuthSource: SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 04:35:27.8218
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY7P300MB049345

Hi Tingmao,

Thanks for posting the RFC and directing me to it from issue #26.

It would be useful to document the relationship between domain identity 
and policy changes across LANDLOCK_IOCTL_COMMIT.

I would also suggest exposing a revision or generation number for 
committed supervisor rulesets. This could help auditing tools detect 
policy changes and associate access decisions with the relevant policy 
snapshot.

As Mickaël explained in issue #26, trust must reside in the domain 
creator. My suggestion is primarily for auditing and observability.

I'm investigating these requirements as part of a new Linux package 
format, with AI-assisted research and review. I have not yet tested this 
patch series on Linux.

Thank you,

Heath Sims

