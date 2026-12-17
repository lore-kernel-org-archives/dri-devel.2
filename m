Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 861C3606A33F
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QnuJ1mOP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B41D4112DEE;
	Thu, 17 Dec 2026 08:35:10 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010071.outbound.protection.outlook.com [52.101.85.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 697FA112DED
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:35:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sq258rxhXy3H89+BQCVcHuzYn4cL7W3HAblmgOc4twdXPLMC4xghcanQXzK85qxsNzIVzCdHAXd0Ij6D/x5PUxEKamAjftAw5SBi5jk2PkbmXEzldxTyMqwX4Sp9hH3lZ9rUnBPcnGKteV82dA/7uPrOfen1X5k8ZFrlu5+hkG9fzkJuaFkyNgpAEA1IkMPYboo3Lh+s7T21YY6+sHX3nhi2XVS3aho2sPkTmzFH7Rf0Mc8K10p7bKzFvsIJDWnCdyi95Jzb6smA/t0dI5AEMX3zxbx2jQJhAfVLBX11Ncbv9y9cRt+Ip/Tz76vVOOd1yvbMeAmWCkJkmBW+i3/eqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J4DEmMPAzIoFLlLq53Z9ukZ9L5q7kLpuQcEg9vgJ/x0=;
 b=CqDvhm0g6xnXwLvTvPKpffL4Jzydlr18CWAFAK5RzZPk5r1s77Xi+LaNKyfumelK3i3LdDlJlzUc3+G1GPEH1Pjy+dK8rjsOKUB2cbGSq8iH8QG+Jvwg+bdJdBSXEgIaTZaMcU3UxmmOpyIANcbU9rHreHvy5vKFeZK272DDUqELiJ4tGlFwgiEzzya3E+C51P4Erx10kkzRiXM+KObau+C84Ai6cgl2SSPIhD1Zp1PGfNcDbT4czHBbNB4qNgDyhFiSHYNbCL4cZ3jwepd5lP0HLxF4TuLBMF+wY5D6U1GzRPLpnsm9H7T1KtskXZD0uCSEpELkTnIkl12nC8gTAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J4DEmMPAzIoFLlLq53Z9ukZ9L5q7kLpuQcEg9vgJ/x0=;
 b=QnuJ1mOPeZGZhiCxABYKCBNxx1DO0Uf08pkdhTVrzPkJciKAWDXgIeV4fXGoucCng4TRjD4EvS/KI6W6dw9We24QtlLaKIEBAtQhHVEmdZG2c3ywiLy78JJu6rSs0gxUXGZj8iwVZuRQc5bqQyx7N+uitkLd00wzUq7RZw/Aysrqcujl+KXTTZxJO4SgWGQPtcC/ZxaLi+O0SntOQxOrZSzPIVZnI3ZDM7PJ5zfpmyNrcrSozu8mZKDnEZcMhHEOlLnxf/SFjjQSaKHY3eKNrXF8vb+rY+TYbiuds8zHuc6l/aKHZqjIEnJuvAnJon4cccKkuTxl14g7J1tnYq5A4A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8234.namprd12.prod.outlook.com (2603:10b6:610:125::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 08:34:46 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 08:34:46 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 17 Dec 2026 17:34:30 +0900
Subject: [PATCH v4 04/18] gpu: nova-core: gsp: add the GSP_INIT command and
 its reply
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-b4-r000-switch-v4-4-5bdb5cfe3d4a@nvidia.com>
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
X-ClientProxiedBy: TYCP286CA0197.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:385::11) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8234:EE_
X-MS-Office365-Filtering-Correlation-Id: 434d8eda-f2ab-4839-dfb3-08df5c189b43
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|7416014|10070799003|11063799006|6133799003|261022113327099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021135927099003|3023799007|261021121427099003|13003099007|261021123027099003|921020|18002099003|22082099003|56012099006|261102123227099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: uINy6xHhX+XK19Y4Cz0h/8T1nUNk98wsYeBcnQZI+Hp5OYMN8+TkxMmzERznBY5JOJqYRu0IqEAy2WATIDx3M9Uj3cmQwSFGkVXpLQ+e+fd1PenGi4fdkBA/l96fFlwUwO8HTU7QidIKpXs18Xvnt9Y7e2Mz3s3cFltEeFKRQbrIAEoSdQkllt/uRx01oXGEcLxBbyS82B8mF31vic3e5/1rJAZOlngVRpkXqwsqyfijruG15dGYSZdprLhh3EVyoM/VUBIakXeMGA726/uY6KLEf8iw4Y28deX5cEORPIXMrYr9q7wukkwZ2Ml3wNhl2WGojn4OXBXRWOOXBNUm4oRw5PONZMUTZ1YgXDfFmQEzknJCePJCSgnMJIN/SbND9nl/l+Xzm7+x4iGvwl2gVDlnd6EXQITv6LznhE2RsBTMn6ckCBgZgc9RVAxgAEK5ibEzoG4fzf8UwK7AcSTGfDspHsMEYvVMLIgDenwHmI8hiecpNIDlZSqG0zxq+irT9k+y+8uKywbTYPn6RAgmAcI/FR+plHMC4ktM0ciUmT4aoZLToKX0ju3eWzrpuq/77KRKQCr2SEDw48LXImwA7cyoBzSCZN//58vK02J2gDSQmd1y25cLuW756LQv59CrQRu27QsHbwFbPaqThcSITvxiMLTR810vzUUE8RU0tDlwV2OEGcQMqvWMI6nE7PtIPtVIH4Uq/oyqTBnEpT3Bkg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(7416014)(10070799003)(11063799006)(6133799003)(261022113327099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021135927099003)(3023799007)(261021121427099003)(13003099007)(261021123027099003)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(261009223027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WHUrZVpEKzFpS1Vod2JWd2doa3p4RnUyMmV1NlVhR1dFVXgyZXRBcVlFUEE1?=
 =?utf-8?B?ODhHUy9yUW4rN3NyUVdrcktNcW40ejJnc1RhL2hnWHc4LytDL3c4NHJtWDNE?=
 =?utf-8?B?T0NSczhOOGVyMUs3MU1DS3FIeDNhVzhvd08rU0gzby9LdDg1Qkp1Q1AxUHVG?=
 =?utf-8?B?SWJRbEZKdTErWG45eUFYUU5MSEFudVlWUmk3cFJZTHR0d2ZtcXg0MWlaUGlI?=
 =?utf-8?B?UUxLcW9IQjJ1N0ViV2h2Z3piZzU1N1Evb2o2WXlXN3RidUNmMUxLMWRYL1J4?=
 =?utf-8?B?Y2lIZUhtYXA1ZXNmSm9NQWdpcjJTVDA1cHd0bDBGdVo0S1UrRnpxWUo0WWFs?=
 =?utf-8?B?Y2FwS0F5QzFHNFJXdkNYN2FPTlYzbWVLNEFFNFdlQkZwUjJORFJUL3dvMm1C?=
 =?utf-8?B?aENnU0cwcmszS09qdUdXbmNRK2dLdG9ZTnIvTWErOHZJWTZ2NWE1RnZpR0tn?=
 =?utf-8?B?V2JrcVhnMTdtZHk0RDFpc2VLdCtDLy83TGlZWFBaUHlLZjVTbTNPMW1ZeDk4?=
 =?utf-8?B?bXhGdklNNVJRRjA3SlE3Q3E5RFRZb2hEc2lxVkEwNHFPcEFoOGpIQTRHTGJx?=
 =?utf-8?B?TURnZVhVRnRKV0xYb1hLMmV1UDRhYVRTTEo5d0xkZXlYM0NjRWczM29qa1pa?=
 =?utf-8?B?NHRDYm5RRXNuWm1oVHpYNXpRcDFBQ0I3UGxJMVROZGFHWk9BY1EweUVnNjgv?=
 =?utf-8?B?emxIRWdjUS8yaS9nTmpaNkFpdjN1TWQyWkptZHhaS0tJUS9XTVZ5aDJpbUtK?=
 =?utf-8?B?WkU2NjVQaTMzUllZZVNLWThsZ1BnVUFMV0NHbjV4VjYwbE1QQkNIaUNuanlv?=
 =?utf-8?B?TnJidUNhSGlPN1lLMFNLa0hYd3ZZaDRiL2xVRVdHOHhuM1FobkFCVDBVSEFz?=
 =?utf-8?B?UzdFVWdwQzdYMUVNREhOaXZSaEZSU0pHb2lVdTdzTXVRZCtLa0RQTC9zSGts?=
 =?utf-8?B?Y01pRjh5clpuL2kxZFVnbVg0Q3hPS1pGVERuRytCaWE4Y0FOUG1oaEFQRGFJ?=
 =?utf-8?B?UFZuSFg3bFNmVWJBYStRT21CYXlaME13STMrdDJzaGl3ZmltVkF2V3R1ekVz?=
 =?utf-8?B?akxRcFRHcUhVM1o1SVlkMzhadEZCcE5qUkltUGl1NEJ4aDdvWTdNS1lPN1k0?=
 =?utf-8?B?eGh6NGdwTTJ2Nkl4bTVFb2FGMG9PeUdFMmJhQjlEWFloQjNXNndOUzBhMmY1?=
 =?utf-8?B?NTBIWVMwSVRQbkxiZFZKZzNWeVdiTzZWSmt5ZkdIa0JGZjlNMFFFVWZJMWhF?=
 =?utf-8?B?WkwxS0poRjNUM2huMEJFVTFlR3dRaFdmV1FRQTBQck05MGJGOFBOeVo1SzVa?=
 =?utf-8?B?cGZ6TlNjWDBZSkx6NEJrOUYvUnJrdDNnWFBTMnljUDRYWHFGdGVLMHRVOS9P?=
 =?utf-8?B?WFY0S0tla3FKVWFBUVh3YTNueUpmTFRtT0xuZWF6ejdJWVJGTldNLzFGZFQy?=
 =?utf-8?B?TG5JQUQ1eWUzWmQzMHNiZ3JLSEdiZStyRkJQVlBTU0o0Y0ovZTFyVDFJaXJW?=
 =?utf-8?B?TXAxL2ZidmJXTzhZejV4TVhnM0JjeVQvZUFOS0Vkcm9rM3FXTmx0ajY0cmZp?=
 =?utf-8?B?N1I1S2dKY2FhcDhmaEcyZnV3MDBQeXlrRXUrdklwUjFQaEVKaENLNG9WYUls?=
 =?utf-8?B?UW9ieGZLVjlLSlUxUERPSVUyR1hNYWRVZVh0aFdDTUhUZFJEU0I4TGlZajc4?=
 =?utf-8?B?UWZjcUlEcVp1R3l6VTZuRnhHOWlMelp2UDN3MVloVU8reW1HdVlhZ1RJTGpZ?=
 =?utf-8?B?U21QeXRGdS9zOS9VQmhHemI5L2NPQSt4UDk1OVExZTNIZjNQSC9WUmZVYTFM?=
 =?utf-8?B?TTMvV09XNi8xSlFZNFJlNFZ3QlR0aDFsTm5JNkZGSFNXOUptZCtXbVJEcG5w?=
 =?utf-8?B?My9sNWJNb1Q0WWFCQVVOaGtVZUJEQlYzQTZzNG1wMFVWUG0vOW5aOW9QTDZJ?=
 =?utf-8?B?b0ZGY3ZVaStjUHNMVGlzMnlEdHp6dmJ5b1g5RzlSbUgxbXQwYnJ3ajY4TmVC?=
 =?utf-8?B?QWRrQXhQRUFKeTdEYllVeWZYUlN6TEg1OHVZRmFxaFdqL2o3OWU2S1JIQ3B3?=
 =?utf-8?B?czBWV3lSU1ZBeUZxbW50TFNZY0NnV1U1SW5ydFl3b0gzaE5rVnhxdXdYVHlX?=
 =?utf-8?B?MGE3SFVyOUJTRjhJNjZmZERqV1huOTMzVE80dHV3MXFzd1dzWXV4TVlkVXFt?=
 =?utf-8?B?OTdGcmVyRHk2aStNZkVzZDNUMnl6RUpxZXZDZThHalpjUkhMU1hGU2RGZEZk?=
 =?utf-8?B?dXZwKzhKYStDQzd0NTlobEFpNUNNNFZBYjhiY0hlbzFTQlBCS0I2SUROY090?=
 =?utf-8?B?dzd5NWhsUlM5bWhHc2I0TEZNQ2FXRDU4SFJGaGdTUjdidXc5aHVKRzUrRXRi?=
 =?utf-8?Q?KlPn9Af5F6GLKEaNx6rT6zJy964koDTWh5YkwSDnfS3uT?=
X-MS-Exchange-AntiSpam-MessageData-1: mYDy9EqD15Wekg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 434d8eda-f2ab-4839-dfb3-08df5c189b43
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:34:46.6296 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ydReYInEJ+U5VFtPkmj8qsiMp6eBfDeztofmoaeK8AQL7rCcaEHHMC+9KxXLnKdPAUsepFjJh4tVSDm5unYuWQ==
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
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: John Hubbard <jhubbard@nvidia.com>

The r000 boot protocol replaces the system-info, registry and
static-info RPC commands with one GMC command, GSP_INIT, whose payload
is an NVKV stream of key-value pairs. GSP-RM answers it once it has
finished starting, with the static GPU configuration.

Nova-core has the NVKV codec and the GSP_INIT schemas. It has no code
that fills the request schema in from the PCI device, and no code that
decodes the reply into the static configuration type that the boot
sequence returns.

Add the GSP_INIT command, whose variable payload is the encoded request,
and decode its reply into the static configuration type, so that the
rest of the driver reads the same configuration whichever firmware
reported it.

The request carries the registry keys that the r570 registry command
sends, and it reports the architecture that the kernel is built for.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
[acourbot: declare `REGISTRY_ENTRIES` as const `Key`s.]
[acourbot: avoid double-copy in `read`.]
[acourbot: use `CStr` in `RegKey::new`.]
[acourbot: return fixed-size arrays from `GspInitResponse`.]
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs     |   7 +-
 drivers/gpu/nova-core/gsp/commands.rs     |   3 +
 drivers/gpu/nova-core/gsp/commands/gmc.rs | 134 ++++++++++++++++++
 drivers/gpu/nova-core/gsp/fw/commands.rs  | 222 ++++++++++++++++++++++++++++--
 drivers/gpu/nova-core/sbuffer.rs          |   2 -
 5 files changed, 351 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
index 8de8e93ddd7f..fe02773b1cd6 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
@@ -29,13 +29,18 @@
         fw::{
             GmcApiHeader,
             GmcCommandId,
-            GspMsgElement, //
+            GspMsgElement,
+            GSP_MSG_QUEUE_ELEMENT_SIZE_MAX, //
         },
         GSP_PAGE_SIZE,
     },
     sbuffer::SBufferIter,
 };
 
