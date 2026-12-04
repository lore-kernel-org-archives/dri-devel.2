Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A90606A688
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Gts8QICS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C05210E291;
	Fri,  4 Dec 2026 04:16:46 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012054.outbound.protection.outlook.com [52.101.53.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37CF710E291
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 04:16:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C/JbmM0ZEl5chLMeBU+nzY308g2ViCSPYZwblZThdWEQ7kHd6c4d8la2GL6k9/f46ap87tR7NnnefTC7IOObohyAwdZ6+PiCVFIyJDcRacVbOvs8LSPegHSMShVhbNuPHqeu6uJ1jjwEL2lxb+vqn9XSJl0F6jO4dkgdqYaz+LxAfqbgzw94UoIr6hyS8bSZ/8de0kkRfLtltllpB1oMsLcNGuQTZLsrayw3JDUlNfqFwSg2GNZZXIbQ4HEOeLra4xd3Em7byUFVzD/SDl49/aAWcjxXbD5tQNgaKxOMicQQ/u9v0WQMpO3LnWQDK6ZU5TfkQwRvMgHP25rGOKzDOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AbFiCdYSUFq3C2mRe53BOedGRNveovwBKKwgzZ/2Ank=;
 b=OsjI7b6mDjEI62qgN37JoRNAV0rJT9m3vxScALFcAu5EketW7VpI5SHovwSScn7+Fi3lKWqHXQuhD15NEFH8mCQ5P1ibca02Gcp8fW1D7O5YUg19Uzu1TGL3a8t1pGlitR+wsaWdT2j84kpVsUTHOeFqDMyZWpqULC9SMz71M1b7Mie3lIBAKjNvTym4OS94hX/n4ZP3LJSlIctK9d072OaX1TIk4VBdLiPGShzuf+oCt+W1BNE/BhdGF1Fea7RgL9Un77G+tZkWpaH+qG0fepnc4Qic6lcvJX15qa7d/jhRCJ1GhZK+WAhuoJNpo48w4tots6qNXQE4u7Auo/lTPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AbFiCdYSUFq3C2mRe53BOedGRNveovwBKKwgzZ/2Ank=;
 b=Gts8QICSIolTzjnL3rm7KDlF/cmKbBc6oIxdXxT3yoXotYezXmVt5TA7uzZPY6s2rA7cvZydDrvz+IFD5QbuE8OtzPl5R+kVUQALhi+iZcr4aVKJzmW1LDBiEuqhj6poYhNvvYepfUWHlGcdH1XvhyWsBmbhdPlxpNPowSu5FX6TpfrmKMKh3iZ/puKXpuPoQHqvdkDsKUek7WlDpRTJKez6j/sk0uE/47f4p8NmMBjpdr6qlQiAtWA7HQM9hzGK/DPfTo90kqKq91ul+OshCcWYGo1ax1w315+VCxp1uM3jHUv0Fz2Na6XfN/R7pbEZEOSrW0nSIRevlTcttS3f3A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by DS7PR12MB6311.namprd12.prod.outlook.com (2603:10b6:8:94::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 04:16:31 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 04:16:31 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Subject: [PATCH 0/5] gpu: nova-core: r000 follow-up fixes and cleanups
Date: Fri, 04 Dec 2026 13:16:25 +0900
Message-Id: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2O2QrCMBBFf6Xk2UiWLraI+B/ShzSZ2pFuZroI4
 r8brfh44M6Z82QEHoFYET2ZhwUJhz6A3EXMNqa/AkcXmCmhUqmE5l4IweuhbYd1Hoknuc6SgzS
 6TiwLR6OHGh9f4aXcmObqBnb6WH4LD/c5fJq2GasMAbdD1+FURC53Jo51qlyWfeYdEJlvRhEd/
 xVVvIXQipNt+CK54JWMUw02dQbUuV/QodkH64mVr9cbxXLNuOgAAAA=
X-Change-ID: 20261203-r000-followups-5937581a3f5c
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P286CA0121.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37c::10) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|DS7PR12MB6311:EE_
X-MS-Office365-Filtering-Correlation-Id: 862f2731-f33d-4e85-58c2-08df51bd6020
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|23010399003|1800799024|366016|11063799006|6133799003|261009223027099003|18002099003|10067099003|56012099006|261021123027099003|261102123227099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: Vw50GXp8fkcNGiQYHjjtY6oOTIjuUSPyJ6z5rzurm4zkWWPRBfGi+a2JxvRCUgUTcPl3+4sWEdAMZaYIqropDRGtgwNhVRBO33f5fWr6wOjCg+vx0xiIB81veKgZh9hfnFfKKGS2aapvHSDOnxuOMXS8GK9Uh3Kypre/7mZPfDjQHpTRYFJHwVdxWuv8sA29JGFEuRxlwGQ4gEejC4pIKVvm6Q65yGjejlhed6iACA4I84a1hIc/K1b6zIKZkvZqt4CaZLY1ckkoFVb2EqFpeYnQmN1hLPhrX6oeTzqSZcykyFx8Z5yLIRtPDRxTKu4XEHghM+YHsfMtTHUEVMFt+Ts39k8jqRhyI3UhTMhPvK/J50PcPQThrOxlnvsQdegobv+RaWg3ltHYqRGPA6P9Rsu7zhe53sOR+tjEuK6ZtNbc/VvjIVBUHe9sBUNTmxWA6vwPQmP+gAScVF6uMXBdYvyZcKnYg/aM4OUDIGVqWgsfD2iIYFz4h95+CgsvzTIwguuCX263jKsY2sKXhQOU/bvviPHHcCg1kb+PslidMniDD2acDMXEiaefgGidWnhvUyh759SrZuLmgAVXR3dLWyXyqJHfV37h9d9q0ug9oRoYmoWL+r/tOXw+p4WC55QZAuOVNGWVQpZ1lqAbX4PG1AqkfoGQtaplry7OoNvBhaA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(23010399003)(1800799024)(366016)(11063799006)(6133799003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261026121527099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dTd4WXpBS3F6ZC9pMTN2MG5XaHExVXh2WjFIaFRKUVJVWlhQSGppNXZ3NXVm?=
 =?utf-8?B?dTR5ZWtNanNKTko4dzNxdnJ3bXc1OUl2MlJyeUZ0bnFMRnBZY0VYTVBxN0lR?=
 =?utf-8?B?eHl2Uk1tTHN2NWF2S2N1Q291eUFSU1JQZDdQcGw5clhCUk1yemNTNHBOY3Nj?=
 =?utf-8?B?RXpXOFFVRk9xeGlBdHhpem1GRml2dHpPNjZta1hRemVLVThBYUhZLzIvZjJj?=
 =?utf-8?B?OExkdWh1Y1J4NzVLa0plTmFxR1cvcThhSVRkOHNQempWN2JzSzFEYzdiYXli?=
 =?utf-8?B?TDM5MG5jdmtNYWpLLzlZWER5Z0RKQ05mQ21VeTAxMXdsT3Q3OWtaNGFQUHBt?=
 =?utf-8?B?bGtMVW5LQWVkNUJvanJ0N1ptNHdsREdSSFZibnZpMHJyUDhzSDNXM3M5WDcy?=
 =?utf-8?B?T1hRajJYejN2eGpQaGRjUUdha2dXeUFRMGlSSUFuWTE4RjNBYmkvOS9OdFM1?=
 =?utf-8?B?d0wwUWN6cEhnRHJPcU42MFZvdnJjOEFmSUZhRTF4dVYwVzc5S2R4OUhIcVZy?=
 =?utf-8?B?WEV6eS94bENnR0VBbllHblpldXhxaHV6N1JQbkEvK0hlajFZZ2VpNmJpVnBm?=
 =?utf-8?B?Mm9kVjVGVUJ5STRZc000S3c1dlVkT2VzcFcvV0FMMXhFb0M2NnlFcGZDc1h6?=
 =?utf-8?B?SGVDekxaNG5oemNnR1JDSHU0dzdNUm9rSkk0N09hdGFIVmNtb2RCcmZKWHE0?=
 =?utf-8?B?N29velFYMTcxcDUyR0dTUHFxQ1VoWHRCYmFmUUcxcWErM1BsSDNMdXdDV2x6?=
 =?utf-8?B?TU9URmpROFZLY255cExjNFNrTTFWVlJEb3JuT1NEcjhJK3lYZjRwc2wvaGs2?=
 =?utf-8?B?N0l6TEFqUXozT004d0c4U1FWRWl6aHdMWUZwODhyYlFMOGNMTUJBNzM0Z1hB?=
 =?utf-8?B?MlJrVmN6N1RmL3RsQWtTNFlSYzEvYmdkbnFobjRyVEdjUEw5QTJzQ0xiR2pN?=
 =?utf-8?B?elh2TE16Z2tHRG5zdVpYendNcHJyUGUraXhlREJQVmI0YlVXU0N1WEluUmF3?=
 =?utf-8?B?LzRZK25nWDFaSUJEREw5UEQrZnNkcnhITFVQeWhOMk9VTGZHWFpLVEpPNFJV?=
 =?utf-8?B?R3EvUCtqS1I2aUV3aVB0K3ZvckJhbEVBOUxxN1JmRGhleVhhR0hQRElCc2d0?=
 =?utf-8?B?T05OOGpzald4MkhZRU5mZ2Yzcm5sM3JwRmkrdlc3NE1jeSt2a0JJMHNDdnJx?=
 =?utf-8?B?SWtQWktvTVo2RHg2OHVzV2NHT3RxbkJHb1RJYkxqVktQSU93eVZtUVJCbVp1?=
 =?utf-8?B?eWtXNUFoeThUMUd0YW53UzNGTUVLY1N6NVhmVko5OWdQYW1TejJ6WUFhMDIr?=
 =?utf-8?B?OC9uT1pJWC9WVXI4MkxidlkxQ2pNZDFROERKeE52V003WmkrQ1ArNCtHclVS?=
 =?utf-8?B?Z1dUa0ZtaWtVT2wxUjMvWHorQ3Bpb3hyTEtRNHFRVDdMYnc2WmVDY3UzdWlY?=
 =?utf-8?B?S0FqdmRNMjdVM3E3UmVnNlRjTzZUVWJ4ek5GenNySlFtRkFCbVk3eTh4MWxh?=
 =?utf-8?B?QWw1RHMxb09mSTV0SEdLQXhUQU5rd2ZiVnRNb21CNEFmM3d3cS9kUjc2SHVP?=
 =?utf-8?B?SklYMFNuTHNUVDJUdTNXdjBudk9Cb2g1eitCdFB3NCttTnpwUDk0T1FpVldI?=
 =?utf-8?B?ZURyTUhIV05rYzE3aUlycEZnSjhVVm53Q0NSMmJVSGZVUjFjSkVNcENmNHkz?=
 =?utf-8?B?ZXFvTGhCUStWbk1DaHUvd3dla2pzR3MyQW1pUk80bFdldnZUbFh5SHJsdzBu?=
 =?utf-8?B?V0QxcWxhQ0lWRmNnckZIRGFmd1V6emNHMnIwTnlxYmVJZ21QOGNKL0RwWnl2?=
 =?utf-8?B?czlLVnIwakxhbVRGUmdmMnR5bldEMjFhb0YyNHBzQ2RnTFRKMFpPZGp4WlMx?=
 =?utf-8?B?b3ArbTNEVUpGVHFlNWdsaVZOT1VKaVJMQ0pPZnl0aDB0L21MOTdSanBYN0Ni?=
 =?utf-8?B?cnlnWXV2RW5pSnhxai9EVkthT3dSNDJlcmhpdjhZYU1qRnhYQ08xTE4zWWlO?=
 =?utf-8?B?MFVTajNDS3NEMzREdjdFR1Y3RTlpWFVHb3hyWnNEdlE1UXdHYldaM1o4TTJ3?=
 =?utf-8?B?WTJENjJGa1hqTENZMlVBYzFsZ3MxVTNQckpaZEc1aWg1S0tadzF1QUY4Z0Vy?=
 =?utf-8?B?Z3Rqc3lhTkRUOGpsTzlsTVpUY3NHUnlnV0VFWjRsRHlDci93dEZVTUdkQWh5?=
 =?utf-8?B?RkovVmp3Mkp2Z0IxRk9GZ09BRW1zWE5RZGJSSTBGOE5LUVcwaC9wQ3VvSnhB?=
 =?utf-8?B?aEtEQ1dXaCthWE8vbGN2WWdOQ2pEeXlFUjBVRG5KeUhkQmhPQmZ2Q1ZrSm1k?=
 =?utf-8?B?Rk1IRUVyQXRjbW0rZnFtSThoLzJkeU5USWxtb1NMWWtRc3VDSnFhM1ZtYnNr?=
 =?utf-8?Q?USrhHtrJc0JG/yfpsqY9VZ6J0pIJWt4FWdKhCg3H/xRWd?=
X-MS-Exchange-AntiSpam-MessageData-1: dstGR5SO8pgwaA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 862f2731-f33d-4e85-58c2-08df51bd6020
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:16:31.5113 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SyNt5TRODZlz8h3ymdVtsPTLvkWYVunUfG4hG7Jf0aPoXoC4FsUIooCGQpStdJmIS/4s0M1xZsC03KacbKGDzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6311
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A few follow-up patches on top of the r000 GSP firmware switch [1] to
tighten message queue handling and align the FSP boot layout with OpenRM
615.

Based on drm-rust-next with the r000 switch series [1] applied.

[1] https://lore.kernel.org/20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
Alexandre Courbot (3):
      gpu: nova-core: fsp: compute the FRTS offset like OpenRM 615
      gpu: nova-core: gsp: cmdq: consume elements of unknown NVDM type
      gpu: nova-core: gsp: boot: ignore events that are not load-and-execute

John Hubbard (2):
      gpu: nova-core: gsp: match GSP RPC replies by sequence, not just function
      gpu: nova-core: gsp: cmdq: reject GMC messages with inconsistent lengths

 Documentation/gpu/nova/core/interrupts.rst | 13 +++++----
 drivers/gpu/nova-core/fb.rs                |  3 ++
 drivers/gpu/nova-core/fsp.rs               | 19 ++++--------
 drivers/gpu/nova-core/fsp/hal.rs           |  4 ---
 drivers/gpu/nova-core/fsp/hal/gb100.rs     |  6 ----
 drivers/gpu/nova-core/fsp/hal/gb202.rs     |  9 +-----
 drivers/gpu/nova-core/fsp/hal/gh100.rs     |  9 +-----
 drivers/gpu/nova-core/gsp/boot.rs          |  6 +++-
 drivers/gpu/nova-core/gsp/cmdq.rs          | 24 ++++++++--------
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs      | 24 ++++++++++++----
 drivers/gpu/nova-core/gsp/cmdq/rpc.rs      | 46 ++++++++++++++++++++----------
 drivers/gpu/nova-core/gsp/fw.rs            | 18 ++++++++----
 drivers/gpu/nova-core/gsp/load_exec.rs     | 20 ++++++-------
 13 files changed, 107 insertions(+), 94 deletions(-)
---
base-commit: d9da44362d77bcbf1f5bfd2ba1c514e776fdb07c
change-id: 20261203-r000-followups-5937581a3f5c
prerequisite-message-id: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
prerequisite-patch-id: f8021770b35a70124b664431c4becf3541a44290
prerequisite-patch-id: aff5ff39a614bc6db2f2302093eff4f280de213f
prerequisite-patch-id: 886f664d6469c557a5c7175ced648f0f9fde6c4e
prerequisite-patch-id: 4ce45428f16629c0a379f71323d43080e8c6be0f
prerequisite-patch-id: 4f1f1a28f47a74719f39a9917712addb11782ed0
prerequisite-patch-id: d36a007f583c3b0a42f25b8edf56bf35a77189db
prerequisite-patch-id: 33ff2c05873bc99c0e5cd8fa39f338910ea0f62b
prerequisite-patch-id: 4006723c0ca374d7908dc6b7524b7c1539d67b32
prerequisite-patch-id: e8f525440c7cf2d67ea99d09a6561b51e0219b75
prerequisite-patch-id: 7432a21c5699abd303c208a60639079102574ad5
prerequisite-patch-id: a334cc2342ef04a21321a0789618e6374f5e63fc
prerequisite-patch-id: 486b3bf17571704a4490e3c3fc75a6cd407585a9
prerequisite-patch-id: 5d52d7123a4bf4941678d61ddb6d2ae293d9c3b3
prerequisite-patch-id: fbc34d48a220baae1afeecbd84c64f66c46f764c
prerequisite-patch-id: a301df199b5ff4206c7bc6f93f7e71c772c2802d

Best regards,
--  
Alexandre Courbot <acourbot@nvidia.com>

