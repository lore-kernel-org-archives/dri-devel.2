Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC2F1606A33C
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tNRg4f19
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30C8E10E4B9;
	Fri, 11 Dec 2026 06:10:08 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010058.outbound.protection.outlook.com [52.101.46.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39F2610E4B9
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:10:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HgQkInLheooAZJMbDibG5SJm06blLS0NtasB2y8I9Fuenow+FG9t4+zj1dn03/GTGkI9HV7Iv1kqqAIsXtyjBxDoeEZeA6vkDr45GAkpKSidLAZHg4UL6cfL6voWuCmwEg8cz736ub9LVFlPWM1i4QT82C/0a6A87MiTug6XcxWMESmrFNFzWDmyKe+V56rFISX/K2MHCCUHbwgkTuus6VanuqjlUySY/T/IEeaICJbH3yE5BSld/xIaDVqoXlGBrSP2faSsl1pUwaTQyYA35VZHGMYtODZZLhtL5Q707IYY4gXpgSl2KxjRKmu0zst8hLroSZXiv1UlfZ7zF/LQ1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YIHieEl0+ZXs4ewkA7++pEQD/NQ8YRgwaCqL8qFIjME=;
 b=tQvUO1ooJv9V4Mpn0vpL2g9Hpz2AsFXkfb+IqfBtdMouCdGLx1Wu0VcGnwAmQrmTWqZ41wRUFJ7MFiJbe+cDkLDV0X/Wh2uwIeK15GFgsaNYA0loZus8XrMUJTGKLQhRKy38agspWpyb9iiIERhcLTwMg3wpKyzsKWjXIehBIn9NeamfA/qkO6652ZItUmYy6ank0vFaRBEeeBZwkYyzdOLZXX1J+NoLfpwXfcBiV7XKd70RkCVqzoEB2lkuPBVG5FDxJxPfyO5jKv/13e1vYD1akPjkqVdWBUhLXC+8f+ox2CoZ3lYKSvCJTPQzucSgv3u5ONE3HVWhYTq6ryoJ2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YIHieEl0+ZXs4ewkA7++pEQD/NQ8YRgwaCqL8qFIjME=;
 b=tNRg4f19q+eSgwE9Lb6rT/y5LA1KUwuhfPgLXVip04gQo08GkyC7cKuQZGhaaY9kiOD677LEuG0MB/nZ1LX5y+XxUe+0bJH5Ux/hWk92YVX9AXXdumliVNXqxfFaqt2+H3c4IfcML1AgqSCi91ktOAsjjki0z1ExgbQegTN0Xdtsu1fou5FqXJHVzHAAqEL4DfjJqFgfNXNNYY+2E/8oRBylAI8MewlooIyG6iTObDTVgXOMmCdPjQQW2uYuNHYFDPIpTmmGZwIj2ls2+ZDbi/C+l4O26YPNXYD7MZNi08VwcwSpaxAMW/kh3g9ptbzKv790/3+kNz/nYk4wKpc9Ew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by MW3PR12MB4427.namprd12.prod.outlook.com (2603:10b6:303:52::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 06:09:50 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:09:50 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 11 Dec 2026 15:09:32 +0900
Subject: [PATCH v2 03/17] gpu: nova-core: gsp: add the GSP_INIT command and
 its reply
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-r000-switch-v2-3-0b869dcbefec@nvidia.com>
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
X-ClientProxiedBy: TYCP301CA0013.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:386::16) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|MW3PR12MB4427:EE_
X-MS-Office365-Filtering-Correlation-Id: 0e11ddcd-fd31-4115-d755-08df574d5d8e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|7416014|1800799024|10070799003|18002099003|22082099003|10067099003|261022075727099003|921020|261021135927099003|56012099006|261028144727099003|261022105027099003|261022113327099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|11063799006|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: /d+1RZpbcjyIGYxdgOPsvE0IvHR9b9bx2aH4IAphbJ/sDikw669A+FUeGK3NeMWthEfH69+FfUsz6AocgOd0ioKFEvZaAppW3Mxiy2F8gDhQkDZTXblJhjWO58PtmZp1hGTAYiGgS5Yfu+mFYz1AIK1487jEe8BGJJKBpBlPC4Fuvpr1l3jEwPYJNZN+dQXkwrlcQ2+qsQhtOzNiHaUnG/cjsnAydk40f+L90hvdtlPLq77CilAWuvoxrJyfyjyqzfgs1i47IX3CokrVxwv7krxIfhok9dDbB7S8sCD5cTHcy0MlI7/8QxUqaxYXeEnW3oWDy3sc+mchmCWGyUA0pT2GrH6weG9dY35Ij8xF3kTLj7oZNSDAewqhirrzejuNSAYV3E/DxW5rvYOr47FtEj2+Y4xxof3H8JMOGF7PVQoMoNXe04Wgognh3AC/Yp5rHJq68H1TgdZLsr0sCXRiCpfiE57SKwDl3ELuTk6JRKqODB0lX82pzB3fT+ZCYoBseC3+HGHsv2gLzGINRCrcS0wWR0A0SrvqKm7iK0jhl6pMbTpSRU1TeNC3M7K7XYjPWyoQPJWH8ReOL9J3+MgQejE8sA25Jy/oG1wb23L1JJu9C6yF5G1B9GvKNd3F+Moomo8jabhU5Dimr5aXGRGi7quanPhBFPCSxL7vJ/FifIKamT6v9EyhEAahAUayWfzB+Xwn+/AIGQ52SRI3rRrlzw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(10070799003)(18002099003)(22082099003)(10067099003)(261022075727099003)(921020)(261021135927099003)(56012099006)(261028144727099003)(261022105027099003)(261022113327099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MEdVbzVWV1d1WWw5NGRCTTNLK1lkZGtHNWVib3l0Tm5oMFk1cDRRSFRCZHVn?=
 =?utf-8?B?cytOWjRHb0dYNEN4VHZCeU90eUloeDF2REpJNFVxUUs3ZDJJMlhZQXJ1TDcy?=
 =?utf-8?B?eUhIYWkwNyt6SFpFZ0ZEa1AzV1ErNUk4di84NnNiSnExT0E3bEpqc2dlZmdK?=
 =?utf-8?B?WWtmVGt0Z01hRm5SeHBDVEhxaTNBZFFLZldTd1BodnR3eFEvcWR3aDdxcllR?=
 =?utf-8?B?MXBIK2l2Z1B2S3dHcTJHMmpIRDN0eEI5Z2JHb1hHYlNUNEtSbU0xbWM3aGVK?=
 =?utf-8?B?MC9zRkVWdm5pcmlsQnlVbUNFNk5GUVJQZTRxWFM3VXljdTVoZy9OcGJteGRV?=
 =?utf-8?B?MjlsOXdkNHNnMWw4dytWcWZOTDFlRTNvbStHd2U5SktpeHNPc0tjTVRFMkg3?=
 =?utf-8?B?Tm1ta0VZT0ZzWGNCb3NxakxxdG1sckhUUElVVEgraUhLZ0JnTURiSDhHWVJD?=
 =?utf-8?B?L3dwS2FBMnJucUJYQU5OL3dIV1cyelMwVUZuVGozWURNRmdlUnZFSjZYZXJ1?=
 =?utf-8?B?Ty8vbkcyRGZNOVpvdW5iVHArN3NRYlp1bHFGbE9BTngySmlUM1ZzTlgxOWgv?=
 =?utf-8?B?Yi9aMStPMGNSYVZQNUhUUGFWNGJrWTAyZ1psRkpMeUtSNnZYRFBOdE5KcnRt?=
 =?utf-8?B?eU1lQStpNDI5bXA4UWRDOHZvZFgvOUlLK1FHWG5uVjVPTmtPS2NydEprNWlW?=
 =?utf-8?B?bXloNlk2aHpCMzhybDh2dm16Wjdyd2JRcUJZUHJ6VnF2VE1QNHBEb1hmZXI0?=
 =?utf-8?B?TGl2cFJUOHZJeUZDU2RObDV3c2FUcUFoQ2RSRmM4WXJiSDJXVVRDcXlCa3Y4?=
 =?utf-8?B?d3kzbURYYXUwN0d0U2g1VmRMTDh6aHRXMVNwKzBNUVUwWVhTeFBURXFRWXBO?=
 =?utf-8?B?VVI3UFJ6eDlxM2RUbjE1SUJCei9qL0lDa1BlYTRFU21uNmJxVEUraDhqM280?=
 =?utf-8?B?Wlg4VHVodUM5WHVUMVA0eDlMVDMxZmVNS09RUThNU3RjcUNFejRZYnpYWFli?=
 =?utf-8?B?ZEMzN1NIajlvRWxvQ21pL25FYjUzWllnbmNkbHZ3RDFHSFVlVUVNek9uMTRH?=
 =?utf-8?B?OVVLVmZrTlJyY2psZkNDaVM3bUhQYXlCZkgwN3dlWGxsNjNmK0NNV0lMZjg5?=
 =?utf-8?B?cjVzSFNvT25KaGlabDJ6RFlONE9WTmZkaE1yeFhOcEduYWM2Z3JDZGUvQTJO?=
 =?utf-8?B?dTI5NEZBUGlyN1Y0UFFxeXdsL1l5bzh1MDJFWnFWQXNqM2pmWkgxdXVidFkr?=
 =?utf-8?B?bDhsa2wwZDIvRFJhOGFpYzFXT3Z2MXVHNHJYOHh1SlNyR0l6Y1ZDQ3R5RjRs?=
 =?utf-8?B?Z0hYMEdMQmRRVmpzVHdVK1Rsakl5bjVNTzc2c1EzNHFZcTRWM3FKd05pY3Zu?=
 =?utf-8?B?ZFNUVWx2eFNvTkx0T0tjUzRGd3grRFpuYnl2VnVVUjB1Y1d1OVVGV2w1Vkh3?=
 =?utf-8?B?UmgxTHFtbG56WGs2c1EyZTgwMy90R1Y5MTFOOXJiRDNoZ3VnZE9aQkZuYS9h?=
 =?utf-8?B?d2M1R3NWNUdMWlVwZHN1RXdYYlo0RU5FZk1SVXhNODBtOXNYVUNCbUYxTUpI?=
 =?utf-8?B?MEJHazlWdTVFNGFhem5LTHZhMjBrYncxcnhLK3EvSVExU0Z5R1RQclYvQ3ly?=
 =?utf-8?B?cURqdTRsTjduSEhZc1pScDVvNnNmUXIvc2FuVWZWeXZVaHNwc1lsU0gvS2Rm?=
 =?utf-8?B?bWFoeEJuSmZNNCtyWEFObXQ5TDZwbnlTWGNQelk4cmxvMkxVdDRDYjZGeXZ4?=
 =?utf-8?B?VjJHRGdLY2VuMU5henBXbk03ZGhSampwRmhjZEJKWmJIN3FnM05TcXljK3J0?=
 =?utf-8?B?WFNOSjBmTXNDNkM4LzlZekwxSEIvVHlNdC9XK1hLRERoc2lRV0hzL2hDalcv?=
 =?utf-8?B?TkcvdTUvYm9oZDNha3ZqSGwyeVFLWjNUY2ZQKzRBZEszRm5XSEF2SGgzUDFw?=
 =?utf-8?B?MXdxRVgxaS9aanBPamFsVW9nVWZXcUpZV1M4Zmo1clJOM0xTeS9UdGovK2FW?=
 =?utf-8?B?TmtmaVpYOExLM25oT1Q4dUo5bkN3NVVDQm1ET0p3NDRnVW1XZ3VoMldVOTMw?=
 =?utf-8?B?aGVaV1FKaFoyWHZTbTNPOFZpNytIa1NteFREdzlKcURZV2dqSEpSNDlnL3R4?=
 =?utf-8?B?akt0QnJ4OVRncEozK2xXTm04eTlMSm1FcUZWcE1WWU9DUnJodk44VEpjQTZM?=
 =?utf-8?B?enBZZXREU3UzMXJkdEIvY2pmaFAzZHZvR3JRZTdoVm9XbWgwK2hxYkoxc1F5?=
 =?utf-8?B?MEMxYTc2cjE0dUlsL1B4VEhPOU1jOUp5ZGRGdWF3a1V0T0M1bGhEVWJUaUJC?=
 =?utf-8?B?MEZ6b3oydmNCbm5LK0FXYUVjYnBrZGhDUU9YTG85VXFtc0RFa1NLazR4WUk3?=
 =?utf-8?Q?OFE/SeqyWjkZDAZoOtr4k7ouojFUc6BLmTiYaAdO3Hk/n?=
X-MS-Exchange-AntiSpam-MessageData-1: Tb2XFsLBrMiZ9A==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e11ddcd-fd31-4115-d755-08df574d5d8e
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:09:50.7268 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3Df0wDtKehx88NnwaERmE/1oiCIq7UeADIfFKoHCvm7h70zrflzB5NMbIIpTFm2Psq8w4Qmo6m6R/HsucO0hmg==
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
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
---
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs     |   7 +-
 drivers/gpu/nova-core/gsp/commands.rs     |   3 +
 drivers/gpu/nova-core/gsp/commands/gmc.rs | 132 +++++++++++++++++++
 drivers/gpu/nova-core/gsp/fw/commands.rs  | 209 ++++++++++++++++++++++++++++--
 drivers/gpu/nova-core/sbuffer.rs          |   2 -
 5 files changed, 336 insertions(+), 17 deletions(-)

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
index 000000000000..b0058398b3d0
--- /dev/null
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -0,0 +1,132 @@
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
+/// The `GSP_INIT` command, which carries the system information and registry keys to GSP-RM.
+///
+/// GSP-RM answers it with the static GPU configuration once it has finished starting.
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
+    /// Returns the request as the bytes that the GSP reads.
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
index 7938ad45e39f..5273ed93f5f7 100644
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
@@ -333,6 +334,25 @@ fn from(value: HostArch) -> Self {
     }
 }
 
+impl HostArch {
+    /// Returns the variant that names the architecture for which this kernel is built.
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
@@ -341,6 +361,18 @@ struct RegKey {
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
@@ -362,19 +394,49 @@ struct VfInfo {
     }
 }
 
+bitfield! {
+    /// Packed PCI device and vendor IDs as GSP-RM reads them.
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
@@ -408,15 +470,71 @@ fn new(dev: &pci::Device<device::Bound>) -> Self {
     }
 }
 
+/// Registry entries that the driver sends to GSP-RM on every boot.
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
+            gpu_phys_addr: dev.resource_start(0)?.into(),
+            gpu_phys_fb_addr: dev.resource_start(1)?.into(),
+            gpu_phys_inst_addr: dev.resource_start(3)?.into(),
+            bus_device_func: u64::from(DomainBusDevice::new(dev)).into(),
+            // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems wrong because
+            // TASK_SIZE is per-task. That's probably a design issue in GSP-RM though.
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
@@ -427,10 +545,7 @@ struct GspInitResponseSchema => GspInitResponse {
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
@@ -439,6 +554,72 @@ struct GspInitResponse {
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
+    /// Tag of a general-purpose region. Any other tag marks a region that GSP-RM reserves for the
+    /// use that the tag names.
+    const FB_REGION_TAG_NONE: u32 = 0;
+
+    /// Returns the GPU name, zero-padded to [`GspStaticInfo::MAX_GPU_NAME_LEN`] bytes.
+    pub(crate) fn gpu_name(&self) -> [u8; GspStaticInfo::MAX_GPU_NAME_LEN] {
+        zero_padded_array(&self.gpu_name)
+    }
+
+    /// Returns the short GPU name, zero-padded to [`GspStaticInfo::MAX_GPU_NAME_LEN`] bytes.
+    pub(crate) fn gpu_short_name(&self) -> [u8; GspStaticInfo::MAX_GPU_NAME_LEN] {
+        zero_padded_array(&self.gpu_short_name)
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
+    /// Returns the exclusive end of the FB physical address space, which spans every region
+    /// including the ones that [`Self::usable_fb_regions`] leaves out.
+    ///
+    /// Returns `None` if no region that GSP-RM reported has a limit at or above its base.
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
index fdcda7b886de..3cc77d114a18 100644
--- a/drivers/gpu/nova-core/sbuffer.rs
+++ b/drivers/gpu/nova-core/sbuffer.rs
@@ -183,7 +183,6 @@ impl<'a, I> SBufferIter<I>
     I: Iterator<Item = &'a [u8]> + Clone,
 {
     /// Returns the number of remaining bytes in this buffer.
-    #[expect(dead_code)]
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