+/// Maximum size in bytes of a GMC message payload.
+pub(crate) const GMC_MAX_PAYLOAD_SIZE: usize =
+    GSP_MSG_QUEUE_ELEMENT_SIZE_MAX - size_of::<GspMsgElement>() - size_of::<GmcApiHeader>();
+
 /// Trait implemented by types representing a GMC command to send to the GSP.
 ///
 /// The main purpose of this trait is to provide [`Cmdq`] with the information it needs to send
diff --git a/drivers/gpu/nova-core/gsp/commands.rs b/drivers/gpu/nova-core/gsp/commands.rs
index 91f63f704e55..b48cf30978cf 100644
--- a/drivers/gpu/nova-core/gsp/commands.rs
+++ b/drivers/gpu/nova-core/gsp/commands.rs
@@ -1,6 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0
 // SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
+// The r570 firmware does not use GMC.
+#[expect(dead_code)]
+pub(crate) mod gmc;
 pub(crate) mod rpc;
 
 use core::{
diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
new file mode 100644
index 000000000000..9e8f40911472
--- /dev/null
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -0,0 +1,134 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! GMC (GPU Management Controller) API commands.
+
+use core::convert::Infallible;
+
+use kernel::{
+    device,
+    pci,
+    prelude::*,
+    time::Delta, //
+};
+
+use crate::{
+    gpu::Chipset,
+    gsp::{
+        cmdq::gmc::{
+            CommandToGsp,
+            MessageFromGsp,
+            GMC_MAX_PAYLOAD_SIZE, //
+        },
+        commands::GspStaticInfo,
+        fw::{
+            commands::{
+                GspInitRequest,
+                GspInitResponseSchema, //
+            },
+            GmcCommandId, //
+        },
+        nvkv::{
+            Decoder,
+            Encodable,
+            Encoder,
+            Schema,
+            UnknownKeyPolicy, //
+        },
+    },
+    sbuffer::SBufferIter,
+};
+
+/// The `GSP_INIT` command, used to pass system information and registry keys to GSP-RM.
+///
+/// GSP-RM replies with the static GPU configuration once it has fully started.
+pub(crate) struct GspInit {
+    /// The NVKV-encoded request.
+    payload: KVVec<u64>,
+}
+
+impl GspInit {
+    /// Builds the request for `pdev`.
+    ///
+    /// # Errors
+    ///
+    /// - `ENOMEM` if the request or the encoder buffer cannot be allocated.
+    ///
+    /// Errors from [`GspInitRequest::new`] are propagated as-is.
+    pub(crate) fn new(
+        pdev: &pci::Device<device::Bound>,
+        chipset: Chipset,
+        sys_timer_offset_ns: u64,
+    ) -> Result<Self> {
+        let mut encoder = Encoder::new();
+        GspInitRequest::new(pdev, chipset, sys_timer_offset_ns)?.encode(&mut encoder)?;
+
+        Ok(Self {
+            payload: encoder.finish(),
+        })
+    }
+
+    /// Returns the encoded request as bytes.
+    fn payload_bytes(&self) -> &[u8] {
+        self.payload.as_bytes()
+    }
+}
+
+impl CommandToGsp for GspInit {
+    const COMMAND: GmcCommandId = GmcCommandId::GspInit;
+    /// Largest reply that the driver accepts, in bytes.
+    const MAX_REPLY_SIZE: u32 = cv!(GMC_MAX_PAYLOAD_SIZE);
+    /// `GspInit` can take longer than 5 seconds to complete on some SKUs.
+    const COMPLETION_TIMEOUT: Delta = Delta::from_secs(15);
+    type Command = ();
+    type Reply = GspStaticInfo;
+    type InitError = Infallible;
+
+    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
+        pin_init::init_zeroed()
+    }
+
+    fn variable_payload_len(&self) -> usize {
+        self.payload_bytes().len()
+    }
+
+    fn init_variable_payload(
+        &self,
+        dst: &mut SBufferIter<core::array::IntoIter<&mut [u8], 2>>,
+    ) -> Result {
+        dst.write_all(self.payload_bytes())
+    }
+}
+
+impl MessageFromGsp for GspStaticInfo {
+    type InitError = Error;
+
+    /// Decodes the `GSP_INIT` reply, an NVKV stream, into the static configuration.
+    ///
+    /// # Errors
+    ///
+    /// - `EINVAL` if the payload is not a whole number of NVKV words, if the stream is malformed
+    ///   or omits a required key, or if GSP-RM reported no framebuffer region.
+    /// - `ENOMEM` if the words or the decoded regions cannot be allocated.
+    fn read(payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>) -> Result<Self> {
+        let words = payload.flush_into_kvvec::<u64>(GFP_KERNEL)?;
+
+        let decoder = Decoder::new(&words, UnknownKeyPolicy::Ignore);
+        let mut schema = KBox::init(GspInitResponseSchema::init(), GFP_KERNEL)?;
+        let reply = KBox::try_init(decoder.decode(&mut *schema)?, GFP_KERNEL)?;
+
+        let mut usable_fb_regions = KVec::new();
+        for region in reply.usable_fb_regions() {
+            usable_fb_regions.push(region, GFP_KERNEL)?;
+        }
+
+        Ok(GspStaticInfo {
+            gpu_name: reply.gpu_name(),
+            gpu_short_name: reply.gpu_short_name(),
+            gpu_gid: reply.gpu_gid(),
+            bar1_pde_base: reply.bar1_pde_base(),
+            usable_fb_regions,
+            total_fb_end: reply.total_fb_end().ok_or(EINVAL)?,
+        })
+    }
+}
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index af1a03a893ab..2cec1ccc5a7e 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -8,6 +8,7 @@
     bitfield,
     device,
     num::casts::IntoSafeCast,
