Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC606606A331
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hK2gHlUS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 331CF10E7B8;
	Mon, 30 Nov 2026 05:11:44 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012038.outbound.protection.outlook.com [52.101.48.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E198810E822
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 05:11:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ydo3cXPIHLbdb/+eWVSbpMSXXnvcqR1zVYzYrutgos5Phstb9BoVKGW8j8dwOGvS9J7r9VkTiBUd5w4z0szBsbTPoQafuli4Dlgjs8BiSy4hy1xFrNyw6wOVFNMkpCO3lH2V1SvHDshr1aeQw8lApzkTCHxjC6e8qNc31f6x9Jgyok0vnR03fJ0kgNmoBvC0qi5myhHLuFa205Zr1zXoTu5nULQK8o6k1TcwcB2ePVM4J5V3u8uDovlkbzVZuyatdpSYobVLSZE52LIIatyaHyaUVn6E+hEEjAw/A0PeubaFXp0rLZSlTVNSK47LL6lvWMd4gNZPPXI/mIfmCKpcSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3IwHfmy7zmOxvhIu4STZAT9kYHHgQyoGqAHumW2ou/U=;
 b=yRgLGw4f0qktKtQGn5UB2jbnfR1kMDFQVgRsDjb73Y9Dm7jl3UJrZKQ1uoJ/Z28+QlrJjGxRG2BNKatxKyueg0T1kKzmoz3DCawBl5Le413A/4yzR2EHTNmvT2uZPoBnlfm/tL2JN5XRBSzKRpFIzqPDEluhftNNwOHritT6cfgpPeQrNU5aTDg+BShHB7vT0i1siqk8uSQPD+dBEvjmH4MVnbJqwD5QX6YLK/O3w5VnGkJ77YxB0t77zhPanopTdcUPTV6jo8aPed1RQ1M2IHZqXUZIDqsTxLCwKbrBEE7Z2FdcNhHXeAczoSFuQk+ysl4y0zp7WP+I5pGbZiwvGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3IwHfmy7zmOxvhIu4STZAT9kYHHgQyoGqAHumW2ou/U=;
 b=hK2gHlUSqgZ5TugV3/I40WOS0htt/ShO3rO+VHjc/qy4icPthT+0h81ecCS7ta1okbPVRLuP9TOk+B2shduHap9RWHoxU3KrQrdr77PyYM6MBxIy8wSeMbgXww30VVosubs7wuW6lcNz40OMbeH+48Y41RGwaBvoV8YjUk0XVp0ecqIiDYCO2MusPrPLgmiEKl9ZiwpThO0BKRlYQkrhEk6UrV7lsVxJAh1Q6o6y6odVaxtYSMVyXoKM9ayon2CjAa9twmFwfjJtcdJF9stKJV7opzXU6Wbzc6NhBtGkX+vZqCj/CisB9qvPFd08ASufyIaglSR9nE2V0qvSis/voA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by IA3PR12MB718185.namprd12.prod.outlook.com (2603:10b6:208:61d::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 05:11:35 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 05:11:35 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 14:11:32 +0900
Message-Id: <DN8ACUVBI0CS.11Z57WD5HNVRH@nvidia.com>
Subject: Re: [PATCH v2 0/6] gpu: nova-core: merge `load` and `boot` for falcons
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
References: <20261129-boot-rework2-v2-0-622f3560e18a@nvidia.com>
In-Reply-To: <20261129-boot-rework2-v2-0-622f3560e18a@nvidia.com>
X-ClientProxiedBy: TY4P301CA0063.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36a::9) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|IA3PR12MB718185:EE_
X-MS-Office365-Filtering-Correlation-Id: 46585b55-e7eb-43f3-b584-08df4ea067b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261026140227099003|261028144727099003|261022115727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261021135927099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: SIJ38eRyZRD/dRqXJe6nWyXKkdLSySY7NMseCmwdlTAS3WVE68OC8RuL8plqdY44GROzWSKQvDi8svqyADclfBpDp4rJMGF5Euv4FK+aqPHcBf2A46QEsHQfZAuwBPNruD2264vaYJGSV+MvwXzifesCanv7gohaw8FLEw8N6FTxMLg/L6QcfdYemqf8D7xBFSipkvRgS+M5ash0Oy73uT57uu/2Hwq/zkpV6GD5vwAPCcGwadKH75OXnDDuPXcH/BOD/7hfi5IKBKRgB2Dtuc6ynQdxqNMozgbTPplpVtXlDG8uBkBRIFuwzUeBjiWv6lUfvJf7KhagSu0Rm4Ft9AHSDT7wFx6QOJIYrMgd968joe+EMZVSl7ATiQYB6qE5h/qPPX9inNmAqojP/Fv6pWlIbEeZ2fN+P4wta2nCuOIjcjE0Kx/KkTygFQXqROYnwGzIGGW7jpzkZ5l5FZf6qoqnOlYRYhBPhfk2T/18U4vbzCGGhPADbmW5Ak4eVTxvoKqV3vBWmlVf+ttdAfUc2/4jkv+Yk0urXmzhWSYk3Z4v5e/0JuwEGm6a4QlE5OlY259vqlzpriepbnMqE5EnGqI13PXvxkxGvkOJFfyX3PKMvMMhkXC74W2IYB+B5ZRtfzMHCSaBn+rVTSoVTYqKEBMwP3JQRUdBkbqkNMNGWLY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261021135927099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VngwM1Z2eWxQeWVBeDc1UjlCWjY5dGpGWHBGZ3BhQjVLWU0wRmVpY2xRUk41?=
 =?utf-8?B?UkRXaXNjWDFjY090SHVHY1VhYUdYa2dmRXRSbUcrQ2tuWjBWd05UdEdSMjI0?=
 =?utf-8?B?VnRORTc2MHZscXpGU1hzTW5kYVNYaTRoQmlhTGlnazZkZVlFUmdLMmlpK29q?=
 =?utf-8?B?c1RZMkNMMXNDbGk2N0FncndOUmtHMlZnZklFRElOMFZFN0FsYUNiWnhYTElQ?=
 =?utf-8?B?YzZWS0F0ZW85UGtBYzNPNkZUSTdZTDdHQUloU2k4K241VTgrMEhOREZoT3BK?=
 =?utf-8?B?ZUpyaGRhMDdNTEd4YkJVelZnSVlSMXJjbkNXRnBiaFdDY2VSbGt4SHlCUk5Y?=
 =?utf-8?B?VnpjZDAxNDcwQm55aU03L2c0VTgvVkZnUmdyd0Y1V0RTa3ZldWd6VS9TQ3RQ?=
 =?utf-8?B?VytBS0d5bHlpSG5rdVRNeHROYVdKNUZsWVBJbStacS9LQVhOT2h3TlRqZzhN?=
 =?utf-8?B?VVJmaTZKUEhwN1RBejNZcTNQTmVTZ1A2cGpCUkxKMDJOQUdEeUJsSEdIallm?=
 =?utf-8?B?ZjB4OWxvdUpVUXM0aGNqZUNBNVRpbSswZWhpck8raG5zVFQxVzB6aFZsRzBu?=
 =?utf-8?B?TGU5VVAvWW1pMmJPNGtndWttYVgzcHFobTNvS1ByQjE2aWZFeGhzNEhmTUFQ?=
 =?utf-8?B?WWpNbnBJMDVkai9FcHF4THErRzlYckVQaVI1c1VWRDA3TjRFSTk2a1J1aHc1?=
 =?utf-8?B?YUVCOVhwc3BNb0JKbjd6Rzk4SnZlaXdaSXB4VzlhWEU1eHZ1R0dtN2YvMGw2?=
 =?utf-8?B?THNMdDV1eTNaRkVpcUh2TFpzV2xpRERPWXNXY0lhTzNteTBhQk96V09rb0pC?=
 =?utf-8?B?Ykh3QnlZYU5sQnhmS3lyV3ZpbjhPZHZpYnFvdkZ5ZlhublAzVXQySDdEb3oy?=
 =?utf-8?B?T2ZwZnYzODBIRzVORmR0V3B0Uzd1dnlMc3dzOUd6ZkVkb21HVXEyZ2hIenRn?=
 =?utf-8?B?V0lXOXlPNjJZb2Z1T2lWeDNnR016UTVTaVNvRWlPTVVjUTJUV1FCS252QXNn?=
 =?utf-8?B?aE9rMnpkNFRKYjYrMUxRd0s5SW9OemZIZTRwRkhOWjlXby90SG9McGpXZlg3?=
 =?utf-8?B?V2srak9MVWlrcTU5ZExUTjJYd1Rmd1V6R2YvTzVtTlFnSXhxYmR1S1VCODdE?=
 =?utf-8?B?SU1NbzlHa0RwOUNFdjVBenYvVkRFTDFNSEx4RkJvaEpPdldxUlVlT2l1aWkx?=
 =?utf-8?B?aU15SGQvRC9FRW1lL1M4RmdsZVBNcWFCanlBQUtKVUNTd0pyd0RIeGM5UlM0?=
 =?utf-8?B?YnFLTG1WY3V5Mk41Y2FCYVRzTU5iRGpKVkxOQ3VQUFgxQzdGMFRwZ2w0R1pT?=
 =?utf-8?B?UWJENm92ZVpkeXZ5OW94S05BKzdXNXNycTR1RThWdS9uT251QlVuZDlZMEgv?=
 =?utf-8?B?VUpra2UwZ1FGcHNVNzdRN3Q1OVViUVVTRXNOOTFNUFJaU0w1d24zaDVHcm80?=
 =?utf-8?B?TEdPVytGdWNFeHhqazhXVHlnV3VqNERSTjJoZExNclduRXRzcnVFakRWeEdE?=
 =?utf-8?B?dFBFUHIwVzM4WThBa3NIb3craG5ybzJiY29ZZUVENWZrNjZReWdSYURUZmQx?=
 =?utf-8?B?MTMwc2QvZlZHZXU5MEVuR2F1TFFGTitzRDFBdFUwMHJpUFpUcEtueU94cldK?=
 =?utf-8?B?UUdSa3h0aUswQjdFZXJMVWN6OUJLT1g4cXhaeHJxaWsrVmFQZVN6Z2RzbHVM?=
 =?utf-8?B?MkNhdFNpYmt6OFR4TmZZck5RN0tUYU1ubnFMT0prcHVreE04U1EzSlJlWWZo?=
 =?utf-8?B?NWw2UU45b1g4czQ0YTNmR0ZOWXp6NDc2VXJaK08ybFROVWZtZlQ4QVVqL2tt?=
 =?utf-8?B?OXJZMzU4Nzg5bWxURUVVc2NvNGI1UkpjVW5aMzdocmVoUk4rbHVUR29adGk4?=
 =?utf-8?B?aldxd0lNd3hRTWZ3WFJiVndEa0JxVXp1L0J4WUNjUnBadlQvVXp3TXUrN25N?=
 =?utf-8?B?TWRwWlo4WE9WZGF3czRxeUY1Zjgzd0JzeHNSSFovRkI5d3ZqMFBEZ3JuNjhN?=
 =?utf-8?B?cVFLY0FZejlkdVhZdk14eEVnUnhQTWk4SFVlUUhnN3ZKNHlVVlNqeVM0UDQ5?=
 =?utf-8?B?U3BIMmhmbU03THFhY3paWTBkTGpoWXh1ZkVxNm5UZVhzQ05RdFF4VThDV1dD?=
 =?utf-8?B?UzU0Q0JJKzJYc2RxTlRJWWlycXpvU1d2WElxM3dGbTVWUG5LOTk1QU1vdlhC?=
 =?utf-8?B?amQ3ZUtzVWljazlMT0RHeWlZZGFOK3NuaTVydVBUcEgvR3BTVlNBcFdFV1pF?=
 =?utf-8?B?TWU4a015Ynd6d0ZLdlVDQnRUcE5IRHE1dUFIUEt2V05CVllGQWJSSHh5cENZ?=
 =?utf-8?B?UktXMUp2MzFGUEhNOEdqRGNseWw1T0tCN0hpdjVCVm02SWlQRHduaXJIcnhl?=
 =?utf-8?Q?/bD1i8jFJB5hpKvZ6zNTP/C8IHjmscDBCJgsQv1O/8EL2?=
X-MS-Exchange-AntiSpam-MessageData-1: 8cID4SEATahXew==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 46585b55-e7eb-43f3-b584-08df4ea067b9
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 05:11:35.3533 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4xvB4zQf8jchzSkr15W/pbBmS6YqtWbRtkMZZKaDFAru1OPd4ALFJbPo5aBhhZ3h7cxl6kXqBA66fGlMn2pKmw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB718185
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun Nov 29, 2026 at 11:55 AM JST, Eliot Courtney wrote:
<..>>
> Eliot Courtney (6):
>       gpu: nova-core: falcon: program BROM and BOOTVEC in `boot`
>       gpu: nova-core: use correct offset for imem in `BooterFirmware`
>       gpu: nova-core: remove some dependencies on FalconDmaLoadTarget
>       gpu: nova-core: falcon: separate staging data for DMA from its loca=
tion
>       gpu: nova-core: falcon: add `FalconImage` for `FalconFirmware` trai=
t
>       gpu: nova-core: falcon: load the firmware image in Falcon::boot
>
>  drivers/gpu/nova-core/falcon.rs                    | 425 ++++++++-------=
------
>  drivers/gpu/nova-core/firmware.rs                  |  74 +---
>  drivers/gpu/nova-core/firmware/booter.rs           | 120 +++---
>  drivers/gpu/nova-core/firmware/fwsec.rs            |  57 +--
>  drivers/gpu/nova-core/firmware/fwsec/bootloader.rs |  49 +--
>  drivers/gpu/nova-core/firmware/gen_bootloader.rs   | 103 +++--
>  drivers/gpu/nova-core/gsp/hal/tu102.rs             |   9 +-
>  7 files changed, 344 insertions(+), 493 deletions(-)

Really nice!

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>

I hope we can merge this quickly to put the r000 work on top.
