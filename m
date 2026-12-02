Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72663606A695
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YyFiBo5I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD5BF1124EA;
	Wed,  2 Dec 2026 21:11:56 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012047.outbound.protection.outlook.com
 [40.93.195.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 772BC1124F0;
 Wed,  2 Dec 2026 21:11:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jtq9dHNaL69CA7M0+PtUkfdZRYAFitPdDYWecxIDOoZwZpwh9H5oM0e7/ecgnRiikPXL7TKMNBJi1yuVYygujb20a7Y2wdBwRZW3/vAwThGd41KGOugC3midKFHZUYsPlCQgudh8QtT+9suBD5QlVt1WLNE8LOa+z697kaH5N+HyLr2pxX+EVsBQ/S78GJfx1pOH1MpHEAyVpHnEzsAHFFkdPD3KcYQEUxlrwHBqQFJt3DRnCKJMZ1+3rpcvRCszyKBLLzLrwvxy/TpYXMGAICJHokcbduc/2v8m2WGvg29H96rg8/5wb7lzWhr1ZRUu9+aa1vU54RRIOKWiclTk2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w+r7QZWZS6IKKkWBCVX9HJ6FUKWgLBV8PHrmLGp9fb4=;
 b=jE5AlrMP3NqvMnMpx7Lnrp/yHRMJD20wybomRM2X8Ef3y7Q4z5G8l5iVg6t2HZCFSAW8k3iPwbzBj5EoWVtujRsMyW+UM/03o/YE9Ajr15dTryR6FJ+zc/DlPxgf5dPeaEvnnpSBEL86qzqACw18GpOAvPfZs36Q4ayQVDhgr/wPw2eNjE4QMH7auAhVPnjrxhzhyJyAP4RnK1cDD5e1s8Jjpv5Q8bdyHzgKQvOLwBJHNTov7f5QYwUmsLVth4WPlBaeCh44uSLkGIYmIiAreHGcSQjwo8RnDiK/mcTs4PDCNlE+3dDT0NfzwSZ2OHpe+Iu77P6MWUUopoxk7H2q+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w+r7QZWZS6IKKkWBCVX9HJ6FUKWgLBV8PHrmLGp9fb4=;
 b=YyFiBo5IOZP3WWXapH831927Pf00MOK8v/6ES0RGo8HEnbj9aepYPF1Nt57VfDTzu4lusXuFt42tyd1u9bGzJojPAUWndD6VT75qYUAmDQvT2u0iZPnbEZtRt+i3Drwh+TeTQp+b5xvcs9sAs38KD4eL4cNkldGhxlxpN7+6DGCIXkMS5qP9rZ0w5vslAeXLjB6NHWFov9w7ZlrEBCqyJimEHK85KssynphKCiKtTISKSWVRWka+VrABp0Nl+hBpJRav1QLLYYJ4d/OQEuBi+HxSdR8CPNS2eJep+bfCzGQxRMoyb4YG9LGBiibmxNQ9NOEqUoccS0elE+HSb6jFyw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by SJ2PR12MB8652.namprd12.prod.outlook.com (2603:10b6:a03:53a::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 21:11:43 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 21:11:43 +0000
Message-ID: <d609bab0-2716-48ed-8ff4-f136d51fd4a9@nvidia.com>
Date: Wed, 2 Dec 2026 13:11:41 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 11/14] gpu: nova-core: falcon: select the BAR2 engine ID
 for framebuffer DMA
To: Eliot Courtney <ecourtney@nvidia.com>,
 Alexandre Courbot <acourbot@nvidia.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>,
 Zhi Wang <zhiw@nvidia.com>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel <dri-devel-bounces@lists.freedesktop.org>
References: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
 <20261130-falcon-v1-11-cb94f87b5674@nvidia.com>
 <DN9GSKM18HPE.36D9QF5TUJHN2@nvidia.com>
 <DNA1I02AUXVG.K5N004AKVIPB@nvidia.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <DNA1I02AUXVG.K5N004AKVIPB@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0090.namprd05.prod.outlook.com
 (2603:10b6:a03:332::35) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|SJ2PR12MB8652:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e336549-d053-4145-5471-08df50b8ddb6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|22082099003|18002099003|261022105027099003|10067099003|11063799006|56012099006|261021123027099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: uvQgGjP24nsLqFkxg/fAoopGNGYUZv+no6M8oK7v5pAeXdU3chFGkkucud5Uje3JtYrQmmSHswYnW+XM0o3Kukx7eXNn3UTzFmOOuH6j+6LqlO7+za/W8yaLLsji0wVaDen+nhZUofRSVO/hoRpwHQhCeqJJ89pCmZrAaqo+RR1ZitTvme9jRE5uPZG3btIQHJJSHLWlPrpCsTEHj4MxI1fB9CvaOHUC67XpUztt7vB77oDGIJSW6h0wzHvB9vNgbv49LvTwrcaZIGMw0yTzKfh7ldajJo+ZsOFvtJVF1n/9ZOjqeHfxicnZRqNJT8OJbqIkbX+ZHvC9sflQbco9XLAcUMNfpxHPpNITGTUPdlKALZu0mGCHQmCXBSVEOJRxT/fNnYfaRks4IwclSmOI/LNIzN1VyKu5PUonanaO/k7dYykPeGopNqKAkARs9wB9LtQdg2q8Hb3u4i9qt3PWu5ndwXs2CpHdBaTYqlI3WH25aRaPyXAXMUkjY6K87wYJmgl/D3Pt2MZI185LwO/Uy7RDUC+z6k4doOIfYIe2NMuFTyHhWT93V334TQqGEjmKq0KecGA9X5m5aEfA23HzJDkaWg4+Ri8RZJUToUwEsdNIfPZHd8/k97RFe3adZr6T+FK9jIvGGEOmXv4smlaA+KK593H46M1HrJVbX5lcPl4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR12MB5614.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(22082099003)(18002099003)(261022105027099003)(10067099003)(11063799006)(56012099006)(261021123027099003)(261026140227099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eFJaOXRZSmt3R3ZlZXlMdUxITHNUUm9sWHBweC9GdmRGOGxzVFdUTHAralk5?=
 =?utf-8?B?NldPbkhwWUZMRlp6NVh0MjdOK3QxMmEvaklwZW9jUVBQbDR4Sk5MZmpKWlpz?=
 =?utf-8?B?WjBuRUwxK3dvcDNueXc3L3VwbFJWM0tTeElNV0dMQU9BaTRhditzL2pQWEll?=
 =?utf-8?B?d1BRaEIzNXNVcHNNaXdxWmllTldQVE1pbUlFcXAxUlM3aWhOSjJJZWRndDVr?=
 =?utf-8?B?aHozamQ4T2tnSytYWXlGT2l4OFMrcTdCMkU2KzM5TWxPZ3F0MDRMeld2Q1J0?=
 =?utf-8?B?dnNIeWlqc1loYWZ6eWZ3NnNjVDBTK0NFV3R1eHpuRXlvYllMMzl3cmdyWXFS?=
 =?utf-8?B?UDFLejdUZmZuTXNBUG1ORjVZSWdOV24way9nR2FCQkxuRWlEOXBlY3BkdGdI?=
 =?utf-8?B?aDE5UXAxM0lIdVRUSEoyZUN5NnV0OFR2aCtmeW5NbFpBZEZFN2hPSmZJbEFL?=
 =?utf-8?B?M3FPSTFJWm45SDJLOWF6elFOamlHUVAvdFRrNzRmeWtaRHVsL1pTK1phcmxL?=
 =?utf-8?B?SFN3NGtWY1k2MmV6NXlXOGxaZ3BBOURyZTZ5NDhqSXpXK3NkcGJOOVVjTGg0?=
 =?utf-8?B?SHlnMWZ4QTVaK3M1Q1dDSW9yZkFYY1dDSCtnRnRiY3RSUkJhQnFJSDRIOFMv?=
 =?utf-8?B?azhkQ1FHWWVCK0QwWStibUhCeGUySVM5YTFyREEzWDQzQWRHdDM0eFcyQStN?=
 =?utf-8?B?ems2ZHlpdWdJWDgrTE50Y052Mnl0MXRoZ0VpQlhBWGVvVDR1Y1V5RHdhM0d6?=
 =?utf-8?B?cEIvNGFrb1ZLbUhYMEg2Q3grUEMxaGlJS1M1eHdXUFVCTFNaQUNZQVgyZXNC?=
 =?utf-8?B?Qml3dzNlNW9FNTMrQ3NoTWhkM1IzVE5XQlRobGFUVzBScHBIczN0UE1HN3FT?=
 =?utf-8?B?S3RiUTQzUUNFbElVZy9wTVY5TnlJdVY1NGFudXM4NVdhS0NRWXhWZWs0ODVF?=
 =?utf-8?B?UEdWaVRjSFJWVmxyNUE0R0ZnZ09WRjhLdHkvUlNtcGp0VHBYZlJKUTM3TUpa?=
 =?utf-8?B?Nk9sRDdoN3hzQXFBQ09zd0xlN2N1TWZ5aTBwK0RoRjVnb0c5VlJhZzhHS0FT?=
 =?utf-8?B?bTYrWS9YZ01OaERlYUFid0VtZnhVOWhvSTFYcmNsMW9iTmw3cnFoYlZUbXFU?=
 =?utf-8?B?RjRlck1iOStXODJWSnpnT1kxWFg3UmU4K1pGRlh0WGwwVWNyVzZ5dGtBQVRp?=
 =?utf-8?B?YnNGOVFnYWVNTHdSM1l3YXR4ZGxiRUlZSWp6RXBjY0V0Y1EvcnpkbWRCaDI4?=
 =?utf-8?B?SEhNcTNqSzBDYVFsY3F4QTY2N01zUVBudXB6VlIwVFZ1VmFMK2R5R05WUVFO?=
 =?utf-8?B?K0NlUldzRE03MUQzSTFHWGF1Y2RkTkwwSWRQamM1c2o4MDdVM2hBQk41MUFZ?=
 =?utf-8?B?NlNOcERBQkl0RjRxcUZvbmhhQ2NxTzlodUdUNEhDNDJ2dUhCejBORmpDdXVM?=
 =?utf-8?B?Q1ZhTFNHWlhrNHdxeVVVeE1jTDJxZXNJS2xaYnJITG5tZjE2eXY0WkROdEtX?=
 =?utf-8?B?VXMrbzNpcXp4c2ZsTElUdWh4ZVlMZEFHMkczeUxiRlVvNzl0aGh5OU9vaEZN?=
 =?utf-8?B?NW5CT1ZqTlAvaEd4c3lJbmwrbzhueUFrYzcwQ01JZWVidVAvVEI2V3ZwbDU4?=
 =?utf-8?B?YWIxY3oxM3IxbHBWcVlhRjFnaUZsZXdnMDJIVWZLcDhTZ3F6Y0Rnb3d5YlBh?=
 =?utf-8?B?ZGpnaW1Jc1hVK2F4UWFrM2cxRENvdEtYYytuSTRrOXRxNEhwMERvNWdWYTdp?=
 =?utf-8?B?K05tTDlHUnpKSVE2a3I3OGdpUmtHMnhSV0d1SUZWZUs0TDJvTUgwRzZSUnZw?=
 =?utf-8?B?RzVZeWx0N3V4bzJXSmJDQ3lEVFBSdHJ0bUxtQk9xVjhwZU9RenE0NXNLTkFW?=
 =?utf-8?B?dS9XaWxUdUpmbXhkY0JyLzJPbDhIb0NMdlg2cldZWlFTM2hGeGgyWERBclJP?=
 =?utf-8?B?b1NPYUNZOHF3STE3UXRnbUpSSHlLTmNFd0ozaXFEdU5CbFF0a0RSTmxpS0dP?=
 =?utf-8?B?aEpldVFlMW5xSlBHcGZVdmt3dmJkS3g4WmRxVC9kY0t1TlF4TXhSbU5NNWhk?=
 =?utf-8?B?b2xQUVlqQ2ZQQVRia3ZkOFhqWnBManBicGJtL1FaeUhtY2I4U2FDelZXdUwx?=
 =?utf-8?B?TzRXVThscE1DR29sMGp2bmJpN0xZaFFlRGFrUHNSYzRveVpMWHgwL2NTWFpJ?=
 =?utf-8?B?TzdzM1RFTkYxQ1VEOEozZ0pDL0RuQW5ZRkl2bjdyWFQxNGoxSTFQeExudU1X?=
 =?utf-8?B?MXkwWU4xVWd0M0ZZOTBiaElFSUt1UEpjQUoyMFlUaFVQaXBmV00rSUsvaUhU?=
 =?utf-8?B?MjdPQTlBNHBlVmM2RDd4K2hGdUZXVG9CZDNqRTJOVWlZcEZNUmlOdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e336549-d053-4145-5471-08df50b8ddb6
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:11:43.5399 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /F4NYUPc4y2PP9DDkQdbZhkxZLq3C/r++sxMY9YjXeDQXpVbnelukTLDvdoSzWqAlGPq+MqhUTG9rrH2DSO1vw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8652
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 10:40 PM, Eliot Courtney wrote:
> On Tue Dec 1, 2026 at 11:26 PM JST, Alexandre Courbot wrote:
>> On Mon Nov 30, 2026 at 6:28 PM JST, Eliot Courtney wrote:
>>> From: John Hubbard <jhubbard@nvidia.com>
...
>>> +                        .with_engine_id_flag(FalconFbifEngineIdFlag::Bar2Fn0),
>>
>> ... and yet it only selects it for a framebuffer segment source.
>> Shouldn't this be unconditional? Or what justifies this difference?
> 
> I think you are right and we can set this unconditionally.

Yes. The Rust code was following Open RM too closely in this case,
and it picked up this little quirk. But unconditional setting is
the right answer.

Sorry for the delay in responding, the AI saves me some time by digging
through RM code for me, but then costs me more time by writing unreadable
reports, which drives me crazy, so I try to make a rule for it, which
only partially helps, and the cycle continues. arggh :)

thanks,
-- 
John Hubbard

