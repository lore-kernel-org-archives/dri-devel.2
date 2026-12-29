Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE335606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 02:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QTGcdkwz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BEFB10F2D5;
	Tue, 29 Dec 2026 02:19:55 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011057.outbound.protection.outlook.com [52.101.62.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D605E10F2D5
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 02:19:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=idmS6wCwk/KCLtGwxrqKm5QwUmX/ZG4KG5c2t3t4pvRQslQ2qrqX4NaCtd12LBR/tqa/9ecB/ZyeddbsCRwrmQjqLkWVN8HpC6/3HWiOsWkoDm6R+fdS2VQaWVW3FYCqcFf3lVeoKCkt9WdLW/XpONlInCOq2Zc+97VB2dpNIOrA7U4j6O2v4lYUxBtk6WcAih++GR4Pp03IxSdOBOoeFCbc482EyeC2fPaSLMuJ58EhwxjV72YHkPCWY9AzE1WqDDnNhfh+LR0LgOcrs7Lyo6v0zvZ6XgUfhT1ZwvXskI7jDuuuQoHqs8hTsrFAeQi3v/QrzH2P+q1+ZcWne0aHkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R4ye7SZJZ/PYuMkAA6tF8OiE2khtaw3+HZlc5HhB3eA=;
 b=n/D5E43QUr9XZwX2Plodsw4o1KobID5cG9790z4jUu9xtpKfedufGBVkwqXINmZtsQXWO2iFSE/WIboYsm/VSwEMbT+NfGoYvT0s8VfULZl8G+KvRFuGiSfZ9IqvtH4XUR2povkfKICvtKRdIRHjNFpfZIPoRpxq8q8VrHrvHYkIGK8fyIOJgYzNw0aQW6fd1Q9/bVbXMoVaSfJFzExPndPDi2NI/VOITEbv4MzRwN+Pxp+sYbT9WeQECQpCzrVVn6YVv0kuV+qZ5ntVZa1xmuO8aYHaXaMB9qcoS977eux+jHnDrLZ0b3FyO/a9dwMyBMtmPYfSqfu6AVuvRPWKTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R4ye7SZJZ/PYuMkAA6tF8OiE2khtaw3+HZlc5HhB3eA=;
 b=QTGcdkwzCv9Zegcbuh0zW3dsUDtBtwc6//Yqrf4Z8oHasIAcBLh8+uqCIia7iau6NAiLWUnij+NVX4r9dLbxT/tUpPMYwUhF1SuSWnxcgwcDzefIPDS+KNc7rwlkdfUD68kPu1PrOFcFXobRaa3CXk9etrfqGe9RNnjNgQFHQRhaueQR6KvNO2ckvdwkeRfDsm/3qvmEmHZua7A90AOJ6eXX12rBsc4+yUtGimAP4CCg4+IFlFZaoYScxXedq1LDaalH1mDStc3YZvLKmvsqPAAWY9UcHM+yeUVi8IfiDOk1u67n2Z8OLZmUfcJcSSWbwgfYv2ZO5zdRVO/jEIZ6HQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by CH2PR12MB4117.namprd12.prod.outlook.com (2603:10b6:610:ae::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 02:19:43 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0731.011; Tue, 29 Dec 2026
 02:19:43 +0000
Message-ID: <253d6429-b877-4c34-9403-93732f86fbf0@nvidia.com>
Date: Mon, 28 Dec 2026 18:19:41 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] gpu: nova-core: boost clocks when booting GSP-RM
To: Alexandre Courbot <acourbot@nvidia.com>,
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>,
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261228-gb-clk-boost-v1-0-d420211c3024@nvidia.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <20261228-gb-clk-boost-v1-0-d420211c3024@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY5PR03CA0008.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::18) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|CH2PR12MB4117:EE_
X-MS-Office365-Filtering-Correlation-Id: ed57b2a8-a763-4782-05e5-08df6552331a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|18002099003|22082099003|10067099003|261026140227099003|261022105027099003|261021121427099003|261028144727099003|261021135927099003|261021123027099003|261102123227099003|261009223027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: Mr78nRdjS7pCDW3I5qhV/0N0Un25tJQl95bbSPRXgsxs/MFlgwVYE9fMaomDnVC2B+cOk/5Os/aVawnclz+djTbBpxe8F2c/6bpcT6s/r3LyWIqZqu9DLcGpYBYxqlxMYh46zxsPzsvxkalj7CciJe4B66pkMuWxvG9fthK/NA4k5aVPKLGQpWbzKQv+A9suDG8smFwOrPRUZOYs5w7+5UBaRK3oV6Z2VwR+GUQyx3BWS72uaUwDK/2RALAq0RU/dc+lKLCCg+XIkw1SQs7nz4oayilepvIAtu6ID69jdAyH+BQAJzsKeBNBrnzlk0Wyl/dV3QH9qiCWE5ZMt7sWI/D29A7xSk98cj7dFk+sLl1BBymW1CmbWScLAUA7aBEjlU0Rmlf8BhoX4MYJ9n+nSFybFDerkzDw3XskMFKy7cJhV9sh4rIsHFodDfvSt1pHyGQS5+Eom4tKrUdf3cidR0qqW+EZpj1WB0Iati/Q0MuTnNuVbDaXha7gxqzQJq6r7Jf9JOQOoKyQ3nYQ7s4zr7iigaOP3evu7YWskZEs3zfcas70lRrJf1RD1fIfud8YG1b7sDV7LkUkmzhx60qbA0Cl/SyM4SqWdr75hvBpozIoN0jBXw1fnjUOJ/SQUthgWu5ZBSVXPxPNp8i9AbVQIt8BkJ46Fu+jiBShOdsEoN4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR12MB5614.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261021135927099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZlEwSEZVQnpWZm1YVTMxTmhrTldSb0NZc1FxY3dPdHp4c3hZRVdVY3BYQW4y?=
 =?utf-8?B?dEp6a2Z4L2UzQVR6OEQ2ZDFvT2FFQVpOOG5lYys5TFRxNG1GUUdBNmNJcDRJ?=
 =?utf-8?B?THdSemc3eGRraGhIR0VlY2JrNmdoUnZjY1dQNXdiUXFtZmtFM0RxTVZmdGFH?=
 =?utf-8?B?d24waHZCWmwzdVB2MCtkczN1SG02NU9PM2NSdHNad1AyaGlpODZRUUZRUVho?=
 =?utf-8?B?RWU3YUc3RnZFQTJCZi81bXIwcTVnckQvTmc2dmpjbHpUK0QrL0MwSXkyVXJo?=
 =?utf-8?B?amxEQURNa3FSTWJxZ0QwcHllbnBhKzcxbW1lUC96QzFuYUNOb1RxV3daUGRn?=
 =?utf-8?B?MTdRMlVITXVaS295ZVVBL1QzekNJYWlMZnIyOUpLUGo3SndJNXRzT05lUmFP?=
 =?utf-8?B?ZUhNdjdsVm1YZGRKK05qalgzSlFtZHo0SGdpaHdFdWh5K281Z21qeWcrQ1h2?=
 =?utf-8?B?OG8yOHlYUll2N29ydmhFU2lhRmhNZ1lVM2wyd3A0L09WZjNIaTFUZ3dmRUlJ?=
 =?utf-8?B?RnMzRkR4V1JmN0wwUjBidG5QRkcvMmtYOUxvREhkRGZwbERHSm9Vekozb3pC?=
 =?utf-8?B?QmRtQzlLM2tsUmVhcE9XeEc0Y293Y3VhQWFwb3VRR2Z4MmlvV1QxLzN6aFRi?=
 =?utf-8?B?Sk03ZC9QVjh3UElUZUFyb3ZiREFkWlg3TVdWYm5qYUMrY2IwLytwM0VvZSt5?=
 =?utf-8?B?NmEzM0J5ckx6eGx4OERiZzgxNmxqMUE3VTBPN0dxWjErZllRN05DNVdtbjJO?=
 =?utf-8?B?SWRMdU8xR1U0aDRueVNhMFpYWWgwc2NGUnVRRXpENVlJK1Fab0NueUptUk5r?=
 =?utf-8?B?VllERjNJMXViM3hIa0tHeW5YQWhGSGZmTTRzY2dkL0owQVE4QmpZMXRhQUpL?=
 =?utf-8?B?YzVMRmh3dU5TOE44ZWpFYzlGSzFrRWxpTzBVeHZZdll4a1BoSUwvVXNZN1Bl?=
 =?utf-8?B?MFh3UmZqYzR6ZGFZeTJxbWlqNE02Z1hoeWdWTEdyZURLcThzMUd5NlFVc2Zr?=
 =?utf-8?B?aWJDYzZxVUhlQk85SXV1eTR5VS9nbVRibVZDNCthc0diWWd6M29RRStpazB1?=
 =?utf-8?B?T0V6eHpWNUlYZkt4c1kwTHNySzVlaUQvZ2M0dkJ1THo5M0JkY3JjSzJ2MSs1?=
 =?utf-8?B?ZDAzWldvZzVDQ3RyY2RrdzhNQXZQM1QxVUIwRXRtdVRpV0t5UkcxS0t0Umda?=
 =?utf-8?B?eVBFMURlcGpYTXd1djlRYzZCaFhxKzU3dm1tMnVGVXg2VG4vRXVtaDdPa2sv?=
 =?utf-8?B?UVFrSndIVTlCS09vUFBueHIvc2ZpbVBNRUNweXg2VE1oa2dxb1BKVjhSbk5v?=
 =?utf-8?B?djltZnN5RVNrSjJqRVduYTAwSVhqODhvU2V2QktLaVF0QjMzMjZDYkJBQmx6?=
 =?utf-8?B?bnNFM3FpUnRJZElnWk9iTDZwcE1BSXprMDlJRWcyQlo5MXIzRlkxMHNsUXcr?=
 =?utf-8?B?WExUa1ZvYThYWS9VMVh1WUY1ZzJwbmRsSE4wV1ZNaXRJR3VneHNPTUZOQ0Vs?=
 =?utf-8?B?dE5iQmJ2ZTFOeDNyR2lUYS9JMlBxWmVzUGVvd2pwb2EvSnBTcFFwUVZzM2JO?=
 =?utf-8?B?SlJKYWNMNlkvNC9iQmJHanc1aGIxVWVXT2F3cStNbnJRbGkwcHFnNUFuQXM5?=
 =?utf-8?B?OTkxTURZc0NMclhRcUxkWDNXclpsMVpxV05uSVF2c1llT2tJQm1tZStTZWxK?=
 =?utf-8?B?dE9YeWUyV2lENEhmYU9lM0pNa2VKZUNZaUJ4MnFFa3J4NUlYNFJvQkNLNGh6?=
 =?utf-8?B?Qm1qVHlTdXJsLy84Mjl1MllTMmdTcG1YU0Ira2hBZVoxbyt2NlFWZzNaODhs?=
 =?utf-8?B?TmwwRm5YUGVVTURPM0NUR3VXeDRhTlM5MHJWUCtwWUFyNERVV2FmZktSOCtP?=
 =?utf-8?B?UXZMK2JhVzBZNHc1d2puendxa0hDNWlXZXVCUjNFYnNDdWsxL1FWUlI2bnNV?=
 =?utf-8?B?SEVoc3czcFE0bStneFkxUUdYdnlsUytFeForTDRrdTVUbmkvNTdVa2hiMHNq?=
 =?utf-8?B?Yzk4Z3RGT0JIejBJekNQdjBKeThUV1k3T2ZRZGtRLzJGc0J3KzlJWkp1bnBR?=
 =?utf-8?B?RmZTSDNxUlNFeFVaTmJaOFhHUm1aMTVVc2I1UWlaS09DYWJEKzU4akFicUcw?=
 =?utf-8?B?TUhxc21RUkNPa3Q1Y1lyQnF6cjFpbDVrNlNKZmxOdWxtVzN3UkRuMU55V3Vh?=
 =?utf-8?B?MTFBR2YyL0ZlSHhXVjJGbnhSb0NmSFZjMkRrOVZUWVlEbnp5TUtFSC9TWlRz?=
 =?utf-8?B?TFg0ei9LU1ZUVVJ1eCtQZHpUb01JM1lZd25rSHNHS0x3T2xaVDg0K0k3L0dK?=
 =?utf-8?B?cmlpcGRvVWtQamw5d2taTzhFSjNGQmlLMllCcDBMeDRaZDMrVTQ4QT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed57b2a8-a763-4782-05e5-08df6552331a
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 02:19:43.0506 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0R6y7KzJh+9zANZx0Nu5QwVav2mdH6h4V2yTkgqWeMOlNpZowqFiMI4QnlQfasd29Ch4UWUOuFOV1S1LFmCZkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4117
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/28/26 6:25 AM, Alexandre Courbot wrote:
> The first patch enables clock boost on pre-FSP architectures. For these,
> it is just a matter of setting a flag for Booter.
> 
> FSP architectures require more work. Patch 2 lets FSP commands not be a
> multiple of 4 in size (as is required by the following patches). Patch 3
> distinguishes transport-level errors from error codes from the FSP, as
> an FSP error code can be used to signal the absence of the feature, not
> a fatal error.
> 
> Patch 4 adds support for a new FSP command to query the availability of
> a command, while patch 5 adds an FSP command requesting a clock boost
> and uses it before booting GSP-RM.
> 
> This series is based on drm-rust-next with [1] applied.

