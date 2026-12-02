Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE83606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=T6ncjM+D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04C2D10FB43;
	Wed,  2 Dec 2026 06:41:01 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010011.outbound.protection.outlook.com [52.101.61.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 23D6910FB43;
 Wed,  2 Dec 2026 06:40:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xqh5sHLds7LQMax9pyNAJTTdX2g0WMMdhG7EKS3CtsnbDNnxrukzG2GoUanoKRUrss284ED0qAwegTe1RnWetZzQPCkIPIbwYUdVcg2WBOKU1w4PZMc8KXalo9RtGCLkZDTfYTHmiy7HdYp3ohl/bKp4buOvaChwcXCrPZ9O8Ucwd1jRRQJ2RlR5MzXAtADW+EJ9XqsI32uYcyZFzb6XoxocfpVy9j2VfAX2qcs+IdukAT5iALmGrl3eSg+o0Dkz0MvfGyplB0i6upkUIRXAMc7ji4eOaQ1WHXQ3NFCAIGoabXkIkG8dIw1OtJRE1zF9MPXUbHNuxx/thq99OAgQvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2BvTmyRRTP6b+Lh0Gg+0ZYAbxrDiZaDcG/g1lXqVgxU=;
 b=jKkoBRr2FbVVdJP3H6VB6IRMVU6cGRQPxEyVIY4royHLqJ0xyeQPNBoB366kmKAfCW4DN+xfQoPde+rOzdGrARN/QdhZQQJ9GnJu/LP10etkNgaibXJuuWVeYu/3zYrsaorNvYKv9hS82JD2WR6TmVj/B7RBQUqZk34H6Ew5ORbkD3Ly1DQkV94lUXA/fniIP+wztzWZ6A0kKZ82R5gv8IhLwPD3aL6Mmn7hIon9is7C+JabwejKAinMlodyC58y+fpqqDV+DHLyofo9a62O0nuxh431sB92umQmMHUZ9WFnpXcma+eqLmYnQlh+C+NUKndxn08UypTZEgMkXTl5JA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2BvTmyRRTP6b+Lh0Gg+0ZYAbxrDiZaDcG/g1lXqVgxU=;
 b=T6ncjM+Du1jUtuTt3yTJ7IRaRAatDt8kJrdEjMIBAopo4eYqD8Sv6fdDUZ2HM8na7+cDpMx/IdAaRJq8Ql+qi8m8gY4pq4Ohwwk4kdE5pWR2CAmU/1yvRS+cOFQwCazFIMFmpyehqA9Q4Y0fjRFzMzUlieGMWUxPY4Dr7KYznHUxELNQN4N8FbM9u+JV59/tnEgd2nhnibAW1EW5mfu74FkR3+QbVDgEmhKAoESh2iI/MwJE14d9WNneD57w6TVgRDXxaX2PSn1p+5hlsxcbA/gPPUwk8baPTz3nd8vkAiL5Toxy0ida4f4iw9uUY9zvm2c5y5oFC7Qe8yEcc+3OAA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 CH3PR12MB8548.namprd12.prod.outlook.com (2603:10b6:610:165::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 06:40:51 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 06:40:50 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 15:40:47 +0900
Message-Id: <DNA1IA4QA0ZL.HZ7059R9NVWQ@nvidia.com>
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 12/14] gpu: nova-core: gsp: add the r000
 load-and-execute HS binary handler
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
 <20261130-falcon-v1-12-cb94f87b5674@nvidia.com>
 <DN9H3FHM1Z1R.2X7EMOEL0GP3H@nvidia.com>
In-Reply-To: <DN9H3FHM1Z1R.2X7EMOEL0GP3H@nvidia.com>
X-ClientProxiedBy: TYCP286CA0271.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c9::16) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|CH3PR12MB8548:EE_
X-MS-Office365-Filtering-Correlation-Id: 929baa4b-0724-4112-a11a-08df503f349f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|10070799003|1800799024|10067099003|56012099006|11063799006|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: w+8lBGgpBHAkNMP04ffDVPgljF3L9vT8K+jkfTPGFMA1Y8ZZsTCH3p8dpEFubcA4z/SK+utBRYALc3f0swfLBz5TVLf8+KbGao3EKN3g29qrbLXVU6ZxWwZimM4ycXcTt/uIIGw/HgwMZwWi6fmxfM0WQdLXWN9D7p8Rsf6Xocfov+lEF4YuM7RW4BmNxTx2ICqV1M0rwbvmiaIQ3bx5nDq6WVxhWYBDo1vLS91eQ3rwobRkz4Wgr2qi+2ChIkao7RZ7QVJIKD9Eu+SpoY0j+JtEmGll0G7eqSRlpLDw4cQd16V8IBQK0Nufxz9wuDYh4CY6VHrnYgvK/TghruGBO3e7vgeWRUcGts0AbU1DtRqwe8wKVcVDs8SCzrCvNO2ilZW0+Fj6pnKq3LTl65s38NLk7pf81xnN2PVbP9lhBc6ptzdBqP/Fe8bR8EhfoKoSmY7lvqiDI4WZemMck+E138eiADDrbeeoIzOnm8VKK1LPtn0qISSKO+svykmWAcMrKOJrK8e/MhQMCEZe8g27q5Stj6IT/lgtuWdALxdBOaFK1wgTeZBFrKEqyb4/54wkcDJ5qi626FT5hnL/E0H9pXWZ4Uwt6y05EjD6FZOkg5/QatAWVC0ugXfOif8YO1Pt5Q0A7VpJZXmP2juKUBl4tEGtvzM1d0z2PDTaamXUw9s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(10070799003)(1800799024)(10067099003)(56012099006)(11063799006)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(18002099003)(22082099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UXFJT0Z6bkJyUE1YUEFVcHRGWGRRTit4TDcranJWZjcwL2lIZ0dYNENOeGZz?=
 =?utf-8?B?UWRac0toMUdlMEJ5SVd5Vzg4M2w3K3lXSFIvMm9WWGhRSTdGd3BrcFdNNFNM?=
 =?utf-8?B?T2cwdlYwcHVkVThCME5tcGwrck13QitmUUJ2M2p3SDZGMXB4N3F5dXQ1QldK?=
 =?utf-8?B?Q2JWb2QrejFXTTRpazEvNE5LeFV0WitWNGVXQmdDd2FreHl2UW8xQ0ZBRVJr?=
 =?utf-8?B?OFBTMFZEUDgyWlhydTVvNkFGbS8zUDlhUzZNMmphSVV2VFpEaEdwc0FXb0NM?=
 =?utf-8?B?cGljdGdQN1N0dURDQjBoWXBmYUE5WXlqdDhqVlNGZXBkRHlQVFg3eEsydUFQ?=
 =?utf-8?B?QmN3UWxsZXE2Z1dnTDZvei9LcW16eTNMbVNYR3o2cXVuT3VIVHB3U0RtUURS?=
 =?utf-8?B?KzF2REx6eW5jcmxtRUVmU0h6eFNJcjU2akVZQ0NNUG9ib1hBV0FWMDZBSjE4?=
 =?utf-8?B?QjZ2aUxDYjJLN1hIOENCYU16OXVPL2piWWhYYTJhWHFmbENiYkFNeTBST0Z3?=
 =?utf-8?B?UEJ2UDhJRmp0RGt0MmtkUkxBaUtzb210OHJVeGxLa0xVblBSVU83bXFGOVN5?=
 =?utf-8?B?dVZaOGJsWFg3OUs0Z1pSNnRmaFQySDNtbkdHYWJMWWNOOWVTSUJ2elc0N2xk?=
 =?utf-8?B?THJIT0VPaGZuNnU0UlF5OERiR2dDMVN5dWNyWHhua1lxR1FJcXZ3MXphTVh4?=
 =?utf-8?B?R1lCZWVsc3d1KzV4bjc3VXhCd0VmUFJTNG56ZHROY1czdjB0cHhhdzM3UlY0?=
 =?utf-8?B?dnhkQWRYVFF6dStobGVGdVlhWjRPOGdNUFZiNlU3QVFVM1hMU3J5eDB6Q2Ra?=
 =?utf-8?B?WDV5bjNha0xtaERvbm96VVFqajZMcEdJNUw5QTBCV3N1NEFERDNRbmR6VTBl?=
 =?utf-8?B?YSt2bnlNcXBiR2JpV3pERVhUOGk0dkY0VHFsbSt0OElGaEFCZ2Y5NXgyYzJw?=
 =?utf-8?B?ZkQxWUFZWGpVZFJiQVRGU1NOYUMyYWdnYjVDQ2NkdndkOC9IQVZIcHdwUUFu?=
 =?utf-8?B?bUwxaGFnYVZORVZLWW1XNXNzZS9TaVQ2aVlNVmszS3ZERk1QMTgyakxiQ05Z?=
 =?utf-8?B?dFRiMHlzMWFqM3crV2MzZzlpb3E1WHM0eXMzMUdrNUdPamE3QnJ6dEtpU0hy?=
 =?utf-8?B?WExjVlRjNDdWWm5FRmdPNGZHeGY4WnR0bGFjWXpwQmw5ODRRS0dkQjFyQk9Y?=
 =?utf-8?B?My80SFJjSXMvd0x3SjZycTN0SmpOZGtINVFpNjMrWlhJMVdybUdXV2tRS1lF?=
 =?utf-8?B?QS9TbHVVLytJTlZ0N3V1ajFXcDdUcHVucHpTekg1eUMyYWtpci9UQk9qemFu?=
 =?utf-8?B?YXRmWjJRdzM4ZTN4TmlKLy95RGNYbkZsYWo5MlYvL2k1czRGSVM1ejVJdmtE?=
 =?utf-8?B?dHA1c1ZESmt4eHpWNStXVjJybjdVV3BIUXk1QmFwZy9VVFl4TDBSaXhxdHVM?=
 =?utf-8?B?MFZWbDZuQkJucjZJM05NdDh2NkxDMGVhT1ROOUdUR1B4MGlrWTJXT3VtMDEz?=
 =?utf-8?B?clFnRFY4cDB3VExUcjN5N3Nud0tZb2dyWS8venlSMjZLbGoyUnZnKzlIT2ta?=
 =?utf-8?B?eXpGaG5Ea0JzMWpUSnRsQi9TSHN1amp6ejRMWElVeFczTEFJaUQ4VEkrNTlQ?=
 =?utf-8?B?ZktPTHY3dEZTdVJmZVBuSm9GSGh3RitpRWtlZTIzQk5DWkxLUHBaL2wwSzd2?=
 =?utf-8?B?UCtnemxnTmRaZ21XZmRiWHlPR1RoSWhTY05hc05MeTQrQm9ITHlaQWs2M2tm?=
 =?utf-8?B?RWJiVDdValNsSnhWRThlcVpQbkN3ZkhjVXU4WWJXTmU0NGxsN2RKUXNueFlU?=
 =?utf-8?B?d2ZSWFBiOHdyWHdZV0dMUWJmRG1aV1pNenlSd2kxV1RkVEtQbEo0RFhWQWY3?=
 =?utf-8?B?OUsvNFVFUzNlaFZLYVFFZnFaQ0NEeXpwVXFQZjVKbXBTZGJpVFBpR0hLZ1Vp?=
 =?utf-8?B?NVJRY0hRYUpZNjhQRm81eTBtK0Y5a2VYRzA4dHFVOFVYeXJ4c05BOHJodE5n?=
 =?utf-8?B?M01jL1lIemxxRnlEb0lGV2xGUldvYmY2cXZ6N2VNVXNvZi80cUZNVGI4UTNU?=
 =?utf-8?B?VjcwbnZWTWZRWlJ2ZFh5dDN1YUFWVVh6TklIOGdxbjNXWk5DQXlnZUY2YStS?=
 =?utf-8?B?SmNKWnd6SHJTQ0IxZFYwNnplRlQxa0Q3RkRSd1ZJZzJPcnNSdyt6ZjRpc3Q5?=
 =?utf-8?B?SkxRVlNlamtBdWh2K0ZiL0M4UXR4WWtCN0ZzbnZVZ0xuV00rMVQ2RnZXcW1C?=
 =?utf-8?B?enQ0ak5YQjA4M1NoUlNKYzByc25jRGR1SDNrN2JkbmdHN2NOajFOZ2dSaWlI?=
 =?utf-8?B?aVA2MTRSb0V4YnQ5b3BnK0I3OXNrbFVlb2s4SFM0SnVWV2dISFJ2bCtDakJz?=
 =?utf-8?Q?MIYR7kFVjoSbMtIe6sCnBuj7+JdO3WlXUf1tO7iRamo23?=
X-MS-Exchange-AntiSpam-MessageData-1: MjHyxS4qYtqTKA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 929baa4b-0724-4112-a11a-08df503f349f
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:40:50.7863 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jX6/vwpOoUSBrU/WWo+0fliS19nKUUjA7VX6lSHSNcxf8P18iEaa5/G0SqmcRKRn1TPzARRKMi8gOwW/HitnOg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8548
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

On Tue Dec 1, 2026 at 11:41 PM JST, Alexandre Courbot wrote:
> On Mon Nov 30, 2026 at 6:28 PM JST, Eliot Courtney wrote:
>> From: John Hubbard <jhubbard@nvidia.com>
>>
>> The GSP falcon is a microcontroller with two cores, a falcon core and a
>> RISC-V core, and only one of the two is active at a time. GSP-RM runs on
>> the RISC-V core.
>>
>> On GA102 and later, the r000 GSP-RM requires a Heavy-Secured (HS) binary
>> to run on the falcon core during boot. GSP-RM is suspended while the
>> binary runs.
>>
>> The driver runs the binary on behalf of GSP-RM, in the following steps:
>>
>> 1. GSP-RM places the binary in the framebuffer.
>> 2. GSP-RM raises a load-and-execute event.
>> 3. GSP-RM suspends the RISC-V core.
>> 4. The driver waits until the RISC-V core is suspended.
>> 5. The driver resets the GSP falcon, which selects the falcon core.
>> 6. The driver loads the binary from the framebuffer into the GSP falcon.
>> 7. The driver starts the binary and waits for the falcon core to halt.
>> 8. The driver resumes GSP-RM on the RISC-V core.
>>
>> Nova-core has no handler for the load-and-execute event.
>>
>> Add the handler, which performs steps 4 through 8.
>>
>> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
>> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
>> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
>> [ecourtney: boot HS binary with `Falcon::boot()`, keeping `dma_wr()` pri=
vate]
>> [ecourtney: zerocopy derives for `HsBinaryParams`, no `unsafe impl`]
>> [ecourtney: move MAILBOX0 check and resume to `handle_load_exec_event()`=
]
>> [ecourtney: module doc's FBIF sentence moved here from the bootloader pa=
tch]
>> [ecourtney: move some methods to be impls of `GspBootContext`]
>> Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
>
> Neat, especially the fact this now implements `FalconFirmware`!
>
> Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>

Thanks for the reviews!
