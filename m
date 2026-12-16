Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F8F606A686
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZfTUN9+g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45F2710F7EB;
	Wed, 16 Dec 2026 02:29:50 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012002.outbound.protection.outlook.com
 [40.107.200.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 911B610F7EB
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:29:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ufPlradqatAb94LjTC+6UqPzZmmg6yOf8XUXsijzROoLlBDo6YWggs5T8JkkvzUlzEj9jzWYlZv4HPLnuYfea9m6G4LqJJBAQIKiS0x9f82cmT/lTPXBir+Kwf2lHoJpb5Ukl/3KbJOqOUeSRj+u5I3zngP7LzbWVjj9oXOPLIpr2Wk2Gym3N1QuOU7IUTBebWZjrLUO4ZP/WuX3K2vs/lyTUKPzSmi/dBpJNmUrLh6x2ctVA1hBZOCq2Iwza/vdTWZsPBgt6acmiTjYAJvyclBpjd8EH8h3yQM9isIKFHP5NkAcKfcXQY/1Wtj1v7wIfNHRZXGa2L1NeyvEOoUnsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8KhJ39FhpWEx1tbePTAHPqrO1XafIU8Zk9Z0gfjS7+w=;
 b=vPQup1UxXPmdCskKy3HHaCIwLiUaMJFzrJZTyGH/rrNNwkHyOeAJnU5oOajLo/XrDdbzxb8Jr0bf+DSr48mXcXECtXv/QqyuNgAp+IbobscO1VX1hdRehVP+sDSvlYZey8T2JxSV57yZ4MKDSGGNlbRFR/WAjViJAcN6wIeEuLa5QRlosX/pC5PAy/ps0kKGUmz4cwNhzHwdYTrf9p+uJbfmROUml+JbsBppuwDi4cbzKUBmD6KMMdjQJTzFh0HqwuF7bU+afc7zQEfZhibuNGUdSqOYCBvURu+gfkW9Fr1ZxLEuKNqAf4TKkG0uvnjmvS1YDEM/DBljsB6cSK3ptw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8KhJ39FhpWEx1tbePTAHPqrO1XafIU8Zk9Z0gfjS7+w=;
 b=ZfTUN9+gOEfO/YraQk5fEmcmcyQuAZWEJUDaS6gjRloKY1y3QgZan8EYELtvrHE6mQT+JI2OBg0Yi5xH7bvEKRaSJqT5dZzO6zHBhD8tdyx8mDf9VOjIEraypEZdImjupIxVYZTRS8xeoxL3UJG2Rw7gF88YW8nZ0Trx81MQ9iSpwQEE5/Lm+PjDWZRu2Hj1lRL79LPI0fWYszFENWyZQvK9FuHCyx1pYfOXGxjK+6R3GbmdATnl6AiBPtS743xXhkmuoYdodNfc0iR7SrTjAmXDTG4l4k6VRcNgmQSqkZgzU9vpvaAToe/ipAQyXzawvBsuac/767nSgDMbtZy4Yw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8073.namprd12.prod.outlook.com (2603:10b6:610:126::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 02:29:18 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:29:18 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Wed, 16 Dec 2026 11:28:47 +0900
Subject: [PATCH v3 12/18] gpu: nova-core: gsp: drain the message queue
 while waiting for GSP suspend
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-r000-switch-v3-12-613f7bf5ec08@nvidia.com>
References: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
In-Reply-To: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP301CA0060.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:384::9) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8073:EE_
X-MS-Office365-Filtering-Correlation-Id: 44eb41dd-101c-4665-3bd6-08df5b1c6281
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|366016|23010399003|376014|7416014|56012099006|5023799004|11063799006|3023799007|921020|18002099003|22082099003|261022075727099003|261009223027099003|261022105027099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: zqnUFh66ZGVsqc0jadFnGHqJlT1TCsrUnhvWJLIYUytygb4lKV/Eut/wFdke2v1kHh6/VyucGPhHnXuG8pScLDCbbLQBohTgwp+2erobEoTVASjaUGqO2AB0K+9+TL409bfRf/wTB9rgylIXkmwR2r9LRciRL9gGyeU94rhq88cea3RL267SiK0zPpWG3nyJ5/Cu2vZzYLcK9ut+/sb0xErItkE1dBTwFKIkQdh0LyKDpk8bhGx8N6jllW7ZwMTKUAUiinpQdPCKgAvQN7RqaAP6x8l3YruXwzZ9B0rWVbectf49je6wSncrKyy+FTOfIqr91Nd3fr0nJGWZJ8PlfCf323zXV+r9XtRjUD/WOsQq12tn4RhAi6ZF1eFiWM/KK7vnxWxQvWuupzD/VfRKoNBVlEmL3Xwp7JMFPldn6F+lQsvaEp4rmN3OZ7gkpFet3IcgFyeRc8npBGe7XTVIzuGMWk4K2YGdmAfqkovhTl1ZnU4BWlzRp0IWu0Uf9pxLSIfMCN8UZyHbJkzzZcGaAdg/0hmh4Df1PW+HIKMUU/73BbLpJc2J57pyF+/1sHGbgR2G9rMQQstlqZogCui3LYNbKmR0gX9Xa5R5H2n9CCy9mPIuhPQV9oxtqpQ7gzI1hc9ZpAKgHZptZC9A+QD5ByA8LcqCj7HhOFuu14qEVICfvJZjE/dAwb+X2Muwnz9KdeSYMaTal7BM+UMZlLuOzQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(366016)(23010399003)(376014)(7416014)(56012099006)(5023799004)(11063799006)(3023799007)(921020)(18002099003)(22082099003)(261022075727099003)(261009223027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L0tUdE5LaE01bG9tTkJJT1RJMFhzQkk1SGRJdUZXejI5K2orWXZTVnhLZzVS?=
 =?utf-8?B?c0hmZitsU1NwaGwzK0k5TFg0NTFRZGJxTEM4K0dEOXJTMnhLeEhTMENhZzI2?=
 =?utf-8?B?M0VTVFk4WnJsc2JEZEY3NFRwQS92b0I5YklkT1dhZjJLZWg0bUdIUGpzQkJz?=
 =?utf-8?B?WkEvcytsL0Y5TnRyVWY2M1FwVlEvMm9TbHNZSHltS3lDSHRSR3NUUWFXMFpW?=
 =?utf-8?B?T2xGcHkyM2RWZzg1V3l2c2FzSFFLRUpHWjdZakdlMW9seVBSZnhEY3A2dUdt?=
 =?utf-8?B?dmdRTE85MWx4V0h0d1Z4SS81SkozYWViV0FkU0pJdStVV1p6OXJGRk1oQ0R3?=
 =?utf-8?B?NGdjTmNXSjhvam9lbkg1NVFNNFNJRDFtd0kwMUNjSktKTVh1OEZmdkVlNVht?=
 =?utf-8?B?UjlSak15ZERSbFpXY3JwajNMc0NlVUt6UFNXb3VqcXM4eFBPUGdHbXR5ek00?=
 =?utf-8?B?bmZJdGtqd2k5VmE1VjNWRy96SHFRVk5iOWtaSzhNMFFVakJtV2lvK0dPektD?=
 =?utf-8?B?Q2MrU0FTTkp3ZXBCcnNkdk83dE5jSldjSFM3TXl5UXQ5SlhvQmFpcmR6bDNo?=
 =?utf-8?B?RGlBcDAveEZ3M0pmNE00MWUxV2hZWUhIUU5BK25tVXNnNkZLVVQ3WDZXQ2I4?=
 =?utf-8?B?M01tU09xREE5YW9neUI3K1dycUo0MVlvdzUzVmpOVnJKR2UyOGNOcUc2QlZq?=
 =?utf-8?B?UVZ1U0tYQVNZbkpuZ3NTejRsM25yZ2prSU1RWFJSOUVqUWNRZGxsVk12WXdu?=
 =?utf-8?B?UU1IeDFXNFlseVROU09VMFZjWlpLNWZIdEdidU5ZQVcyUVBoY2pFbFNtYkVz?=
 =?utf-8?B?UkRhY24xUnByOWtkNVYvZ2E3Njk1T0NYbTZwbWNHK2cvZXgrRXFna0toQ1Fv?=
 =?utf-8?B?M1FvVkVwN21weFhDVm1YL0E3YnhmaVFIZGFLSzlhRGc2a1VrZjlyRHhySHdC?=
 =?utf-8?B?UlYwTzBtZHNFQnRjOC9Dbk9rekV5NTJvQmE4MVREcWd3NE1udDNTaThLbmYr?=
 =?utf-8?B?aHhrVThERlpkb3krb3pyWDFyRlRTOTdoR094Nnc4OTZLV0tGT1RJQUNZcU1N?=
 =?utf-8?B?ZkQ1a3JZRytVOWpaSjZNQWRhcGYwWWEzZW04S21aK28yY0lhRXlMeTEyRFVk?=
 =?utf-8?B?YUVQTHFicldUcENVU1VlRlFRQzV5elpZME1kNlRiUFdkeDZ3QUpUODNrOWs5?=
 =?utf-8?B?WlREdFRvTmtOR0xsL3JTUlgxT3ZyNnR2dzVqRTl0RlQrOTJ2SzJXVzZJeDdE?=
 =?utf-8?B?bDh1WUY1dmdHU21QSWxyWG9Yb0VCaWpSeUJLQVRmWlRMWWhWWmZDNDJlSDM0?=
 =?utf-8?B?SGxkRmQ1eExDanBxUjIzdWc5Y0tNT0ViMXVRZkE5ZCtMNERTdld2Y21xcERj?=
 =?utf-8?B?ZGVCV25VMHpzeTNEbmVnQWRiRWFldG4wMkkvUlowd0djTU5pKzlLTEJ5Q2Iz?=
 =?utf-8?B?Z016WUhDT29RdDI5RE9nYW5rNHRZZTBkQlNieS9LbzVxdjhPMG9oK3ZaYUJ2?=
 =?utf-8?B?WjlVNFBaTTdxUHhCK3VXd1ppMnYzTlBSL0t5Q0hITERCWk1rbWlDYUpRZGIx?=
 =?utf-8?B?cFBqaDMyWkd2b1U0eTJmUm5IZFUzWElOY2kwRlYycGZkQXozOHdlVWVsVzJh?=
 =?utf-8?B?VWZ0SWxxNmdzeEM0QXYyV21JR0NOTlBIMGpocXZ5MTVoRHJDVnRCam5qanl0?=
 =?utf-8?B?QzRtV2lOaGVheWFzU24ySHdkdXpCRkZSR1VTcStlTS93OFJRMTlIVERRYXNM?=
 =?utf-8?B?L0czcXBaMXJKN1ZWNlpLbHQ2WVhtUkdkWThSVHRiMGJFWW5HSXRGeEFVcTNh?=
 =?utf-8?B?SUFtcEhORHJualNlZGhGQXpCaThxUDVNWTNqbm1BUi9KOERlN0NjRTIreExC?=
 =?utf-8?B?RWQwN3F6WGhJLzN2NGd5cENsVmlDQzczU0FMWkV4T0cxbGtjYnJveDVGSXJ6?=
 =?utf-8?B?bE1FRm00Y1ZHVTVQSzhobGFhZlF0NkpadExoOWxPWS9KNWxUeEdYR3BhRVQr?=
 =?utf-8?B?RlYwSlljVGFVRGFOdzYrUHFaUEtTZmk2VnpaU1VOcHNNV1ZDWGlKMjFaN1NZ?=
 =?utf-8?B?R1E5SkdHRkdZMGw0Rkd6d1crbm93c0dUN2x5dTg5T0RsY2pqbjlaZ1NVblJB?=
 =?utf-8?B?eXNwWERteEhvOGN3Wi9ZMWl3bFIzL29Qbk53NzVlZ1RRV1BzdkZIaFlOVkRV?=
 =?utf-8?B?K2FBV0YzZU1ra3NqTkhCSktMMVN5MmZkdHJ5WlNMMGxqWnY3WmRkdEpmMkpl?=
 =?utf-8?B?alpzbU1iTzRuVXdoWkJGeUQxSlNiWkR3ZnlzYVJ6RVlmRlNQUDRRUjJVTG9q?=
 =?utf-8?B?dm4yZ3FKYUV1aW8raXJLdFlqbVJ6TFA1dFdxRjF6ZWlmOUxJVlpyeURuTk40?=
 =?utf-8?Q?kN1pmeiJ3kbJRDyvL+aaz+xLQHBLt3lnZv4b8I+cTLqxg?=
X-MS-Exchange-AntiSpam-MessageData-1: Q0Iz2mqHou0wQg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44eb41dd-101c-4665-3bd6-08df5b1c6281
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:29:18.2640 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KNIaQ66cxk4kcXT0m622DC4B+nm4VEqYQFBcymkL1Ed8/WLT+Q8J5OlFzJ9BChQjjnh7yCW9SbNzqZOz5GSflQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8073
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: John Hubbard <jhubbard@nvidia.com>

Unlike r570's UnloadingGuestDriver RPC, which GSP-RM answers only once
it is ready to suspend, r000's GSP_SUSPEND command has no reply, and
GSP-RM posts messages while tearing down. Because the GSP event
interrupt is already unregistered before unload(), nothing drains the
queue during the wait for the RISC-V core to suspend.

Drain the message queue on each poll iteration of shutdown_gsp(). On
r570, drain() returns immediately when no message is pending and
consumes any trailing events posted after the UnloadingGuestDriver
reply.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/boot.rs | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/gsp/boot.rs
index 2904f1ac7459..910a653b581d 100644
--- a/drivers/gpu/nova-core/gsp/boot.rs
+++ b/drivers/gpu/nova-core/gsp/boot.rs
@@ -106,8 +106,29 @@ fn shutdown_gsp(
         // Command to shut the GSP down.
         cmdq.send_rpc_command(commands::rpc::UnloadingGuestDriver::new(mode))?;
 
-        // Wait until GSP signals it is suspended.
-        gsp_falcon.wait_for_processor_suspend()
+        let mut drain_result = Ok(());
+
+        // Wait until GSP signals it is suspended. GSP-RM posts messages while it suspends, and the
+        // GSP event interrupt is already freed, so this poll drains them.
+        let res = read_poll_timeout(
+            || {
+                // Check `is_processor_suspended()` before draining to keep waiting for suspend even
+                // if draining fails on a malformed message.
+                let suspended = gsp_falcon.is_processor_suspended();
+                // Only drain if it didn't fail before.
+                if drain_result.is_ok() {
+                    drain_result = cmdq.drain();
+                }
+                Ok(suspended)
+            },
+            |suspended| *suspended,
+            Delta::from_millis(10),
+            Delta::from_secs(5),
+        )
+        .map(|_| ());
+
+        // Prioritize `ETIMEDOUT` over drain errors.
+        res.and(drain_result)
     }
 
     /// Attempts to unload the GSP firmware.

-- 
2.56.1

