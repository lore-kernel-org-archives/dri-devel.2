Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127AF606A687
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KEEMsFpH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F03D10E0AB;
	Fri,  4 Dec 2026 05:41:01 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010049.outbound.protection.outlook.com [52.101.61.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4490110E04E
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 05:40:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hNKodDBjKkGx4Xoo4AC9mvcjzBhudpiME8y5nwdK8va7rmZW43hWdJQK3QzrDJULi2HSzOoZIFrvfKhN5/2auwgqYorbgVO3sd0XlN/R1/cJd3VcrCCGRsxcuJZ31GPuNyu+bjaQO/SjcpyowRAGBzVxmNz4gGisdV326K8cEEgmWHhTvzWVzI9UWaUF1p0/Apc3EG5R9HEecnXXK257oxzMgb2EYZS5dvdChSkCARYonh386pp/UHupLXWu+pCN86U5T5XHs5Ki5VbdlXOqstLoJCj8C0OgR3qamHH1X3G01rnmYy8TG6ho2C4z3RU1mHdHwflDXhJRv7owj2QK3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EHjLs3fizj5Rqnp2GuFHpUKx6jb4o0LdSTu/agvXjCc=;
 b=UzeUEUf0PIow0bnt9Fsg7fWnQVR0s8MkipkS41/HKTElMtik+oB+BsksX55hh2EEwPQw/7sPjcQZvaPthrk8NfiUeySpG9hxMkrfZliquGqpMMqhlv044g2xPyoixPMyVyhoIfCivTeL5eHZUykelkmpaKoS41mDoW5aSuE42kYRcZUI0K+RptxTjZqGDOl+5n+frW6K68d225MymHtUOwdRJvpjbK6Zc/DueKjPqbQhNomwo/JmmmiwUt8vgjI1w2VfuATyFI5ZTNwHVqWPTQdpxMHxVQXSXGzmjdGxtFFLrCGM/+Xmf78usTMWeqFCpHUMH9Kt2HKv5EhdKDOXIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EHjLs3fizj5Rqnp2GuFHpUKx6jb4o0LdSTu/agvXjCc=;
 b=KEEMsFpHxPPnWAkahUDVusL8HuPZAA707odd/JGgyofWZG+C6h3RWDqj1JgJcpQwLfQ6vr+mIXHgy/2ebqmw8sywQ/SWgnHDe9b5olwjlQzwvS4N1jMmwFF6i0/+hbQ9fFy9KQ+Sf6a+A5JOeSHsv1KNyRX+M1SeRrBeckrzDN47WBTyv84KbitPDlrFCTmUNQ5q2pqwT4moV9mHCAUhRhIWvnk28H+X5YBCEbqJnYLL5OsbWiiRn0PVgPaBtz6ouD3fhNorJm0jpPbSGadb+0k3nAl57G2ZSYpxr7RT/zJhcrTcq53c41iHK/MZIOyf0ZPYZgMj0Idxw2WkCvIgnQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by CH8PR12MB735095.namprd12.prod.outlook.com
 (2603:10b6:610:32c::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 05:40:46 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 05:40:46 +0000
Date: Fri, 4 Dec 2026 16:40:41 +1100
From: Alistair Popple <apopple@nvidia.com>
To: Alok Kumar <alkumar@nvidia.com>
Cc: dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev,
 linux-pci@vger.kernel.org, 
 alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com, 
 kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, 
 alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net,
 bjorn3_gh@protonmail.com, 
 lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com,
 tmgross@umich.edu, 
 markus.probst@posteo.de, jhubbard@nvidia.com, joelagnelf@nvidia.com,
 ecourtney@nvidia.com, 
 cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com, 
 aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, 
 linux-kernel@vger.kernel.org, zhiwang@kernel.org, zhiw@nvidia.com,
 boqun@kernel.org, 
 daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev,
 jgg@ziepe.ca, 
 bhelgaas@google.com, kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, 
 peter@colberg.org, xinmengs@nvidia.com
Subject: Re: [PATCH 1/1] gpu: nova-core: send GPU timeout defaults in GSP_INIT
Message-ID: <axJRu-05A6Oac4Kj@nvdebian.thelocal>
References: <20261117061053.915254-1-alkumar@nvidia.com>
 <20261117061053.915254-2-alkumar@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117061053.915254-2-alkumar@nvidia.com>
X-ClientProxiedBy: SY4P282CA0014.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:a0::24) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|CH8PR12MB735095:EE_
X-MS-Office365-Filtering-Correlation-Id: cc87a3db-0005-45b4-0726-08df51c92532
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261009223027099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: J596dggGxXrWsGpBYSy9AACentO3WuBmao+sSPqGGzg/Jme425F9Z1jU6btjfcxaFDOCCnG+YJ8rIZbmWamscZKEyTqCMh84XhJ2yYuihv+oKuEe698zvoTnbKVhMZnYcwnEntHVnj6W6CpLZ0KsP8UDXpNL+nA56eN4DIewxRHoDCOaeQ4mUz29uRj7CuHxdRGIUFX80DUrnf8F0lpKb/RXckK+uacPKZLaoXHk0YlFIQuP17uJSpQgjaEHfipKJhpZfKb/Xkc1JTlXuZxZHVv/99c5JH9umWQtfanWx6xXJcvvyUKzFK63jphQznKbT7CVydZ8szObkYzP1h1d3XLfuqSs8NR5fa4UW0aI3sMAgZPfQYC+DV+bGBV8/8rWiEjhOskFwlIDj2Xeqzyzg/1pgPAt1cW0V/zsMpRqrRWDWwQ3pwn6wGbPuHlVvyx4lIov9WR9sNIXcdhMUm7g8zECCEAUFi+KptX2xJstos4w3inXT+8PaHAO/3p2X6tfptte6SyeCMbhcvzlJ6n6ISNURHHaloJ6h4V3VL3PwJG00oktuG1yXS/MFPOJKVeR/5zNTeAvAz1BLjBM+0ajmNug0Of4sHYsRmd0RMKcGKH31jESNZKQAnINYMEUAlnmV+mj73c/lh0A26fFrd7V+A5FuRPANFRBEBGtHFOUiyw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA3PR12MB598757.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?AjflqNc+ZFl7TI2NSJ/qi9QunVMfvguqrVqe7wk6eKXI6RSpHpbHxWpiQKRu?=
 =?us-ascii?Q?GidPWqqZAHF1VTUxMfQFcNfOglCe+DA6q/AGZfYOCLBiqCFgjyor54SlmdFg?=
 =?us-ascii?Q?xtB78qLSsc+SeRVVMyaH4tNVyy8v5AHNRoZm/GUP40ooTM73Dscfiasf55V8?=
 =?us-ascii?Q?KmwCVVushukj39JIPPmiqsNDlu54pmbQwJdlU2RLcBAluHSErzkFBN64ZE7R?=
 =?us-ascii?Q?yyYTJryPiplvwDtmnMCdIV+WW/6isbp1c4FFPAOAOX7KfbSc/3ukTmYwZa5B?=
 =?us-ascii?Q?9YD7+QQVTfqYoUSBC3Gdr2/xDKY51nASkuVZKKHEIaRuPelEdm3u/lJwm3xT?=
 =?us-ascii?Q?8aR4fMLkzLYBBq5yeHuGZKJtYspmFmDhA+fdnhPi2LEDfmAWrOkaO5qWgvI0?=
 =?us-ascii?Q?hqJb44cdttU20C+5ruZ/fUXhggG3BoB9YpsmrHwgNNb/djqNdk6N7W75MOqW?=
 =?us-ascii?Q?cXVGrmDQLaTSeZNI/ArLs+1Fwz7DA4sMxpF0IsVnQuQxUiAOOGFj/RK78/oL?=
 =?us-ascii?Q?tb5Y28VzeN4HbOHG1XH2ANLoIN8Tw6gNT1ZwOEQqSyCHlrG4neI+ZpfUdXjN?=
 =?us-ascii?Q?25y/lx9m5oAqbfUO+8yeo1arpg62OMnCwolW7gE6C9AvafSk117aLltBg9VX?=
 =?us-ascii?Q?BwzHYfclb9xn0HsufjFSzJwcf6CxsRrfZPnIK41Ad9KjKJsQ0hxUyllR0t3E?=
 =?us-ascii?Q?5LBq5gQ9mQSp5o+w1QIox3X/5RkmuSThVQVW3qByk4I9VnGAyhLxPf2TSb/r?=
 =?us-ascii?Q?Wd4esoDpRJ1Wbjmvb/AtJqlYh8kKyQy6mqBJh2Kc4tVZl9KGmois6sBn12h+?=
 =?us-ascii?Q?sE2n377rJJqHQnpVQTmgmlYmoA3WlzBd7uQ5KELAooTeKVykgTlWKjtxN/o9?=
 =?us-ascii?Q?mhBlnhOzHbVPXsB0pKCbZfOT2u1qny4wEL+f3oQw3XBU71AsgU4+uxGgFAat?=
 =?us-ascii?Q?W7jpYgLAxu+ZSJWPQBC0CPibWMV/CFespt1TQWdn5bPklhOckvv7cBS8Ptta?=
 =?us-ascii?Q?xKdGt3EiBNAcU+2lSPX+Ol0DBTMRecmgC5JFgGa6bD0sNWLj7sjS8oIdkDKd?=
 =?us-ascii?Q?NhyvvMVk7MvcUps9nFjR0TxwdF9YLtnE2RsNSEk5TdilR7393suqnAWbG509?=
 =?us-ascii?Q?zQ0qxNVU4KQ/+CTmm0rWvo/N52aQECdCqIdJSfDhx+yTk6eWUsEy03Wj1Epi?=
 =?us-ascii?Q?Ax4AZftELF5E5FwzrhohHJYNbKzRDNtFtyn7A3Evk/oVAi12vG0wXNhI4uTa?=
 =?us-ascii?Q?rQp3Xf0M1NiWf5sEo6u9dnKO3yWRw6cs4HvoP5xCJr4egckTRR9VL1ADZ+mb?=
 =?us-ascii?Q?BGnAflf71dttWd9YejVDdDl7c/GheOWVzEsnFJf3B4p+AJ65vOQOoq3oWjlN?=
 =?us-ascii?Q?mEhFtjNDPFDphGL1ixzQR7P55WcARUo7Cicm2IklW43+WlnZETvy1pGVAZUR?=
 =?us-ascii?Q?ypZYvRRd7YQgKgMvGZbr202z2DQaYQgqYjCANg0LZ7RgiIJvvLWjxjVoCU8k?=
 =?us-ascii?Q?tSiCwVKVjDVxIcTieOVxS25kE/4vx2NPAzPc8nDX6HZUBOoyyPE9ffSwaWYO?=
 =?us-ascii?Q?jod7GzcDwD/4pEsi9Y4HjACF6ZP8AJz8d0aoYMpfqLMDgeOInHFny7jcMB5R?=
 =?us-ascii?Q?CEv+1zU1HGFDKft4PU0VEomw/uWdjWedcvi2fX6bfoRoWrGQkysFmqU4IsX/?=
 =?us-ascii?Q?TvNhYvWV6IwjaSfo3AnqeR/GC31VfTY2d/niv/culQKP/o2Yi3kwo7CMF9ur?=
 =?us-ascii?Q?/151bwb93Q=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc87a3db-0005-45b4-0726-08df51c92532
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 05:40:46.6982 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ek+/K29+t2J2+yjQMx1b1AjxsnXEixrRO7TXz584JA8RusOBx5tfZXyTy+QDM50OEUOcbRf9b3Tt2jzQovp+TA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB735095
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-17 at 17:10 +1100, Alok Kumar <alkumar@nvidia.com> wrote...
> GSP firmware requires a nonzero vGPU timeout in GSP_INIT.

In future GSP will have to deal with this situation in a backwards compatible
manner when adding required keys to GSP_INIT. This one was missed, and as we
haven't finished merging the r000 GSP_INIT code we decided this was the easier
fix.

Tested-by: Alistair Popple <apopple@nvidia.com>
Reviewed-by: Alistair Popple <apopple@nvidia.com>

> Populate the NVKV keys as u32 values:
> 
>   0xA0: vGPU timeout,          1,800,000 us
>   0xA1: graphics-mode timeout, 4,000,000 us
>   0xA2: compute-mode timeout,  30,000,000 us
> 
> Signed-off-by: Alok Kumar <alkumar@nvidia.com>
> ---
>  drivers/gpu/nova-core/gsp/fw/commands.rs | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
> index 08798f150ad7..adb0b1f29ceb 100644
> --- a/drivers/gpu/nova-core/gsp/fw/commands.rs
> +++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
> @@ -192,6 +192,9 @@ pub(crate) struct GspInitRequest {
>          pci_config_mirror_base: Key<u32, 0x0010>,
>          pci_config_mirror_size: Key<u32, 0x0011>,
>          host_arch: Key<HostArch, 0x0070, u32>,
> +        default_timeout_us_vgpu: Key<u32, 0x00a0>,
> +        default_timeout_us_graphics_mode: Key<u32, 0x00a1>,
> +        default_timeout_us_compute_mode: Key<u32, 0x00a2>,
>          bus_device_func: Key<u64, 0x1020>,
>          regkeys: KVVec<RegKey>,
>          vf_info: Option<VfInfo>,
> @@ -230,6 +233,11 @@ struct DomainBusDevice(u64) {
>  ];
>  
>  impl GspInitRequest {
> +    // GPU timeout defaults in microseconds. All three values must be nonzero in GSP_INIT.
> +    const DEFAULT_TIMEOUT_US_VGPU: u32 = 1_800_000;
> +    const DEFAULT_TIMEOUT_US_GRAPHICS_MODE: u32 = 4_000_000;
> +    const DEFAULT_TIMEOUT_US_COMPUTE_MODE: u32 = 30_000_000;
> +
>      fn build_vf_info(ctx: &GspBootContext<'_, '_>) -> Result<Option<VfInfo>> {
>          let total_vfs = match *ctx.vgpu_state {
>              VgpuState::Disabled => return Ok(None),
> @@ -300,6 +308,9 @@ pub(crate) fn new(ctx: &GspBootContext<'_, '_>) -> Result<Self> {
>              pci_config_mirror_base: mirror.start.into(),
>              pci_config_mirror_size: (mirror.end - mirror.start).into(),
>              host_arch: HostArch::host().into(),
> +            default_timeout_us_vgpu: Self::DEFAULT_TIMEOUT_US_VGPU.into(),
> +            default_timeout_us_graphics_mode: Self::DEFAULT_TIMEOUT_US_GRAPHICS_MODE.into(),
> +            default_timeout_us_compute_mode: Self::DEFAULT_TIMEOUT_US_COMPUTE_MODE.into(),
>              bus_device_func: u64::from(bus_device_func).into(),
>              regkeys,
>              vf_info: Self::build_vf_info(ctx)?,
> -- 
> 2.53.0
> 
