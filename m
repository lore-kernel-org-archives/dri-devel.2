Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A61606A6A4
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=J03isTqC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91ADE112DFD;
	Thu, 17 Dec 2026 08:35:49 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010061.outbound.protection.outlook.com [52.101.56.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B67F112DFC
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:35:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HAfOx7t3SFUmOPY4MaQ+THhoM/Jzl4Aau29iztkis8Ef4j0okyK5Ni3HLldpRcTjGQYTFqw3QZzm8Pnw4TS483h1AJ2g7Z1bCIyEXQ3TUKTcq+xo+mFU8g9HU+4B9CtP2dRmS8I+FoGHoxzYN1FSBuJa6jZR1q3ZFQta0uGDhyjalN3+dewJG7Ec0CROjUXxdHvA7SmzY0tgPfp0c2dmKAWvTMQsUtoprYUuLsJ1tHoJEdXzT1fu3wQcTN1RbNEkxicbwh+q9nIxTe9/GrIZw86f5NdQUnG0+QNCmbkwUYaXO3Fs7BJTg9cEj1F2qwXK4gPDmAsem9QMl9Jfezlfvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bv5g+eZqyEXHEUYKz9zYHSH2LCjPaQadSxVxeRb0Kuw=;
 b=n1TdV5vuob6Q7mGK6WGY/6/GKK7KRWweBAwdW4Yk2eXB3Lk+kqOgCBfUI9rrsM0bKnOhYAQUKcJVdrNS8Vts1g8uL9+jsDrgHN2Anr7femdzQTKSmZMa+Cz73C2Y7i1DEfU70CxsToE6Wr+seFFL6Y4marS8S5LzZ+bNf0ag5leKf7aTJ1S5hMiIUpnhGBumh0Pr7KDV0OGXMcjr9nYDOlqSfv5hJ+YZia5ZlSSLMV0vFgowwfwdKgIpW0B5uxCxREiu0VVUFSeyTZ9G8ItANJp2KUvsm7zFntGwLPucOjqdV96QpkBadsXNVHtCzljVLl5ozwnBCYzonpxlIp9EOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bv5g+eZqyEXHEUYKz9zYHSH2LCjPaQadSxVxeRb0Kuw=;
 b=J03isTqCJHcK39LcfM+cj1xhJBMhZRBihfk74QuCNhQfbUsiHXoH+o2zzEnDYGfCZ2zQ06f+Jth+0grSjrEt9rcGRkpIAbhXm8/vbQAT8h0ZXt0rByRTVp6rrQ0Qpf+tYyUIPjVkSdwcuaUtCAugBJ5kAhWbZU5ImrsHno8JvDB3tih9K+Z+VRwsWjMQ00bcWvIRtnEuUgzbU9hWxWrkXUlDLUR2xbz4Aa+NF8TdfBKnx0KQZPwEBL8/JcmKqNPpJhNi0gWi4iXmDOTdZgatEv1HyM/6WdwXihjE6hZYSYEMdoaFfeUMqm1N7QB2eCvfFEr5WL3cz/RnPq+ol4mb7A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by SA1PR12MB7247.namprd12.prod.outlook.com (2603:10b6:806:2bb::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 08:35:12 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 08:35:12 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 17 Dec 2026 17:34:38 +0900
Subject: [PATCH v4 12/18] gpu: nova-core: gsp: drain the message queue
 while waiting for GSP suspend
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-b4-r000-switch-v4-12-5bdb5cfe3d4a@nvidia.com>
References: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
In-Reply-To: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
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
X-ClientProxiedBy: TY4P301CA0050.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36b::9) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|SA1PR12MB7247:EE_
X-MS-Office365-Filtering-Correlation-Id: 34d2485f-6e2e-4513-70ba-08df5c18aa86
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|10070799003|1800799024|376014|23010399003|366016|56012099006|5023799004|11063799006|261009223027099003|3023799007|921020|22082099003|18002099003|261102123227099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: vITqIaOhBm/hL3slUP4W5wXJEbCYR+fyKYUIScvoMeWg1NwXOfDaXkAdWrEJh28xf1g4FlnzL9pcm5+9E1YhYrWKNSNcOyrnbGtTah6pKEy5RE6xeyP00G7NW3UXYuj7/OHNnYv0PVDzC49IyEnaFilNMjZf0l32G9h6OvShxcOcuTm1EidS4ncRLFAIaJE51+QJ5jxuZ/9VaNOepgGxRdiacDjLmT83qeBnIIAK6bNUcc9fnj/3y0EQqWXcMSQxCFCtlBqbPmIB6ykw6eiGrRE+EjTjXoQsMIGCtcX4N3SDaFqVuN/PdwmBH/wTobpxdY4jR13mL0+35xDbcP9XwsxO+54bsii59+UFOUnggupI8DifyDVI7IVvsQuxH0J7F3l1mbpIHGzPdbM2rKizOT9yFvBP6DKvMZbQnsdcTPESHHsS0GoI+zpyGlIuudra4tlYEOX8XdqQHOoX3Inks2olWEBXMIZSqkdmE4z9JCOEKsWTmchSe26Kt5DP95fgUPtEAAk1b1PUxobA4olkB7WyLrDYRng2xh4a5WCOctnViFOEq8/hsx3oKwVsUIweZ+37Hk5+5j+n7qr1LMpcluY0+hltAUJtlpjWFfuaOrquWutc2/Wi2ftH3BryoTL1NZW0ItpuXxJkwEQ4aTwVIZMCW+6o1stoKKJs0n2Vc68OsPC6paDraQEikss87l+4HIWnhA7Ajl/Yip3vSxNj6w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(10070799003)(1800799024)(376014)(23010399003)(366016)(56012099006)(5023799004)(11063799006)(261009223027099003)(3023799007)(921020)(22082099003)(18002099003)(261102123227099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OGpDSTNHTXVzcFdrdDdyS2hORnVmemwxSjJteUtGbXFBWlNHUXFqWnlBN01Y?=
 =?utf-8?B?c3RUZkh3VjNoU0dkZFVOeXNJQUxvc3hqMSsxNkhhVExkOXlXV0gyanMwTnVw?=
 =?utf-8?B?NlRoNGlZd0xsck9RSHcvZnZ1YmxxQWNlaXJOUWlESGJrTTBGait4dFJBWlZR?=
 =?utf-8?B?WS9UVUljNVhicThKcVhLdDIxNHcxektaY3FFZ1BmUEVITnkzUzdpUGNJN0d2?=
 =?utf-8?B?c3ZvbW1kU3p1cU5pc3Fid0hEVDJyNGQ3elFHTlZyUDdMR1dBYlUrU1hSSU12?=
 =?utf-8?B?U0xXUk12VktZR1BwaGRobVlhSzhZWUtmM3I5RXU4alZIa1QyUUZWaUhwZEdV?=
 =?utf-8?B?STdNMkZmUS9RaTAxbi9lNzFuemR6alBVb2xMRGdFZ0xxWXZXbGYvYW5PaVdE?=
 =?utf-8?B?RTF2eWlGN001a01sRUdselNDMnlON3hyRkZmWFkvVkVLOHA2QnpyWVJFeTQ0?=
 =?utf-8?B?aWlYeEVXZkVRcklVT3dHM2pWQ2QxSUZwN0VyM3VYN2NIY01UQzJYOUhaMzNN?=
 =?utf-8?B?NU43SHV5K1BsWURtOUd0K2RMa0dRMlZlWkMyZWxkSGFQeDA1dlpKbnZtZlI5?=
 =?utf-8?B?ODM3ODZQRVV4UmdRcUFtS1A3d3V1ZEI5OURFTUwvUHBsOWlwOVJsUjlpenF3?=
 =?utf-8?B?WU0zNjdRdEg3OStUQ3VlUWl3aURxS1FQVk9xY0hhL2taRzNCVDU3SjlvUjJv?=
 =?utf-8?B?UDR4TTNnV3ZQR3J6aU9NejdZOFhZVUtkblZhbGxWbkJaODZRa1l3TERGK3NW?=
 =?utf-8?B?ZjlPNngrNzI0SThVSUtsOHF1a1VuMlNseTBWQVpWQm1FdUltSFpNTXA5aG5G?=
 =?utf-8?B?ZmxsSHlCYkZCUVdKc0I3Zkc3SzA4SHFkbitEcCt5SFAxdkdyYjJxNEtxSURV?=
 =?utf-8?B?azNhTHhZbXdQd0JqaXhXR3VNdm9nM2xVaStzNGNBaVl0V0FQaXhBNVRNaDV5?=
 =?utf-8?B?T1Zxc2tQbmxaY2Z0ZUZKR2VKa081c2J6RWpvMXFzL1JtYkZndnZyNC9nUjVS?=
 =?utf-8?B?d0FibTBCL3VZd1lpb3dtU3U2cGhaSFVUQllBWi9jd1greTVYcGJaZGV1YlNP?=
 =?utf-8?B?NmpqeHh3Z2RkWlFUNXNhS1hKMi95MHJIQXh4SWRmcEhzM1AvMGdYOUY4ZmJO?=
 =?utf-8?B?eUxYQ2pycU1ITzZodjNqSkNOeVgxQ1psaUxyd2Q3OXJ4TVhCL01VRmNpMEh4?=
 =?utf-8?B?MUdvYTlPeHAzdStBbDRNOFFJOExadUlHME5hS1VzRXNaaVY2MTRXRDVwZldO?=
 =?utf-8?B?TmNmSDNZb0dETzFUL1c0c3JhWEdMWDV1OCt5dGhCaTA0djdKTmJUYmpHRFNR?=
 =?utf-8?B?LzVVeVF0dkczWFpPakludWJZVFF6UXpoWURHb1RjSjNTV3NuWkluNE9pNXJF?=
 =?utf-8?B?RWV6RThtOTBTN0tLdzgxN001NWJ2T2pHUzY2T1d4ZFV5MjBXMWFNekwzZzJD?=
 =?utf-8?B?VUFKREZMVEZnUkxKVlpURm5jQ251a3pkYTNITzhzK2hHTTlUZkJUdnd5dkV4?=
 =?utf-8?B?cDdtM3Y3ckVMSmtISWU5Z2xBenNwQy9GNWE3OGRtbkcyTk11M0lnWXZnTHM1?=
 =?utf-8?B?NWlDOWFQSDZubG45cmRFdE4vNHM5M2FubmxWL2hKOTJjZkl2eElMNGM3WUN5?=
 =?utf-8?B?ZzJrNFExNHdhZHF4dFBoVTdBdER0S1BKbXRFaS9NdUdjdmo5cmhxeUxZUGZ1?=
 =?utf-8?B?QUdtS0E0ZHpOVi9Kbi8zcDh2WTNpMGRNdk83dU9MbW1BUWFpZ3RFcG1xQVFh?=
 =?utf-8?B?N2VtMlJObkJaMFA3UGgxd2xVT2xONk1IY0o4TGhwd0w4K3pWeWcyTEppTXZp?=
 =?utf-8?B?citFWVVSaVNMZTdjWFg4d3pQbWlVaHQrV0UxM3hlUTUyTkl1Q3RMbTBqZnI1?=
 =?utf-8?B?cVl1dUdzRTFlNmtEK0RENWV2U2RiNHRzSDFwWjc1cmFBc2orNUhoYTZqNDBn?=
 =?utf-8?B?N3lqWWhvRFN5ZTlqVWp5dmwrSWdvRW1remdBTE5qcGxvWjFnZlFKcEpmRU00?=
 =?utf-8?B?MEhQRjFGd2JKaHFDd1ZiMGorcFJQa1AxZ3E0YVltb3pyNGxSeGgyRHlEaDlh?=
 =?utf-8?B?TzdKRG5GZ21JTTlCZURscE5qcFlrUHFHeUxVUGhqSlQ2SkZodmJPcG9nQzNa?=
 =?utf-8?B?cnpJSndBQytCRElPNmFORmZHc2orQzhsUXVMNHBEVXhYaTdJUXY0ZllyUTVH?=
 =?utf-8?B?ZnBuRERUYmN1Wi9NdUkxYXNCZWFEWUllSng3MWhSNUJvQUNVSGt4b3FNamZ1?=
 =?utf-8?B?bWZiTGl3dENzZXNrQ1M4clY0emVob1BvRi94bkRwUlBjUGRaV1U1SGl3VjRo?=
 =?utf-8?B?U0YvRWJmTndmd0RRQ3NEZW5xamY5UjZialErQlBKUkFVVDhQQ3hKakVxemlh?=
 =?utf-8?Q?5HYRsevX4IEaIBB3tO9x2s1WhL/i0PIf/1AB68B2P6rJp?=
X-MS-Exchange-AntiSpam-MessageData-1: LRgbyGnLuaSerA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34d2485f-6e2e-4513-70ba-08df5c18aa86
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:35:12.1391 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8dXKqtuDKSk9Zb8098ARXm0hDItwYM0EuLcYxSEpbTz6SlZiMetAu22T0oWv620dwssbcmGmsVBT8tTJlQGadQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7247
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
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

