Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB269606BB9B
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y/ccHL4K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BCC21127F3;
	Thu,  3 Dec 2026 12:10:03 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010045.outbound.protection.outlook.com [52.101.46.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90EB610E6E7
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:09:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j7uLSRDdNtYFNpuAxASOKRX2K4bz3WxZhzejcDmYIcaMx4LxlC2x0s/Xlbj4VuJS3k+sSO6TWCPm+V3GrjEqgwWKcsHrY3GlxcXDNZ63Yo+K6FRQg/DDNrUn0G4ZyxpS530kgkKBR48YROIigw1a2lOvCpkxITTiTu2jUV48KnUwyRTywf37nWMqFk1zAFcm8SK1Zdp0xf12hFGJR4gCJfTOP5WxqqNAaJWvT4h+Eg6iK+jkpK6n/BoAMJpC7TMaXL2o1mQ/DXsjrkmm1Xcard0B6ci57fa4s6y/CyOiGNFwybT5GbPNyeY5UoZdvYQExd+seHHPD2uSOTdTMWDI5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3NelNvV+dzOoOnoD6sUyYTNdA4bLKWYvkUOQ1NPux80=;
 b=l99ZRxu/PKuxZ0Ypfc1Z2/kk5pf4HgUoKbn6NmgsG5QeZmeJS3EvuxfIWCR4pY6IYOnU15G5PndDPleDRdiu9BkvENgkMUjrGLFajQMbGASQBSELsnlT3zlccZVV5qUW50NYEe4Pg++ZXHmjs91uQ7AIFXoGqzclO+AqK3T8OVRKJQNLmZSmz6cVZ5l1JDDUItng9EB8STltiX/hLR/6HKJlqNnhQv++3eM0g87d6cfD6U1tfNtcoYedNOsFjSRSC+6kyVQDTOTEIPSzzkRbGqN12l2z7O3TnrgtLDku9YfEaGI2886nyoXu78qzORsKZVYdvcp8gBbuV3nlrPvrwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3NelNvV+dzOoOnoD6sUyYTNdA4bLKWYvkUOQ1NPux80=;
 b=Y/ccHL4K56wcquZCbzVBsKJdqm7NeOQ9d+uOJMAAdWILGgrybHPJk0hEtKu/p19efdIqVg1kUXGLKhQMVxTW80W+lTf3bgRUVtomBbHGIXuBZ4SptbJtG2kBoP1p409aaKrL3p2YGvd+kGIMSpQGsqq/AMVp6jhFbHdIHOX0EyFfv1/EUimqEiInyciPpkU7pWmZZRS2KrdnkYZzr+55ROIbGqeJHzR0sGvbonYJd9SpEu//ySRuScn5x0QLiKdbn0oEM1o3dB25ayhPtiWsY6R7OQLTWkKbWXjszbugEXAchBJ7eg42QSDaTFundpF+O4U7cA1sDGDygF5p7zVOsA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by IA0PR12MB8984.namprd12.prod.outlook.com (2603:10b6:208:492::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Thu, 3 Dec
 2026 12:09:48 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 12:09:48 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 03 Dec 2026 21:09:21 +0900
Subject: [PATCH 04/15] gpu: nova-core: gsp: re-export PowerStateLevel from
 gsp::commands
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-b4-r000-switch-v1-4-b1463ec6dae2@nvidia.com>
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
In-Reply-To: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCPR01CA0152.jpnprd01.prod.outlook.com
 (2603:1096:400:2b1::6) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|IA0PR12MB8984:EE_
X-MS-Office365-Filtering-Correlation-Id: 6ba2fc6a-60b4-424e-ac0d-08df5136534e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|366016|376014|1800799024|7416014|11063799006|6133799003|261009223027099003|18002099003|22082099003|3023799007|921020|10067099003|56012099006|261026121527099003|261102130727099003|261102123227099003|261021123027099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: ATGcE2w0zcZI7P5ICaFjCmz09AshoP2Kd/80fy0RS59DYEZvFCglGRUVVOLdt7yRToEmBainMqGXSOQsqXkg9PYro0Lqc/xv53ClbWxXHit7xhQhfy/rb23y1jrCEP6T6i89eUSd91fGVcizSuQ6WMNK7D3CHmQCuMwsIAIxNeti69IqxEjUwF2tXaoDmFamtzXDfuThn9nucEBM5Q8Qi3n2DGE7/0zh4bFgD3WW0t4WIVWEmcYO3N4PO3AY5zTaX9cO1LgyT0GeF4miHZyIDwrWtschdnOTgC74P5BGxevxXUr3tizp1YESiuRMJXCCFQbJh1mbXWWMaDO5893fhT1CGtCnsk3nfLNdQ4L5dqpa43TKHUou9r31CKgmQA3yJsIUDqys2n62Je3h+8R/r7w0/eTLPpHLE4NYu6tfApoAge27c2rWVUOXM/F6dAFAb4zTtKqskfd5pLLj1oU2pUSlJ/gUALzQOSuh5M61FGFm7tw/1FqwLpm7VoNMYRUu3qhta4iKl1eD4uWvGJqzGHXznRgnH4MYhpqpZIGL4kQ/7W06YDPzEBdsIIIZZCBDM1Kfo7ecz6IXAI84D9eHf7HLvgvlElKgLyQJOgt1DcZS/XmAbe41vq5AsPelAxITlpQ8f5St8IcIogcm258h34Fj0SLXy/V+2Qo3RjuQm5yBlVeVYMbwKsYDIH8fSrMkH4iz/OAHtv6rN4Aabk2gdQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(366016)(376014)(1800799024)(7416014)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(921020)(10067099003)(56012099006)(261026121527099003)(261102130727099003)(261102123227099003)(261021123027099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TjdHVFQ3TDVMb29oemk1Y0RURVd1ZFJFWTNmbnV5SnpBYjdQUy9DSUlpSUNp?=
 =?utf-8?B?ZnhHTVRSUjM1UnBhT3JQeGxuM2tCblJ6TlNSdHhLWjVIQStVZkV4dG0vVERl?=
 =?utf-8?B?eWg2LzFwaktQQlV6VFROQXIzaGhhWW9Id1VIUEpXWnpUZVhNempMdXNqM3Ra?=
 =?utf-8?B?NDZ0bkxDdDJBZkRXZ25oMWp2bStCTDJjOHAwTGRmU3lXQll5bWtSRmtTQ1Fi?=
 =?utf-8?B?Ty9JVEl2Q1YzWmpIQ0M1dXp6M1pmWDV2bjRXRUNQbzB5dGMvYVVtOHdEQXpi?=
 =?utf-8?B?RDBpa3RLUVBScjl6aDZGRWc1UjdsQnN6c1lFZ1FXeUFPMDcyNTJTcmdheE1H?=
 =?utf-8?B?d1VDbm5Dbm9SZk5icXVCNnhhMWpzaDNNLzhYSWg5VW44Z3kxSlA3OVBPQkpZ?=
 =?utf-8?B?QzNnOUdIL0tLRGNPc3NlNWVScGdidzB0T0s5R1o5cFZjUTVKZWJuejVVODdX?=
 =?utf-8?B?eWpNbmNUVWFqR2g5N3NQTGdQbHppRTRBVHdqckl6ZDFScVNvUXRLWXpBRVU2?=
 =?utf-8?B?c0RtTlVrbml6cDB3b2M4MlZOMTJNQ05qL20raThGbjNkanF4L1kvelMxUVBo?=
 =?utf-8?B?MnRWSGVwcTFPWHg2M3ArS2l1RXA3ZUZ0TmRvamV0akhVKzA5Yk00aHJSV1Qr?=
 =?utf-8?B?U2p3ZDZQdHJNNUFNd0NlZzAybkc4cllsOU5tUGtZNzVYalVRMUFnc1JUWXA1?=
 =?utf-8?B?V1NOV1gxLzdKclE2TkxmNGFKNmNmUGxNaTlEcXFwZ1dDa2s2bkNOblJ4TjFw?=
 =?utf-8?B?aTg3V1Fpei8yQTFnbUx1U2xOK2k1UFR2Ry9YWnlOZURvOU12T0JvczJGcTNP?=
 =?utf-8?B?cktBZWJNMGN1V1Fxc3FzcDNLN3Z3UlJzUXlyWUJxemNGUThIdkV5TWpPMmJ5?=
 =?utf-8?B?N09pazhvdjFLM0lINXJLeXBrOFZhYnBLTEZWVTUrcjZMTWJsL00xN3JLK0xs?=
 =?utf-8?B?TzQwa3JSNVBnaUZWYzdHTVRJc3lpRHNKcmJnclFVd0RZM2ZXY2lkdVRQV3ph?=
 =?utf-8?B?NkJWR1hReStiY3UzOU9HdDNkczRCaTFhL2lCNGlja0Fzc2tpTzR0V045OHlV?=
 =?utf-8?B?bHRna1FoQ214TEQ3NkMvckFxelNBYmFWQVFTR3ZuTldnN2h0WFVXVTRoM3hC?=
 =?utf-8?B?dzFZcFdza3V6M2xVT2l5ZlQ1akpUUmVJM2dWbUZibVV5TlpvdEhVb1o3MXZI?=
 =?utf-8?B?V2hFZ0kydUVHUHpHVktoNkZVMmF3dlpjbUlLbTk2UUhjdXo5SGsvR3dqV050?=
 =?utf-8?B?TkZpRGloLytjK0k3UG8vVmVaaE9iYUFicFozMk5oMEQydVJGZCs5UkFJeS92?=
 =?utf-8?B?d3I0UFQ0Y2V3MW5rNjVmb0Fva2VaUG9IWStEK205QkptZ0g2STJZd2NmbTV0?=
 =?utf-8?B?SStMNnJOUkJpWTY2dFJTNUs5blc1Yk1UTDVGUmY0dzZKN1lQNCs0aC85N2NH?=
 =?utf-8?B?YnY3WTNjeFFYSlNzTjVta01BNmsyWnBoeU9tV2RlQ2MvTEQ2U1VKSEZ6MEZn?=
 =?utf-8?B?TFVrSWVNdU1vSlp5YUN3d1VJaTJIV0dNV21rMC9CL0hJODdUMWhGSEJKcURo?=
 =?utf-8?B?ZlRBMlVRQ2FGMVZsRGlSSFo0cjNScmN4SFloTjlrZE43TVU5UndYbDRHdXVE?=
 =?utf-8?B?UkpGMXNTTEFyMXp0N3oyZzVLVTFGZW1FbmMyN2ZCRW01SGpySmkzV25hZWUz?=
 =?utf-8?B?d3owY3ZnbGpDSnl5SnF6UnRRMlI3UTcxT1dJREtrMFcvNHFnS0V6a0pUQVJ3?=
 =?utf-8?B?USswaGdodnFUd0JXZStmRWJTRjRqUnZ5STRhN2VGbTExQjJ4RGF3bmI4WHo3?=
 =?utf-8?B?Y2wxVzdEcXJpUisvdVQra2crNG0wMmZ0ZjNXYW9RL0FVY1d1YXh5NGhvam54?=
 =?utf-8?B?eStucHE3NVhoN1FyZFVlUGFQaHJKOTM4QUV6enNjQmVVN2hBZnplclUvT1Ny?=
 =?utf-8?B?cWxsbnR0ZDZGaW9SaHFLQ3pGZ0Jma01wQ3lNSWNKdlM5Qy9DaXpLcTRPc25E?=
 =?utf-8?B?S245NFRzVWI4S2VQcHJUOWp2Rjc0YldmeG1tZkFsUFM2cjJXeVN4VlBRMFBQ?=
 =?utf-8?B?dmNtSGRYbGJJVGhoaklIT3E3UWtvdXpyRU1iUlQraUhzTjhoSm9iRzNBS1BG?=
 =?utf-8?B?ZGdlQ1g3cms1dldKaGl4WENOYkxoQVVGQWw3dUdPKzFrTU8wOXJtZ0dIUFJL?=
 =?utf-8?B?Nk1rakV5MnpvcnF6SmJUVW9vanJHOWVkRlBzc0NPRFY4WG8wZ2dtSEcwNnNS?=
 =?utf-8?B?TDFlazhaSEdCRFVWVklWdHdCOEV5d3J3MEJpU3BnSy9lcWtmdFRoWUxLdlU3?=
 =?utf-8?B?NlIzbXVPbkRBU2N4aVE5UHkrWkdQQnR2aVQyTjFhVVB4bGpuQmhNZzZIcDdV?=
 =?utf-8?Q?CObLXhxMCOZxf4nhMNun70Jb3B8/6GCrogH98/U3TwFNZ?=
X-MS-Exchange-AntiSpam-MessageData-1: Up3wlXFk48g5qw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ba2fc6a-60b4-424e-ac0d-08df5136534e
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:09:47.8952 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wwYBXw2LVRf0hkw99xzUlMdrmwNKXJUYMRQPt+MXTN0U1AqIqiMoGJ1u4cwNnK/EnRytsq6ZLeI1K4SVUlRifw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8984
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

PowerStateLevel is currently re-exported from gsp::commands::rpc, while
the upcoming GSP_SUSPEND GMC command will take it as well.

Re-export PowerStateLevel from gsp::commands alongside GspStaticInfo so
both command protocols and their callers can share it.

No functional change.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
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

