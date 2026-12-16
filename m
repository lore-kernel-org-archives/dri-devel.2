Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE2F606A68B
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GuWuNCz2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BAD6110EDF2;
	Wed, 16 Dec 2026 02:29:31 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010063.outbound.protection.outlook.com [52.101.56.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3CF210EC83
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:29:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=THP++edAtivrPlbTNiMqBHT3Fsrv4KsIP/FWU+5huqdw9p0eN2Qc/OxVluT23AlDlzsnCXJT8BjwcTY8q4vY/SwUpbmuCaZnUGEfVxz8+carJ0uqLmMapgQPIcWw3ps+W/JFvTwoTk+/62J7UEg5AoSyYMfe0eXCw2g46towkNhhHgpmZpb8n78+rnopHcHkvOEVJVbAphVr61KabQrFKvDb0yg7OV1p5mA0jTxnJEYHje4wC9JfEwBzathzoXMqxk0UAiWzdhuzvOgoxLcfmyRp0myPjaQq5iwL8AXARkaJa719kP/NmeZZLo7NUUrX0DGndVy2V5dioNVESXraPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CfP9QQtGw2DcwCsQItIadeQLwWXBLf/0HUvd9IbTpvo=;
 b=JKMQtSM/1cN8H3O3Q5Ptu8muBm9S/4iapd3COHiZAdvIElswBb5RY9anI5bN37WK5gdoSFYXFWyacPWj1BlOG6AcIXy9uXQIRdpo4aP1LEKX1XO8UtnMi7ulPKNPAKF8BxCR7sRIDNUYF0RLigUkB7MHw0X8izRLCm//Eb+UCJhpgN0ORZpl/s9gHs43LHLf+tDvIFe4s3z076vx/YjcDDuKTjQdc5Cj1yayPIGdx7HeT4rA3ZPhzgioLXmiv/F6WF6RLzq9hWut+OnXBNeKs5nFlBq5yZL4RHezBCCCXij8PKCW7JTaNPZkVSP3mlrYLGtKuXpiioY50lAP8KuHbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CfP9QQtGw2DcwCsQItIadeQLwWXBLf/0HUvd9IbTpvo=;
 b=GuWuNCz21nq88EiwQZ7ilAGENo2HYrLNED9OHqWviep+X8r4XHgoQa8qN3A6zijSA5SK/5zzoZzj494nuB4jBBz6+mE2cWjaXQX5jXWA6eAqnHc4uFicZ8gvE9sgjV1jmpd/TbqD+tbMs9yWkEeaqSFhOcnm09EOVwncad0MJnzLws6XyujMpxvVJNfp2mwUg5sJpp5pfu+TPBkHxCxZfBcnuG9Cjkfo0BQQCSdOwa3nYJEXcDKoWMhClgtz55DM09nAS0lCVoevKKjvaCbn4sy2dl2ouzICot97m/Qyx6x00+O+NG1PAGiiwN/reZvpuaen71KKTVCc5M/7DCDyXg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8073.namprd12.prod.outlook.com (2603:10b6:610:126::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 02:29:01 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:29:01 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Wed, 16 Dec 2026 11:28:42 +0900
Subject: [PATCH v3 07/18] gpu: nova-core: gsp: re-export PowerStateLevel
 from gsp::commands
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-r000-switch-v3-7-613f7bf5ec08@nvidia.com>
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
X-ClientProxiedBy: TY4P301CA0062.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36a::13) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8073:EE_
X-MS-Office365-Filtering-Correlation-Id: a02b9807-a46e-4c0c-591a-08df5b1c58a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|366016|23010399003|376014|7416014|56012099006|11063799006|6133799003|3023799007|921020|18002099003|22082099003|261022075727099003|261009223027099003|261022105027099003|261026121527099003|261028144727099003|261021123027099003|261102130727099003|261021121427099003|261026140227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: uN1urz8UwZR+2fDxVOODf76UNfukIt/qU6GRoSmhSrg2Ed4BQ5royWZbbjgyYE6U3COH8X3whlrOv+pLKkPiAXsgHPS/KSo6hwcZobwTEhLAofaKJCEjVyG3Rw43IOGDKKX6F8lTmXQMY/gfDnqqk2H8D3HMY3wGwrFiM2a5ey1IpWMg3v6cRhfeyYD2J1ZkJrY2+MU5BKS5f54lwShSLsuTIBDddDY1XRZyXFLm5wJ1V0J0sY7cxlY2RvoKgEvMP4iKJ3G8dKFGUoqt7n/tTQa2iE5OU40bpMkBrAzKzBG/LAvPu3Ah3KjNAqV0cIHKwyWcB8NGbyCEF2SyRgusgRY/P3uW6R7xKRjb9LTOh5i76p2iZOcbP0kppx34IHfKgSwtnmqVT9i0Lso7gNIsztsMlDUn81j1Pv4HB4wGwv4uY3j3sxqzW3Gc8Nsh2KxAQWZTRxc7sWeMF8Bi80zKP5pd+n4bryQGb5ZoXy+CdwPBb/ya8EP4IST2BD0QBKPTHZoHMu1npFvKZQ3abTLMl2p0nAKHLwiC/6YlWvxnc4IIsIOw84IzhOsJWkfvVDILOM9dkQt8OelV4xQv60PQ8upUSh/AIfB7GvYEZHBQdqOMEcAEvSbN1VeINEn+WefZRqW8qDaYEfYVLTE56Nx+ZWpyocE+86RhGXZNpbGT3x8fQChQowmg00CLUXkGg6Yi5lAp6WnXdc54n92twT/weg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(366016)(23010399003)(376014)(7416014)(56012099006)(11063799006)(6133799003)(3023799007)(921020)(18002099003)(22082099003)(261022075727099003)(261009223027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021123027099003)(261102130727099003)(261021121427099003)(261026140227099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cDB2eG1zV2xaeVh3RXYrWnY1UjIrKzQva3VKcmxCNE5vUDB3SWVLVTcweTJL?=
 =?utf-8?B?WkZZd3REKzFYUVMwRFZZOEtoelV1anlLaEd3MVNYZTNqRUU1YitRQ1hpNSs0?=
 =?utf-8?B?NXBDb2FCMnNCSEdFQkU2bVRETys3OWUydk5DV3piY0MzVWZ1ZndSUjc2UE4x?=
 =?utf-8?B?OGk0ZkZyNys3MElvY2l5eTRrSlRRWnV3MnpkazFDYnNmclpsMzZIUnVFZ2Yv?=
 =?utf-8?B?RWN1aDNhNzdrTDdhUDZBM3Q3QkpXemk1dCtrQi9INU5CSm1Yd0x4R1o1WHd1?=
 =?utf-8?B?ZEZYbTRYY3luM1NCeTYvT3BmR3BmbWM0OC9aR0paTktjOStMVzEwVmVlTHRD?=
 =?utf-8?B?Mzkzd29BdDN1MGFMNFJFNXZOSC90amdoUWJtdTR1NHdocEZhZ2k4ZHlyY2RQ?=
 =?utf-8?B?dW5XeHpHTDN5K21uUUlObmNrckUyM1kzWEFpalR5U1JxSEd5aGIxeWMzYTRk?=
 =?utf-8?B?bWJZZVAzclM1bFZhNG94bHNQNGZyb0ZUTnBKN005d0IvNXVObWFxbkUyRldv?=
 =?utf-8?B?VXFnOGhGaFFJK0l0TklxbmI1bVAzZmJ2WU83Z1EwK1hPQzdpSFRnUXN4QTFl?=
 =?utf-8?B?R0tibHdESStMZlFyVGRkY3hOaEJvbTBiRUdRTExQUXM5RW1DWDZWU0FDY29w?=
 =?utf-8?B?Z2ZNUEZiQk1QVVlMamVSOUdpUXRRWEFIWWNvQU1NQkRaNFp5bXpyQ2I5NTV5?=
 =?utf-8?B?MEhRUmtCNXFwQmJXMWo1a2haWFNpcGZvbHJzVlZ4Q00yTzdFMnRWMnNsMG56?=
 =?utf-8?B?RU9zN2NhV2lDTU5ZMmo2VmNuNXpycm9rMWxiQWl1Vnd3ZUdDNnd3SytuOC90?=
 =?utf-8?B?ekxmSEo4bVJPVEpEM21FcGE1UzlTaDBBd3A2RXdOR2VhRzdhOTRVd1gwNnFT?=
 =?utf-8?B?NytzMEg3ZlcwRlRuM0I0V3l3TnQyMWdRVzNKaitoUytwYitZUnlodkJOQ251?=
 =?utf-8?B?dWtvTGp5eVFJUEhCSUVEVWRyUThobFcvaDBIU3JueWJ3UW1JbEk5cE1tMU83?=
 =?utf-8?B?VVh1MlBhNnRSWTNkenl5YW1UNmZ6aFBWUTIwZThLaU50a3RuZThuUzJkVXpl?=
 =?utf-8?B?TWErN3h2dTlyblh5U3JVbmRaMVZIWG5BUFlFaWw4aU1XTUk4dFdZY1loUTFS?=
 =?utf-8?B?NGk1V0xqT0VhYkR4Vk1yQXhzeFBJMjF2enp0UW9YS0ZZWDRadFF4Nk5xMkMr?=
 =?utf-8?B?MlV3ZjJjaEV0a2tzdFF2c1J3dE1QdHEyMkFhU0pqNjFaUlUwZXNuUjh5Y1I4?=
 =?utf-8?B?Wld3aENRZjNJdFBQLytQV2QrNTA5MUFlRkdpcXRuUkZFL3RDQ3JKMlFrTmFl?=
 =?utf-8?B?VjJDMTdTcnRZSWNINWc3RmVEZU1jWWpmbnpybzArT1lsWml6MmxKZTk3QzEv?=
 =?utf-8?B?RmRZallCRlVESVRCWjhuVHJiUk52Y3MyNjhUUWExTkV2RjdHeWtid25EbEs0?=
 =?utf-8?B?YUVvbDdjMHM2Nlk3ZVF2MVlnd3MxaTVveVFQbGRNZE1YNGExVm5lbktGV2JB?=
 =?utf-8?B?aGQ5eVFjbEljakUyUU1lakplcTcvcW5VZ2x2cjJMbSsyZDlLZmcvT3BIVEx0?=
 =?utf-8?B?cnZseG54UDJsUjliSUsvaGN5WmpQU2l0ZTAxdlBuY2VVN2lLWTFtZW5yWlp3?=
 =?utf-8?B?NGlUMTVXcDcvRDNvSzVOenp1U3N1d3NScVgvRkxIbnJrNnR1SThLK2UxY3Vh?=
 =?utf-8?B?enpUMFExeSthcXRId2JXVVlFVXA1SmZpbDdqZFZudWJhVk9kb3E0dXdaOXZK?=
 =?utf-8?B?N012SEV6aHNkbzc2RURySm1WTjZkRkYrSHBwbmdOQzZIS1IwV0hxV3dtbnhE?=
 =?utf-8?B?NTN1ZFNaN2ZPam9XaUI1WVRqNkJmNWk2Q0NBbVBCS21lSkhLcHExd0NiZ2Za?=
 =?utf-8?B?eWh6cnVRTGtwLy9hcFhuUS9Jcy9wYjlCUmRWSXhwbWVRYk9zVk42ck9idkcy?=
 =?utf-8?B?ZVNjSXdXNmc3YTN5QU5uWVp5dTdTdzNFbVdtQVdBVm42RGRISU9abjlUT2pU?=
 =?utf-8?B?bUk4L0Mzc1BNa0FydTlLTDFlWktnUHZTZkRDclhaSW5Mcy9sSjdmcFNGM2x6?=
 =?utf-8?B?RlBJd2xVUTJOdjFGdDkwUW9naHlPWWFBajIzTVFZZGc2ZExvZGc4OEpWTmdI?=
 =?utf-8?B?MklNQzRXdE1kTDVEZjIrL1d1MlpSTll3U0NpdzNaWWF2Qi8zeXhwZDFxcyt5?=
 =?utf-8?B?MTl1YnhFU1MwY3VSTkM4NFFSZDN0cEs2SjBxK1RwV1FubC94cmt2Zm9WTi9G?=
 =?utf-8?B?aHJNVi9CZkZGbThLTHJ3VjBxWjhEWE1OZ2VLY3BUS05BeVlKOStiVk4vQW5U?=
 =?utf-8?B?R1ozYVlTUm1pU3dqVVQ4bDEzN292WGc3SWhyeUwzV0RValhJaU5QN3N4ZHda?=
 =?utf-8?Q?5ODpV8TDh7oNMvZRbNX0zigvSqnTo2WAgZtb4XF9DHt9+?=
X-MS-Exchange-AntiSpam-MessageData-1: TnVxVASNQPnAtA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a02b9807-a46e-4c0c-591a-08df5b1c58a8
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:29:01.6195 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5i9iJXYeldz9X2cp5s4dwhUV3RtBlmJkciLjuizwuaAWW7njpB8r5AUhSCUB6juTSjP7g9gBTHIEF/SkZgrUjA==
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

PowerStateLevel is currently re-exported from gsp::commands::rpc, while
the upcoming GSP_SUSPEND GMC command will take it as well.

Re-export PowerStateLevel from gsp::commands alongside GspStaticInfo so
both command protocols and their callers can share it.

No functional change.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/boot.rs         | 15 +++++++--------
 drivers/gpu/nova-core/gsp/commands.rs     |  2 ++
 drivers/gpu/nova-core/gsp/commands/rpc.rs |  7 ++++---
 3 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/gsp/boot.rs
index 09ad11ac74cb..2904f1ac7459 100644
--- a/drivers/gpu/nova-core/gsp/boot.rs
+++ b/drivers/gpu/nova-core/gsp/boot.rs
@@ -16,7 +16,10 @@
     firmware::gsp::GspFirmware,
     gsp::{
         cmdq::Cmdq,
-        commands, //
+        commands::{
+            self,
+            PowerStateLevel, //
+        },
     },
 };
 
@@ -98,7 +101,7 @@ pub(crate) fn boot(
     fn shutdown_gsp(
         cmdq: &Cmdq<'_>,
         gsp_falcon: &Falcon<'_, Gsp>,
-        mode: commands::rpc::PowerStateLevel,
+        mode: PowerStateLevel,
     ) -> Result {
         // Command to shut the GSP down.
         cmdq.send_rpc_command(commands::rpc::UnloadingGuestDriver::new(mode))?;
@@ -118,12 +121,8 @@ pub(crate) fn unload(
         let dev = ctx.dev();
 
         // Shut down the GSP. Keep going even in case of error.
-        let mut res = Self::shutdown_gsp(
-            &self.cmdq,
-            ctx.gsp_falcon,
-            commands::rpc::PowerStateLevel::Level0,
-        )
-        .inspect_err(|e| dev_err!(dev, "GSP shutdown failed: {:?}\n", e));
+        let mut res = Self::shutdown_gsp(&self.cmdq, ctx.gsp_falcon, PowerStateLevel::Level0)
+            .inspect_err(|e| dev_err!(dev, "GSP shutdown failed: {:?}\n", e));
 
         // Run the unload bundle to reset the GSP so it can be booted again.
         if let Some(unload_bundle) = unload_bundle {
diff --git a/drivers/gpu/nova-core/gsp/commands.rs b/drivers/gpu/nova-core/gsp/commands.rs
index b48cf30978cf..4ffcb4133e02 100644
--- a/drivers/gpu/nova-core/gsp/commands.rs
+++ b/drivers/gpu/nova-core/gsp/commands.rs
@@ -14,6 +14,8 @@
 
 use kernel::prelude::*;
 
+pub(crate) use crate::gsp::fw::commands::PowerStateLevel;
+
 /// The static GPU configuration, which GSP-RM reports in reply to
 /// [`GetGspStaticInfo`](rpc::GetGspStaticInfo).
 pub struct GspStaticInfo {
diff --git a/drivers/gpu/nova-core/gsp/commands/rpc.rs b/drivers/gpu/nova-core/gsp/commands/rpc.rs
index ab6d1114cead..084214d69f1f 100644
--- a/drivers/gpu/nova-core/gsp/commands/rpc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/rpc.rs
@@ -27,7 +27,10 @@
             Cmdq,
             NoReply, //
         },
-        commands::GspStaticInfo,
+        commands::{
+            GspStaticInfo,
+            PowerStateLevel, //
+        },
         fw::{
             self,
             MsgFunction, //
@@ -240,8 +243,6 @@ fn read(
     }
 }
 
-pub(crate) use fw::commands::PowerStateLevel;
-
 /// The `UnloadingGuestDriver` command, used to shut down the GSP.
 ///
 /// Only used within the `gsp` module.

-- 
2.56.1

