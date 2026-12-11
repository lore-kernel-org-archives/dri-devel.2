Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D7B606A68C
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YB1mItPl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9EFD410E705;
	Fri, 11 Dec 2026 06:10:40 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011035.outbound.protection.outlook.com [40.107.208.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9C7410E705
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:10:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XVVwIH42DEj9zoyggk3dFgYYoMdMUK/a+44jkV/9xb6wGZqA61U1W92o5WASPzI9b1NPnw2QnPRi4HefLz/gHfUnFzwmHZg5T7rSzt5S1QanElj3GNTYYBTDo2HGdVv7MU1ngDlgHmx15WYHnICnKlunouPFHe38Yoc+7uq5Py22KTuNaL/oDuiRFyQvBbqonk2jhQThYH2lbEjW9vHTZoir76SfHTIl/okvMuJYYvIFyXVF6ZG3hZPr4DT1Ax2H7oO6EccuUkeMri10O6Rf7fBjSJPGkerHktvV0qd8R3J4skp8xyiZXKfNk5tRSQAOeve/umm9ca1CL78z99086g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=idwClXZVaEe1CqC3fA+5zfyB7i8fWVCmHsoF+C3kZFA=;
 b=a01ojWjt00zJ1RHQRMeCWmXOFs8bdpiqQy2evURArUEb9AQ9/+mGkaOKJx0sFgOJh9HXku/GnIW/RTArv4yCnBZDNLB7D5aj1HzUx/p6QCJ8UzqxrJFPUjAHzY9GExS/Peolos5xCXUJu7S9lbrsEzYWFAXrTv3KQdj6BMs3RVDtRM1PmAr39PFUxNwXifc4YdZlU1G65kmu/bvUzNZeuGOCjkIhQZhJgdZ386i/sEJu39oKdSvzVs15AsYDlBt7WBbkhyeIfxKj5dESShlN2FZ4kINRYxoWEBe1FlN+OckqdN+kEhh1R0ev5tSfe7JdSsTZPVWEZT/bqFdptNejSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=idwClXZVaEe1CqC3fA+5zfyB7i8fWVCmHsoF+C3kZFA=;
 b=YB1mItPliKLIgVJeRmOlj6M95sT7hV6n3Ie7wjaPP9ho2tt9/HqjPWVGJ0NCwZ2NINZJJuEklWa9xED4L8uV46anXu5jEuMTD+KrB1o16hLZqh7yUq7gQ/hqsfFiqMxmGpgwDKXCY9bv2qf8UVXHanuz7UCG9VQoHZ/JxppwQhJi+B2W1ua06KvKoMyyTDpLo680OdHNuu3bEsV2uInqpDgiynzgeULP0JBa56ktMt/SE70tgCiKk4dq87P2rYKIhL6H56sl3z4icbIiuvwEwgOkiLz4C/LoLaLxFuJ3d23GXAAqXsamhnnj12YREfpv8z4aog1MaPndcWO7mYHRgw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by DS2PR12MB159464.namprd12.prod.outlook.com (2603:10b6:8:40d::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 06:10:21 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:10:20 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 11 Dec 2026 15:09:40 +0900
Subject: [PATCH v2 11/17] gpu: nova-core: gsp: drain the message queue
 while waiting for GSP suspend
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-r000-switch-v2-11-0b869dcbefec@nvidia.com>
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
In-Reply-To: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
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
X-ClientProxiedBy: TYCP301CA0044.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:380::6) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|DS2PR12MB159464:EE_
X-MS-Office365-Filtering-Correlation-Id: b267a1ea-4236-4bd9-4ae5-08df574d6f8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|7416014|10070799003|22082099003|18002099003|921020|10067099003|261021121427099003|261009223027099003|261021123027099003|261022075727099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|5023799004|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: Xbp/oE7Y5nIk32GnK6FZPOvnOyfy9HjIND5wzsa8oQftcwK0qVCioiRFkvIebjcHH0Bu3UdEQzaeUElPBn22pjm+fQ8ZwtEOJ7i+5GzZJmqt4pa8f3ey3UxcPXvTNdehpzxO6jzvwDWDwd5hcKCKlFtgBikXIv4zHXTGj+RVWsEduVfn7CdPa0IK+sQUyYkBjrpby5LWTKTS10hnDHAeKfjyNGxpd9ts7rLDqUPdEVjP8+zitxxsSBJUj0erGb8vRev0A/YWgQsJ1hDFPQtdWPC/Oo864qixJBH/wrWn3MOF0Yv12AGlt/3z0HAsC76EcGP9IbsfwkniyhqcGqGHoX7nr4VNFBwV4EMt643pF1Gc99lJm2vzlMBA4GPqxu2EVYNZQEKRv83MGsixf6gJ1o2ChTgRYPqs9OZO1Tys6E30NshylinhJZ3a2SmtRTnOonoPJDCaOlwighZ0IXfG9laYTHnUcnyzu5tEanCx3h8Cdui55cuDbhmvhgqCqCrvOYuwIKReBTuYMXpPE3T3LmepiQHTRRegP01ZhWzUYLvcT8wp/6KJpZEhqFLYlSsnRosjVKZt7LLIWzCyEKuZTtbrU9Cuu4dVbwI202Bm14cpuHNVOIsv+YSgiQe2shChLXP/Y6FUKB5rYc9sPOSm4hsolxWWGvqqBr4sX3Vzldpwlb6WzHdMX5IIlyhbEJCsGhLbFxL/04yJ7JP/F3thfw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(10070799003)(22082099003)(18002099003)(921020)(10067099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(5023799004)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bmZVM0Z0ZlZFcXVaVndKdkFkbkxZSnZRSkxPRlBBREpvSlBjK1pxVm5SWkFT?=
 =?utf-8?B?Z28vRDZpM3VERU1zSXFDMTVNa0hlSzRua3drUk1TZFlZNDhCVzJmeGloaWsw?=
 =?utf-8?B?cGFVME5jNVpwVkQ2TXcwUjVNL0R1OGtjZHk5SWMwNjFWZzJLTDQ5c1VvZDNB?=
 =?utf-8?B?SERGV1NQTHRNSGdQbmdSOGwzeEx0MVg4eUxWdUhWVkt0UGtmeEwrZXBSVzRy?=
 =?utf-8?B?aGRoSTJrT3FFN1BHa1R6QVBqVU5TNDZzcGN0NnVLZkR4aVo4UGVYTW42eFZt?=
 =?utf-8?B?bDQ0N050dFc5WEozQTd5Q2J2M0JmRWRaa3NvSlA0M1FPcjVXY3hJOFppVGl2?=
 =?utf-8?B?eEgwZTA0VlJ5RzFOWUlxTGdYRnplQU1FcE5MR2I5Z2J0NUZOdXZRVUhKbFZR?=
 =?utf-8?B?OFp6QTBUdS9jbjBjS0VBbk9rUVNRajZITW5VWDI5Q24xZzBiNWdlaWQ3WWsy?=
 =?utf-8?B?R1NPakFzV0s2U0xxYnplYXFvdll3eW1VS3ZLMFJwRlUwTFk5VzRZRll2L1dl?=
 =?utf-8?B?NitXSlRUUmFJYUkxSmZWR2pkMzVKcm5uRUZoMnhVUTFQbU85aVIzYXJHdmxD?=
 =?utf-8?B?VGI3UWowajMwWDNURkxqWjc1TGZRR1ZJK3cwZm9PaWdoZDJjeGVVVFVIYi8v?=
 =?utf-8?B?aUhwVFMxa2R1V3BFMVhuM29Lam15Q0VFbURYVG1TeWRJUGR6NWdWZlJBYTRY?=
 =?utf-8?B?SVM0MS9PNmxCUGlueENFU0hLZ005NGwzZ1JhV24vQ3BmRURheFU0bnBRY29G?=
 =?utf-8?B?eGdwTmdENkRwN0Rpdko3Rkh6WVBYejlpbVRiRDhQZHZ3aEdFU0dpRzVCUkpJ?=
 =?utf-8?B?eVkvM0RzNHl1ZFExT3pDb21uais3SU1WUmhwc0dmSkxsQ3ByS1BDV3FOdGdV?=
 =?utf-8?B?dnVMQXhRRHpvYzZtMUt3RE5RVDl2MVVUanVRSFZWWnZKMlZmS0ZPTUR4czBL?=
 =?utf-8?B?dG5qUm85blVxcTk0blQ1WWlkRVdSaEdEYXFYSDNsWkxhRFQrVFdmckhrU3pj?=
 =?utf-8?B?MUFkQWlHS2RzMGt3VXozNG5DbmRQdzBLN3JKOWx6cXN6ZUZsWVFKRTdpS3V5?=
 =?utf-8?B?SWdlM2VwTkllcS9mcUI2cU8rcEZ1V2ZMYlM3Z1JtT3RFRWs5NE1RRmJKL3Vs?=
 =?utf-8?B?a25tZEppcUVycHRoajA1N0hvSm9WekFjeWFEaWptTGRtRCtBbnpFVitaSUU5?=
 =?utf-8?B?R3NrbDRqOWUxRHhrR1ovRThaZkxFaU5iRzhpSWFXTDh4czkwMmcyOEkxUWpE?=
 =?utf-8?B?aUtBTWFldDJaRDExQzFlQTFKQVNFMWhybjl0UExtV0FVOGR6R0pIUFRWbEZJ?=
 =?utf-8?B?ZWNKYnVzdGM4VHFvdEpUMEdxcEM4aXBzUER0cU5zU3RRY3BNVnNValRtTXZI?=
 =?utf-8?B?Ui9DYTlIVS9uNDJyV281aHU3Z0NiVE1OS25MamRqeU5NbGFYbzRjNTdCTjZ5?=
 =?utf-8?B?bEJ1TGh2T1pKeVFTQm5wK2gyUjRZVWJOOUlnYWVrdnF3dEZLUlNmNStmUERR?=
 =?utf-8?B?SldHdjh1VCtYZG9EYkhRRDExaFpqM0YrZXJxcWFZSTQwQ3Z6UmJvY0lrdERa?=
 =?utf-8?B?RVNMaS9PSVhoQ3VQSDkzZ283NXdFMkFVaFp0ckRPV1NFNjcxZUJ5UlZuOFZt?=
 =?utf-8?B?VVVlYTQ3ellxaXBsYXBXaDhDaC9OMEI5NUNIM05nbDkzb3dhQmVSQkUveito?=
 =?utf-8?B?WmpQKzNFRkdJbTF4OVhkOW01bmZHRXdPMlNEenRSc0tkUmNOMkxRRlEzN1ZQ?=
 =?utf-8?B?OElXd3liYzZQMGFiY0NReUdONUNGK2cwNFhjUnFuQVpOV001MDNzUGdscTNJ?=
 =?utf-8?B?by9jbFBLNGFwZ3BkM0MzWkhZdlhHWGZlWlU3a2Jpa3VBckRqUVpOa05sRTdR?=
 =?utf-8?B?UDJyV3hYMUp6enVrTmczWVBwK3NrTlBMYytJZTg5eGpNeFNEUlNheU5ScW9S?=
 =?utf-8?B?dHFyRjhyK2tiWFdBWE5rKzBFd21WMFM2N1M0SVpDTHlKMW1WSUt1NU5obHdI?=
 =?utf-8?B?QjdxQ1NoSERNd0VRc2pNUURMU1NSSmJqcHBnZzh3c0xWcTl3YTliVmNqTjlj?=
 =?utf-8?B?KzFBTGpJTE5LcFRVOWR4aVJ5WUJIdUJjVFUwTTByeGJJd0JRRkIrcXQ5R3NR?=
 =?utf-8?B?ZDVReGJ3N0dsWW1jcVk3WlJDdlcyRVkrRzNCQ0M2Wmx2STFFMXdjM0dJWEJE?=
 =?utf-8?B?R1RGY0pZV3ZNTUVTUXkrQStMMk5Cd1A2dE9sU1JJaDJGaTBBTm9IRjlzWnZl?=
 =?utf-8?B?OEUvNVhNenR2KzUzbFVobm5XY0hMR3RGTHhCbGNxME9sOHljRUd5NFcxTFUv?=
 =?utf-8?B?eHB1c28yNTIydXRCQitSeTVlT1F0Sk9FeVB3VW0wd2hQVWhXMGtMNVRKUWFW?=
 =?utf-8?Q?CfOYPlwZmZVI2xmRMDQo3aAG2O2NmGk78TVXYURa1vTiG?=
X-MS-Exchange-AntiSpam-MessageData-1: NUSWjN/TbOx5+Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b267a1ea-4236-4bd9-4ae5-08df574d6f8d
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:10:20.8261 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nJCO/ttSgKdjf6vQy+DdyrKhJnfxETRdWsa+LnIkEera2mV5VxcHaT6hGPVIHG3I9wokguCIFTbDlfKqa3GBKA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB159464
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/gpu/nova-core/gsp/boot.rs | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/gsp/boot.rs
index 2904f1ac7459..e19733e49049 100644
--- a/drivers/gpu/nova-core/gsp/boot.rs
+++ b/drivers/gpu/nova-core/gsp/boot.rs
@@ -106,8 +106,27 @@ fn shutdown_gsp(
         // Command to shut the GSP down.
         cmdq.send_rpc_command(commands::rpc::UnloadingGuestDriver::new(mode))?;
 
-        // Wait until GSP signals it is suspended.
-        gsp_falcon.wait_for_processor_suspend()
+        // Remains `true` as long as `cmdq.drain()` succeeds.
+        let mut drain_ok = true;
+
+        // Wait until GSP signals it is suspended. GSP-RM posts messages while it suspends, and the
+        // GSP event interrupt is already freed, so this poll drains them.
+        read_poll_timeout(
+            || {
+                // Check `is_processor_suspended()` before draining to keep waiting for suspend even
+                // if draining fails on a malformed message.
+                let suspended = gsp_falcon.is_processor_suspended();
+                if drain_ok && cmdq.drain().is_err() {
+                    drain_ok = false;
+                }
+
+                Ok(suspended)
+            },
+            |suspended| *suspended,
+            Delta::from_millis(10),
+            Delta::from_secs(5),
+        )
+        .map(|_| ())
     }
 
     /// Attempts to unload the GSP firmware.

-- 
2.56.1

