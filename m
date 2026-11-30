Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C917760A382B
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W2l6tZqd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08CB410E2D0;
	Mon, 30 Nov 2026 12:56:16 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013029.outbound.protection.outlook.com
 [40.107.201.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8EF0410E2D0;
 Mon, 30 Nov 2026 12:56:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lYOXeSyhamSP7Tzzd1tAJ6lpi+UL1Ykh1a9GYrg7C0a/qxpwaLZpC+UNWMYbgox9QVMQqtn42nmcvHH3y/eZeBlqj5y1yU/7eanAdOq5fGJaOC7k9nlLOYhHXDU0aK7GzusfrPo65u9n9n8/Z8sHGBeJ6ms6quZceldLqWeFF+R7yl6RHj2qJkB1nTjdr2nj25aR/eNx+yRpyO3YZhJL3RlTs20zZ+GApSIh33vJ/nBx5juSLWqusUeI2ov3u1ukETgepF9M8cE9sL0CUVoZMQOKrtx8oLsDkbRJyES1S6UtuelxzFbMaL+Sjbssr54OOnjGWY4bkkaDiYA5jr/aDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LtfTXC/ftG/PfzeY2Z9jMt1w9RItx9VtyLYe6PAeJaE=;
 b=KFpgwUHdujwZsFq1WRs4rq33JsGaiOnn1rnf/7R18PA/1yfR1WWmLxZz+UFIQHtDxkQMeKxbMDXHHM/am7D85oxMMV0shHjXttigOHqkWzWhxpEZB9H2DRmZ9t33rZoVCeEigM06ruv5YqJ5UH/0inRj2qi3TLG21bfYZ9l5AtNRkbP1WeWKLkl8fZ5LVYb2mztiWcalByQfp2oseLL+zXCsgbDJVTCMpf19ivJJZFYGkVie8fJA9N7fdrEYJkbXLLCZWmm1ccyigeuEh1wgdmDdTfTPerursJly3UtT9gFAoT+evOF0Hk4YS8NVYkQlH9O95GVpZ5ui2JAkqL+VOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LtfTXC/ftG/PfzeY2Z9jMt1w9RItx9VtyLYe6PAeJaE=;
 b=W2l6tZqd9IoODqJbQtdINJH1GMwGCWjfL9I+FWBlCZ0keWnm/JNfjqCaCZpSBm22bCG+chAVg1wKsaHXlOaTTpTXzoGkagNO1Fs99tdiyI8O9PxhKQPLkUvcWtgTNvCceJnCXjLTc38s9qcZHCByHfZShuK7jq4M2ozba3ZhuD9+tXi+aQhwcY7o/S9+c1qN34P4djYqk+SurXhejS3jSnc+YtKDn017KXsWSTBgrc9WjvNllMIg7aeb8WFtLbQhy3BA+nW2A7DNwDW2DzjZuH+qlcKuHpIL2GTQaar8ITpsqOzi6OTODcmy/z8+CSpWaDDDoJNFw3SV1XtCJpwcVQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 CYXPR12MB9317.namprd12.prod.outlook.com (2603:10b6:930:e2::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.13; Mon, 30 Nov 2026 12:56:04 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 12:56:03 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 21:56:00 +0900
Message-Id: <DN8K8HBWLG0O.24DEZS253766E@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <rust-for-linux@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-pci@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 3/3] gpu: nova-core: gsp: send the PCI domain, bus and
 device to GSP-RM
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Yury Norov"
 <yury.norov@gmail.com>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng"
 <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Bjorn Helgaas"
 <bhelgaas@google.com>, =?utf-8?q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>, "Alistair Popple" <apopple@nvidia.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261127-nova-gsp-dbd-v1-0-0fb5f7c2ce63@nvidia.com>
 <20261127-nova-gsp-dbd-v1-3-0fb5f7c2ce63@nvidia.com>
In-Reply-To: <20261127-nova-gsp-dbd-v1-3-0fb5f7c2ce63@nvidia.com>
X-ClientProxiedBy: TYCP301CA0087.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:7b::6) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|CYXPR12MB9317:EE_
X-MS-Office365-Filtering-Correlation-Id: ef1d3e8b-c1e7-4073-9675-08df4ee14aa3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|7416014|376014|10070799003|23010399003|921020|10067099003|56012099006|11063799006|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: rQcHww/Bklnbs04pX+yq6Albv5mByxKfAu7x+tRJTghpqiqJNpwNZ2R/NTVMGZZiOLyvE3lccTAtKxayJlQTL/Fj1gDsa5U8fqn68o5Nl5U/clFOOobxlAXy7Fq6IFq/SVMsTfMi15fsWy75TPOhbXu77oj7PvXimJVztaB0VKPm/0AKuyxGeYM3BlIlPVeqf4+tOViJwcD2WfDwO0XfBE5k2lZm6EHJuql89thxg1fvhEOpjnhMxy3S4ucqRS9vac/N8+4wtAbgIFVJXnaAMZkX7LIcjTcijOdyLAo+ZckH90jIA9RmWoQ7Y6oii9vaOIX6E5O0o5TJkJwTX4FblaubaFEpm6ePhzNThPWfeA99Ts/xVyxY1URycE//caNOJSTx1G8F9l2CwmPaWboizqIp2yiQQv/zPvLVMDJCTM0ax1rrG8I2Zj0dFlOIwDXdAdO5H48qKdb67gty8wjbSAdnoxgWygTgHI1dWu0qfde5MFwR7SyGrgd3WOCvEJq1FukKaGsA3yF4P3GfDoAcxL55xpRDXomfa1/vDWjK6ZgnupRyS7xhybgBomSOgUMToVwRJSfThjacweKAmd8XQYSJg076ivi1BJFwUEPpYdJgx7IidGk/N5Hb7jX/jmK/7kiC/hwwzFE/I+CJ8hz9bnWpNvngNBciEUdHYwfrk6Q4M7mJpcSO4SoR7eiwE33YVCRLQBJdCbtPEQLtkdudIA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(7416014)(376014)(10070799003)(23010399003)(921020)(10067099003)(56012099006)(11063799006)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RDhraVFLREg3ME56SkdWNUFZZ1kydjN1R2RmR1AzNU9XSUFaZ01acGJVTVlZ?=
 =?utf-8?B?bnRCRW1nQklUeElhVXczQ0hwcERyK0traXp4QnFWbVpMemlEeDBpdGllTWNF?=
 =?utf-8?B?SVBSYlBGaXNaN3RFdzNiT3hzdklqRmNLeEE3N2lwMjV3UkNWNWJMUzlKNnd1?=
 =?utf-8?B?SFZIQlp6MEtqMkJ0SDgxQWI4RWM5OEI2UkFzcGNodFBoWVFJbUpORXAxNmlk?=
 =?utf-8?B?V3FHeWxzekNTNjBpQ1hwYmZSVmU1a3BhTVRHb3NhOXUxMEllSVdyb0YyVlVQ?=
 =?utf-8?B?KzkrQzBELzE0ck9GSE1vcE16Z012NjZicmpmelJxTU5SSUYwVlpUNW9iakVw?=
 =?utf-8?B?MU1idTRWVnRoQlNhRmRmVi90aXJDV1NHd2RxWUpWdEJYdFlIejZTMzNQU1FT?=
 =?utf-8?B?UkF1NmVGRTduTEovUFlEbmFGcWJkUTg3VDdwS2pPdm9CZUcrdWF2UmdtNlh4?=
 =?utf-8?B?ODRGSjVZcWFsN2RNN2ZIcTZxOXMyanE4ck81b1AvL0svdDJKM3VOK0d2Q0xD?=
 =?utf-8?B?WTR2RVBKelhOcHFNY3NxbkJwZHVaN0RIUVRLMW4wQ2R1R1pSN2doeFhhMGtH?=
 =?utf-8?B?bFpNSzZwSlVkVkVtY3BNa083RGNjTHUrUDZNeGpwMWZweVNheFNHcHdJZzN2?=
 =?utf-8?B?VEowazE2NStLVVBaVFdqOEtUUjJxdWJ4S2k4YjllaGd6SzhUNkJITElMdkdI?=
 =?utf-8?B?Zm9WQkFSSnhJZTZXYnc5Y2dGRXhZdFFNcCtYYktsczlud0g5SExwdUQ2L1p6?=
 =?utf-8?B?bzhQRG5ITEw1QTRIcXpqVzJEZklOd04zRHBlWTRtTXIvQTdTZllodHhYUTVX?=
 =?utf-8?B?OSsyblF1ZDZ3aEpVd3Avd3VJWVkxQWxOSTFURUIwVjUyTW1zclRjY1NuNHl4?=
 =?utf-8?B?Wm9lWUNPM3pNUXJpdUhIVVBlZDdwZHBkbDliK1FTL1IyRUd2UE5IMXpKNy82?=
 =?utf-8?B?b01rbll2cjBKK09JcnNIdDVxZVlmM3ROend0emVqNEdUR3FyK3RRZDlMaXlT?=
 =?utf-8?B?Zlh1YmZUZ0Q3YU5MOVdQV0pHSnVwOStsYmUvWm1LVWZIUTFsODNPNEJ1RGpu?=
 =?utf-8?B?bU8wcEZoakVzd3pNREVMUVJndGEyNkZqa1p5Y1o3bEdwb2tyQzlJaWFLWDUv?=
 =?utf-8?B?NUdTb1NKZWIxdVlXQ1BES1BHekE0K3FiUHk2RlUveGdPamdHREtXQXJKZkhF?=
 =?utf-8?B?OE5adUlHeFhFeWUxZ0hpTVFVdnUwNUYwemFZSVE2cnpwLyt3ak5PemtOekFQ?=
 =?utf-8?B?M0FSMkhoSUJLUWZoNzZCVy9NYkpQWWJGdjhQSlB0SXkyU3RMQ2d1K3FWcHg5?=
 =?utf-8?B?N1E3Z0tSOU5mQnQ2Z1RwYU5YR2ZPeVJRUGhoeHI4RXNKa1pBOFY3SXM3TUEx?=
 =?utf-8?B?T3ZjbzRoa21kUi9qMlZodEIwRTJJa2NVRzcwOThZeE80RHZEbTIrd05iS3h2?=
 =?utf-8?B?UXA1L1BGc1JHNWZJTjE3Tmg3b29Fbk56OXpaR0VEb2xSUkJIUnR3MzU3Z2Qv?=
 =?utf-8?B?L05IODhnSzJJdmNSQmhreG5zTDUzcVVCRTRhenZpTWhsWUMrVkdjZzZuRTA2?=
 =?utf-8?B?dUhtTkdTQ3FXa3Rpd3pKb1lWalcrVkROSnBmT0gyUE9ncXFsQjRQeVNxdHVx?=
 =?utf-8?B?TUxvdDR3b2RkdWhiVXZXRGZrb0twendiV1lNbHFxSUU1Zmw2S2t5WVJVVk9a?=
 =?utf-8?B?QThtc0JwM3lxRlM4QVF0UG9Ea3F1RDNkVnpidHd5N1BlVXkveTdxbzgwZ0hX?=
 =?utf-8?B?Z0prZ0hxMHdBTEtxWVRtV0hyVmM4dVk3U1U2RnVoMjIzYzluVE5RT2pSOHBE?=
 =?utf-8?B?VnVZRXhPWktoSmNnR00xVlFSNE5XZ1ZTaWVXbU8zUzZOTE0yWnRTYnRTR3NI?=
 =?utf-8?B?ZkJ3U3hGL01JVEs3OUlmckhpM2tXQVRvczZVK0hobkVjL3U1anB3NmY3OTM0?=
 =?utf-8?B?dm9salBBM1E3WXdpaGt4a0ZUY1JBZ2RhVHBrTjNvWXpmZjA0ZlJCeTMvSzNN?=
 =?utf-8?B?d0tNeE9DZnBYWWVRMUNQVWdjbk5TeEtSN1VaVTRGQ2kvMHU5NXg1RTF3OU1G?=
 =?utf-8?B?ZXBFOHlOWWVKa3ZoYkhuZnVXTHUzeWVCKy9NK0lBcWxJYnhmd0U2eCt5eER1?=
 =?utf-8?B?REl1bjFXYTJRTjBHSHhQZ2xNbWFIcEVQRi9iVmlETW13Z3RaOWoyWnFZajYy?=
 =?utf-8?B?ZFlVRXRGQUU1V0U0allZVGwrdEFlVjdSejk5UW55bWFObUNwTzd1SHhJanNJ?=
 =?utf-8?B?ak9iY3gwMDVXT0tHRU5FOVpOSG5CbXQzWnhJbW5Ic3RTV1E2RHJuTmFwWW1z?=
 =?utf-8?B?aTVOM1ZzSG9SUTlmb0tQd1lpOVk2TnQrVW1BUEdUelI1cFY0TGdYMENCd1Qy?=
 =?utf-8?Q?8dqQBDdXucE0rAmI8sAYoTpXyejH5dhWydh9kof+iKSOu?=
X-MS-Exchange-AntiSpam-MessageData-1: L1uBEwJJIGu45w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ef1d3e8b-c1e7-4073-9675-08df4ee14aa3
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:56:03.8453 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9PXPq3YFX4cSIFLA1/Cm3LsbxW8NOozYshE3+cpmXPsCtBjjtspFF8M1Tmm49ghhTAX8P1Mii5Zq3LVDIqJszg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9317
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Nov 27, 2026 at 8:46 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> Open RM sends the PCI location of the GPU to GSP-RM as one word, which
> gpuEncodeDomainBusDevice() builds: the domain in bits 63:32, the bus
> number in bits 15:8 and the device number in bits 7:0.
>
> Nova-core's system-info command sends the PCI device ID in that word
> instead: the bus number, the device number and the function number, with
> no domain. The two words are equal only for a GPU at device 0, function
> 0 of domain 0, so GSP-RM receives a wrong location for a GPU anywhere
> else.
>
> Send the domain, the bus number and the device number instead, in the
> layout that Open RM uses.
>
> Fixes: edcb134264f7 ("gpu: nova-core: gsp: Add SetSystemInfo command")
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

