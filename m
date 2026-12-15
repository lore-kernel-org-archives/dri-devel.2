Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C99606A337
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IfgK8qTs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 583C610E285;
	Tue, 15 Dec 2026 06:52:30 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010004.outbound.protection.outlook.com [52.101.61.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC30E10E5DC;
 Tue, 15 Dec 2026 06:52:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vSDjygl9OnPjFaFVDUDIyj1PV5/3ZJh/FrIEf1IxTGOyColylDyUENXNE8vN38ovV/AmpAC7k42NurEfkKvP3bXrfy95l98AR5kvBYEomg0u9Zu8GAXbPUIDArAhVnaYzvas7KLW+0lSX2jXPRD4PFrfiyTSukRU0paSNfyWJj/U3tCdBCn1bTK1BlQcj09AoNsRWUxEiea5UIe/JOpYqMAL9v5cjAmjPBrjNITGZJK/sSYf5k/99NjdHQWZrXVmG7xcPAmwggolhpOWfs+HN966KRlaDTQHT6v8dP940ffyTPCcMgzHqEiXy5ryTTuZEQBIYr8X9mL+1Eqlqh7lYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1nZMepSfjH+e0T0uZclNjzkpJIW+OgRojqvkEMUs9y4=;
 b=rAUC73jlKC0s0zlURIvLlpokCS6RnifwlCENWK9X8OIRq+NSiLT88uP4PKLHp12wMqy4yszZhNjakgyKq5vvH3oFQKHJiSYrpRpnn/+2GUpYQVEU9BAydINrtH+BCXvvap78wtSzsz4ZiXDgtmMUxKiGZIC43mlQi5hMSX/Ww6jshLoropvU4BD8Dr05hIJn5P4mkI1GDHgC/pUl0W4JjAD0QCzWXaz7VYjKsCmAW8nTq4KtOFDlC/PceJxNsctWJqoWigiGsw8dNskCSBqiq1heLf9THN0ToMQGaK+R0C1bT4cv52cyXFNhv53Qocsa3ZCDhLYQ5bAK0xD/lWj5XQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1nZMepSfjH+e0T0uZclNjzkpJIW+OgRojqvkEMUs9y4=;
 b=IfgK8qTsxApOLX7m+1qMCRegettRLseHlKdLICmIfHpY0j/daZ6PKw6K5oVby9JfoP8yVFCQDQBMFNZPp9zbQiu/Xvs4zN0bB2R9ovE+nO5x9gCcUozdZsg046IcQPcfl3Z1x4LHHJz2SGuukzoUaUKBUGpT47t1v6bgSMWvYTW3AdHCozX+6D9BZiVGXXCtwcHsXir0k9xrU41/Nqo+i36qRxOuqtOoexZpifiy9mSakMme5SgNY6GtIg+f0hvj1dUwH0LZK6QOlABI4VGbMeLSqyXqkjM7cuHyQYqjBwBKThZ/UlPC0t/4zaljeaDZZJ/k2pW4sm0FV8qpw+WtVQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB9322.namprd12.prod.outlook.com (2603:10b6:8:1bd::14)
 by SJ2PR12MB8740.namprd12.prod.outlook.com (2603:10b6:a03:53f::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 06:52:19 +0000
Received: from DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd]) by DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd%2]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 06:52:18 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 15:52:13 +0900
Message-Id: <DNL3W4FY7PJ3.17HY3ASVH5AW6@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng"
 <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "John Hubbard"
 <jhubbard@nvidia.com>, "Alistair Popple" <apopple@nvidia.com>, "Timur Tabi"
 <ttabi@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 13/17] gpu: nova-core: firmware: add r000 GSP bindings
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-13-0b869dcbefec@nvidia.com>
 <DNK2WD515VY3.33V7DGXMQPNLD@nvidia.com>
 <DNKBAZPUHGQC.2QIF3XYGJHBO3@nvidia.com>
