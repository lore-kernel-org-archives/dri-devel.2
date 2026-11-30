Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3AC606A6A2
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KlV5DwHx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17FE310EDFF;
	Mon, 30 Nov 2026 09:29:35 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012043.outbound.protection.outlook.com [40.107.209.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5DA1510EC99
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:29:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tDBuPq1/Qmy383HwPnNboQ5CO12nQN+UkvXzsgN3LBF+NJnQNg9KrlXISjHj6OhIfNg/Tx6PuhJu4vwfKyU9Bcrcl63TNRqpgsDGpne8jYa/R89DrfA1hl3JqHIR14PHYRUovTH9e3Y5bN5MT56to4eeLgzfwILfgFfV8ThzpQpNCZ5lBebSnNFJoSH6ZdEWJ991r9cIquxPft7hzPepJeazUI7Jkg64tOkP3NAWmmWe2VsJ8OFViceedNC0u/uG2APSs1FaK3MCo6hXNqnF+5eQqiGiFP5smiTOYJSnBbI9ggvjvFk2ju1hIVJmK8jsp1zCrlBGKThrbj7cDIgbcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PWMvsPZ73d4vN8a/aEKpVJRpZ1sLM/K1nWzN0H+sZYw=;
 b=eH+oqSDp/KcvDDVGpqVp7nnOYRz+ZIAz5qGefyIcC0S9YrAIHhz5drpNcOq5DyKOYfHByhjJ3GhyFU+btsUsz2VeoHBKz9B3nzkvt0k4JVPzL7SJP46PhJlli+pKNZMCkd5b3uFtfboXQQ4lZJRaObVeWwje62S6wKeMakjcUizVNDZa1JHfmASF694SG2NvAH/ZBI+ag3x0nCaN8om64QZWFnwlQSAB/kU0briaay8+U9XLj5UaAV3JmmVj4M81ShbaqTYtj65BpCCbZ6jpe6rz7WL74sJsyJ6NEkpmG2wEmqhUpHfyB8N3zQoCGgmfpbG66j7W619GhhLPV6SogA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PWMvsPZ73d4vN8a/aEKpVJRpZ1sLM/K1nWzN0H+sZYw=;
 b=KlV5DwHx6Di1NrtC4i8IKwg80jYsZqBL3xBEOd4hilN4kLgjmMV7EQcccto2iVU7DJ3a1QX4J1+Tt87vjI6vx1X2iIsP4t8niIvkG1WVGxrgaF3lvqe06uZhRHaFVdnLeJ/VWkbbFRM2f9h9lPhPE0lDBT3QiRu5hVg3/4z+SyBOS4zG3fDWZ3EbXaYt6mJ+FFec/Qtdktrfd21idVCD/JqstObeB8Najp8PPLpX6QvKLdTspQP3gwoRaEFrcgWAJqF4D4KGrLQ1M3m04q7zmA6nmM8U2QI/0h1OXSTT5XkCs+ID1eG9+fa4m26N904JwMrnLtPBzTfAsAGgxCQxJg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 PH0PR12MB999113.namprd12.prod.outlook.com (2603:10b6:510:38f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:29:11 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:29:11 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Mon, 30 Nov 2026 18:28:32 +0900
Subject: [PATCH 08/14] gpu: nova-core: falcon: factor out the wait for the
 GSP suspend
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-falcon-v1-8-cb94f87b5674@nvidia.com>
References: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
In-Reply-To: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Zhi Wang <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TY4P301CA0028.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:2b1::10) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|PH0PR12MB999113:EE_
X-MS-Office365-Filtering-Correlation-Id: 699cf5a7-49d7-41fd-6699-08df4ec4642c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: naQd732/wuN27gkwm+hescL3hhsJzZEANBAwVRleM0wrYPrwE8GqRrZpSH4R8InMBxl/2bxdptBhiYUzFIrHEhCMYfTEX3wLhKiUWKSD1lskKkxbTK+hM8VAm9Eohiw5dhDMLZ4/sbbUPXZ+kz7ozkqmH3PFS2rQJ/2tLY5DTr/p/aKwtlg6LjBF67yNKkw71xbDjSrPy5P35ZAvGEDSOshUWPj9EY2/JFxOGi0xVEG7wKcEPhjxwcJObZm9sPqt3NENPWhX7gzBe4jd0Qygq3lxycgcqjDUnXu8OWS9o6zQ4ThJPgKCqg/YC4jnivdreJvAtb/e+8/ZoC+048tJJUaMUq1lWi/+RvK5ojtxf+GubWW0P1ggQhrS0jN1V222dZs/C0PfbjIwea+XQOf/3w/CK7AeMrZ9K3pZNgdeWxkb7tjqhOMv2yausLDnkGfdddNk+zmYBXcU4jaTv3QE7gXQnmgErbaU+zuGJ6vFsdc63wMrv5uwNnvIk9xqBXy2Tfxr+6BKpCVpF1UJruDCPIJUNLZAyPytYkeQWYjWPsbvJRWY6EOY6yDKSYvx2m0fMLPCt7d8wK6lLbpn5Qe6LoEi/QKX1GmiF/xFt4WSCKMFsBSeki90KAlLPqN2HkC35ybbe59L/xRgk6vl/QKPi1Z1EtVTnaqgKNQ5Oywz4nM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZC82bm83VDdDeWlFNjN3UkM5YkN4UG1FYU9ESWpoVklCWG52SUV2TzRaMnlv?=
 =?utf-8?B?ZWZSVkQvY2R3a0VaL0hnTXhxcHBkMXYxNmJhWkZIRmtGNDRITGZ6eFovbkNR?=
 =?utf-8?B?WDJTSi9uK0I4bVNvMDJFcDFWRk9zVFhzak8veTB1VnNDangrdm52dGZUZDNX?=
 =?utf-8?B?UkozMm01ZFR2ZGRhUCtEdklpb2dnUkc0U0VxTVViUjBLUG9aTW9IYkFWcmsz?=
 =?utf-8?B?ZlFkeU9xUnFKdDNKZmVzRjEyd3BEVVdEbGRGTHBBN3B5ZFcxYVR4TFVvU3E0?=
 =?utf-8?B?cnY0dTBKK2FZSEwzMzlBK2ZCbjdNOFFWYnp5bitUNXhSYXdWNm13aXY3UzQ0?=
 =?utf-8?B?QlFKc1N2OWxscWZVUFBvbWNGeWVvSjZ0b2QzWWJ6WEc0cEw0QkloVkZLM2FM?=
 =?utf-8?B?TGtNTVkxenJKUzlMZk05WEdQV3dMQW5GditPVGJHNUhyZlJqYjVrR1Fxd1hY?=
 =?utf-8?B?WGNNYi9hUzZsSlc2QkVPNXFzZXVrQ2V6bTlnMlJMemQ5dEw0NHRDZWREMmlK?=
 =?utf-8?B?ZjZ1UDQrdVF5TDRNZzlKbzN6SDhhcldHUmQ1K2I2eVcraHZOQmdyT1Fya1lG?=
 =?utf-8?B?MlczcUNDYlVVZ3FVSmhYOUVjOG1JdFBDZm51WDh4M0d4azMyWER3VzE0a1hV?=
 =?utf-8?B?MFhEdkZwb1hBNlZUZ0crY1JTZG9ZdzNVTXRHYTIrRjNubG9DaHpYSFNDaEJI?=
 =?utf-8?B?MjljZzdveVZuL1hpdVVSQ1VueTI2U1llZEVmdmI3K1JSYjJtVlBDdWRSY2VU?=
 =?utf-8?B?UllQUUpBR0FyUy9lMGhncGRTMUV5cGZrMU9rNlRYNUZIN0FnNyszUys4OW51?=
 =?utf-8?B?UjFOeVFQd0JNcnJmcmpaQis5UUlpbkpCb0k4aElhcUk2TkdCL3UySHdLSTVp?=
 =?utf-8?B?VGJqc3A1dUpTTW4xQVRTUXBSLzJyZTI2WmF0bUx5Wm1iL2tBSjRQWVJUcW1k?=
 =?utf-8?B?TTNJSHBXbDNUMFd4bWhMTFZHcDVvU1FPVVoxQmtVNTIvODcrcDMzU3IwblVM?=
 =?utf-8?B?ZXdrbG1PMXBQUllzcjJwSHRjdkx6d2dERjhGR21vdlFNazk0WGhHNEVPZE1y?=
 =?utf-8?B?WDVFcGNIUE93cDJkTktkTkF6R1NYdUhGK2J3b2ttZFBpOVM2ZklKZE5wRGhM?=
 =?utf-8?B?QTNEN3JpeUhnVm1UcU5YazVqMGV2Vkx4T1V2a2xuTDJiZE9UQm5laVFuTm1N?=
 =?utf-8?B?OGxSS2JySXNJQ1ZPUXZqME1vUTQyYWhMVzBldHgyT0tRRG00KzYxVm9QZ1JX?=
 =?utf-8?B?cGwvUGI3ZHZDMUFwRVNLdWVxT3YxNDFZdkVDS292eEpSSkE0dXVJYjEyMUZh?=
 =?utf-8?B?UlV5clRkZUNlSGtpajFJVUo4OWFZQjI2YkI0VzZTV3NoV1pMMDNGaFVudTRx?=
 =?utf-8?B?ZC85ekRpMHgzb3RScXZrb2dNcEMrVHhUQWxpbWJIM3RpMFlJZjRLbkRsSzNK?=
 =?utf-8?B?RUJMU2JiZENEVk5NS3Z5VWhIMjJvRjdwUlpmb1lpR3hzM29pMkNsK1NGZ3Uz?=
 =?utf-8?B?eWdIaEovZytNSGIxTkszYXArUzRXVTFCSnBSYk9DeGl6MDBvaEYxcldrbWJs?=
 =?utf-8?B?VFo5NzZucHcvOCtVSjJYTk1ETmJpdUtFdENhVVQ1NmVMODVOSkdaYndPdElj?=
 =?utf-8?B?eU9KcUtQQXdKNWNXNVRMektNN2dHb3o5YTZjdHhMOFBaYmttNTA4WUV5d3Vl?=
 =?utf-8?B?S2JCK2kzK0N6VWxYbk0xSER4eVNUdzhqZ01ZWFc3QzFndjFkK1U1a2VOTVhM?=
 =?utf-8?B?Z1FUVHdYV0xrV2ZKY2hkU2hNbEx3Q0pDTTk4b1kvSXE1bmUrbjZaTEZEM3ZY?=
 =?utf-8?B?Zmpvb0Z6OGViTTk2Z1JWQ3gvczBGNHZBRjc1SGdNZnFjampyYXR6MzZ5bzNS?=
 =?utf-8?B?b3hPRG5tbndCK0RkVDE4ZHpjUHRPdWRwNFV0ZXNLTTlWSDI3Nm1Tc3JVQXFE?=
 =?utf-8?B?TGZGSVlBMUtJMm1SZmFYZnJNdnRSNUpvR0FiM016ekpDR1J6czBPTHZwUThW?=
 =?utf-8?B?dEpITnF0bitqVzVzQXkxMWZNN1hGMmNXWnZnWFpXWnJFcDB5aS9vTThKMmxi?=
 =?utf-8?B?K2NCUDUrRHA1cVhCajdsRUJUM0QyZko0QnNHK2c1QTR5VFFYb1ZzYnY3V0NT?=
 =?utf-8?B?amdLMXViSHJqaVlVZFlzVVpJbjRaTlBHSGtFZ0RUa01VR2N3M0lkNTM1dXJP?=
 =?utf-8?B?b0hhQ0dpNnphb2xTRmJQMTFLTmk5aXhCRGNDSGZJWlF2LzNjdkVYNUUwYVZ3?=
 =?utf-8?B?NUJkbWgwZGlHUHV6L2lIdXNlNUVNci9hT3I0ejl3UTFhaUN5cEVhaVRKcS9C?=
 =?utf-8?B?MXZvVEhvcnZqMkQ1aFd5d0prY1lPeWE3NzMvWTMwY1dWNTBoeVRYYjRGWGNi?=
 =?utf-8?Q?YklvV+ShMyjql7t0LnvuULvuqF79c1Wrd/ahs+4IACkBs?=
X-MS-Exchange-AntiSpam-MessageData-1: J6L6X94M7jBDpQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 699cf5a7-49d7-41fd-6699-08df4ec4642c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:29:11.3410 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uycTuCZsdAwkeAoH3UqMKKWRQ5E0nn1gYD0MQPzAnxtZJ4kWpRhvLsHUxTQqZJYgsfUA62ZdV8B3iNlApiZdLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB999113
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: John Hubbard <jhubbard@nvidia.com>

The r000 boot protocol requires the driver to wait for the GSP suspend
bit after each load-and-execute event, as the shutdown path already
does.

In order to make the wait available to the boot sequence, factor it out
of the shutdown path, into a method of the GSP falcon.

No functional changes.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/falcon/gsp.rs | 15 +++++++++++++++
 drivers/gpu/nova-core/gsp/boot.rs   |  8 +-------
 2 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/nova-core/falcon/gsp.rs b/drivers/gpu/nova-core/falcon/gsp.rs
index 54247691b53c..2ea28fa53db8 100644
--- a/drivers/gpu/nova-core/falcon/gsp.rs
+++ b/drivers/gpu/nova-core/falcon/gsp.rs
@@ -54,6 +54,21 @@ pub(crate) fn is_processor_suspended(&self) -> bool {
             .processor_suspended()
     }
 
+    /// Waits until GSP-RM has suspended the RISC-V core.
+    ///
+    /// # Errors
+    ///
+    /// - `ETIMEDOUT` if the core has not suspended within five seconds.
+    pub(crate) fn wait_for_processor_suspend(&self) -> Result {
+        read_poll_timeout(
+            || Ok(self.is_processor_suspended()),
+            |suspended| *suspended,
+            Delta::from_millis(10),
+            Delta::from_secs(5),
+        )
+        .map(|_| ())
+    }
+
     /// Clears the SWGEN0 latch in the GSP falcon.
     ///
     /// While the latch is set, no later message signals the tree, so a caller that consumed a
diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/gsp/boot.rs
index 9d5da5b165ac..2815fe8b306e 100644
--- a/drivers/gpu/nova-core/gsp/boot.rs
+++ b/drivers/gpu/nova-core/gsp/boot.rs
@@ -97,13 +97,7 @@ fn shutdown_gsp(
         cmdq.send_rpc_command(commands::rpc::UnloadingGuestDriver::new(mode))?;
 
         // Wait until GSP signals it is suspended.
-        read_poll_timeout(
-            || Ok(gsp_falcon.is_processor_suspended()),
-            |suspended| *suspended,
-            Delta::from_millis(10),
-            Delta::from_secs(5),
-        )
-        .map(|_| ())
+        gsp_falcon.wait_for_processor_suspend()
     }
 
     /// Attempts to unload the GSP firmware.

-- 
2.56.1

