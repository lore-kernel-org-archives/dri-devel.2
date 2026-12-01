Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34BA8606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fRRPyY5V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9889610F956;
	Tue,  1 Dec 2026 14:23:39 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011062.outbound.protection.outlook.com [52.101.57.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 513D310F95B
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:23:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ywjuVsL8NQdopQIKZKoy3yvga7H2HXzPp/voaN3sx4/4upGlnFuK9VntUSuEqVTr1LHK8zGIkO61kIX2WcJbA8RAslbC0y26r+ZoblaolqNPOoU9wzndi9BhMIXYLXoqTwCaA6AhUQCvCX+VthuwZGosy49hTh/S0pMyPPnM1Ksmtyo2L775uYBe2MmS7qT2z7/hYYRzL36vAGk2FsPj42I9BEhrXdX1phhMFI2lFsOnLCoQAcSLh5xSsfuy4EVBms+5Mvn1G+ffmr3bxs/Ar9t0z2o5u5ACii5msIipK9RBq1HGNNnBENhXJ3gSVfXauyZJnuLGTeIzwFxw1KG/2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PlX5yXrNH/fGSDCRrb+Tm8O+xExNZA4LYG+/UmyGdG0=;
 b=rOWxoV8VlmL7guP93IXfTUCTYwD6YCX2EhuThHWCsyMt3K+vrxviyHCI6QiCqATKiiXREEDq6sNT09bMQnpJ5oQgCNPJWRZLnb/Ohmo2VryfgT1pQMm3jtWlmOXZtDlWpH/71veVuIH3YMhVA2pGBLQ939Ms6An3ekoXgisRLRshCvITqkT9xEL/mYSM+ZTrw44MYGzV3cfCZzn2XHwb11z+0uxOZPjgji8LXmFIMx7U0+7vx4aUc4BYIlhATsLN/QQLMmZy9CsyyHDCBRFnUTD0HebKiB5inlUKGPhYXCwe1VEq8AMM46HiJmKdZXOR6n+Xskj5B5p7y/BJM1jJcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PlX5yXrNH/fGSDCRrb+Tm8O+xExNZA4LYG+/UmyGdG0=;
 b=fRRPyY5Vx9tX3vTE04cY/YUhrLr4HOCG9tiTxpjRVJ6KL2fw2rNS57N99wO2UrwGnXy8cXq4dgqLPX4X1dO0KcuX5AKltjp1W1ShWLICMIF4/MQF4vARb9/avY1buZm31QVncKC3P9Ccm+hWRROpCTp065En+KP9pX2dCa2ZgiMISWcrrAWI6aRKD5/UAK6EU6XCTJMbOS2ukf1lDASYnJvlyvhctQNYMU1VYJFj5dQzYGDYTh9Xv+qa5gVWalMNmSltWwczk7M7YSnFJUddM9t4auJW45RD1b1AwTW3sT6E9HdIZWk4SeArqCmmv3Wy5G+ydCNLmEBJenfjuMPXig==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by LY0PR12MB025421.namprd12.prod.outlook.com (2603:10b6:404:205::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 14:23:29 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 14:23:29 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 23:23:26 +0900
Message-Id: <DN9GPYTB7BMN.24Z4B601BE62W@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 00/14] gpu: nova-core: merge `load` and `boot` for
 falcons, add load+exec handlers
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
References: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
In-Reply-To: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
X-ClientProxiedBy: TYCP286CA0010.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:26c::18) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|LY0PR12MB025421:EE_
X-MS-Office365-Filtering-Correlation-Id: ecb5708f-950d-4823-c2b8-08df4fb6aba7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261026140227099003|261028144727099003|261021121427099003|261022115727099003|261022075727099003|261102123227099003|261022105027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: guejg4jva2SlRFUcj0OyCgElycxIkMJvXRFgHi7yaDIUy2ZCTWHm63UY7GBL4PCZq/WTUQ/SVBGnmQdGUHlWzyFjY1Z0wBhUpkm1XBga3kYWq5+LTp4zEzcxVp5OOMCqW8a27TAIn2mXbIrt1Hw0SQCXSH4/BkKyshaz/KU6VnwkXpVq0CB0QI1Rl3W1i25+kU1wPW9rV31EhC6RV+utF9bRtOTWvYPTeMBntQ3/xF+fIEHIlT9JmvzkRs8RexdViwEVlCj4dRXoMHp6B4nPDqPLQk52bWh3SnjIgqVgyVRbTL4xl0BPEkkFDzaAOyh0u3DNWEl/oXSceQ59shIIAnMZ7NBDkSdmKuiNvDieY2dZeY5LCYb71pmVRI6xcAXDyFICfODKOF7cFrcqC3STvuoBa536MAzuA/3hrxQFWMboOA3nwhMeJC88Graj+i6yL+qrKo6Fb8Ys7K2sicPAoslo3jdvJSgfXFjULjIRh9YEBHhOVZByoTPVxB8UUTiWDRmhATzzFZOWyYRAmRWrXUQWQip98CdMPhEnQ5DBsylMG0Omlurj/lTfRLIimwip/7C3yO+6SzScGzym8PFXYGYhb3W2vBc/XSV+irwg9c6V21qrFV7JXjX4l07a44ouOJ5Vvwu9N9xloN6k0DUhw8UMgI0vXanw38d2qdBOzBU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261021121427099003)(261022115727099003)(261022075727099003)(261102123227099003)(261022105027099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Qlh5ZUp0Qm1GRkQwMmRVWmRCc3dXUmdTelBpU0Mralh4N1JYVlRXZWhxNzZr?=
 =?utf-8?B?dXJGU0FCZ1Y5ODROWTRSYUJXcjNKbGYzM0p5UzZHdFpPYUNML3dMT1dMU1VK?=
 =?utf-8?B?Y1NjeUFwR2pqVStaTXZUYnpCL3FmU0hqL24wYndFVzVzMm1vVCtmZDF1Zkc2?=
 =?utf-8?B?QjU0L1c2THB5ME9vSmw0bGxqSWo4ODllTDJvL1Z1cWdVdVJTdVRnTXVWM0Nk?=
 =?utf-8?B?eUZLa1dhN2U0bjVkcWdyOWZ3SEVFRUdqNzE3T1gzREkwQ1hxeXdDcHVFeEt0?=
 =?utf-8?B?QWhGSnpkYjNzR3RMcDNEZlowKzBubjJmaXBGWEpaeWJ0UGJSZTlMQllTNHl2?=
 =?utf-8?B?eVgraFB3RUtNSXFFaGpsc3ZyZWZ0QUpWT2RYZERyV2Q4WTYwOW53bG5NOUh3?=
 =?utf-8?B?aTlaYzlTTTdBL251NTczd3RFRmxiakczOWN0NEVXSVJSZkdNNWxxb0R3bkVV?=
 =?utf-8?B?TEttM1RWaW5MRFZCaWpWdVRMelZrNW44dUxZVFRxNEJIOHNPeGdNSGJWdjFI?=
 =?utf-8?B?aTRWbEVOdlFITE1rSm01MlladFczSTFBK01LTkhRYWhRc1J4WlhFR0E3dWw0?=
 =?utf-8?B?djFEQUQ4TmwrMWVZZGRLQ0xOUXErV3dySC9lVnJwVm5hWG9LdlIzbUo1cUh3?=
 =?utf-8?B?NWw0dnZWVmQrRW1WREhJb1NvcTFxM3dYSmxVMytKZDM3VkxGczR5L0ErSHl6?=
 =?utf-8?B?dmdrVDBvS202TytxWnFWOGcrUlhjelZPUERvQUhLVnZHM3hJclZwYTBIeUdB?=
 =?utf-8?B?YXdGVlBXU09henhwcE1HNVZSNXVOT3BMb3hKM3U4VXdLbkhTMXNXMXhDNU9q?=
 =?utf-8?B?YUVFdVdXc2R4WWRycmNQQk1ZR1pZaWtHZk1xUXZDMGVtZjFnREdWN1JZVE1U?=
 =?utf-8?B?NU9mMW9HSGdIVUVQYTI0VWVObEtMVW1RQTRPUy9oV2hWZnM2SkY1VVdMQlZB?=
 =?utf-8?B?YkxTVndzbjJyZzBWc1IwL3RKbFA4amtLWXpUQzVDLzZBdUZDcjFHeS9aTHVy?=
 =?utf-8?B?ZDdpTWJRMHV0RktpK3AxTHJUQjQvcG5OTFJyZUhNQXh5NmdnbEtxZWJ6eXAv?=
 =?utf-8?B?WVJjQjA0RGhwcDJVeTJyakd4bkUvSmFMWGRlNVltRkhZOERQY3BudmxFTHFI?=
 =?utf-8?B?Y1ptNGZMckFNMWFGcUdaRW53QzJtRmxvVXVYdUEwT1kwL05CSXJ2NTRuTXRZ?=
 =?utf-8?B?VTE2ZWYyTzJOQmtUMW9NOGtuYWQ3ZDlBNUJWVVAyckNBd21lem9YZEI3Smdx?=
 =?utf-8?B?MG9LTmFwcy8yNmg0ZXBJRkF4UU5jb09DK21oSllaR0xLSTYxa0ZiQWRPd2FK?=
 =?utf-8?B?Q09JRFVsdFBVU01VMU1pbC9Ub3IxWkpuY1RHeXZ4ZTgxemhzS2JQTDluOHhP?=
 =?utf-8?B?WnpNSWxSTC9FNkVQZDF6SjFUTDZaTW5WT0lXWHRTRmcxZ2tlSmJidVN5NFNP?=
 =?utf-8?B?TDZnQTIwOEd6akVaV0VVK1NUdzNQdlc3RWozYkhwSUQ4bkdBL2htWFlXZmRB?=
 =?utf-8?B?QUZBaXhoVlE2azZyM0hGcmRiUG9VVEE1ZWpHTDlyRTdNQ0NSV0VXNTZjUEMr?=
 =?utf-8?B?Uml6eEU2NlptTXk1c2dkbHlkM3U0b3dxK1g2U0JyTVB3RGppL3ZhNWFxZGNz?=
 =?utf-8?B?Q1hNL3NqN2QzMGsyUEs2dG81MHU0WSt0OHdPalBvSlFmdXBTZFVDRjlENTVP?=
 =?utf-8?B?N1h3WG50UXhlRVE2MXB5Zkd6WFlJWTFSQ2ZXOXhwd3RjRkJiWnluU0dCK0RQ?=
 =?utf-8?B?ZUtaMG4zNmpkaDl2SlBadlgrR3dIby8ydEdvaUhQNzdkWEpSMExxeGhoWGRj?=
 =?utf-8?B?Z25lcmVTZWt4ZERNcDU0a0NIeG8yaUd1YWVycmx5RmRSd1hBWWtpYkV3QVkv?=
 =?utf-8?B?MUphV242U2hBQ01DUzZ5aHE1OFg3VHhHV25xalR6MzdIT1BZck1xdHlOYVdy?=
 =?utf-8?B?STFBbUo4Qms2bG93eGg3YlFrUlNEdTM0c0VTQ3F6ZW04a3d3TDlCcG8yZGdn?=
 =?utf-8?B?SGpBRkY0Yy9ZNzExTXBlZGdhbEZUeXdzcE9KSHJCYmxkdnNlZEtGS3UwdzF3?=
 =?utf-8?B?eGt4UUtJbWxSRGtsVWROMHRDdXhvNVE4TndEY09vODlYTFFTaVhJWVlKckVK?=
 =?utf-8?B?blFDRVZYaFNROUZFVnRidTN6ZVN4WC93aGlWcGRtMWRMRFMrVStnRHFvU2Ji?=
 =?utf-8?B?b2ZYQUhJUDMzOWlqdUQrZzlnRHRSdjVpYXgvZHZvUndGb3d6QXIvYVp2TEo5?=
 =?utf-8?B?RGJKbWhsZ0Q3dDJla1VxcUFyWGp4MWJhQmZrMEVwcEIvRmtLZitHZ2ZSYkRR?=
 =?utf-8?B?UmRxdkZOWTM3TmdCNG4raElydGMvMXFNbzdJNVV5RjhQZkQ3bmcvUklhRGxZ?=
 =?utf-8?Q?0JKepjssSFcU45AV/Itlfc8vkpHkDc9uacOeYNdJXw2Za?=
X-MS-Exchange-AntiSpam-MessageData-1: b9E2bjIsnvSJEA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ecb5708f-950d-4823-c2b8-08df4fb6aba7
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:23:29.3860 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EAc064bZpfdOgQUvOZsz0NuQry+0b0eE34vE9rzf+eocDltx2ncDyXc3HFNaQjCdLRZ6rH/i2ZB51w3zINmo2A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB025421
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 6:28 PM JST, Eliot Courtney wrote:
> Eliot Courtney (7):
>       gpu: nova-core: falcon: program BROM and BOOTVEC in `boot`
>       gpu: nova-core: use correct offset for imem in `BooterFirmware`
>       gpu: nova-core: remove some dependencies on FalconDmaLoadTarget
>       gpu: nova-core: falcon: separate staging data for DMA from its loca=
tion
>       gpu: nova-core: falcon: add `FalconImage` for `FalconFirmware` trai=
t
>       gpu: nova-core: falcon: load the firmware image in Falcon::boot
>       gpu: nova-core: firmware: use `zerocopy` for `BootloaderDmemDescV2`

These 7 commits, pushed to drm-rust-next - thanks for sending the whole
thing, it was useful to get the whole context.

I will have a couple of comments on the remaining patches, but these
ones remove 150 LoCs of convoluted Falcon code, so I saw no reason to
not push them.