+    page,
     pci,
     prelude::*,
     transmute::{
@@ -334,6 +335,25 @@ fn from(value: HostArch) -> Self {
     }
 }
 
+impl HostArch {
+    /// Returns the variant for the architecture this kernel is built for.
+    fn host() -> Self {
+        if cfg!(target_arch = "x86_64") {
+            Self::X86_64
+        } else if cfg!(target_arch = "aarch64") {
+            Self::Aarch64
+        } else if cfg!(all(target_arch = "powerpc64", target_endian = "little")) {
+            Self::Ppc64le
+        } else if cfg!(target_arch = "arm") {
+            Self::Arm
+        } else if cfg!(target_arch = "riscv64") {
+            Self::Riscv64
+        } else {
+            Self::None
+        }
+    }
+}
+
 nvkv_encode! {
     /// A GSP registry entry.
     struct RegKey {
@@ -342,6 +362,18 @@ struct RegKey {
     }
 }
 
+impl RegKey {
+    /// Creates a registry entry.
+    ///
+    /// GSP-RM counts the NUL terminator in the encoded name length.
+    const fn new(key_name: &'static CStr, key_value: u32) -> Self {
+        Self {
+            key_name: Key::new(key_name.to_bytes_with_nul()),
+            key_value: Key::new(key_value),
+        }
+    }
+}
+
 impl Encodable for KVVec<RegKey> {
     fn encode(&self, encoder: &mut Encoder) -> Result {
         for regkey in self {
@@ -363,19 +395,49 @@ struct VfInfo {
     }
 }
 
+bitfield! {
+    /// Packed PCI device and vendor IDs, as expected by GSP-RM.
+    struct PciId(u32) {
+        /// PCI device ID (or subsystem device ID).
+        31:16 device;
+        /// PCI vendor ID (or subsystem vendor ID).
+        15:0 vendor;
+    }
+}
+
+impl PciId {
+    /// Returns the packed PCI device and vendor IDs of `dev`.
+    fn device_id(dev: &pci::Device<device::Bound>) -> Self {
+        Self::zeroed()
+            .with_device(dev.device_id())
+            .with_vendor(dev.vendor_id().as_raw())
+    }
+
+    /// Returns the packed PCI subsystem device and vendor IDs of `dev`.
+    fn sub_device_id(dev: &pci::Device<device::Bound>) -> Self {
+        Self::zeroed()
+            .with_device(dev.subsystem_device_id())
+            .with_vendor(dev.subsystem_vendor_id())
+    }
+}
+
 nvkv_encode! {
     /// Payload of the `GSP_INIT` command.
-    // TODO: expect() doesn't work here before rustc 1.97.0
-    // https://github.com/rust-lang/rust/pull/154377
-    #[allow(dead_code)]
-    struct GspInitRequest {
-        pci_device_id: Key<u32, 0x0001>,
-        pci_sub_device_id: Key<u32, 0x0002>,
+    pub(crate) struct GspInitRequest {
+        pci_device_id: Key<PciId, 0x0001, u32>,
+        pci_sub_device_id: Key<PciId, 0x0002, u32>,
         pci_revision_id: Key<u32, 0x0003>,
         pci_config_mirror_base: Key<u32, 0x0010>,
         pci_config_mirror_size: Key<u32, 0x0011>,
         host_arch: Key<HostArch, 0x0070, u32>,
+        host_os_type: Key<u32, 0x0071>,
+        host_page_size: Key<u32, 0x0078>,
+        gpu_phys_addr: Key<u64, 0x1010>,
+        gpu_phys_fb_addr: Key<u64, 0x1011>,
+        gpu_phys_inst_addr: Key<u64, 0x1012>,
         bus_device_func: Key<u64, 0x1020>,
+        max_user_va: Key<u64, 0x1032>,
+        sys_timer_offset_ns: Key<u64, 0x1040>,
         regkeys: KVVec<RegKey>,
         vf_info: Option<VfInfo>,
     }
@@ -409,15 +471,76 @@ fn new(dev: &pci::Device<device::Bound>) -> Self {
     }
 }
 
+/// Registry entries sent to GSP-RM on every boot.
+const REGISTRY_ENTRIES: [RegKey; 3] = [
+    // Enables PCI secondary bus reset.
+    RegKey::new(c"RMSecBusResetEnable", 1),
+    // Makes GSP-RM preserve PCI configuration registers across any PCI reset.
+    RegKey::new(c"RMForcePcieConfigSave", 1),
+    // Lets GSP-RM boot when the PCI device id is absent from its product name database.
+    RegKey::new(c"RMDevidCheckIgnore", 1),
+];
+
+impl GspInitRequest {
+    /// Host OS type value identifying Unix/Linux systems.
+    const HOST_OS_TYPE_UNIX: u32 = 1;
+
+    /// Creates the request for `dev`.
+    ///
+    /// The registry keys are [`REGISTRY_ENTRIES`].
+    ///
+    /// # Errors
+    ///
+    /// - `ENOMEM` if the registry list cannot be allocated.
+    /// - `EINVAL` if a PCI BAR resource cannot be queried.
+    pub(crate) fn new(
+        dev: &pci::Device<device::Bound>,
+        chipset: Chipset,
+        sys_timer_offset_ns: u64,
+    ) -> Result<Self> {
+        let mut regkeys = KVVec::new();
+        for entry in REGISTRY_ENTRIES {
+            regkeys.push(entry, GFP_KERNEL)?;
+        }
+
+        let (pci_mirror_base, pci_mirror_size) = chipset
+            .pci_config_mirror_range()
+            .map_or((0, 0), |range| (range.start, range.end - range.start));
+
+        Ok(Self {
+            pci_device_id: PciId::device_id(dev).into(),
+            pci_sub_device_id: PciId::sub_device_id(dev).into(),
+            pci_revision_id: u32::from(dev.revision_id()).into(),
+            pci_config_mirror_base: pci_mirror_base.into(),
+            pci_config_mirror_size: pci_mirror_size.into(),
+            host_arch: HostArch::host().into(),
+            host_os_type: Self::HOST_OS_TYPE_UNIX.into(),
+            host_page_size: cv!(page::PAGE_SIZE => u32).into(),
+            gpu_phys_addr: dev
+                .resource_start(GpuBar::Bar0.resource_index(dev)?)?
+                .into(),
+            gpu_phys_fb_addr: dev
+                .resource_start(GpuBar::Bar1.resource_index(dev)?)?
+                .into(),
+            gpu_phys_inst_addr: dev
+                .resource_start(GpuBar::Bar2.resource_index(dev)?)?
+                .into(),
+            bus_device_func: u64::from(DomainBusDevice::new(dev)).into(),
+            // TODO: use `TASK_SIZE_MAX` on x64, `TASK_SIZE_64` on ARM.
+            max_user_va: ((1u64 << 47) - 4096).into(),
+            sys_timer_offset_ns: sys_timer_offset_ns.into(),
+            regkeys,
+            vf_info: None,
+        })
+    }
+}
+
 // Decode:
 
 // Should decode with UnknownKeyPolicy::Ignore.
 nvkv_decode! {
     /// Schema for the `GSP_INIT` response.
-    // TODO: expect() doesn't work here before rustc 1.97.0
-    // https://github.com/rust-lang/rust/pull/154377
-    #[allow(dead_code)]
-    struct GspInitResponseSchema => GspInitResponse {
+    pub(crate) struct GspInitResponseSchema => GspInitResponse {
         gpu_name: TruncatingArray<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }, 0x2000>,
         gpu_short_name: TruncatingArray<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }, 0x2001>,
         gpu_gid: TruncatingArray<u8, { GspStaticInfo::GID_LEN }, 0x2002>,
@@ -428,10 +551,7 @@ struct GspInitResponseSchema => GspInitResponse {
 }
 
 /// Payload of the `GSP_INIT` response.
-// TODO: expect() doesn't work here before rustc 1.97.0
-// https://github.com/rust-lang/rust/pull/154377
-#[allow(dead_code)]
-struct GspInitResponse {
+pub(crate) struct GspInitResponse {
     gpu_name: ArrayVec<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }>,
     gpu_short_name: ArrayVec<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }>,
     gpu_gid: ArrayVec<u8, { GspStaticInfo::GID_LEN }>,
@@ -440,6 +560,80 @@ struct GspInitResponse {
     vmmu_segment_size: u64,
 }
 
+/// Copies `src` to the start of a zero-initialized array.
+fn zero_padded_array<const N: usize>(src: &ArrayVec<u8, N>) -> [u8; N] {
+    let mut dst = [0u8; N];
+    // PANIC: `src.len()` never exceeds `N` per the invariant of `ArrayVec`.
+    dst[..src.len()].copy_from_slice(src);
+    dst
+}
+
+impl GspInitResponse {
+    /// Tag of a general-purpose region. Regions with any other tag are reserved by GSP-RM for a
+    /// specific use.
+    const FB_REGION_TAG_NONE: u32 = 0;
+
+    /// Returns the GPU name, zero-padded to [`GspStaticInfo::MAX_GPU_NAME_LEN`] bytes.
+    pub(crate) fn gpu_name(&self) -> [u8; GspStaticInfo::MAX_GPU_NAME_LEN] {
+        let mut name = zero_padded_array(&self.gpu_name);
+        // Guarantee NUL termination.
+        name[GspStaticInfo::MAX_GPU_NAME_LEN - 1] = 0;
+
+        name
+    }
+
+    /// Returns the short GPU name, zero-padded to [`GspStaticInfo::MAX_GPU_NAME_LEN`] bytes.
+    pub(crate) fn gpu_short_name(&self) -> [u8; GspStaticInfo::MAX_GPU_NAME_LEN] {
+        let mut name = zero_padded_array(&self.gpu_short_name);
+        // Guarantee NUL termination.
+        name[GspStaticInfo::MAX_GPU_NAME_LEN - 1] = 0;
+
+        name
+    }
+
+    /// Returns the SHA-1 based GPU identifier (GID), zero-padded to [`GspStaticInfo::GID_LEN`]
+    /// bytes.
+    pub(crate) fn gpu_gid(&self) -> [u8; GspStaticInfo::GID_LEN] {
+        zero_padded_array(&self.gpu_gid)
+    }
+
+    /// Returns an iterator over the FB regions from which the driver may allocate: the
+    /// general-purpose regions that are not protected and that support both compression and
+    /// isochronous access.
+    pub(crate) fn usable_fb_regions(&self) -> impl Iterator<Item = Range<u64>> + '_ {
+        self.fb_regions.iter().filter_map(|region| {
+            if region.limit >= region.base
+                && region.tag == Self::FB_REGION_TAG_NONE
+                && !region.flags.protected()
+                && region.flags.support_compressed()
+                && region.flags.support_iso()
+            {
+                region.limit.checked_add(1).map(|end| region.base..end)
+            } else {
+                None
+            }
+        })
+    }
+
+    /// Returns the exclusive end of the FB physical address space, which covers all regions
+    /// including the non-usable ones.
+    ///
+    /// Returns `None` if GSP-RM reported no region with a limit at or above its base.
+    pub(crate) fn total_fb_end(&self) -> Option<u64> {
+        self.fb_regions
+            .iter()
+            .filter(|region| region.limit >= region.base)
+            .map(|region| region.limit)
+            .max()?
+            .checked_add(1)
+    }
+
+    /// Returns the BAR1 page directory entry base address.
+    pub(crate) fn bar1_pde_base(&self) -> u64 {
+        self.bar1_pde_base
+    }
+}
+
 nvkv_decode! {
     /// Schema for one FB region of the `GSP_INIT` response.
     struct FbRegionSchema => FbRegion {
diff --git a/drivers/gpu/nova-core/sbuffer.rs b/drivers/gpu/nova-core/sbuffer.rs
index 438b0015691e..3cc77d114a18 100644
--- a/drivers/gpu/nova-core/sbuffer.rs
+++ b/drivers/gpu/nova-core/sbuffer.rs
@@ -183,7 +183,6 @@ impl<'a, I> SBufferIter<I>
     I: Iterator<Item = &'a [u8]> + Clone,
 {
     /// Returns the number of remaining bytes in this buffer.
-    #[allow(dead_code)]
     pub(crate) fn len(&self) -> usize {
         self.cur_slice.map_or(0, <[u8]>::len) + self.slices.clone().map(<[u8]>::len).sum::<usize>()
     }
@@ -196,7 +195,6 @@ pub(crate) fn len(&self) -> usize {
     ///
     /// - `EINVAL` if the remaining byte length is not a multiple of `size_of::<T>()`.
     /// - `ENOMEM` if the [`KVVec`] cannot be allocated.
-    #[expect(dead_code)]
     pub(crate) fn flush_into_kvvec<T>(&mut self, flags: kernel::alloc::Flags) -> Result<KVVec<T>>
     where
         T: Zeroable + FromBytes + IntoBytes,

-- 
2.56.1

