Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F7B606A338
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kjUIoS22
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFF8210E0DE;
	Fri,  4 Dec 2026 07:19:11 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013060.outbound.protection.outlook.com
 [40.107.201.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 577D810E0DE
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 07:19:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=joZ/yBWyqDBJgd9mW5Gzynm0S972euY8FyKrELX7eONEnvqyfoaHaCaI7LZFVre0jluZ4MezwkV/IBnTTztPghaeVLSGfSepDAHAJfhQFNlEs1rm8TdXm9SGLR8NX6CeRAFbfIlgLY7nzI+cKjK39/0HzDPGn9o+J1jGzOKOj2oOyorKWQaxnsro5y1yhBtyeO4k/YHVcaAP7QM3JhHAqREOkQfu1EzlcbLs1RLkymHJfc2yJNyf4gob9eWz726YU/PyfOzaF5oFK+VNxUIsb/GuwJ3/UAIb0jF8+oSlR2rlVC98ro4ss58FAEfumTXl+tJwREcHp408TiKu+JBkTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RePqJGS0stm/+Dsy+FrWHf11F3S5papCQ9ctWRtYjp8=;
 b=v4KK8OCrEwFgw+AIxEG0lfBiXVkT4wTU/gFUN9B3A0MKwJi8mwBMl/yR9SWET7mKeFx/13taLCMEOBb11t9Zg4OSVTZMUh12fdVwE9a76Qteb8vhxvIgoGqpU1DR6RkFf1H0yEPFvNC3lzg5aPxb530Ov9P0w2xrWzp1b1r9E4WBwMPLhYNsAqPaqQXjBt53GXgwHHy3MrFMPywp3os74z7NKC6LBBrqYGHMLtEFlWc9VcZ3XnGooPGqxfI+Dj/FTZw9yYxTQoByE3scJXlTjq/IPfTQ8tQCzIuhCQyJwxItw/5wAB1rfx3xbvqA5vnR4765/bp4Y7b1T9GTMvjTlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RePqJGS0stm/+Dsy+FrWHf11F3S5papCQ9ctWRtYjp8=;
 b=kjUIoS22H2Q7xfvYUePMSrzLEBAi/3+Xb+jJ6aFjlkYUuhbdBKvoZA2hOsVcn2gj3rtOp6xkDWHpPW0+ASpkOvRIErERgiSIw8uSQBl2K1AXuDdrzeF7U40XbEcMpb9/MZP6M7WcsZSFe67wm2a9Wwj0Jr4G4Pp1Hx0tsPBkTgr8fmvwkq7w1x/MGNOkg1Qy2PHGkJWjcQmTHW/7MCvLz49m3iDRNEyNH0xKrynUsYBmrOKaBwnwMeUYdSwCP9A0HBgNtvNVQIryHbK/arMnEgDt8x6oYPHKa3dU0t7Mdsduzp1CFfaFAg5sds2jgv8swXH08fdwMfmWxG0fqB553Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 DS0PR12MB7745.namprd12.prod.outlook.com (2603:10b6:8:13c::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Fri, 4 Dec 2026 07:18:57 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 07:18:57 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Fri, 04 Dec 2026 16:18:37 +0900
Subject: [PATCH] gpu: nova-core: switch NVKV dead_code attributes from
 expect to allow
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-nvkv-build-fix-v1-1-72b42a776511@nvidia.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NwQ6CMBBEf4X0bBNaCg38iuHQ7e5qVUBbICaEf
 7eKxzeZebOJRDFQEl2xiUhrSGEaM6hTIfzVjReSATMLXepGKW3kuN5XCUt4oOTwljVaAF21zFy
 JPHpGyvFPeO4PTgvcyM9fy78R6bXkp/moCXCJpJ+GIcxdgS06Y6pGo7XggRXXwKjBKV8rQ9Y2j
 FBaL/p9/wCQjBk0vgAAAA==
X-Change-ID: 20261124-nvkv-build-fix-5d7bb239fff3
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TYCPR01CA0166.jpnprd01.prod.outlook.com
 (2603:1096:400:2b2::6) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|DS0PR12MB7745:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f3d0240-b2e4-4830-69e1-08df51d6dc6d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|366016|376014|23010399003|11063799006|261009223027099003|13003099007|18002099003|56012099006|10067099003|261102123227099003|261021123027099003|261021121427099003|261022075727099003|261026121527099003|261022113327099003;
X-Microsoft-Antispam-Message-Info: capRTOI31EN2HQxLVpe9UpnDsLkuBQnhBIkMmh7D0w2fqaySfW+l5gnV+eLVrPJfuPXFwFnxRCSJ2xkvSxUf9eMV7mlXZ0iSIYJS214L2fBwi0itGg+sJDvYgSvyoC41i3Ha8cVFx1Gl8EZGwqgMgf3eZWw5Vyo++FZk2GGHjligPxsNbvynSST/ckE9N/wU2PK04qs4PjqFV0vGthyY1x7MiECU6oAD3/i+zTxORtMzzwubogw7UNIKcNlH0LpSh34+incS1ZKNG//hpb2qA3F/MIE9z84gbNxu5pFAy7Ay8S/m13ukRFOzZ7GYg+3RX4VbMnzLgf8rn1NB+Efb+cIqS4TMjevLJQeCAll/Yby9xqmxZe6aeMjas4MMB5WkIdVUrwJZHwE9sGVoOpTSFoSKjQy4VfdRCqWCSFuCT5U5CCO5Y+yDqs5uDLtjJG8lmo9uucMuzOP6iBn8lYZbWjZL9Unhi6oAyCaur8JtSRU7+WYtVNV76keeucPiCF/ohIfoiV75HikFzyazAbhcOkV0sXm4GS9/ew+STJFi9DN4lVjCbIHWaalNIqBeLVBCI2Xqbz/h0uy1wxdOSIcyw8Pt5L9D9zE5zbfpiK3bau332Kow/o02/KBqrwdh3xWR2lIBIvBYfMyaSHPHUBthNpGMkNii4IHk2KxEoLILoPU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(366016)(376014)(23010399003)(11063799006)(261009223027099003)(13003099007)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261022113327099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Nmp3UjBKck5QTU1LdzdGZ2svYXYvOGtkVjZkLzZBTXM0SUFyVk1KRHBnVkU0?=
 =?utf-8?B?OFB0RUVWTmZFdTZzWGFPd1lQbGVyYkJuZEFuYmRrL3J5U1FGOUp1U013aDhv?=
 =?utf-8?B?dXlCYTJEWUFuanRuVDM5NWlsVWU3RVNXbFJJb28vQkpENjFIMkFod1F3Q0xY?=
 =?utf-8?B?SXJndy92MWt1TW16WEUrU3B0RlN5aEREekpKdDR4Q2drRmFRV2dobkYvaVRL?=
 =?utf-8?B?ZDR1ZHNxbktpUDI2MW1tVFZUV1ozSThjeXlSbzI4OGsvM21RRjU4YUhjcTR6?=
 =?utf-8?B?dGJRRGFBL0RqdUUydlZjcGdDOUhNVXNYZHBQZkxFaE5lZ09mK0UzaUw1ME5T?=
 =?utf-8?B?RW9SQ0o2WExtK2RYM29CMzFlR0kzMzBNVEV3NWVETHA1c0sxTEhoaHdkWUpv?=
 =?utf-8?B?cVlBb08zL0RCTDZaV09ObkRkS0Iwb1lSRWIzQ1ViOExtRTFUNnNBZVBMVmxn?=
 =?utf-8?B?dkVzb3FUdzZVS3EvaDRLVzZBQng0bHA0TWpJdG96YzB4ZTZTRUpJZDl0NW5F?=
 =?utf-8?B?RjYzaysvdytteWpGWkI4ZWxkTHFxY3JWbWhtVDBVSldPSnlwOEdGODRYK0ZW?=
 =?utf-8?B?LzJzWlFLRk4xeG5WVVo2bVI1WXZHWjl5OHAyM2hFVVl1enJRVGtEQWpsZlN2?=
 =?utf-8?B?Y0J2QXpnVlZyeFlaaGdGVjJFMFBHNjJyWTFnczkvL2ZGQ3dMeDJNanRLUEs0?=
 =?utf-8?B?am1Hczc3MUxuemh0ZXk1OElNUk1QZHArSzVId0lLbVRPdm92ZFdaTUgzaU9C?=
 =?utf-8?B?Qm5mUno3WmM0dy9USVlVemJuSGRaNHFtbTZESURkMWgwSWh3UEtxd0syVlJw?=
 =?utf-8?B?a0poODliQnlpOEIydml4ZmtEUEVvSXlKYitGNTF4QnBycEZHbjJZYitnL2xm?=
 =?utf-8?B?dDV0YlBPL3F0eUF0dnAxaW9UZUw4ekJqckZvMlZQUVN1ekk4eGdBOTg1VVJ0?=
 =?utf-8?B?UU91Qk5kamJ5Zm0zKzgwVC9maHdRcTAzeDhoSXhHZVFIZ2dZZjRZbjhLcWk3?=
 =?utf-8?B?M0w4ZW5XU0VMSjV6aXR0QVUvMlRnTk0vS1ZpNC9ZRVorRERHM3FHSGZzdGVq?=
 =?utf-8?B?Z0xnTDF0UGwzSytLVXpnOVBxV1Jwc0tQQUZIK1ZGdDNZNEtqelFyWHlvc3ZM?=
 =?utf-8?B?UnFtRTVYOHNGYWw5Z3lFczJHZEpCMEZVUnJoeC9QSGZFZEFqcUI5Nm5ZbXdE?=
 =?utf-8?B?T01XditwOXVRRDlFY3dJQ0szY0wrR2doU0xYR2tuZkF6eW1EVGxjYm93WHlG?=
 =?utf-8?B?MTFDTmhQcGdNV3c2aEp3dTBYZ2dhN0hRRS9UVHAzK1JxdGNOcTBDRU00MGhD?=
 =?utf-8?B?VC8weVZuZ1JFNmc0anlWbHJWTDloTnQvSVVOeUQ5dWJSY0cxM2tZMnVZTnFS?=
 =?utf-8?B?amFIYVJ6U1JFWXV2QVRaYlErN211ZVNqTkdtdk10UEtBVk44NitRNGMzdVky?=
 =?utf-8?B?MDU4em1VWk5IRFA4Y1FacXFCVWF0cnlVZHllU1lnRVVsdFJvU1dlU1UweTNm?=
 =?utf-8?B?M2FDTW9Kc2c0TlljSWZrLzhLN0Q5eXhGSVRQNlJkRnV1dHdpbC91ZkVlcWZW?=
 =?utf-8?B?c3VwcjJzdG1jVkl0alc1cE1ncnNrWlBPM0QyZmRydlVCU05aVHJXS3M0WjIy?=
 =?utf-8?B?eDVWbzBVUzlZMkgxRERlQkRDa0lsNmxQUUFFRmJCN3VTRlhyNWcwQjN3UUE1?=
 =?utf-8?B?TzlGVHhDRTJiN0xnNm1OZWtBNlcyd0pHSUQ1dVdRTUVvaTR4YXI2MkFvRkFC?=
 =?utf-8?B?MlFIVTNhcitEdGh5SjJlaFljQkN6Zm5hQTByTmFJbWxmZ2NaR2pTclhubWNx?=
 =?utf-8?B?Rno5V0M2RVZkMzJwOHVxWjBzVFVZblF4SHBvR1lCQjNTTUp6d2p1bmdOVjh5?=
 =?utf-8?B?QmxuMk8xQzNEb1hiSGU1OVRUUGVPdThTOENKV3k3NkZJUEFJM3c3NEptM2c2?=
 =?utf-8?B?VzE3YkxNVmZ3WE1kbDF2b0RQYmZLNmRvQktiVGJKK3g4bE54cXFOZHFyWmNt?=
 =?utf-8?B?aFlIUnRyaktiUllQUlF5UzNLWjZweEtTSDlwZFgraWVCWTlXUzhNWDZCRmFm?=
 =?utf-8?B?bVhwTHpCb3RrYURRTUpET1IwbVp5aXVtbDNMU0U5aEF1NElNVHpUNE1ubnVF?=
 =?utf-8?B?WjcyM1VlOHBRdWxKT3pUV0lRMzVUOEU4bVNNWk93TGVkNEkwY0JLWHF0b0cv?=
 =?utf-8?B?OWxndkxRd1E2SG5WQ1VNckVJS1hSb2RCT3BsVkw5aTBoL3Z2eVMyL0NGRmRZ?=
 =?utf-8?B?U1czanlyWHVjeG9XejQ1Mk8wcWw2aHR3VU8wUjgwZFZaZzhNbW5GQmdSWHVC?=
 =?utf-8?B?MkVOZDhmTjdGanh0bUZmMndRMHFwRVJSZW8yYW5jOENEQldoMEhlODBvTHRR?=
 =?utf-8?Q?7ZdX+7gYgzTqQ/T1fBacnU/5E2mog+caF9WL8gop2PcI+?=
X-MS-Exchange-AntiSpam-MessageData-1: GjavyE52M7Al7w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f3d0240-b2e4-4830-69e1-08df51d6dc6d
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:18:57.5297 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1jSgu/EmY4OhJwuQXLMHEXjyrkeiPXhxpP7YkFmuUay7tt7JxXr+hnVci8XsZmFTNqrqLXcqEyXwmWSMnIa+Ug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7745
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
X-Spam-Status: No, score=-24.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Once the r000 GSP_INIT command uses the NVKV encoder and decoder outside
of KUnit tests, rustc before 1.97.0 warns without `CONFIG_KUNIT=y` that
the `expect(dead_code)` at the top of encode.rs and decode.rs is
unfulfilled:

    warning: this lint expectation is unfulfilled
     --> drivers/gpu/nova-core/gsp/nvkv/encode.rs:4:45

    warning: this lint expectation is unfulfilled
     --> drivers/gpu/nova-core/gsp/nvkv/decode.rs:4:45

Switch both files from `expect(dead_code)` to `allow(dead_code)`. Once
GSP_INIT is merged, we can remove the attribute from encode.rs.

Reported-by: Timur Tabi <ttabi@nvidia.com>
Closes: https://lore.kernel.org/all/1f88322ae5c6d879b293b2f2a96a36413dbafef3.camel@nvidia.com/
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
This is a prerequisite for [1], which adds the GSP_INIT command and hits
build errors for rustc before 1.97.0.

This is based on drm-rust-next.

[1]: https://lore.kernel.org/all/20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com/
---
 drivers/gpu/nova-core/gsp/nvkv/decode.rs | 4 +++-
 drivers/gpu/nova-core/gsp/nvkv/encode.rs | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/nvkv/decode.rs b/drivers/gpu/nova-core/gsp/nvkv/decode.rs
index 84c0c998b2c9..8445ac96c66c 100644
--- a/drivers/gpu/nova-core/gsp/nvkv/decode.rs
+++ b/drivers/gpu/nova-core/gsp/nvkv/decode.rs
@@ -1,7 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0
 // SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
-#![cfg_attr(not(CONFIG_KUNIT = "y"), expect(dead_code))]
+// TODO: expect() doesn't work here before rustc 1.97.0
+// https://github.com/rust-lang/rust/pull/154377
+#![cfg_attr(not(CONFIG_KUNIT = "y"), allow(dead_code))]
 
 use core::marker::PhantomData;
 
diff --git a/drivers/gpu/nova-core/gsp/nvkv/encode.rs b/drivers/gpu/nova-core/gsp/nvkv/encode.rs
index c6891c0441ff..fa9e0421af79 100644
--- a/drivers/gpu/nova-core/gsp/nvkv/encode.rs
+++ b/drivers/gpu/nova-core/gsp/nvkv/encode.rs
@@ -1,7 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0
 // SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
-#![cfg_attr(not(CONFIG_KUNIT = "y"), expect(dead_code))]
+// TODO: expect() doesn't work here before rustc 1.97.0
+// https://github.com/rust-lang/rust/pull/154377
+#![cfg_attr(not(CONFIG_KUNIT = "y"), allow(dead_code))]
 
 use kernel::prelude::*;
 use zerocopy::Immutable;

---
base-commit: d9da44362d77bcbf1f5bfd2ba1c514e776fdb07c
change-id: 20261124-nvkv-build-fix-5d7bb239fff3

Best regards,
--  
Eliot Courtney <ecourtney@nvidia.com>

