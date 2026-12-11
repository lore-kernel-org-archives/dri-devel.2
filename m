Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075CD606A692
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iS4qUbrv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 562F110E6D7;
	Fri, 11 Dec 2026 06:10:29 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010058.outbound.protection.outlook.com [52.101.46.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6641610E666
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:10:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rb3sB1fLrUKeKWLxInbzm6GeuYbj+1+iQ3ATNcDDIaR2oSECotnwO5auuA+sfqmUMh6ijhFZOfrKs0nR366FHWsvFXzMkdnle8JEkEyrkLXncvhheC1VLO8lfQMUH43HE3lIYtqMxeYdYxBxyowxmmv3TmKrE1/9aH4p9QLkCaTy9nk7Tw+JcLa8rGTf43RHTkA8ynizOIAXs78msPTgbtAvaHtQr1PgD0OjL0rl2l4NCLtrkEEn+kobAv2w8FKOnn9ObHnXVZDmpmpdct8FuAyLZ4VaopC6Ac855faypTW9xAsRn563ETnbMYRFE05b9Bxhokt1iQ/cb9g8KwUbNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CfP9QQtGw2DcwCsQItIadeQLwWXBLf/0HUvd9IbTpvo=;
 b=kPwR7rNx2VudCf0ZCcigQnaJN0lARAcVFHfx8C6vh50meGY3FI0dwyhcRROL8HXlifuU0GiNcyccLbYGH5ZIZslL19H8hGE2uT65Bg1+9mFQt/fYXfT9+LDbqLHvbGl16C19IJkIFjaFV5eW8DhjiFA6bJ8cW+R41cYnMKoJ9FN0ltGbfN4zOkbkB9tomRt5vC8XzhreXkwKjIwUYoRYDzyE2iaTaP8b+xiiFfR9Vn18ad+3GwRAvokicOjyd+ZqTO2O6TjUfYBV3kcD1Erbj1pKV28/B2xIaKWCEE5uF+Lu4GLxQsjOCQGW4ziTA6ST8PCtVN34kKRVpScL1JPswg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CfP9QQtGw2DcwCsQItIadeQLwWXBLf/0HUvd9IbTpvo=;
 b=iS4qUbrvV9rGfM2I/nxfIDKaRkouNjxgw01WNpd5qF+XzQU2d+esovRbsIfCe9JTqI1dUYWogU6FIoJV/V1ZdAtT8zIZno8ds8qNtfgz2cBCNx8RpHTzjVDtQlAMY9nGspVem44qJcP7APooISOA/CTZ0YJmaCJR17P2EQmB1xikd2lyyYJWLaSWye5LovnMY2Ex23FYiw7i31qL7iXgbxnTGHU2uz4SOQGaMvh50DHxcwplIF5zf23NMZ3yxparuFjWiOIxuAbDU3sOPdhWQcY7yZGCz8CgsNEzmUz6bpuQm9BJFVrGXX9jTbhHQYW7MYrYD5uHzKkwLjYi2ch1ug==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by MW3PR12MB4427.namprd12.prod.outlook.com (2603:10b6:303:52::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 06:10:02 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:10:02 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 11 Dec 2026 15:09:35 +0900
Subject: [PATCH v2 06/17] gpu: nova-core: gsp: re-export PowerStateLevel
 from gsp::commands
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-r000-switch-v2-6-0b869dcbefec@nvidia.com>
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
X-ClientProxiedBy: TYCP286CA0007.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:26c::12) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|MW3PR12MB4427:EE_
X-MS-Office365-Filtering-Correlation-Id: 3da8c15b-4b66-4b10-c08e-08df574d645e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|7416014|1800799024|10070799003|18002099003|22082099003|10067099003|261022075727099003|921020|56012099006|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261102130727099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 11DEyt9TWJLs0sz0XaiW5CSYhYRyKqxhCbiBC8VyhjakZhXNJ0zI46bQDkM0jUesI1d64aMqBRgNuBgDq9RKHWqDnGHfnxFCNB4SM/B4X6SoSA/XxrimiPIa/sVMMiclzfQALRbGPyGqHXwbWFEthwzYumEaBuxuxyOz0xO7OTViV33Q+ZTAYQgi/cXfyzFJ03O4Sn/LEi15Nh12ZdoptCyqeJwZ5IQR3ahstpJSHshx652/RtJjJPLe0hyi8VBfzmvlQ/DQRH2B2ZsFA54WToJTdfk0oJoQf++SdIWAjWg3wP3dgSnRKQpXmOcMvvxXPWrq2Ep3tWoN5MH2U0LMR3w8/214a2FUreTMWeXAzNWXMrc6lg+aZf7nxTB/hv6PCGJTTPb1pFC0v1yeLeWpNYsiI5ZMHQRN8R8rKu594nkPOPMgmprBY6Zk7Q/4IJxzL4nCHa5/OEJq5aEprrBZx3/Q+mCWvcbC003XIT0XPQI8hUQqCMZCfVp73ROzBLESZ6LCgwhir33lM1cMdKyZWzEYWQxnrGuw0jOxoIqv6HNtGEPFAq/cgJJddzK2Nf2N1413GIMg/nqAy9DkAytweJHRG05ZHBeJCmRUqCz3eHWsztpOb6vDJTT8jnvkoR2SEp3lukK+slgni5JFEMaCmIxfL5coq2mLTQQH9YKDMuXpQX+QJXw/oeJp6XBD0TmVedcuv2LVSudSaxkIZ7v3DQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(10070799003)(18002099003)(22082099003)(10067099003)(261022075727099003)(921020)(56012099006)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102130727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a2krck9iNlU0R3FTdXMySnRUUkdJbnQyWFJOMWJBRDhwVFJrdzVMOWVYYVB3?=
 =?utf-8?B?RmV5STczVUJLTC9iYnZpSkRrczhLKzY2MVVMQXFtUWQzN1ZIWnEzNWwyR0xm?=
 =?utf-8?B?cGExam1xK0NjMmpQcFJkVlZzUU9Wc3k4anA5S0FxZ1QzQ0ZrSlZhSzBkSnBB?=
 =?utf-8?B?aXcvaG4xT2dwVDNyMzhDZXJTVnl3TmNTR3FNejZjcjY2cHhPRStxc1RnQzhy?=
 =?utf-8?B?YXpUSE1kSVpjNmFKeTZ1VmUyd2xPcVlCV2FxM1M5LzZlVEJvdzlKd2plaUkw?=
 =?utf-8?B?KzU2b0psYSszZTIvdXprSG1EUkFRNEdUYlJVV3VqSWwrUy8wUXFhSVlKc1hr?=
 =?utf-8?B?Vkt1Y0JyUlJ3WDlOUVZpZ2NPMXR0ZzZNTWZ2cktkUjlBcXJySi9WLytPR1pl?=
 =?utf-8?B?dWNFc0s2Y0V0YTd2QWxadDVrNmRyNDNSVitFUDA2RzlhazdIY1Nqd0VTblA5?=
 =?utf-8?B?QnN5c1lndjZtdTZ6dGVjS3RCdDFobWxscGFiWjVLSVBSOE8vclNIdHBWWWIz?=
 =?utf-8?B?MUJYZkl2U24yQmtJUEsxQTlIRFVoVTVWazM1MUN6Z2RESXV0YjBoM0RQUXNr?=
 =?utf-8?B?ajc0RThsNDNrc21ObzBUN2grcDEwMWt1OHRlVlBWNzh2QnhRVDRFTGVCZUxY?=
 =?utf-8?B?QWcvNGFsRDlqNEw3Y0JZR3ExWnNlNm1NRmNJYVJDSFhKUU5mQ3RKWkhZakxp?=
 =?utf-8?B?ai9GUkNmdSt2R0dyVktudzJBNjdnOEV2M2NxRFVzZ2dMYlhNK0YzV0JxZG5V?=
 =?utf-8?B?a05LVjdxUEN6emh1MFFoVjBhN3JTTXJnN1RzT1RnNGt5WWJWWXc2QS9seUFG?=
 =?utf-8?B?R3p3dk5KVXNtV2RIQUVSUFB2eU5Tc0tUUFhhaHRWbm1kc1BTV3B1WFVaWm0x?=
 =?utf-8?B?czNTbjV1MTNsWDFkTlQxQ0VINndIS2w3d00xbnpNZmJFNHkvT1hPQ1J3SUFz?=
 =?utf-8?B?THdqazhJUml0TVZYYTJzK3o1WDMya3Vjc2MvYnpXUFF2cmFoejU2cncrVHhk?=
 =?utf-8?B?d0RIZVUvKzdneDFET2RTYTl5ZDhuWUxpeVhsaXZSeUFHTmt3eTVWUnlmRnBL?=
 =?utf-8?B?Wktad0hjSTVhditabDA1MEVpckNaU2RjM205QXBvZDY2bWJSZEpwZnN2ajhP?=
 =?utf-8?B?TkU3SlVCNnpWSElLYkUxa1YveUlJUmRsbXJ0OUdISFE3VTUvdEU5OUdlWStI?=
 =?utf-8?B?VjczT3NYVVduY0VDcG5IYWFvUlc1a2RBQlJDcnkvQXhrOFJmWEc1WWVQNml1?=
 =?utf-8?B?Wllya29lWDJEQXVyeTgyamREb2xCcE91SHF5UjRmRi9aRTE2TlFyQUVuWDVP?=
 =?utf-8?B?WHRaRmg4N1MyL1orL1h2Mkg3RnZiTFhqempYM2t1VVM1dFArZ3NWMnBSblNZ?=
 =?utf-8?B?dUhHYk51TE5FTmdVVWhSUHFJcnFrWFpLTFhqdW1BNWlRVVBERi9MK2RlOUNr?=
 =?utf-8?B?SmphWEhPbnJvbWJidkRHVU5aUzQyRmtLN1dFMGJDOWc3aTV1NHk4eWx3Z3ZE?=
 =?utf-8?B?ZnNLL3BwZUpLZE8zckg2eThvbHBnQnRYMkNoUFFLV2VyRzVTbEdMM1djYTNV?=
 =?utf-8?B?bU9oMmE4S3dySVc4Q0NGVzVoUENrQ01ISmtOTXVmdVYzMFBpTFArVXNnWFYr?=
 =?utf-8?B?STE1TkFJeHBtZk1tTU50Y0RMWlhCNFJPYjNuL0t5Nkh4eGFBeW1WRFBlbXdB?=
 =?utf-8?B?T1ViRkhMTVloWFpmWXpXTmZHV2thTDNSNDRPeWc3bVA1ZG1qazR1eG4veG9D?=
 =?utf-8?B?RGRlU3BtKzZ6ankwcUl2QW5SbGxQbUdKYnZUNFR6OHlLQ2xBMU5CNkdpQUlW?=
 =?utf-8?B?MDZOQndWeGNiMWxNNnhNalVoemhJU1d1VmxlVk1VVXRLMVd2QjJGUEExQmxo?=
 =?utf-8?B?Y0pPUzVRNmp0MWYybmJ4S3JVQ3ZnT0tWS3o1NnlidGFDQTc5Z2hYbmVTZW9R?=
 =?utf-8?B?dkY0L3BwSjFsRTlBSVBtNTJDSG5wQ0tZV29qOEcrczNYRW9OY0RPekRzRTRl?=
 =?utf-8?B?YjlhcGNrUEZaTFlCL01vWXRhL2ZnQlJaMUo1WnFjTzQ5TndCSjhTZVR6K0xM?=
 =?utf-8?B?bTMxTytGMjE5bk5nTVNaWUtlZ05MQU5JL0hEcktDSmdyOGhZbjU2RWFRallY?=
 =?utf-8?B?VWRrUEtoZ3poU3hac05mTUh1aFJmZ1BrMlBWdDh4ZzhzT3p0cHBOZUQ2cVlI?=
 =?utf-8?B?b1U3Z1VoQ3JCNGhpNE5TNXVRVVh3cVJGTm9qd2EyaEhMQWlNTlZDZDR3bElo?=
 =?utf-8?B?dkpQZFI0dm5DYTdCZUpLT0JiS2wwQnNFT3NjT3hWS0hyZGYxN3NzU3kvK0l1?=
 =?utf-8?B?MFJtb00xVDBrZnY5UWxTOXNCa1BHdENBZytSYXFiUXgzUE9BZHc4QUZ4L3Mx?=
 =?utf-8?Q?yr6f+gF0gpbtPsC8AGTfNHVVA6lAEmumXEONoB0RdnxVp?=
X-MS-Exchange-AntiSpam-MessageData-1: XQJ03HGBSDTq6Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3da8c15b-4b66-4b10-c08e-08df574d645e
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:10:01.9840 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6hmW2AOn11BLcDPc0o85W77J/l6kNqBYT9n0mcztoA6yY7x/RF2Yyn/oYvQMZ+jqM9bO6/oxK3bfeKrgvdIMHw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4427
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

