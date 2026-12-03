Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE6F606A689
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=P+Chea9S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04E38112701;
	Thu,  3 Dec 2026 01:21:11 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010030.outbound.protection.outlook.com [52.101.201.30])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8722D112701
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 01:21:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BtZ0rXvL+37na9sxMudwf0f9w93i0GI79Hv83acoXHzhoYGKhqD+AXRfBTHIF5Di/a3YqqaN2/2LgAoW41SxWAobccB8ICgpXVhNLezqlR/lN6pAFoyGV3h9bmNvYw4RuzvdlVKdSdBtYReh3i8jjh03I8Johmzp4FfuLwloVC09zTME8FvJf/4TJIvJtkoS5FAVPzrQ3BDXh99xY0abCDAVMYqb94zUjf7qe2pdIDCBXq7OTAQvfUq6yeTx5VR/CxkB5gSwH7bSh0t0zTS3iKE3uabizfaVMiumsAX6bm/LZ6LnzVSEpyv5yK0GyvEO+TxF/4uauBn6cShobkbzoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1vaDvA48OShjU0LBEOVc8ieSGGiAkOrP6u8Z3+SoN/Y=;
 b=Fc2HLbbje3oVBWwXjuhfGPjnmHPitLfn50C4TRb1vP1FsHkXm25Ko2WCPd4Q5OOPVGCNwXsH953bDj3+ig2H1Frtc6tXgsRZH04B87fZb9EgmE5rvDFwm98kYp3fvbOTbeZJy00N39Qju8iZ6AMQpWL39fMCicf/pDULPuY2O8qSxjO5KAuPm9NWUlrmHuHYtX5lzGO76zcIQgGV64XVxvhLNSS3HGgXiujPZ111p2hQeBnKVdVG/9Nr9BrunkQZz4n5CXdm7HQCuW2Y+RV5ijcEKeVniXsNd4xem+F70SHFUglj/2hMgJzrhKXUWwSOE8fvK/A1SHumoJLIUttfBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1vaDvA48OShjU0LBEOVc8ieSGGiAkOrP6u8Z3+SoN/Y=;
 b=P+Chea9S+hQ5eDKL1D//C1Y4iX5b5UougK8GXSCU8IANfwhNgdCYRMJvyuZ4WbaV57bssgz1l+9r/ddDlJczla2o2jzWxL0hp+H+rvedjj5Kr+LIrMEIoFbkgxXYvk2Qy1NdlDhixoVKN94tGalkkJDRfU80VgHDQSKdbrk7UwzW9FBw6U1JGmIqC86qFF6jA3adRCFj7fUcOeJzsqzkAaQf+yvZwEusouDLQrZwp0xbQ6lZYQEZzxYPx2MABbKeroQBfsCfgNwLo+qbsqTBovrPze3HOcKcueZ1o0iubXU5Kzddaj4ZGPoZ3NkQjObN8+Bmuve7HDg93nS06akMNA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BN7PR12MB2803.namprd12.prod.outlook.com (2603:10b6:408:32::22)
 by PH8PR12MB8431.namprd12.prod.outlook.com (2603:10b6:510:25a::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 01:20:56 +0000
Received: from BN7PR12MB2803.namprd12.prod.outlook.com
 ([fe80::79d9:104f:cfa9:7f32]) by BN7PR12MB2803.namprd12.prod.outlook.com
 ([fe80::79d9:104f:cfa9:7f32%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 01:20:56 +0000
Date: Wed, 2 Dec 2026 20:20:54 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Alexandre Courbot <acourbot@nvidia.com>
Cc: Yury Norov <yury.norov@gmail.com>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Alistair Popple <apopple@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, Timur Tabi <ttabi@nvidia.com>,
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-pci@vger.kernel.org
Subject: Re: [PATCH v3 2/3] rust: pci: return a bitfield type for dev_id
Message-ID: <axDD9suqBMkP4BEn@yury>
References: <20261201-nova-gsp-dbd-v3-0-3ec5deeaed2e@nvidia.com>
 <20261201-nova-gsp-dbd-v3-2-3ec5deeaed2e@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-nova-gsp-dbd-v3-2-3ec5deeaed2e@nvidia.com>
X-ClientProxiedBy: MN0PR03CA0019.namprd03.prod.outlook.com
 (2603:10b6:208:52f::29) To BN7PR12MB2803.namprd12.prod.outlook.com
 (2603:10b6:408:32::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PR12MB2803:EE_|PH8PR12MB8431:EE_
X-MS-Office365-Filtering-Correlation-Id: 933f456d-b633-4b47-ca98-08df50dbadde
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|1800799024|10070799003|366016|23010399003|11063799006|5023799004|4143699003|6133799003|261009223027099003|3023799007|18002099003|22082099003|260925021311599003|260925022911599003|260925021911599003|10067099003|56012099006|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261026121527099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: 1PdGxBiB6TFERjPV+V4ZAuQJ60ZgraPZlgaioLL+BfJtiCQMqwAjgNSpRPzXN7GQlUkExCnO0EqJ1DrA1XHuud1BkUqctx6HW9eeGcbyo74zZAPeoRVLHZAaHrC4uStxJn0Arhz6l10OEWbDT67eTmiMD4KP6AcOGdbUI/VeJiB5940k38dKgAPQc50bk+EdkIdZ63QE+W4cslOLBVB0T6NEyqaBgjQiDNV/8yA9YNG2k5+Hs1IG+KmDNFk23DFqNLXuEiNMpIiRKBjs1EISMXNQA/IluhNlmoQg9Mkz94sGyAZ0ZZhBtEf1QKAxt4T15vz7QcI6Jftt0K+wsLn6E3j0nyH6s/qYR2PmCfv2f99ucX+tI3/2l7dQQuRxEapMKCp/fTLW49GzRACZ+uGl58yj8QdX8oyiSJMec+LyHrY86CTElJFcFzj1Etd7TDNo4fZ8lJ2rEFoQjNJRkSawnFZNBAT1J5phXXdpHPY1qJY1gHY6izi0mpK1tycC9z0NPzzfUva6NAevC98iuGWJEFEpzGVNQHFL6+/B6nA16ykc/jdNePCk9o4jLZGFrH1Ocs9yfLbh6r/IvIJB4FNvg+JEasBlfTBwinov1VrWVPaJtTrU1YwlAU1QRT9bepvnLF97eLOaJyv88l+6j76Y1oYIxs2Hn6RkDvlXw7VPKYA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN7PR12MB2803.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(1800799024)(10070799003)(366016)(23010399003)(11063799006)(5023799004)(4143699003)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(260925021311599003)(260925022911599003)(260925021911599003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UsgR2KaTMycqfUOhOEFtmoujWJ4GKcmLeFfcdUFaUCndWibKyoCLGeCoFPcH?=
 =?us-ascii?Q?XaRmA+56RHeiUEG8ChX38B1DePJF5e6Gj9vUatJQ7yhSNvc8/IneLolzAU9x?=
 =?us-ascii?Q?5JwT7Azjb8K2eufJpemP3AR9xyHX8/8aA8wMdH6R8y+fPhm6ddi9RFpGFqwE?=
 =?us-ascii?Q?DQ15AmclJ5ZYN1Oqld1oxHhV3l0JL5X4HYPCRshOI5S2z1fSHQ16CoNnZ6ZR?=
 =?us-ascii?Q?93PS7U2rtJNSfsiYElQLtjjMDJTdq6/acLPqUdAH6sGW9MrgS+OAGaZhSH8e?=
 =?us-ascii?Q?3NN7jOkmZ6f6cjcEKdjLT3Rn/JMD7lKSErpNupvkA7eHmYdy04atrECefLoK?=
 =?us-ascii?Q?fPjICNxXPUK34r2dEXQ03VDEF8+Esl8+caY6TSoOQikFfSrF3HG402S01jIw?=
 =?us-ascii?Q?2QUZLF0T6uuulew3tRTA7jowooKXLn4ia69wOzWhCqMSryHLmEXL0KnsLTGq?=
 =?us-ascii?Q?xTqU5+BID4qJ09fB41oYYhTx+8jzGxXCGxPsdvs29vcb8aO0ZagugIbrShOt?=
 =?us-ascii?Q?XW0d9X5duhNcI4Z7N6y5pnoLQQ7sCfBk2+l7OZ2wMbimWKXHXzKshbQ15GvR?=
 =?us-ascii?Q?1XnMBDqTjD39OCjSDDDHoUHzd0maAlIKxRpigaVHHNCvXIbW4BqxiMBkRL/1?=
 =?us-ascii?Q?vWHFz94c0kaKea9bAmZXNt3cB++elnWRRoCASebuBgNy4gI6FvJu0ND/HgCf?=
 =?us-ascii?Q?c1j303kGNq45aLaCzifOYbOwxDolg3Cq73BOq9FPnqLa4jutsbO3i8ryjC2G?=
 =?us-ascii?Q?GjD3rEzv+U94r1GxB/+2X5aYB/GUESlvw7PeJI1/1qp6ASedGztZaN8Vo4EU?=
 =?us-ascii?Q?iolpW4H8EN2MciZtt01ugdL6qJ4OMGlUWTUpBGEqbWAm7BR3Q4Of5y7MVPpc?=
 =?us-ascii?Q?HIJH0Qo0B53E+NUouo6kupQ3pThY0T5wWdfSH6U7YGJp696CPX1o2rc/KT+f?=
 =?us-ascii?Q?5HpRJvbaQGEfokOLHFc8I75VGJh+2boixWC8N6vt9QCWdM2GBYn4X/0YXtZK?=
 =?us-ascii?Q?Oajsgvts2co+6vIOWEuKRwAs8EtBjHjYBU5u3rgNlJzmbvunHsxbWFeynN1c?=
 =?us-ascii?Q?xPJHtYZ1sb3QTsfbNrUhlc2W34nblpVA2UXlXa1wSBzR+968uCij7Q/Ut+g/?=
 =?us-ascii?Q?HWuYDgtcHRdetmYDehWRxDJn9nTpbMREJ0kpqOpWK4A6gvcyEmNSUQTcSAvQ?=
 =?us-ascii?Q?wjOSnyMyVvm8cpcPaTfXZebBsRWNIjrbbZbePggXzFMlv1lRnjNqZ6lCdiEH?=
 =?us-ascii?Q?SP5PKKp/lD6XMlcEmAiMwrXtq9LYR3MC6DABa/c6SE3GfEJ5S0Cvw9y4x1Xy?=
 =?us-ascii?Q?f5RWk31H+coxrR1dVyorxLMIr3ejaVEcbwR4oNb7DeL//9Yqz+HiU3Jz79As?=
 =?us-ascii?Q?JGmycF39/oKR1nlNDsbZOAXTjHeRye8HbfhSgE9MrpH/zbIsKFWmY76YLn/7?=
 =?us-ascii?Q?EoGTaoUy2/Slad4ygkgDD0HctyqoE/bcryBdCcw9zoTTqQBc5s9OCYR5fCJ0?=
 =?us-ascii?Q?DWJkzwIFANJMV0sHM+l53rg//9oeaTogDAxsmytU1z6jzKDaHRfYNskOUhpO?=
 =?us-ascii?Q?0kcHKr5QnLk7WbgcEWrN1U8oPYcWc+z9WRCSl4UFHyoFDubGevAnOYkOAHye?=
 =?us-ascii?Q?PjmaMPf1lWaaGYJ0G6zxO+H0lRlH+kcgt/0aznDkLHB+toCT7reW+2vbldqF?=
 =?us-ascii?Q?K5ELtUAp1LFzdbO618HLECsSNlP9v9sxdf76IBKufhaIg+UWKreHQwhYjmCK?=
 =?us-ascii?Q?APAsRfwePF571UiEog8iWD1ztoL1F0mVlM0EWz6W8FlXY84+kHSS?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 933f456d-b633-4b47-ca98-08df50dbadde
X-MS-Exchange-CrossTenant-AuthSource: BN7PR12MB2803.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 01:20:56.5449 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BrgtwjuBa5ZpzehXXweTl0jgGcCioa7/Qufqx/a75+FdcjeEaFq6+VfOQoFKliYfYT0XW7/CojryCq1/FxZEHA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB8431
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

On Tue, Dec 01, 2026 at 04:16:20PM +0900, Alexandre Courbot wrote:
> The return type of `dev_id` has a well-defined bit layout encoding
> the bus, device and function IDs of the PCI device. Add a `Bdf` bitfield
> defining that layout and make `dev_id` return it so users can benefit
> from it and are not tempted to define their own BDF type.
> 
> Also update the current two users of `dev_id`.
> 
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> Acked-by: Danilo Krummrich <dakr@kernel.org>
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Reviewed-by: Danilo Krummrich <dakr@kernel.org>
> ---
>  drivers/gpu/nova-core/gsp/fw/commands.rs |  2 +-
>  rust/kernel/pci.rs                       | 34 ++++++++++++++++++++++++++++++--
>  samples/rust/rust_driver_sriov/pf.rs     |  2 +-
>  3 files changed, 34 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
> index d6926709a368..dd658c5fa429 100644
> --- a/drivers/gpu/nova-core/gsp/fw/commands.rs
> +++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
> @@ -89,7 +89,7 @@ pub(crate) fn init<'a>(
>              gpuPhysAddr: dev.resource_start(0)?,
>              gpuPhysFbAddr: dev.resource_start(1)?,
>              gpuPhysInstAddr: dev.resource_start(3)?,
> -            nvDomainBusDeviceFunc: u64::from(dev.dev_id()),
> +            nvDomainBusDeviceFunc: u64::from(dev.dev_id().into_raw()),
>  
>              // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems wrong because
>              // TASK_SIZE is per-task. That's probably a design issue in GSP-RM though.
> diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
> index 04a6d240afb2..078da469d98a 100644
> --- a/rust/kernel/pci.rs
> +++ b/rust/kernel/pci.rs
> @@ -6,6 +6,7 @@
>  
>  use crate::{
>      bindings,
> +    bitfield,
>      container_of,
>      device,
>      device_id::{
> @@ -17,6 +18,7 @@
>          from_result,
>          to_result, //
>      },
> +    fmt,
>      io::resource,
>      prelude::*,
>      str::CStr,
> @@ -279,6 +281,34 @@ macro_rules! module_pci_driver {
>  };
>  }
>  
> +bitfield! {
> +    /// Bus-Device-Function ID of a PCI device.
> +    ///
> +    /// Uses the same layout as the C `PCI_DEVID` macro.
> +    #[doc(alias = "PCI_DEVID")]
> +    pub struct Bdf(u16) {
> +        /// Bus number.
> +        15:8 bus;
> +        /// Device number.
> +        7:3 device;
> +        /// Function number.
> +        2:0 function;

If it comes to the next iteration, can you just drop those comments?
They explain nothing, only bloat the sources.

Other than that,

Acked-by: Yury Norov <ynorov@nvidia.com>

> +    }
> +}
> +
> +/// Formats the ID as `bus:device.function`, like the corresponding part of C's `pci_name()`.
> +impl fmt::Display for Bdf {
> +    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
> +        write!(
> +            f,
> +            "{:02x}:{:02x}.{}",
> +            self.bus(),
> +            self.device(),
> +            self.function()
> +        )
> +    }
> +}
> +
>  /// Abstraction for the PCI device ID structure ([`struct pci_device_id`]).
>  ///
>  /// [`struct pci_device_id`]: https://docs.kernel.org/PCI/pci.html#c.pci_device_id
> @@ -700,10 +730,10 @@ pub fn revision_id(&self) -> u8 {
>  
>      /// Returns the PCI bus device/function.
>      #[inline]
> -    pub fn dev_id(&self) -> u16 {
> +    pub fn dev_id(&self) -> Bdf {
>          // SAFETY: By its type invariant `self.as_raw` is always a valid pointer to a
>          // `struct pci_dev`.
> -        unsafe { bindings::pci_dev_id(self.as_raw()) }
> +        Bdf::from_raw(unsafe { bindings::pci_dev_id(self.as_raw()) })
>      }
>  
>      /// Returns the PCI subsystem vendor ID.
> diff --git a/samples/rust/rust_driver_sriov/pf.rs b/samples/rust/rust_driver_sriov/pf.rs
> index 8f9958683528..c367c891abf4 100644
> --- a/samples/rust/rust_driver_sriov/pf.rs
> +++ b/samples/rust/rust_driver_sriov/pf.rs
> @@ -34,7 +34,7 @@ pub(crate) fn submit(vf: &pci::Device<Bound>) -> Result<u64> {
>  
>          dev_info!(
>              pf.pdev,
> -            "Handle PF request {} from VF devfn {:#x}.\n",
> +            "Handle PF request {} from VF {}.\n",
>              request,
>              vf.dev_id()
>          );
> 
> -- 
> 2.56.1