This provides a nice, measurable speed-up for me. A full reload of
nova-drm and nova-core, on a system with the following three GPUs:

  0000:c1:00.0: NVIDIA T400 4GB
  0000:c2:00.0: NVIDIA RTX PRO 6000 Blackwell Max-Q Workstation Edition
  0000:01:00.0: NVIDIA RTX A4000

, takes about 5.3 seconds with this series applied, as compared to
about 6.4 seconds without the series.


thanks,
-- 
John Hubbard

> 
> [1] https://lore.kernel.org/all/20261221-b4-dma-zerocopy-v1-0-9d65b236783c@nvidia.com/
> 
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
> Alexandre Courbot (5):
>       gpu: nova-core: gsp: boost clocks when booting GSP-RM on pre-FSP architectures
>       gpu: nova-core: falcon: pad EMEM messages if needed
>       gpu: nova-core: fsp: separate command status from transport errors
>       gpu: nova-core: fsp: add FSP command capability query
>       gpu: nova-core: gsp: boost clocks when booting GSP-RM on FSP architectures
> 
>  drivers/gpu/nova-core/falcon/fsp.rs      |  40 ++++++---
>  drivers/gpu/nova-core/fsp.rs             | 140 +++++++++++++++++++++++++++++--
>  drivers/gpu/nova-core/fsp/hal.rs         |   7 ++
>  drivers/gpu/nova-core/fsp/hal/gh100.rs   |   4 +
>  drivers/gpu/nova-core/gsp/fw.rs          |  13 +++
>  drivers/gpu/nova-core/gsp/fw/commands.rs |  15 ++++
>  drivers/gpu/nova-core/gsp/hal/gh100.rs   |  19 ++++-
>  drivers/gpu/nova-core/mctp.rs            |  11 +++
>  8 files changed, 227 insertions(+), 22 deletions(-)
> ---
> base-commit: a46b451f01976c7ad7c32213ffd749511b4eeb14
> change-id: 20261218-gb-clk-boost-8335c242cb6d
> prerequisite-message-id: 20261221-b4-dma-zerocopy-v1-0-9d65b236783c@nvidia.com
> prerequisite-patch-id: ff85993fd5a42253d268b70587f1d00ffb8dbd42
> prerequisite-patch-id: df57cef655ff7bf595e9bf2ca006a48d45b1acb2
> prerequisite-patch-id: 72a0038b022e11e1edd39bbecf161b65d978aae5
> prerequisite-patch-id: 708e7a3d8451513c0cc76ae400b006471dfdd6fc
> prerequisite-patch-id: c7eb48e27cdfa10be7d151b7c5f6ab9fe50d2559
> prerequisite-patch-id: 99c63a13cb1278aee9b5b030800067cf564a2446
> prerequisite-patch-id: edc31512570ccfea8b273790c912cfde6242e564
> prerequisite-patch-id: d57ff9438e2376f8aacd91205ad2a82c1a7846bc
> 
> Best regards,
> --  
> Alexandre Courbot <acourbot@nvidia.com>

