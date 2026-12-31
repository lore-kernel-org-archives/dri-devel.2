Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D89606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 14:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=BlqkDgCg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C67E310E382;
	Thu, 31 Dec 2026 14:31:10 +0000 (UTC)
Received: from LO0P265CU003.outbound.protection.outlook.com
 (mail-uksouthazon11022092.outbound.protection.outlook.com [52.101.96.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 758E910E382
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 14:31:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rm0XkxmMfNhRtaZZ1pqesT2tg14A1LftSt0yzns+Qb72RXJnZD2/dOaGeDwDdwzDxMUhLNIwCQ1mM1NAGle9o1TiE232JOuPJ9H7Lf8kLCDPFN0KDyAH5nd6DD2I9lxd40TVHVG5fI5AzW7K8VSX3NbGNSFfwPFc5P4/vNTpATg9YS+fbRjnKek/Ji4gwltBU0+qFuyrEYv2SZlCcT52Z3hhFGb5I+PcpFnvZTF1d9RGBMW3pQ5HFOO2JxrXp06A9XwXjx78nbmdF1IX+suzWOV1XwBwLtFgUc5AhNW3he64VXamaX8XEc1JLK/3cOAPVkIrpVZMPdYPFHLvVFSqhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jl9xmXjVyCKjXv0JF3ZYH2sG3OVuxbt+rEMk0Rxo5yo=;
 b=Tu7CQoh0zchhyrFRbe1dc+xm5wtuxEbpZIGXPu2hagdh4fJH1e2eYMb287UIN6HO2Buy5C5ulAUwppMnSTY2owhtr4OJI8Suvgzp9tmRTPQEG+zbjzwAAW0ox71heJppaaVa832m3fkIxi3BK2DX7TNoqdiaCXkqc7nRcsEF6pZUZou/lS4oEYBtsq/GGmRXYVm7So+jC+ZEE/bkUyaQ9+IaIxEi3PDn1mOvDpZ/b+toCIRnO8Iu7cA5qF9AyETrREVZ0XKgKwbvXtNd33nf0Hw+xe6whqIdU8yAasyCWhPsw16ctinsxjipCoZP6k2sj0TiHUS3n5WUQigF6F7QVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Jl9xmXjVyCKjXv0JF3ZYH2sG3OVuxbt+rEMk0Rxo5yo=;
 b=BlqkDgCg93aHBFixREL0+2BSCS5vmoywN1JZv8+NKduY18jnWv9B4thkIklBikp77QVOVsu/MHbnmZ6J52e5AbZjWmkW16litfXqY0a8VbXi670SgpJullFUJHvEWNzwuG/miQu89vA9KGgs1iWpbXg2RCroz0C6vRvVzuvrWqo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:1dd::12)
 by CW1P265MB7882.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:210::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.804.1; Thu, 31 Dec
 2026 14:31:01 +0000
Received: from LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 ([fe80::2c75:3e95:64e4:65fa]) by LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 ([fe80::2c75:3e95:64e4:65fa%4]) with mapi id 15.21.0804.001; Thu, 31 Dec 2026
 14:31:01 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 31 Dec 2026 14:31:01 +0000
Message-Id: <DNYZO482BXV6.2DNXOYAZYVINX@garyguo.net>
Cc: <daniel.almeida@collabora.com>, <aliceryhl@google.com>,
 <dakr@kernel.org>, <airlied@gmail.com>, <simona@ffwll.ch>,
 <ojeda@kernel.org>, <boris.brezillon@collabora.com>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>
Subject: Re: [PATCH] drm/tyr: add missing newlines to log messages
From: "Gary Guo" <gary@garyguo.net>
To: "Deborah Brouwer" <deborah.brouwer@collabora.com>, "Bohdan Tsap"
 <bohdaq@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261230195020.3342228-1-bohdaq@gmail.com>
 <azV8XFvlW4uI4ULd@um790>
In-Reply-To: <azV8XFvlW4uI4ULd@um790>
X-ClientProxiedBy: LO4P123CA0247.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a7::18) To LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:1dd::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LO0P265MB4041:EE_|CW1P265MB7882:EE_
X-MS-Office365-Filtering-Correlation-Id: 605ad890-f53f-4908-cc30-08df674ab1c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|7416014|10070799003|366016|23010399003|261223233116899003|18002099003|22082099003|261022075727099003|10067099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261028144727099003|261022105027099003|6133799003|4143699003|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info: 15gcBuKdfrUuJxlso1LKhrINYKnD6ATcD2nOpUuVZuMZGw+LvjcQDyBc9AxxOdZqEwPOao22EF2Xb6EqHjHVZlt+Wlznj24DnNfHCXC51os4sAo4JMikvetS2bupPSkZBxTp78ro5fkCjQy3V0Oqcy+AJfN2Vd6x3qxLOjcbQPky+TRK3kPbjIz9ef8eUDOyB3X9lx14kEFxeiuBG7w3GsmYq4ZxpFR4VpQTDM1UDahFJ1Jf22pCmZCGC+kQsmvI9BOmKLatU/1t55a2ujXC0JgkBgmvHyKxspzbE5nTbFJm3EesaEk16dMGE36hlMFle4itSymB76Duuwyii25LdF9UmNM1ncmc/D/iZqwVv36JKKcPZDSsQ8pbCSAyVJLIKa2F/3BymNVTiJsjMKUvXhDyqOOSJelW1u9LPmq9D8Ye4/416IoMSIgvs8JxISWJCl6W3ciuHBHQq0k4PYR+0CLuh1ReZtu3x6RTSqReqpmW9cfpddCBk796UzuJpjvfSZtET9ap4QK1bIuqoNmufzE9CeDiHnapwuKqh2bAe6Xa3zvLE36yaSPoLvSFrPuFvFdiTQA80mt2m6QOASujlu0IgkYe4EZVGJOZNv9FRLB2fpx24a9Xmzpds9OZcGE9Mq9fDM3Z4yaPHvkfsRB6wgsbxD5IdYxxEMxODitP93w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(7416014)(10070799003)(366016)(23010399003)(261223233116899003)(18002099003)(22082099003)(261022075727099003)(10067099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022105027099003)(6133799003)(4143699003)(5023799004)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TzFnRkVPcG1reHp4NU5Pd2NTMC9tbWVmU29tR3hpRzdVWFJZVG45RXI2aVhW?=
 =?utf-8?B?SlRibWlJNUZvQ1gzTnJ5MVdEYVd6R2IyWEJJc1JXR1lMZi9kM3FtNUhEeTJ5?=
 =?utf-8?B?Q0VsVmorenZ0ZXQyZ3N5S2lCQ09kQ0NnZjJUeElFKzMxMEFKWUdMUkR5WlNr?=
 =?utf-8?B?blhMRDVHc0d1SlBOcUduL2ZFYzREVVcyRVFxQ3l4QTIxOTZxR3FiNVROQjBk?=
 =?utf-8?B?WENWOStBcWFybGlnanlmbGdHSytpTGVxVVhIcCtvWUNPU09od0IxbWRsWEZ4?=
 =?utf-8?B?NTJndU1FUmJYR2JVdGpvUGNXZjZVbjBmazlEM2hEeTBjOGRtM1lNa2kyc2Vw?=
 =?utf-8?B?cDZkNGtnQU5HUUdEUU14bzNzUk40c1IzZHdNYkVvVzcySHkzalNJZTlmYzdM?=
 =?utf-8?B?b2FWWDVudjhPQzc0enJQZ1Q1MmNNMENmcnp3RUdiaTFvQWZ0ZGl4SWhOcGVY?=
 =?utf-8?B?STE0ZS9ybllUeGZwRitOQVlNWlBVMEpPWXZ4QjRNNmlFb1d1RDVTVkZLL0kv?=
 =?utf-8?B?RnVmbWZxVEd6TnNNUzBoNzVDc0Q0b0RrR1pmdG0weWlVK0QwdW9QTWFHd3Jo?=
 =?utf-8?B?RDRjWnJ1dVpac1lCaFYvWkdjUG02YkRqbk41cTdOaFFncDZrUmpVZzBONzUx?=
 =?utf-8?B?UDg3b2FVU2lhK1FyMm9mK3d5WkdBZnpkUUc1c3d3dzZ5K0tkbGwrMlhTNE81?=
 =?utf-8?B?ajJRUE5oTGYvV0t2cHNra3hTWkp3a0ZER1VFWjhWUzFYUUNqZE9EU0JEc25U?=
 =?utf-8?B?c1dITlI1enMzVm9SMWpUM2cwQlBhVEVIL09WK2tKWDNQYWhRaDIzcnE3R25L?=
 =?utf-8?B?MUxaTy9DQ2h6anFQTHJ0dXBVWkI4eEx4eXJBeDVmcThwaDc1Tkc5Y1dlMFBL?=
 =?utf-8?B?bzEzQkNodlZJa2JSREVUZHlRTHV3bWU3M0dyOGpkWEtVUzBqUFRkMlVMSDRQ?=
 =?utf-8?B?dW1TRXhPL0pTZE00bzJGZTltVnNqYm0wMGlhVm1nWHQxUTBUeThGaWFvZUk3?=
 =?utf-8?B?T3dOUnc3Z0tSWU9nQTJMZUNIallBbHN4cDdvQ0grUXdDM2gzT0M0UnN5dGpn?=
 =?utf-8?B?djN4V0pBSXBqN3phcWEwM0creXhaN3g1R09EdElBcGxuSDBUaTg5RTJsckVk?=
 =?utf-8?B?dDh6SWUwaDJrMk1HNzNoNU92bmxoRlNvQy8vSHFnTkZQWEtwOVhubThpYzZx?=
 =?utf-8?B?dFU0SFBnNm5IUVd5TVoyWlp1SGFVaTVTcEdwd1dSd2kyRUE5RTA0UmVXV1VU?=
 =?utf-8?B?dFdLQkZoTzhrMFFyTGYzSURjSHVkR1ZyU2dVc2ViMU8wSEhYZWNzM0diWEx4?=
 =?utf-8?B?S1JYcy83a0hJT1JtZDRnYi9EVGVGYlJpR0NBOEg0a0VmVC9XYStYR2dnY294?=
 =?utf-8?B?Vm9zVTRBaFEzQVlFbDJsbHh4d1JXS3NRNXhKQlU3R3E4RXBLSEN6ekhjT2ZK?=
 =?utf-8?B?MWwrV29Ub1ZwR0pydmJxaDlwR2hYNXR5N3lqUytEMlpFREdrU3dBMXZHOExv?=
 =?utf-8?B?cGtBbVdzMCtuM0ozdXZhaVZqeFdTSW83Q2xvak9GbEJtZ1hNanJDaTRNd0hW?=
 =?utf-8?B?QmNXZjZKRFNYRk4xK29oTSt5S25yM0JKRlNHazJ1c1Y4SEs3bCtobFczRDY0?=
 =?utf-8?B?OHgyVmMySjQzdnpRblF5dU1MaHhZYy81dkp6NE1weXZRNlhiUUt6eS9pL3Nt?=
 =?utf-8?B?bXFnUkhNTzZJZm9KZnRGdkJSLzVEOEYvSEFja3cwdlIyVVlZWWRuMEFIQnMv?=
 =?utf-8?B?aDdDc2pPZFZ4ekMvSDM0NlhLay9lc0VzeHA0aGFiNzJtV3NRcHlPVU5mQ09w?=
 =?utf-8?B?NDAvZXJXMURmRHE0cFBkSFFkZEdQUHY5b2NNUnRVbnlvdGRkdCt4NzQ2a0I5?=
 =?utf-8?B?UkRhWmluUzdYcEVqOXVhdzJFQ1lUcEFzWlV6ZmxUbllnZU9FMUQxKy9LT3Zy?=
 =?utf-8?B?VVhrOHlRZ1FDL1VyY2ZQL3FIcFNIZFhybWJMeGQ5dVVWbVc0QzBNcTlvMitu?=
 =?utf-8?B?cEVRVFZ4R0JRQk5sQmpTU1k4QTZ0NVdkMUhrMXAweWlOZWh1QzFOcUVrSXh2?=
 =?utf-8?B?R0VuOFRRQndONjRsc0JLekp5cmlFU21uVW10aWR4eFo1NkwwWW1GVEdlNjR1?=
 =?utf-8?B?cU1uejkrWERYaU9YNkpRUElESUNlK0RQbW9yeWhsOUJrQ3ZOYWFqSXcrYStU?=
 =?utf-8?B?alFlUnN3YWdxeTZXNXJ2S1BaUG1xdk94eFo5OXdiZmZxeDJmWFJJZ08wZDk2?=
 =?utf-8?B?M3BHR2RhTWN0SHZrS0hUQ2ZKN0RmNGFqaUg1bXpKcG5tUzNRQjdsWEg2S3Vl?=
 =?utf-8?B?VmR5MGNHVUZtaHl0Y2FqdUJrWGJYd0F0YWlNbENYVnRpcm1TUXFHZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 605ad890-f53f-4908-cc30-08df674ab1c6
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 14:31:01.8408 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jrrrz8daiUbz0bdVDfPNN/zn1ePyIVnAtH+HZrlmeIj19v3kLVCWlrHZl1Q+Hvri/hMQTYCRYFX7Qnvh1V2EwA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P265MB7882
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 30, 2026 at 9:49 PM GMT, Deborah Brouwer wrote:
> On Wed, Dec 30, 2026 at 08:50:20PM +0100, Bohdan Tsap wrote:
>> None of the dev_*!() calls in Tyr end their format string with '\n'.
>> The Rust macros, like their C counterparts, don't add one, so each
>> message stays an open record until the next printk and can reach the
>> console late or be merged with the following line.
>
> I'm not sure this is correct. For example take the dev_err macro in
> device.rs. It calls:
>  Device::pr_err()
>    Device::printk()
>      bindings::_dev_printk()
> then in drivers/base/core.c we have __dev_printk()
> if there is a device then it calls dev_printk_emit()
>  which calls dev_vprintk_emit()
>    which calls set_dev_info() to populate the device info
>    and then calls vprintk_emit()
>      which calls vprintk_store()
> And in vprintk_store(), the dev_info argument is always non-null along
> this path, so that the LOG_NEWLINE flag is added automatically. And once
> LOG_NEWLINE is set, prb_final_commit() runs.
>
> This is also consistent with my experience running Tyr, where the device =
log
> messages have always appeared on separate lines and without any obvious d=
elay.
>
> So I don't think these changes are necessary? Or perhaps you have
> observed some different behaviour?

Yeah, dev_cont does not exist so newline is automatically added by printk c=
ore.
I really think with Rust's custom debug impl being available, nobody should=
 ever
use the pr_cont and we should just make LOG_NEWLINE be added by default and=
 stop
caring if trailing \n is there or not.

Best,
Gary
