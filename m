Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0B2606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 02:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=L0ngSpYN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50E3310E5E9;
	Tue, 29 Dec 2026 02:51:53 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012063.outbound.protection.outlook.com [52.101.48.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3529E10E0DC
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 02:51:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ASd6ehf+ZBUCSSN7VvfSptNrXq6iNXsCOEmluo4Bn5cfbwB/MB0T7sOzXV9W/J6kS8B0ERUdEh31wUL4j1zM91Cu4XITHuYG91n2kU0TnM1lAv6GQ+T1YBc6HXGjAzJHY/9GDAQidjnGSP2Tku5HpJ+xJUFSoGg7LGRcVqWe8AwU3UUnSIQ08zWZ8Xd8V/OKjAkrmGr08tjugQUUUOnOisL9YIywv1rWRR/1tT7++AR05FfSCDGggDNg6Qz4lVtuiJ1MiCnBsGY7aNLh3p+pA6nWmfI0+RDxOXAq2m5I03b4jvFbvEvkvlXI/NfSMggnTSPf4i5RYu3Rmc+Nokbtfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hA140l8hs8cArV1VUzB52hkHI8ev0W++ILIsQRcszNc=;
 b=P52ymp9N40m7Jn5jd8l7wMnSpCjbp9t+VpPPy64AdTwHzEfhLGLxMMVY0YTyABvmuBHB7KSTSVx6SGyPk8AbtPBzSe0LJHNIjQFGh/7zlKrNulbapTaqUEhTkQyT8pq6HDSyCmF73GD4kv3K8tUqGr1lfv1ApwhlQPJ8yVSYnYtvvNA+94sZJoepHLOB1bfgsvGVSdYOZUrxCX4Y/OdgIfGUrdfEarqB0eG/ejsfWBCTAuCnnbb2XcXkByOL0TKjgMKnEa+dc51cL0soRcd2rfsNkWLRajxN4dbeFbo5hLMfYqVB22Rfti4reMMGUdgoEMTce8eC8CD9wn07JHyE6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hA140l8hs8cArV1VUzB52hkHI8ev0W++ILIsQRcszNc=;
 b=L0ngSpYNYckWt6tU/KrQl/i6NrKejSaRz6wasvNVwiS9IPqJ1qbPXaqjHmmQiyKTSKXuzoEFCw3hEbX69rqeDsbt9RXdi18hyHkuMZcYhuScW58VbCtMs8YBFJ3KaTCiovEkpwK3PnoqiAxL37dHAg1xmGYBiYVEPHo0Wf9nXc7iApjCdXUIsv1X7+CCOK/vsTUpEWBN1UYRnxlQs4Fqe2cjKF4mkN1mRgm6B9zLYVCDrst56Wsa9j+cNitspbWXzUhOsW8ekXCR1X5ybi6GL3HkFlP/q/AOvhnxiKbIglfa5eGuxqlacI5SV4CaPnCjsUbEJa5S/bWUFdjoW08xbw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by IA1PR12MB6458.namprd12.prod.outlook.com (2603:10b6:208:3aa::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 02:51:43 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0731.011; Tue, 29 Dec 2026
 02:51:43 +0000
Message-ID: <133f5d61-91c6-44f9-9059-90bb12a334a0@nvidia.com>
Date: Mon, 28 Dec 2026 18:51:42 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/5] gpu: nova-core: gsp: boost clocks when booting GSP-RM
 on pre-FSP architectures
To: Alexandre Courbot <acourbot@nvidia.com>,
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>,
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261228-gb-clk-boost-v1-0-d420211c3024@nvidia.com>
 <20261228-gb-clk-boost-v1-1-d420211c3024@nvidia.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <20261228-gb-clk-boost-v1-1-d420211c3024@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0017.namprd05.prod.outlook.com
 (2603:10b6:a03:33b::22) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|IA1PR12MB6458:EE_
X-MS-Office365-Filtering-Correlation-Id: 4decf876-70f2-4807-8f7f-08df6556abdc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|261223233116899003|1800799024|11063799006|56012099006|4143699003|261009223027099003|22082099003|18002099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: TlGbsL3W3JMIgX9bFHrDOa+NS37gy8DyQURvsO6RQxLfeOWKVbkzrXnAQ6eP3x1h5caOjKyeMnzDLOypL79l3aXz/iayA+dPKDndRD8Ghvy/C4EhgTLV4bH0hzJaU46dkSJG+ptQ99CDBScU/OWeezMxkds7G2tYwvTVy0OpYMSxCuVCzKZmncZVpeSz98sDMIt2bIBUJhNcSrVmSFG90W7co1kjTDNtQjCfxTM39P21lKgqIXb8Zwk/MHlsENY8IPZOoOcZDy0sdHAbOtXaUp8P0fD0qUMyuxkUTufYMovACAkvSw46Iw1BdTsUdu/N9ZnqcOnJoYuBkFWF33AJX3e505riaC2uDFJDw8EZGn9fOXcyGoI/W4TPjej0b2kBfRXCLEdbQz1m+vuhVrUFCPEf0r70bGek0qrFvmwo4v3COHJ2fcCnMR/jCT0ZKmvgNlT/Cbf1Pj/u4Yy7hpwd3ycnUqBTWkWO0VnPEwKzole+Nu1NyUgcopkgoysPNs27WACt0uIX5LLuccOz2AksxNoCGD3QzU40ndrb6ihvu1PXcbp18f88s2VKpJDPAELtH7YHBLrofAm/GQeNXVMRSKqDeegBYvbZYrEU0qeLDktGWuZU3SIuHrF5i3TfU9VmTiS4Wk63QZbnBmJF6gHUi2jdZaKaS92b5HBQRD1HGVk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR12MB5614.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(261223233116899003)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SU1rTlQvZ0o5czZ4TVljbldRNmh5ZTVXMEpDMDB2QXNHSjFRK1RKWFRLT21U?=
 =?utf-8?B?MmNsdHRGNC9yc3ZVMWFmSmxvUWNCVXpSZDNDMDFkb0plNXFCVUFETWZndDZP?=
 =?utf-8?B?MGZKSDNudXBaalhZSVBDakdmeG5ZUmVDdVRDcGpLdS9JWVYvT29Wckg3dGtm?=
 =?utf-8?B?aWp6NDFpTnVMekMzaHcxT0grNFJIbHE2ZkhtVlNLK0dvd01rczZkM0VTeSts?=
 =?utf-8?B?OXFFZjByd3V5M1JVTTdrSGxWT1g4Q1pYSEZibkIrK0ErY0d5VkpESnF5Z0M3?=
 =?utf-8?B?c3RKLy9SckFmREV1UFNpS0wzR2thYlB3c1c2OVUwL1NWVWpaRGZCdm0zMzlZ?=
 =?utf-8?B?SEplRFZLcVJueGVYQlpNRTlxbWVtWnpndk9QYnlxYVBBbHJGeVB0Q1BYeDVo?=
 =?utf-8?B?Ly9YV05GekRNNUMzT0duL1JXUE8zL1ZFbVN0Umt1S3k5ZVdpTFdqOVNNSnhZ?=
 =?utf-8?B?Ym52TEFkM0NsUldwRzZsZlJDd0RNNlBRZmNDOWh5T3dCMHB1U0JmQjZwYUZP?=
 =?utf-8?B?UFNEMGJFTHl0VjlSMmJaYkNESXNURlE0WDhJRzEvOFpnSkxzS0MrYnhkc2ZR?=
 =?utf-8?B?Wm10cHpWRzVqMHp1Sm5uamtsMXdsbjdTVU9pSTNXZkpVc09CMnhiQXJDRWIz?=
 =?utf-8?B?c0RQdDVhN21UbVFFRGw4c3J0SEI5K2E2OWcrWFFTWStyRFptSnNyRmVLdVIv?=
 =?utf-8?B?NW9qdk9LUGxleUNIMFFBTm1kMmNaajhGanZuUFJhWGlmM3Zsd2FDY2VLRlRh?=
 =?utf-8?B?TE1mRC9EaWpoSTJsSSs5RkYxaWYxdTRaUXJINzFMQ2haVm1Pclpoemo5RUJK?=
 =?utf-8?B?cCs4d2d1WnlMYzBUdFpOZkErZmU3RG9PZ2R1VU0vbEF1V016Ym1sMFEzS0Qw?=
 =?utf-8?B?d3Q1K01JODhNUkNab0NzbTd1eHczQXhTWUl0cmFaaFZ1UGJQWW1zS2FGMXdM?=
 =?utf-8?B?amZVODlSQzQySFo2bXY2bUdiTEhWVEw4VkRXbE1XOVp3dUZBWUNLSndDeUhL?=
 =?utf-8?B?QjhEQkhUTVIrZ1BKUU1JNVhPK3dtQXhYbzJ2VndhaU5BR2czeWJubzAzM0Fp?=
 =?utf-8?B?MWZpNGNwcnFlVFBjbEZIVzVGaU84emxmeEJsSDVheGdGN3ltc3p1R1NQSXdC?=
 =?utf-8?B?aEk4LzB6ODQyblZxQ1YwOGkwTVc5M2k5V3dDbUVGMjB4VGo0ZjdZdXNSTjds?=
 =?utf-8?B?MFQzbkowem9JQ3Avem5QbG9pdmg2akFMZVhRbjdvbEVjaGt2SEI4N2JXaGpK?=
 =?utf-8?B?L3Zpejl4cFRzbkV3bFpQTnFiQTNCWkFHMDg4NU5zR1pMN285WlR2S05UR2M1?=
 =?utf-8?B?RzdNNExKYkc3VStHbmJnNVg4WkJaRkJCWHRjWVdYczFsZWR1MFFqN2tCM3dx?=
 =?utf-8?B?bWs2SnFaTmFoZVI1NzZuR0lqNlA1QkJJOUdqaUdBSkpWR0pDSU9KM21ta2Ns?=
 =?utf-8?B?U1EyYThPQkQ2NTBEMWJvcjFZSmJkZzB5emhqYnVHbk12UjBPSVl6a3llazI0?=
 =?utf-8?B?MmZnaU92QWdZRW1Ydzc3VnZNQkIwb2Y0eVBFdFZuRzl6bGFkd0VpbUppbStt?=
 =?utf-8?B?SEV6ZE0xNG9IK1J6bFVNWVBBKzZGbkd0NEw1OU94dnUrajRhWHU0N0lPQ0RS?=
 =?utf-8?B?YlRjT2w4dXM5TzZVYTFXTkozVmQvVVdWNnhITmhOeTltSGtEUDJaRDlUYUdH?=
 =?utf-8?B?RWN3eXMwcWI4aXcwVzNUdUMzV2pVcHJWeU53Y1BHNWptS1VoOWFZQ2FvTmVK?=
 =?utf-8?B?aTA2V1UrZEdSTnRKME5XbTdPN0U0eEc4TUc2YUpET3pwZHpxaURMdEV3RW8w?=
 =?utf-8?B?SzZrV1YyaWRFL0NBZjZ4NS9oOXlSbFR3aHl1aFpFUm1GOWdHMUNDc21VZ3FH?=
 =?utf-8?B?OXlZVHdSRkZ6Z2ZUb21yWFByZGt5aGNUR0c2S2E2YkdpZ0daQXBiRGhJVWlY?=
 =?utf-8?B?clVnM2hadzl0Z2wyM205UGIxdVVqNXgwKzJNblhvTUVKeUQzelJRL2ZUUXBK?=
 =?utf-8?B?RllJb0RQdStHUGFvaEkzL2RmeWh0amozVUg3NFNZc1R4RFpBQjZrZExteUJJ?=
 =?utf-8?B?akJVSG8yOVF5Y0FjRHl3cUJqcFBHc01qZzlBVzE5OHY4azVhcW93UU0xeWxR?=
 =?utf-8?B?MFRkOUlLUWNQWHNZSThXZ01neDFVQUhTcmVORDRudDZ4L0tLS1RVVUxRUlZ3?=
 =?utf-8?B?NzRSNjVlTkJESGNiazVHUUorT3RmeXUvODRQZkx5ZEJyZkl4QlhXYThyWGdH?=
 =?utf-8?B?QnQwdURuMUQyYzEwQTRMa1JjZUdWRUxUdjlsaU5IcVl4cmJPMTVxWWt1M3E5?=
 =?utf-8?B?LzR5dXM5VG9NLzRXTWxVTHh6UW1uYXpiNjA1bkhKeEtyMzF6Mk4wQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4decf876-70f2-4807-8f7f-08df6556abdc
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 02:51:43.6401 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S+CPlLQJEh/RQep+GWBCzmXA4/xRgPj8LdpJsu0vSudCRaLunqDDEGpYaT9nPSgjSouiDzYx7adzZpb6c9YXgA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6458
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/28/26 6:25 AM, Alexandre Courbot wrote:
...
>  /// Structure passed to the GSP bootloader, containing the framebuffer layout as well as the DMA
>  /// addresses of the GSP bootloader and firmware.
>  #[repr(transparent)]
> @@ -162,6 +172,9 @@ pub(crate) fn from_ranges<'a>(
>              frtsSize: ranges.frts.len(),
>              gspFwWprEnd: ranges.vga_workspace.start.align_down(Alignment::SZ_128K),
>              gspFwHeapVfPartitionCount: ranges.vf_partition_count,
> +            flags: GspFwWprMetaFlags::zeroed()
> +                .with_booter_clock_boost(true)
> +                .into(),


This needs to *not* do the boost on a particular GA100 SKU that is known
to not be able to handle the boost. Open RM shows which one it is, in
kgspPopulateWprMeta_TU102() (kernel_gsp_tu102.c):

    if ((pGpu->idInfo.PCIDeviceID == 0x20BB10DE) &&
        (pGpu->idInfo.PCISubDeviceID == 0x14A110DE))
    {
        pKernelGsp->bBootGspRmWithBoostClocks = NV_FALSE;
    }

Decoding slightly for convenience, that's device 0x20bb,
subsystem vendor 0x10de, subsystem device 0x14a1.


thanks,
-- 
John Hubbard