In-Reply-To: <DNKBAZPUHGQC.2QIF3XYGJHBO3@nvidia.com>
X-ClientProxiedBy: TYZPR06CA0056.apcprd06.prod.outlook.com
 (2603:1096:405:1a5::30) To DS0PR12MB9322.namprd12.prod.outlook.com
 (2603:10b6:8:1bd::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB9322:EE_|SJ2PR12MB8740:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d870871-e221-4d31-35de-08df5a77f57c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|366016|23010399003|7416014|376014|56012099006|5023799004|11063799006|4143699003|3023799007|18002099003|22082099003|261021121427099003|261026121527099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: cs7/sPW/FH/c90YUw0Ii6hoWRiSZPgMiE052Bv7bAFnImGXvezaO8XARcHPMphMETqilhOEpLtEJuw/I6CLfs3CedGEn2V13Z/3gmMfNVY8uqT+qVw69EEuJWZ9OpWoaek/imZTOsZnOiPsnC+K53q/0QK38+i9NfJJ+SZwjUqJdDfSzg7xE+fheSOxQiK9mrOnfXLc069mXdpjcCCeXqxEYl1gk/vG2nPZIoXdMHtZv9fwIqoxRHkKsFzvbMZBnpO/ZKYZPZra38W2tXeC2ar5dFM8mZgsyOonTsoGFH9HChw6/Wyel6XxYasiAIrMdGfY/lyYEvzddM6j4x+ilCE8GHV28TroQP4+hcd5UpqHAoY5lOkBQsy1DzTjYJPmoKFBGnLGcfZK8kHQ6k+3+EXFnc/fh85M0gl14fGiBkTMIiMJ8+WiF8EiWwdEwD7HF+SZ2lVnkRoXP90j8IAxahh+pWqzmSwqdeHAW+4eBCiFARN+YZ7fg2FqoCoNTxUoyrVF6LqDFu+O3X7LdhQX+kBiBaUaiEi4kHoTInLQjkIn/f5upq9kDinI4bFbJ4cfkhEKm3Hpnf1h+MvmI+E735icxTTWNFupWM4jnzrNzHUk5CVgP3OMAfi+1b9Vx4YPUa8TRuMe+T3LHzQ5bqT53EFTwiRfG6XCMCpiNZ+U7oew=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB9322.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(366016)(23010399003)(7416014)(376014)(56012099006)(5023799004)(11063799006)(4143699003)(3023799007)(18002099003)(22082099003)(261021121427099003)(261026121527099003)(261021123027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cDhyaHdybjB1R1B4Smh5RkszRHhPdm42REd6Z2dkMTZUUmdTTFpNcXZOTWRD?=
 =?utf-8?B?SkJNTVVLZTlyRlZnNDRUY2JSNzd4T2VpQ25rUGJRZ2I0TisreUM0VGVTZ0N2?=
 =?utf-8?B?QXhXZGtFNGIyc0hTV3plV2VIaHAxa3B1ZEFzZzlZK3Y1cllrVEx4NjMrRkE2?=
 =?utf-8?B?Q09YUnhHVGlab1huQTc1bDR2SDljeGEzSm9JR1pZKzFBOTdCR3BVOGxINzlD?=
 =?utf-8?B?K3pPQ3d5SzNCcDUxRWN6aitpNS93dzRQRDR1YzFaSlNQVmhXQldTbk1vcVRF?=
 =?utf-8?B?VGNpNzJCa09EMlVudTd5V3JSRmlxRVBuVHJuUUJSTUdNWWZXTFlwRko4UnlU?=
 =?utf-8?B?Q3l6dnQrZFFsQVo5aktIc0tiNUxGT3NpenFpSjM3VnFzTnViOEd1dHZOUFdx?=
 =?utf-8?B?eTJhTU1xTEpsZmlNMTZkdDRNaGhxQkNGRU1DejBlbHhTeWFwZDErS0FGWEVl?=
 =?utf-8?B?UG1CMUxwWlVIaXNjbkV6YkhiOFY5RlAzSndzNUQyRStaa1Vra0NRazdiUTFX?=
 =?utf-8?B?REptV245NTlJTjlRcCsyWE9hSzhraFFnWGJrdiswbHZNUWRWMzBoNVhCcmc3?=
 =?utf-8?B?MnR0MWpLbGdiUE82eDlyWTllQVl2MVhtcTQzUXk0WHZSVkh2MkZxUmxuWi9q?=
 =?utf-8?B?Uzk4VGdoVUJISER5QktyUHlXdXNNdmxrYnQ2QXBpYjhjRHJzWnRlTytqV0h3?=
 =?utf-8?B?d24yRXBhNWM2dFpYV3ZPYTA5b2RXUFI3YnVrU0F5YUpqTDZ0Z3RPZktEcUp1?=
 =?utf-8?B?MW0zYWpPM2tYU0RPbzNlRXFEL0I0ZUk1NE95aTltK2FoQndnclhkcVpVSEhD?=
 =?utf-8?B?Q2tzd2lESUpSWUpxMzJ4T21CSEUwMXEvcmQ1WXdJRzdnTUV5a0I4TlYzN3pO?=
 =?utf-8?B?ZnJLLyt1V0xhWGNULzFBSWxqK3p3NmowOTBWUlV3NnhySjk4bCtYaVcyTERI?=
 =?utf-8?B?cit6Nm9DcHJWZzEyREk4YUZab1RkSytZNjhHWWFvQk9CczMrK2VVUEVVeThU?=
 =?utf-8?B?NUwxQTNxY3BKUGRzOXI2VkNTMk9tdlVnNG1PY3pVVzNhc3UwU3EweC9jWS94?=
 =?utf-8?B?WUQ4Z0gwbldqNFVWaXVUbGFMRitWbElsNTY0VUx0c3dFbWJXUlBWUThiNWZO?=
 =?utf-8?B?WndjQzdzOXdEaEFaSFhBY1NLbjZTK05KYXRDTmo5S0s4bjhKVXBVYXlGY1Zr?=
 =?utf-8?B?MHlDQmhkbmVjVUtqbkdIK0dnem1qenZKd2xBbTJUejZLNWhnUUxiYW9KRURw?=
 =?utf-8?B?c3d4L0Y3SHpRVnZNbWNwcUJtWFV0OWhsWERQSE9iTE9VRmozU1N5RTF1Yklu?=
 =?utf-8?B?VFcwUGVUOVZiTmZySWQ3bkpSV2FZbjI0b2E1bldCQS80c2U2cGFVVW55aFlk?=
 =?utf-8?B?M2I2VE1xdldQcy9TbmdLeFhpSmNYM0hkMTNHa3pyb3RYU1FOV3dMaElRM3Yy?=
 =?utf-8?B?OTVremhXU2N2VFQxWjcySk1lNjhBeU1RQTBxKzk4TGUwNmdZemtRRW1GZ1hR?=
 =?utf-8?B?Y2VodlJLSE5EeTRyUFluSmlxb0RkSkQyOXpkQ08zcjdaU29qTDh1c0psdGVz?=
 =?utf-8?B?Vng3OWlBcjJQMmhZRFFUNHU0SGM5Y2VueTZrQzdiUFp2U3Fabm85ZG5nWXJx?=
 =?utf-8?B?Z3dvb1orcC80LzRaL2RBaDZwMGFtZnFrNmZiZzFWU2JUeldaRTMrbjJRMG9L?=
 =?utf-8?B?WTdBNEY0N0c2ZWRJSm5MMEU0YS9rakVySlZNYjhYc0ZSM0YzeC96bkJJYkRi?=
 =?utf-8?B?TGk5aW11NXQ2MHR5ZVlYKzArTnBISDJQVkdGaFNkbW5PWFNqZS9oWnRxbWxO?=
 =?utf-8?B?OGd4aEhKLzZpdm5OODVwUE5ueVJJVHIzTjFPMHRQcllYbXR2QnlOSGIydDdE?=
 =?utf-8?B?cS93VkQ4d3Y5M2xEbk0xTHBPb2FXVFdoRTZNR0VkUFdjZUNVZVhxdW9pNEpK?=
 =?utf-8?B?ZDg4cCs2dzZ5N0RQOHc0dG1wL0wrUVFEeGN3bFUxNXRIbXlySUVuSnQyQytK?=
 =?utf-8?B?OTF0UFhaRktLc1ZBb2lqc0NHdWRaTUZSLzhkQ1BXeURSTlFqeEVjYWpGY2F2?=
 =?utf-8?B?bFYvK01wc2hlb1g2c0xLMThsQWxDdnpnZGhrT1I5eXZCNHdkaC9BVGFFVW4z?=
 =?utf-8?B?OHd6dXU5WEtrek5PeHIxTGZUTDljbGFONnAzalVZSWhwMlNzb0t4dThrSVcv?=
 =?utf-8?B?THZTKytXRlZMdTNwRDRpVTM1dEl3UTBwd2d2c3BCQWc4LzhLdisyWDVhM1hK?=
 =?utf-8?B?amZzdEU1VldHMGJOZVhwN0s1SmFWRG9iMHNaT1JDcGZWdFgvREdKY0ZISVdv?=
 =?utf-8?B?ZmRSbGEzRldYTmVwcjNycXRHTGMxQzE5eEZpbVU0dm9xT1hRcHNIdHZzWGNy?=
 =?utf-8?Q?JNZQUOZ9n53Y3hVC9g/MUdcSiaix4E0lXpmKyt/6LObNC?=
X-MS-Exchange-AntiSpam-MessageData-1: k10UnL6ewZ1EfQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d870871-e221-4d31-35de-08df5a77f57c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB9322.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 06:52:17.8803 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MfRPumlhOcchtFHBxQxKwP4faHSeFlH8Ol+Qzy+TxVL1GBFAvsgi6ef4vCLy6NjKyd7mbChF3/EPfa+hlBP3pw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8740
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 14, 2026 at 5:28 PM JST, Alexandre Courbot wrote:
> On Mon Dec 14, 2026 at 10:52 AM JST, Eliot Courtney wrote:
>> On Fri Dec 11, 2026 at 3:09 PM JST, Alexandre Courbot wrote:
>>> From: John Hubbard <jhubbard@nvidia.com>
>>>
>>> Add the generated r000 GSP firmware bindings required to switch the
>>> driver from r570 to r000: heap parameters, RPC header and function/even=
t
>>> codes, WPR metadata, LibOS memory region arguments, msgq TX header, GSP
>>> startup arguments and FMC boot parameters.
>>>
>>> Nothing uses these definitions until the switch to r000.
>>>
>>> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
>>> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
>>> Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
>>> ---
>>
>> Still r-b but it might be good to clarify in the commit message that
>> Timur's upcoming series will delete some of these (or we should remember
>> to delete). Because currently these are r615 specific and change in
>> r620, which doesn't make sense for a stable binding.
>
> The bindings (and r000 ABI) aren't stable until we have committed a
> firmware binary in linux-firmware, so having them change at the current
> stage is expected imho.

Yeah absolutely, I mean to say let's remember to delete the heap
parameters which moved to TLV once Timur's series is in, or Timur can
delete them in his series.
