Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E90606A32F
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=U2ae5o7G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F4B110E522;
	Thu, 17 Dec 2026 11:12:36 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011053.outbound.protection.outlook.com [40.107.208.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49ED010E530;
 Thu, 17 Dec 2026 11:12:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DSwSl+u+gANPZ2CAy7/OMfW1ehiGZsCxrJAl+3T3Pus9DttoCDlCTTxMxR8tI8+IlZJGgydcgXGwtbSb8gZGMuDdXixTFfizrU6ZGohkH0y5lNyjpsgUIi6zBz0gDBIGdRImBcyco6AhnG9Th2Bt7pSEj+nMk0i4ULr4QVuPEWjXf7y5WaG7OEq6397m40ZL16/7GNZxy8qyItSbp5xUoXVFc2qgFKr6L1evpGvhoWo5c7FEL3fTn/C0XTFRQfAvEdaC7aRQ1DbyhusgDVQE2+ljYmFmRMnYwNFRhKVHj12/HxzwjFnE4uVUSByyNChwV22TzlOk45XeP7f3xXChbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1El/cYDadyYgDid87TVesNwd9jQduVZSwRXxDJbY58E=;
 b=Bn+WRlaHr2HGOh9mJz72S1TJjLZ59I2qDVqAN3YWDvNdEYVGmEsy7aOSy4Fxeask0djI3nb9h7y+FhFU6oSXfamRsTpdck4+H8ZMOxwCLjyC8/f4EE0VvkqML6+hNY9aKqcSb19fpmh9/Xou8CZahuJdAageEHbH2sNGjGJ94EmSrdd0VZTOfhHGcQHO5Flg0XvWsa7auqMq/3PLDbfSV4/4YeXg6x3NUbmiJB3jQrzCUJqRIXALcMbqj85R5ZWRB6hE/TEzXR0cFW6KmRpGlXQrOsUhqnVy7kYrU9WJ+SF2v/uNR3PP8ivZI00cZl6pyAgk6/FBf3Z9SECwcx/OHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1El/cYDadyYgDid87TVesNwd9jQduVZSwRXxDJbY58E=;
 b=U2ae5o7GgmBToMRKC6TxyP/wyQNvT1xSsTa/IXw/jbl7MDnxXG755R6qs74VzThA8KmsSvxBY0+9L+13STjbkJ07dCF/syNVGXqPeE0f6FeH3ApfMdL0H8Lco3L65d4tABJlqEc1bW8V9ItQck7/AhVpi7bUzfuWaAFEehb1+Y83uaztnd1fubPRHxeg2wFBiJ0Ceb5N0hx3okIwWpjxLC4exS+6duBzv5evZIg1QLnrZigTXh/RP/WN6cuNYWctEja27EpCnDYHa0AdNXOo9SyIJKhFsk75UtgmtgGMBBvku4qi3D//DwLCuclCzXM3SSmGoJyS81NJhPOgvkEcRg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS5PR12MB378793.namprd12.prod.outlook.com (2603:10b6:8:47d::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 11:12:25 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 11:12:24 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 20:12:21 +0900
Message-Id: <DNMYODJ1SPNQ.HLDLS73W7LR4@nvidia.com>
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
Subject: Re: [PATCH v2 14/17] gpu: nova-core: switch to the r000 GSP firmware
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-14-0b869dcbefec@nvidia.com>
 <DNLZJH1A73VY.1VHPM1MM7FBHC@nvidia.com>
In-Reply-To: <DNLZJH1A73VY.1VHPM1MM7FBHC@nvidia.com>
X-ClientProxiedBy: TYCP286CA0346.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:7c::14) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS5PR12MB378793:EE_
X-MS-Office365-Filtering-Correlation-Id: b7a32738-ab43-478e-aed7-08df5c2ea094
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|366016|376014|7416014|23010399003|1800799024|11063799006|5023799004|56012099006|4143699003|6133799003|3023799007|18002099003|22082099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261026121527099003|261009223027099003|261022075727099003|261022113327099003|261026140227099003|261022115727099003|10067099003;
X-Microsoft-Antispam-Message-Info: G+l6t3GYVkSyjmojbGKzEOxFAsL3x5jLrMqc8R1NH0Ehj23jhDgYLubxC0TUCd/O7hyyAL3dyZlqWXSufMSaBfEu4MiDBP0NG1/46OwUnL9gRHbMnmh4FuYf1u1oZO2DE5bM62mq7thZ4TWB2L1yjletwYDWv1EmlTWoJz0FkJU8usXElJOoz32YZhy+aTM4yZybUqkpSiBijD2pJgWle/2aijsYKQ72yg2PgZrwX018MST8URR4oeyMQ/96c0+xGJKB/QFrAm7SNQsVbsryc4LLTzWJTc23H99t7HlzeRETMzAx6lhYOoknJ7wIHT9yZHHwJJW2dlJtldCk27/Ec3VARKKmobcYHONZRJu0wuQwsyF8NB3SFqPRvR8omSgKZ6r0pVnOTXqrrNAWHsxhne/nNueeMw383x49GPMOPfoT0Z/uNnzW23qB9Lp8z/7lzePdpC6aSYs3AKWo9jY0PojAhKUqXB/5hEvT7jw5/nU1GBHtGScEYQZ8aLbRNKiqr1DNLCa4pPrbRHHDfsBSVFhgiN/92HGAspJ67b/nLs6WafyQg6kr5Ge/dhXkjn9EJHFDW1nEFSGO2SZnmxT/pgrx1Egy50EppOuNgV2Zhjk/InAUCgPViBIkCXzDy7e8EBqwO3vRqKEjxcvse+ejbSFtY2RP4Hjdaad2vldq538=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(366016)(376014)(7416014)(23010399003)(1800799024)(11063799006)(5023799004)(56012099006)(4143699003)(6133799003)(3023799007)(18002099003)(22082099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261009223027099003)(261022075727099003)(261022113327099003)(261026140227099003)(261022115727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bG5QQlhJRkpJbEcvTXhZVGxjTENaU0RaaGhwQ2x3QzhnR2Q3aVR0SDhOS0RZ?=
 =?utf-8?B?R29XcEdEYzhON0R0V0k0eFF4aXNQMkF1OTFCWGU4cHhqYTF1bEhXbnY4Nzc4?=
 =?utf-8?B?RzBOcUZBUzZpcmVoY2EyekIwaE9tVmRzS011WVRlWWFWZEhMaVg2b2J6bHRM?=
 =?utf-8?B?YnVSeVFRVTdabm5TN0xxY3o5TFFNWHk0dThBcGFCZU5ub0hMZnl6dlZhL1Az?=
 =?utf-8?B?Zk5PclZkMm5rR2hxdE9ackpEL0xzNzQrVlNwaEx0ZzV5Ti9UUTNIQ0lGRExS?=
 =?utf-8?B?RXA2UXZRV2pwVXVmUlp5eElzenc1UFZ5cm9oM0M1RW9xeDFHNGh1U1dJQ1BW?=
 =?utf-8?B?bEhHbUU1eml2MTNFWFNyRmQ1akdyU1cwNmRQUFd2cVNpZjNENW1uWXdwZUF2?=
 =?utf-8?B?UENLakN6SGFtajRKV3hXVzhGT0ZvOERJSU1uWXJBZHNmOWpwQjFHd3BKbWlu?=
 =?utf-8?B?Uis0ZlI4QzVqRVVpcTZVWnMwZGJtZ0VpbS9VTytabGxtcVIxL2wvckJyRENG?=
 =?utf-8?B?K0Y4QmpQd0RUbDdlR0FoR1VYMXpBRW1pQk5tMnJrakJRNC95UjErWTI4M2di?=
 =?utf-8?B?aDN3ZUR6NWc0MVlmbEV1M1R1cG1hYUZwZWFiVEVQbzJ3YTR1WEx5eEpmOHZt?=
 =?utf-8?B?TGF0Mmk1RnlBOUV4M2U5c1M4WWlPOHBGd2xRU1Q0K2N5WTN3b3oyNVFBTkVP?=
 =?utf-8?B?Z0RZS25TOC9GMXU0RkUvQUJHS04rMzlIV3VNcC9pMW50VlRxMWR2NnJSZUkw?=
 =?utf-8?B?VEJoRC94cnJWYUdwUXZOWjhUdXpWSW1HMUFTQk9MSEtrNGxrc1hLNTFrYW4y?=
 =?utf-8?B?ZUZhZkJmMXRkR2NjZUlMR0YzQ3lUeWZaL3dhUS9uRlZtSnZsTG9SYzM3MitB?=
 =?utf-8?B?T09WZGdMSDJPaHJlcHBmcUcrUngzV0JEZ216VlNXTW1jTWkyTlNkdGNnMUJQ?=
 =?utf-8?B?YjFrVzIvQjlwSjhIVnh1LzB3VnRKbFdNRnYwb1J5NlpLMlpPd05KSzB1Qllj?=
 =?utf-8?B?eVJqK2JMcjVobjZCazdmbHhrTGVJY2dHNk9ucnVwcllGN3JtUDlveEpweUJN?=
 =?utf-8?B?ZG90NUJ3M0lxQWdnMkUrekw0UEpVZnhRTjhlcGFoVFBOVUdhM2lJR3l2MndY?=
 =?utf-8?B?dEJ5aENvaUNJOXYwTTB1UWprMzlVcGhPMG9PK0RlUnlDTzFIRHdkem0ydG5Y?=
 =?utf-8?B?ZzBXc1FVSVBvUVRySDVuamZFR1hINEMwRFdSamdwZk1DUXFMY1BCV3BGYlNw?=
 =?utf-8?B?a3FJcm5lWUxaYUVGeFZxV1BWSzg5RDM2cldyQ2ZrRzB2OTlTZlRiMFIrVVNz?=
 =?utf-8?B?KzNZcFlaWlE3RnVQSTgrcjU1VGIwaGt4YkZrdHZVRkdkc0FzQWZSMzdNaGdu?=
 =?utf-8?B?OEI1UHBQR0hrZWlQRTlLakNBejUrbWtpWTFITWtiSndzMFRaa2psYTFCM3A4?=
 =?utf-8?B?MEY3aUZaQWkxdndsbGhkVm16M3p1R0NxcHloT1JsTURIaUdpTEF1SFhpdGFX?=
 =?utf-8?B?azNyQ3RvUVRFSEFZTXU5bE1aOTRXTTUxa2huZzBVVDdSNkg4VXcydXcxWHgw?=
 =?utf-8?B?UlBGbnB0U2hQaGFhemEydHl4UXM2WmtMYW1wbUpwT0hHZmF6b3BwNVVsMTNZ?=
 =?utf-8?B?RVdRdW1CcERCc09vR1hqRXF5dkY2UVFpQkdzMnd2RFc2L1JJOHBFZ1RISEF2?=
 =?utf-8?B?TU5hTENUTWkwM0lDT2VhRXBOOEFJWnNGeXIwbFRrMHdnNzltbWdmM1BEWVZu?=
 =?utf-8?B?QkdpYTRkTzE3TEl4K0pvYmVGenNoNno0RkEreVJzblp3OXh2TkdsclMwaENl?=
 =?utf-8?B?ckxOc3hCc2Z1eDZsdEpxL0UwcU81TUdNbk52Y215NTAzVU5rTjFKazNySk54?=
 =?utf-8?B?QUVZUGRHUFpXbnN5MlpQNXRJb2tidGpVcEJuVFZza2hUUGk4MGVCZG8xVEVt?=
 =?utf-8?B?ZFNBb0twVWw0c2RIbDIveUJQWkZvbkp4QXpDaWpBT3BpeWozZk1lSnFnMy80?=
 =?utf-8?B?MzRFR0hJaE1pZUtDVjVvYm9rZ1dMbFpBYUU2eTlSc1hraTkremlQMGJjUVVY?=
 =?utf-8?B?YnJXdjQwL2NDcmRxS0R3akR2RDlzc2xGTnZsd0hlZFdhNkEvN3h3R0dKZkpv?=
 =?utf-8?B?NTZQRkw4NHZkTVRWTzQ0bkxvR3VqMVp5UFBTbG9tazE4alZubWR5TEFGbS9k?=
 =?utf-8?B?bWV3YW83NW9sV2trU0JJQVI5RlNHZmN2SDF1OUNTSjhtdzExK2xxbTRhYXdW?=
 =?utf-8?B?M0VsSGl0Q0NLYkpkY0wvaGc5OHFFVzlWS3VabjROU3JIZzJxTVFGT0hXY3BP?=
 =?utf-8?B?U1RuYVBON29LdlVRcGNBYWczY2UzemR6RTZCY2U1WnNtK3BrNnJxV1E4Tms0?=
 =?utf-8?Q?WTkEmjf36hqrPOkRvz3OTF8vDUoRVjGnQLLu/jFUhtToR?=
X-MS-Exchange-AntiSpam-MessageData-1: hIOEpR6PmcdqXw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b7a32738-ab43-478e-aed7-08df5c2ea094
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:12:24.4484 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0+ErMzrS6CsqkWhRAzkggZ9dHtISktUBLSTHDyJpZJGASyKSE6jNi21EBHN5BiLEodzP3J1vpCQhKjny14bUeg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PR12MB378793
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 16, 2026 at 4:40 PM JST, Eliot Courtney wrote:
> On Fri Dec 11, 2026 at 3:09 PM JST, Alexandre Courbot wrote:
>> From: John Hubbard <jhubbard@nvidia.com>
>>
>> The r000 GSP firmware is not compatible with the r570 firmware that
>> nova-core boots:
>>
>> * Every queue element opens with the r000 queue element header, and the
>>   queue pointers are in BAR0 registers, where r570 keeps them in shared
>>   memory.
>>
>> * The GSP_INIT and GSP_SUSPEND commands replace the four RPC commands
>>   that the r570 boot and shutdown paths send, and the reply to GSP_INIT
>>   replaces the init-done event.
>>
>> * Load-and-execute GMC events replace the command sequences that the
>>   r570 GSP-RM sends for the GSP sequencer to run.
>>
>> * GSP-RM requires two more buffers at boot: the ucodes image and the
>>   state monitor buffer.
>>
>> The driver loads one firmware, so a driver that handles some of these
>> differences and not the others boots neither firmware.
>>
>> Switch the bindings, the message queue, the boot sequence and the
>> shutdown path to r000 together. Mark the post-boot HAL hook and r570 RPC
>> commands module as dead code until follow-up patches delete them.
>>
>> Keep the RPC send and reply paths, and mark them as dead code. The
>> driver sends no RPC command, but the r000 GSP-RM still accepts RPC
>> commands once it is up.
>>
>> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
>> [acourbot: deslop and split.]
>> [acourbot: zero the driver's queue pointer registers on cmdq constructio=
n.]
>> [acourbot: do not drop unread GSP messages when the ring is full.]
>> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
>> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
>> ---
>
> [...]
>
>> @@ -82,14 +85,27 @@ pub(crate) fn boot(
>> =20
>>          dev_dbg!(pdev, "RISC-V active? {}\n", gsp_falcon.is_riscv_activ=
e(),);
>> =20
>> -        hal.post_boot(&self, ctx, &gsp_fw)?;
>> -
>> -        // Wait until GSP is fully initialized.
>> -        commands::rpc::wait_gsp_init_done(&self.cmdq)?;
>> -
>> +        // GSP-RM answers `GSP_INIT` once it has finished starting, whi=
ch includes the
>> +        // load-and-execute events that it raises along the way.
>> +        let libos_dma_address =3D self.libos.dma_address();
>
> I must have missed this in an earlier review but I think we should pass
> &Coherent here instead of DmaAddress. I'll do this in a follow-up.

Thanks!

>
>> +        let bootloader_app_version =3D gsp_fw.bootloader.app_version;
>>          let static_info =3D self
>>              .cmdq
>> -            .send_rpc_command(commands::rpc::GetGspStaticInfo)?;
>> +            .send_gmc_command(
>> +                GspInit::new(
>> +                    pdev,
>> +                    chipset,
>> +                    ctx.timer.sys_timer_offset_ns,
>> +                    ctx.vgpu.state(),
>> +                )?,
>> +                |event| {
>> +                    ctx.handle_load_exec_event(libos_dma_address, bootl=
oader_app_version, event)
>> +                },
>> +            )?
>> +            .map_err(|status| {
>> +                dev_err!(dev, "GSP_INIT failed with status {:#x}\n", st=
atus);
>> +                EIO
>> +            })?;
>> =20
>>          Ok(super::BootResult {
>>              unload_bundle: unload_guard.dismiss().1,
>> @@ -103,8 +119,8 @@ fn shutdown_gsp(
>>          gsp_falcon: &Falcon<'_, Gsp>,
>>          mode: PowerStateLevel,
>>      ) -> Result {
>> -        // Command to shut the GSP down.
>> -        cmdq.send_rpc_command(commands::rpc::UnloadingGuestDriver::new(=
mode))?;
>> +        // Command to shut the GSP down. GSP-RM does not answer it.
>> +        cmdq.send_gmc_command_no_wait(GspSuspend::new(mode))?;
>> =20
>>          // Remains `true` as long as `cmdq.drain()` succeeds.
>>          let mut drain_ok =3D true;
>> diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/g=
sp/cmdq.rs
>> index a2358f7224af..b4b36db3c21d 100644
>> --- a/drivers/gpu/nova-core/gsp/cmdq.rs
>> +++ b/drivers/gpu/nova-core/gsp/cmdq.rs
>> @@ -1,12 +1,12 @@
>>  // SPDX-License-Identifier: GPL-2.0
>>  // SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION &=
 AFFILIATES. All rights reserved.
>> =20
>> -// The transport header of the r570 firmware carries no message type, s=
o nothing can produce or
>> -// consume a GMC message before the switch to r000. Until then the modu=
le is built as dead code.
>> -#[expect(dead_code)]
>>  pub(super) mod gmc;
>> +#[expect(dead_code)]
>>  pub(super) mod rpc;
>> =20
>> +use core::cell::Cell;
>> +
>>  use kernel::{
>>      device,
>>      dma::{
>> @@ -25,10 +25,8 @@
>>      prelude::*,
>>      sync::{
>>          barrier::{
>> -            dma_mb,
>> -            Full,
>> -            Read,
>> -            Write, //
>> +            mb,
>> +            Full, //
>>          },
>>          Mutex, //
>>      },
>> @@ -45,38 +43,43 @@
>> =20
>>  use pin_init::pin_init_scope;
>> =20
>> +use zerocopy::FromBytes as _;
>> +
>>  use crate::{
>>      driver::Bar0,
>>      gsp::{
>>          fw::{
>> -            GspMsgElement,
>> -            MsgqRxHeader,
>>              MsgqTxHeader,
>> +            QueueElementHeader,
>>              GSP_MSG_QUEUE_ELEMENT_SIZE_MAX, //
>>          },
>>          PteArray,
>>          GSP_PAGE_SHIFT,
>>          GSP_PAGE_SIZE, //
>>      },
>> -    sbuffer::SBufferIter, //
>> +    mctp::NvdmType,
>>  };
>> =20
>>  use super::regs;
>> =20
>>  /// Marker type representing the absence of a reply for a command. Comm=
ands using this as their
>> -/// reply type are sent using [`Cmdq::send_rpc_command_no_wait`].
>> +/// reply type are sent using [`Cmdq::send_gmc_command_no_wait`] or
>> +/// [`Cmdq::send_rpc_command_no_wait`].
>>  pub(crate) struct NoReply;
>> =20
>>  /// Trait implemented by types that can be sent as a single command que=
ue element.
>>  ///
>> -/// The command queue allocates `size()` bytes after the `GspMsgElement=
` header and calls `write()`
>> -/// to fill them.
>> +/// The command queue allocates `size()` bytes after the [`QueueElement=
Header`] and calls `write()`
>> +/// to fill them with the message header and the message.
>>  trait CommandElement {
>> -    /// Size in bytes of the element, not including the `GspMsgElement`=
 header.
>> +    /// NVDM type that the queue element header announces for this kind=
 of message.
>
> It's a little hard to follow this kind of comment since it has a
> "inanimate object performs action on something" type structure. Could
> you rephrase slightly and if possible fix up any others you notice?

Yup, I'll algo to through earlier commits of the series and fixup as
appropriate.

>
> [...]
>
>> diff --git a/drivers/gpu/nova-core/gsp/hal.rs b/drivers/gpu/nova-core/gs=
p/hal.rs
>> index a0117d6d16a2..caf249f37445 100644
>> --- a/drivers/gpu/nova-core/gsp/hal.rs
>> +++ b/drivers/gpu/nova-core/gsp/hal.rs
>> @@ -46,6 +46,7 @@ fn boot<'gpu>(
>>      ///
>>      /// This method is called by the GSP boot code after the GSP is con=
firmed to be running, and
>>      /// after the initialization commands have been pushed onto its que=
ue.
>> +    #[expect(dead_code)]
>>      fn post_boot(
>>          &self,
>>          _gsp: &Gsp<'_>,
>
> I think this breaks on rustc 1.85 with CONFIG_WERROR=3Dy, so might need t=
o
> use `allow` here.

This one doesn't trigger, but TU102's implementation needs to be marked
with `#[allow(dead_code)]`. I'll fix that.
