Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A23FF606A699
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=An+I2sT4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E02EA112DF8;
	Thu, 17 Dec 2026 08:35:29 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010071.outbound.protection.outlook.com [52.101.85.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAC6D112DF8
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:35:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uSstUXDZruQOUEgTVAV1qYjSXgfqVY8EapxikjsX6LvkIrb9kn6RpvyZiuShSEI/zwwLpZ94uLzyXpf9Kx3k6sAxPQwF6vfdWZQmYyPYcxArxk3p683R9TYvsPE5HDe/vZu8sKyilCEDYzGeDkb/tKGTJz6DtTpUZxx2MxzqqPTSwUOukAlEEB5LFWw7luOQbrqIpYjWTgVAg2JQgYVkX0YjDYI27CYykrj6nrDflk2Z9Q8Z7Q1/fM7JplkxgJXjlTvSOBr3KWvUXfiQndpg6A36tmQbG13pM9bYEDhhO86bug2JELnrcK0ygCTPp/LpgZgMUey1UlLUeN99IVvB/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CfP9QQtGw2DcwCsQItIadeQLwWXBLf/0HUvd9IbTpvo=;
 b=DrArhdzxkOaIWdlAKF3SCvtR/TO0+gntPcpyyUFEK3R5mkLUCMvV3nXqm0quUpLWEV2TNVqpuq1+VxUDlb4E5Vd358mLi8F5OlMue9he0L3zRc1b2ywrJq3j6v977DP52NX9vWJ40B+GjSlauVyafUKPAk3/exOZ3N561032RqIQG/teLElQPntXUkNg8MuGOyw2/8n75fP2IGDO+PaqxL94um2l0hVD4JzbK9pJwP3XzpcO7ozwFh6CmDhKJsyfzlRVPISeQvdR5RL/g72aQ9kpSILKo43Ua9AThYublabBfz6c/BrAMVE+oElFft6hlQ2OVwYzPPDdf/fx2CFwsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CfP9QQtGw2DcwCsQItIadeQLwWXBLf/0HUvd9IbTpvo=;
 b=An+I2sT4MMqZbZ2riLYIYqon+2nKS1pgZgU8wCzacQjTyqQDwe37aKhfw/4x/funezIsseAcEU0Ee3Dprob/G8dNSDqGTRrftxUG36Pw8w8Bj/9i8jPwvFTDhrXu7jTQwqYdYnm1Yy0CO9/ry6M6avRRotYBoCvMsbjs8gZpD8+ULJNieuylwHEYxdwAUnARlWsuwWVbfNhPKfkrFJ8zTnAZeeKbN2ERUBzQ+IKuBizJRNFmlUCGUkjVkCE3Tee4wWribkknleKfgLAtKv1h2+dlSUdWWHdautuc7pAymx6R8F+XbKg884ZmHFa24hwrxRL01el1k5/icsWSEs4sZg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8234.namprd12.prod.outlook.com (2603:10b6:610:125::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 08:34:57 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 08:34:57 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 17 Dec 2026 17:34:33 +0900
Subject: [PATCH v4 07/18] gpu: nova-core: gsp: re-export PowerStateLevel
 from gsp::commands
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-b4-r000-switch-v4-7-5bdb5cfe3d4a@nvidia.com>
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
X-ClientProxiedBy: TYCP286CA0102.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b4::9) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8234:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a651f00-d54f-4898-ee39-08df5c18a19f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|7416014|10070799003|11063799006|6133799003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|3023799007|261021121427099003|261021123027099003|921020|18002099003|22082099003|56012099006|261102123227099003|261009223027099003|261028144727099003|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 0BY4JFqTu143ZmBnavvmWY2qL3oUx6FmHwFhYUs4KyaMZO/SlgMaPLFzk2o6GJIb2HvVyJBf6giyNHMZzXRu38BpSPbATZYP9cdo9OlrwDKSXM9krW0vWWUmRzKevUeVTEbsWE2IdJMAxiGfybPuH6gXF+HY89xb9RmJFFQ7pmUTvqmg3z7tH95+gB7zwykzsgjTLN6Ox5DIyyuKpeWjwvPbxsdnY6X7s8/oItGGJQyhpTLDu0TCfWRhb7JpNT0X6yCK6WpWTzBwJdMM2ijdR4GDKsk6jxdJEwM8cdPJ4HxrMSWQrChfslXU+PCSuETC2aiOT6IeoXSv+IJ7t1ieTjd5lW4BlTU7AsrGBqWFZ7BsnsmQcrEnrSF21DYybb4smqk2MlUXoEPZl/n27MzwCGjVFlGCfyTN9GnjRLikYuGAx1dc2M6mBPxu2gRxGW9qliPe3tTcMfoKYhoNeM0C/3I6/5VVfF1je7uBYtsC/m858kMW+Nko2BGlwyiAkEC+T2FpUYDUAWZ+/QWAWrjVJW00g4EiLytdzb7a4wgfqDIN9Zi6+x41qhAVioCWrCN8Pi1NDQ+XTRwdsJ5pHCp6q2iT2OxhUIkrtiYQ9ZGw3mIWp+VVPrmYhWYRMCFCku0TaxPj/Y5YNFvL3Qm3+qDhy4wzlWNyAg6NZDqOxRjNgFznfjXf9Y4C1lOtXKezO/2hWIu5gNICLwWLr3JWwGXI5Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(7416014)(10070799003)(11063799006)(6133799003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(3023799007)(261021121427099003)(261021123027099003)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(261009223027099003)(261028144727099003)(261102130727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QURTRTdXRHRzQ1BON1ljVC9zTU9vUkpWK1NBZXR0MW5TQkJPelVYYWV4YnhI?=
 =?utf-8?B?SHdwOEs2YUd2QUNsSnBaOXUvc3E4RGdOTUFqeVl6dGttWEF4ekx6bXphaEF0?=
 =?utf-8?B?dG11Y3docFZSYlBTTkRsajg4eFdKa2lFaDJ5TTJZMVB3dkJmT2h6bGJmeU5M?=
 =?utf-8?B?bFRNUDlPaHR4TGluVndFQmR2SmtHc2pQTlhJN3I3YWtCeEdTWEZOazRGUVRT?=
 =?utf-8?B?WUlEU0tBamJZKzVtZ0hjRS9xY0JGM25QSlRZTkMxL0VZY0ZlTjNibktYNFlq?=
 =?utf-8?B?SWVjdS9sS0swQk52SmlYRzdQNTF1YTZUeSs3QlRQTlFwVUo1b2kxWnIrSTdS?=
 =?utf-8?B?VDhabHpaRndkajFWeU0zeHI4SnhMamVpNnV4Q0F1N2d2MHlKMCtvL0NVSmpy?=
 =?utf-8?B?cDNnNTRXRVVJUWdHOUhPaDVUazN5ZG9YVmR0Q1ZaSVNZUkxaSXdxb2xVbHVZ?=
 =?utf-8?B?bjlwRkpoK2FMMjMzUThnUGNISkhkNkVpRE5aRVNkdTRiY2djcFVMT2FqbFFT?=
 =?utf-8?B?a3dTeXlVNXJHYkFIQXdkcmI0VHFsN0dHMXU1OW9talE3RTRjL1JpQkp6b0wz?=
 =?utf-8?B?bnlsQm9kSk56WnNoTVNxL3N1U2hsdzFUM3E2TmcwcVk2SGRTMCs2d3dMYm1R?=
 =?utf-8?B?aWJacDBHU1cxVktUMWh5Z2hxa01MSGp6c29UU3RLRDVoRHFvZExiMUJ4NnhR?=
 =?utf-8?B?M3dDa2UvWlh4YUE4NXR1Sm1HeDE5NlJicktxSG16anV5NWY4WXVkemRieDJu?=
 =?utf-8?B?a2t3WTF5cTJ5Sy9DVTIxZXR6TkJEdHh1WVgxU2Z2R2tSQjNhYWU5N2ZOTVRG?=
 =?utf-8?B?YlVBYURqWFgvc3VBZ3dRcTBDOXFkKzRKclNPc1dELzlFNXA2eFdQaEhIUWww?=
 =?utf-8?B?M2xQT1VEYmtVYllaZE5WRzFYcFpHZHRJTHMvMFlKbzN1MmhIREZRTjRLbkR5?=
 =?utf-8?B?ZCtiSjAzb0psQjY0ODhOazNJZkpGdXNsU0lySEQwVlcwUTFzai8ycktiN0Qw?=
 =?utf-8?B?SzRyckNlemhoWTBMeno2M2JQa0NLTkpqMllJVDJoSTJ0cC9xMnUwVlFNRW1H?=
 =?utf-8?B?Rlh6Q3RZdHVpR3llQ2VFeG8yaEUyMk1rZ2N1c2wwd2N3UkRkL3d3bGFrM2lX?=
 =?utf-8?B?VFA3ZVhOTWxCRWJhT3JJdnZnVkRQbDlzVkZ2bXZIZTRjZTF5a2h6dThWbS9M?=
 =?utf-8?B?MG4wMDBrY25mVzkzSWVnM1B0Q3pEZHk5VERxU3pnMnhIOFRTWnE3YkJ3QW5m?=
 =?utf-8?B?YXRRQXg4MlMyTVdsWjBGNTJvNERheUJRQk0wQU95ZUNQMk8yN2NGZEJUMmtL?=
 =?utf-8?B?ZnNDYi9CaVJjQ1I0ek9rM04rYXhhaC9CR0VDcytXOHhRU3JQYnYxc0NaTU50?=
 =?utf-8?B?YXZ6d3Faa2p1c3I2QUp3ZjBkbzRPelNRVDZHQzVHRTEzYlhHTkx3Y1Z4TUE3?=
 =?utf-8?B?aWtTeXRxcUE2ZEU4Q1FFNk9ORzZTeERSNDVRR1pySjV3Zm1qS0tPTjZjVitq?=
 =?utf-8?B?QUFWTDFhVllkYkxjSG04MFpPclFEMWdVVVQrRGpLbHlJdnh4dHBHUUNvM1dm?=
 =?utf-8?B?K0NCVVhjN2c0d2NUOXFFZHoyM1pWYVFqbjZWOVBia0tPT2J4UlYwbHFRenA0?=
 =?utf-8?B?MSs4ZVo2cTRHMm1uSzJZSnlPS3h0OFlwNFFVNFl1YjFzTjI3dWhsdHFJdFV3?=
 =?utf-8?B?SXVKdFNJNjkwcXRsTVFOV3ZSbGdWY3Q4TWw4aWlUcHg4Vmg5MjFaVEZtLzlD?=
 =?utf-8?B?a04xRnBxR296MlRmalFhS2lTS3NpWVZUWFVMdTBvTnROMjYzZTNnRWxycUJh?=
 =?utf-8?B?elg3bk9yY1JjNVRTcGhlUVdCM1BmZlN2bmpkdVFiVlNJZ0gxb3dvYjdHblNS?=
 =?utf-8?B?b0htK2MwZE12WGJROXlrOVNjc3IrSlh0THNXSlk4SHU2WWY0OFFwVnVTazR6?=
 =?utf-8?B?SVZXSFJodXlYRS82UmJnWEtHNi9VaWJTZlVsbEZKSlhNZ2xwRjdzVE5ZVDR2?=
 =?utf-8?B?VFNXMDBvTit5WC9EWnhNa0FzRTd3V3krT2d0Smo3aDlwaXFCY3B6Z1o2M0xp?=
 =?utf-8?B?YXExRzdjUVhLK0VHaHVwclh2NDhZaW5ES2pzVmdZTUpUSkltaGo3dktleWFi?=
 =?utf-8?B?VTJPVDN1TFc5cGZQRDZiKzhYSGhQL0YyOHZFY1VEZHpEcGNNMllBeWxxdisy?=
 =?utf-8?B?SlEyVUk1ZnI1OTF5c1FFM204VE9ib0xQRTBMTHFVdERmMnBRZTVMNnNzcDU4?=
 =?utf-8?B?dXV6L0xaQ3hBdDFXRUZReXRMVUhXK25ZdzYwMXRzbUNGVnBFVFVHUDVuM0NO?=
 =?utf-8?B?bWdySTUvNGYvMDNCVUFibW9sd2UxVGsyUmk4Uk9YZjc0UElJU0hLZERXNEdU?=
 =?utf-8?Q?kW8Dvz95IPAN+JL6XAIzK3TyL4YF11enBhUYnxJGUSzE2?=
X-MS-Exchange-AntiSpam-MessageData-1: wNPM3+FAnoQprQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a651f00-d54f-4898-ee39-08df5c18a19f
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:34:57.3224 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YDfLWbRD7JlUAwzlR1DLELkLDaeYKAZslViL1Il4OnFjG9fgpuIQMizUxw3lhoJ1CJWN92JBnB1/ShLHAlwsOQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8234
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

