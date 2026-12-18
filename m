Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38558606A6A4
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W977DoI/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 98BA8113670;
	Fri, 18 Dec 2026 12:38:05 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011015.outbound.protection.outlook.com [52.101.57.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9262B113666
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:37:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A5361X94pVGD6+c1PxMD0kpFK5U9bzbOAkT4dfQHZWb1OLGfr64InTO2Foyc8owWvA/TWA6GNi9W7uBh0T8av5AGYRLwewMHN/rYhGa9rbm8uqTSyirySAMwyeeU7TYI3rcy063S4mdSfGyLKSYFpHTBZM5TPD7O3Dn2RlaUTzcBH/pbJ/1NYHNQpEDlGLs2m7IJxa/GyXt8FLTE3lsw1jnkK6yaXkE4dRgUvJJD3bQf6RxUw+TCIA85yOVqxyhRuKPpcl6lEkYJVzVm7L/tm9N/ekeqK5dHIV8IeMpEYQtBLTK35cfwyRI8jpo+Dyfikp6ISrEpdTBNkAqNmCYGeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2lRKRtj2hEEz8EMS4UtU1KSdgW8Sjk7xtZivHejBYyU=;
 b=bnYOv86jp8XbRZP1mfJuin5pIA2OA2RzeD3jpHHDsiglKiYVcEoE7JEepgC2PlBda4s4or6syT+32uwvFRtPLi2bIoasxBuu86wx6LXEcjERmHb2RjPixlxle3zcPfQWSqqn/7UYRwlbKhiZHoB3vcQtgtc9babXIKorb5+3SE7xpDfHti6i4pCK2sU6dimhks/AxSPiltdDVXjuSL3yKHQgZ3mhxsWoYLCg8k09Pa8qVTtMW1ivzbdDWcH+K5jRCSgaky22SRCw6Gk8au3j6QYAT3jiU2yQBp4p0nYyn8G6i8b05lo9DLxm4kPiaGwHylpm56alhgMH/A92+OhT5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2lRKRtj2hEEz8EMS4UtU1KSdgW8Sjk7xtZivHejBYyU=;
 b=W977DoI/tha0oNem3bS7x+eJl8WOjYjBJ0OM6Lgg72Aed2mNlSmK5HX647xnB/GHqSHeNIM4UjEnM1oZYq2SqatFuMjQxpXJx7hgK8KMQd67gv7buMGSxUD3zIJ44TAP4/WaGjzN9/OevUDV5duhQlVc/nBg2TSzyuWffrmsYcVGhVpVZnIgOK9XIIPDMl9+281npNEdDvIWV4sh2bOxDgkI4ymbV9hPFS3+0KqIS6zHh6/PXtReThMrMVHHnec6y5VE5rY4LuXd93B1bO7lKDitRpvqc0LKsEdDckqyMx5MpRdZz6cFUjFtfowYN7HXSOesTo/bZNsaW5XfvffQag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by LV1PR12MB028288.namprd12.prod.outlook.com (2603:10b6:408:515::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 12:37:49 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 12:37:49 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 18 Dec 2026 21:37:40 +0900
Subject: [PATCH v2 2/8] gpu: nova-core: tag firmware-dependent constants
 with TODO[TLV]
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-r000-followups-v2-2-208594460e07@nvidia.com>
References: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
In-Reply-To: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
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
X-ClientProxiedBy: TY4PR01CA0082.jpnprd01.prod.outlook.com
 (2603:1096:405:36c::10) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|LV1PR12MB028288:EE_
X-MS-Office365-Filtering-Correlation-Id: 02920a08-8a8f-4999-f8e3-08df5d03b9a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|7416014|23010399003|366016|11063799006|56012099006|3023799007|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: X7oZbJPSNSCsOihTWaN5AA7MikZwmsEAr3NZyE6soO0j+x6TCxNg7hYlHrjCZydB/XHznhbtGAGP6i/Cdcx/oGOJHXD45AkAXYw9S8IrRfaW1OqRBOxqIR+RSt0zwjU0Fg69f016+dULnAyrkmnDwL++OvKKCQ0v/sNZ+8+JaXlAe9nTZTtlch98qyTt0Lf6S+OuZcLBCTTcDc70BRKELYnL/czB91rmHyKbgn/zuP0OsmsYgaLpoi1VvbrgvxXmNAcVOEsKhr7mydCMCeQuz3BxHcPjqVftzzQsdkiPoDcBaiRVHZaawewsK9FmIJcjMiN+aR6/B1Bhz8hiO82EwRsc+BWB+B/Ax8rqR0cogFp4ZlpNNyhDj6FOZlYKd7hh4tKE4gK/hFLx6ebEZEWDcrDLAQAivU3oQI8RZf2mCmH9mrsOkvdh/fcEuGUU338baFTdZHzR1rzEgkdkQWyROiTZcxitFSsib7Vl7Moau3wC3D464moVJM/xFaPtXbLJQxYl/x0L6BOrSpSDAupHiEk6EZ2di+tlg//W+G2EvAFpWJxQFicx8flDbPP9dWYyzKHVNgJ32prkYwOGcARLOlIuHalyDm6Y+BYj11GEI/kcxVRsJouqRLjpkSX8HrJsyoy1kIFK4pr8XAopm0oRxKQ0vMdFqmW21RW1ThKbWQc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(7416014)(23010399003)(366016)(11063799006)(56012099006)(3023799007)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YVBkT3F5TUUxTUJrMFNHWjc1Vys1Qk5MWEZwM0plMG5BNEw2czc1a2pzOUd3?=
 =?utf-8?B?RnNoT1kzaElBTnFUVmxrdEQ1dUQ1ZmdNRGRuajhkM3RlRCtWWXViWmp1ZHo5?=
 =?utf-8?B?bC9OZnhsRjMyR0NiNWhkQmFNKysyWXU2WjROS3AwelZncGpkcm9MRVVFaTFz?=
 =?utf-8?B?cUVia2l0b1FReU52OTM5c3JBLzJuN0hEZktxV05nRm13VlIxQnFpYmRCRjBJ?=
 =?utf-8?B?U2ZEWHhjNUx5NmhMQ2ZDQXZQcjE2d1crY21BQ0lQYVlGRi9qSFNwQldPWnF4?=
 =?utf-8?B?MkNXSGRhdkE4WDBkZEJCNHNnK0lwV0k1eVg3MU5hWmM5bkp3S25TZ0hETzJY?=
 =?utf-8?B?THFNcjBKRXNwa0Q1RE50eXdnNXFUcHRaUCtXNlpPbFFxWUtCTTJYMTlIS3ZY?=
 =?utf-8?B?TnZSOTcwWVFhcEp0eHdwQUZ3MTYwbllPcmt4eE01L0gyaVFDeWJCL0ptVmY0?=
 =?utf-8?B?bHIxTE5aUm1JTzExcEhvSlh6MTJpaGc2ekFTT1kvSWxldzdxRDZZK2oweHVt?=
 =?utf-8?B?TTdydWVjajkyaktROTNEdDU0cTJacWh3ZTJwRmRpbEQxMENMMkpoL1VMVWxZ?=
 =?utf-8?B?TFVHNmlLQVZod3o4NWtzcUVvVVJORjNseFR1V0VjZDFvZFYyK0hvR0JxNk91?=
 =?utf-8?B?RXNZY0o4Y2g2b3IzK0FsSGQraW1tU0xoMjZsVE9SU3F3RTZybHBjUm9qYjNP?=
 =?utf-8?B?R2JDbHJrcndwZVJtZmtoZzdzR0JTajZCV3N6Z1l5VUFmRGJvR2MrMkcrQzJJ?=
 =?utf-8?B?dWQ4UUpMeGV2WG1NYUlUYXZhODR2S0Fia21jQ0lIdFFxRlJyRkRsdy9xeHp4?=
 =?utf-8?B?cE9oK1pCbVVzaFdheEE1Ky91YnhDajJmZE81RFBPSG5LUHFvdkpRRGJFaVZ6?=
 =?utf-8?B?UVFsMnI1cnlXV2t6ck4xVk93NExDSExsTXRHTlNKc2llOStLQW1jWGt6MEdl?=
 =?utf-8?B?endjZGtxTUc2UUl0VkI1Y2Y3cExJZXluNzhtamNBdzF3cXhKMUpBQ05tY1FT?=
 =?utf-8?B?Z0ViVTgvMXlGSHVOdVJmWkNDRFYxNkFWMTdUbFUxczVnVStiQW9YenhoeDNC?=
 =?utf-8?B?Sk1EaVFsQ3E2Zk9GN0FsUXdBanZmdk5mR3RlM1hwVVNHbFZSQUwzdXpVQmd0?=
 =?utf-8?B?U2pHREpNRTBOdWlaQTZ6WFBCeThBYlZhNnpodENwbEh2RzVnSW9ZS3VlVVpl?=
 =?utf-8?B?cEs0elR0UjB4Y0pJNGQwUTV1QzZIYmxxaGRiTWhYaWdQeERvTkhSN0swWHFG?=
 =?utf-8?B?TGg0YUtFTHo4ZktidkRlbFFaZmxnYlRGbEFkOVo4RURMZnlmRzlVUkhnbTRP?=
 =?utf-8?B?VVZxWjg1N3JTaTF2RGhpT3htTGxIbkxER01CQlZJblZHRG5Ebis1eUpOcExE?=
 =?utf-8?B?Zk0wQ2VMeE52dDVRU1VBQnd6MGtaUGsvNTJiaC9OdDRWckRmUUhIWlM0SHRy?=
 =?utf-8?B?OWhDSCsvamJFMmpYd05Vbk1ONzRjTmRhUi9MbnJkUytYSVRPT3h0ZzVicCs5?=
 =?utf-8?B?Zzd1NFJWNEUzMXovdG9VOVUyR1F0ZHJLeGtNOXhUc1NrZ2NzckZMTEdCMlY2?=
 =?utf-8?B?aEo4ZW42bzQ3ZFJWditYWGp1aHNhWXJiN1JBd3V2bDNDcHdqc21pS2k0bkFM?=
 =?utf-8?B?S2ZLaVhSc3czaS9FaHJydEV2dElBdFhUSGpqM3J4ZkhFNDlRWHo5bzZwdWx5?=
 =?utf-8?B?QzZDZTR6dVBpaGU5Ni9hTjN0cng0Umc4SlV1VndzSVBzMVFiUTBMREZqcnZ2?=
 =?utf-8?B?aEhocGNCZ1VwTURJamxhUTBmNGUvNUFzeHdURktkbTFQTXZIU3c4akUwV3BT?=
 =?utf-8?B?MFp2TGxIQWYxK1ppMy9WWFJjOVZsYzBJaTlsVEJIcEZxVk5uanBxdHYxdWlX?=
 =?utf-8?B?MUJvTnhUK2EzUTh2RGREbmpxNzlacjJQdzhPbys0QUZRM2N6SEFQbVdhVjZN?=
 =?utf-8?B?a2paL0gxTVVyUmlNQ21ISytIZXNaQm52Nm1PUkR4VGJvam9POCtqL3BveW8z?=
 =?utf-8?B?WTJVY2xSMldWSjBoK054RWt0VHFWbmVkcW94MVdZVjhOTGEvUFBET3JPbUxF?=
 =?utf-8?B?Y0JMc01ua3huMWxKTlY5bWpNakdESXJkNlgxMkNNQWN0NS9ZbW5iK2JSRGZY?=
 =?utf-8?B?TXZnSHU4S0ljNzUvV1dxTWxWZ2t4SFRJa1dORmRsWU1HeDlqNEUxTFB3RGZw?=
 =?utf-8?B?L21wbEZ1TEVxb1FjKy9IZDh1cTFXTlR6UXo0MHBqcStZUWEyQ3d2NG03NXFZ?=
 =?utf-8?B?RDZ3aUxFUHRQNml3djNoSU5KWEZUcGFDWnZ2SVZHdXFHS0dteDRpSndjYjZB?=
 =?utf-8?B?VFdvUU55eXM0cVNPQUZLMjBGWTRBWnJIb2kyWnBoYWZhRjdJaXZZTjdlZHZu?=
 =?utf-8?Q?9bZ5RWExeKtThJhDRAL5EnNwF3Y/9wvfR92tHJNt/NhFX?=
X-MS-Exchange-AntiSpam-MessageData-1: htsR1+NLrD7UMw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02920a08-8a8f-4999-f8e3-08df5d03b9a2
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:37:49.1766 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bUhcvZSi+o+HFpmU3Tlwx1XMuAu9aP4JQ8SeJ+5xCqEeHSx9YiigxOh1vQoZfJlar6QYxGt7qAOtUYChYEfPIw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB028288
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Several values that nova-core uses to lay out the framebuffer
depend on the GSP firmware version, and should eventually
come from the TLV metadata of the firmware files.

Tag them with `TODO[TLV]` and document the tag in the task list.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 Documentation/gpu/nova/core/todo.rst | 11 +++++++++++
 drivers/gpu/nova-core/fsp.rs         |  1 +
 drivers/gpu/nova-core/fsp/hal.rs     |  2 +-
 drivers/gpu/nova-core/gsp/fw.rs      |  1 +
 4 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/gpu/nova/core/todo.rst b/Documentation/gpu/nova/core/todo.rst
index 28fc7329d56b..34ddcad07307 100644
--- a/Documentation/gpu/nova/core/todo.rst
+++ b/Documentation/gpu/nova/core/todo.rst
@@ -168,6 +168,17 @@ by other drivers as well.
 
 | Complexity: Expert
 
+Firmware-dependent constants [TLV]
+----------------------------------
+
+Nova-core still hardcodes some GSP firmware-dependent constants.
+
+Read them from the TLV metadata of the firmware files instead, so the driver
+remains usable with newer firmware versions that may use different values.
+
+| Complexity: Advanced
+| Contact: Timur Tabi
+
 GSP message queue
 -----------------
 
diff --git a/drivers/gpu/nova-core/fsp.rs b/drivers/gpu/nova-core/fsp.rs
index f4581eaca36f..c85975b0d67e 100644
--- a/drivers/gpu/nova-core/fsp.rs
+++ b/drivers/gpu/nova-core/fsp.rs
@@ -259,6 +259,7 @@ fn frts_vidmem_offset(hal: &dyn hal::FspHal, fb_info: &FbSizes) -> Result<u64> {
         if fb_info.pmu_reserved_size != 0 {
             offset = (offset + u64::from(fb_info.pmu_reserved_size))
                 // Must be aligned to WPR granularity (128 KiB); 2 MiB satisfies that.
+                // TODO[TLV]: move this alignment into the firmware TLV metadata.
                 .align_up(Alignment::SZ_2M)
                 .ok_or(EINVAL)?;
         }
diff --git a/drivers/gpu/nova-core/fsp/hal.rs b/drivers/gpu/nova-core/fsp/hal.rs
index f2de7cc296ce..babd2996ada9 100644
--- a/drivers/gpu/nova-core/fsp/hal.rs
+++ b/drivers/gpu/nova-core/fsp/hal.rs
@@ -20,7 +20,7 @@ pub(super) trait FspHal: Sync {
     /// Returns the FSP Chain of Trust protocol version this chipset advertises.
     fn cot_version(&self) -> u16;
 
-    // TODO: consider moving this into the TLV firmware metadata when ready
+    // TODO[TLV]: move this into the firmware TLV metadata.
     /// Returns the size reserved at the end of the framebuffer, in bytes.
     fn fb_end_reserved_size(&self) -> u64;
 
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index c95e4a16e7a5..5872d24604d4 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -192,6 +192,7 @@ pub(crate) fn from_sizes<'a>(
         gsp_firmware: &'a GspFirmware<'_>,
         sizes: &'a FbSizes,
     ) -> impl Init<Self> + 'a {
+        // TODO[TLV]: move this into the firmware TLV metadata.
         /// VGA workspace size to reserve at the end of the framebuffer, in bytes.
         const VGA_WORKSPACE_SIZE: u64 = u64::SZ_128K;
 

-- 
2.56.1

