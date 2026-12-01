Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A7A606A6AC
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DrZOFEGk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66A6B10EFE1;
	Tue,  1 Dec 2026 07:16:47 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012054.outbound.protection.outlook.com
 [40.93.195.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8EACE10F07A
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 07:16:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SztikUCE8PQy4uQLQpJl73OHJKlDd6iiKQkb+R+Js41BxsyHvM4DvnEnew1aLn6gVwkusxCd0nMH5W3iG+jfR+ew4Px2RtOIUyYmNZIF/BqbXXkkOBor7nSRAk1NRC7PV0o8oWEfzxDax8zuPMVxBDpzQ5J/CB6acniPQyswPsML6h6VJK4Ty7mhNT096tdXzkCdQk7UwS3YSdNTh4SYqNbC+gZIGoLp48YJyFWouTpQw+0Rjbt0H2AxHq26lmZg8ALN1kngOB3aHVL9HgG3jp3N6CaXb31pDI5qWGswdhvBXU1FUPH82s7z73RqsK5bvZtvETHX4VgFfLAUPwhkbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AjVV/fRGjCZNnQs7PPLkSqo9rh6t4AUPcX/LFMIWncg=;
 b=KU4HHQUlEopcZizK/L2lkoT6UMIlbrxYi5vQOhpAAlEBYlebvO1f6YwkKfWdkg2BSQnS+C5Ggxc4PMWuhgQwTCuyTB334kstJ7BgTkj6RlwWr3Veth2RTRLfjMM6HuMZlQvg6zr++oqhufLAbTzwVAE9AcQZw6n4WHztdNK74xBL9+Q/Y7QCXYJm4/3oPV9cNukzucyundI+1RHhxMKVqqaEIScWihlnbHlSxC+wLTMZiIVi5ATH6osYuDXbpl7KaTDxvBjMuPRderMu73Q7vq0dTXrqZL8M4ec2KfkIHu6YsC/79ccfk3Eo7FsGfC/nRkkKK32efziltar75kx2hQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AjVV/fRGjCZNnQs7PPLkSqo9rh6t4AUPcX/LFMIWncg=;
 b=DrZOFEGkKaiwlNuG9zuEevFm2t1Y2IsTUkCfdnRRhG86YGEni+BEUYP+yBcpUJh9E5SvMF8MkkLqHpTzHLG+FfISspm5kB5lfzuNsr/N2tnsRrhfvJ9E+mt27CG4P7LzWYaCb6c9sQixZEFiUA98hS7RKcNWjUbqqfJfzMjN48BQL09Mguqbshevp+WLRfn36mXtFAAVUoYwRaApFZnM6HIFFpmzp+kmcHbcNhTvZzKFcTPmxnrKbVYmORdjdSg6D+Iwk3/A78HR0uDZtgP1qxxLeoUfEwZyLSgy2G9BuZ9iK3CM+azKoNvw6IV4KwSI2B18YhaiCwj9MISPENi15Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH2PR12MB4293.namprd12.prod.outlook.com (2603:10b6:610:7e::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 07:16:30 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 07:16:29 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Tue, 01 Dec 2026 16:16:20 +0900
Subject: [PATCH v3 2/3] rust: pci: return a bitfield type for dev_id
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-nova-gsp-dbd-v3-2-3ec5deeaed2e@nvidia.com>
References: <20261201-nova-gsp-dbd-v3-0-3ec5deeaed2e@nvidia.com>
In-Reply-To: <20261201-nova-gsp-dbd-v3-0-3ec5deeaed2e@nvidia.com>
To: Yury Norov <yury.norov@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Alistair Popple <apopple@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-pci@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4PR01CA0004.jpnprd01.prod.outlook.com
 (2603:1096:405:26e::16) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH2PR12MB4293:EE_
X-MS-Office365-Filtering-Correlation-Id: 09dcba57-d945-44e6-161e-08df4f7b0535
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|10070799003|23010399003|366016|6133799003|22082099003|18002099003|3023799007|921020|260925021311599003|260925021911599003|11063799006|56012099006|260925022911599003|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: lvCxWKIauMyMePc9kpCwc5Fabf6/ydy7UH7TeGvan4g0CzdS7w1vTKdgvxOZyW17Y7kcNsEycfsbTzVDXVJgs04sKzcg7sIHPgQyhCPrULRNwhyH+FN2yM9VI5uJps7D0jgvacmo5cPd/SVtmguPG1BRyd+ScPYQFg8klO7bTt1pgrx7GRVxrhMPZMivJkgrjKNYyZH9iEy6fxLrqbXRG7yoIGn4QRPeYOT6kNupjlWJ5AErwOsvAo2U2HMys1gP+f6kpsiVF/xi0qJWk85kZ3NrgXzq4e3yFGtf5qEmz7liIE+CqPW2XaZDsaPn75YOMgEnehNoIgyBEgz12RUpbmjUNLs9WgTeRoINJGWsh/VECjiiCGM0RWvLpKYWPl0qy8nERIWjacjJUJAqGkArYWVzworGZvRKjPnI8AR7b7VieUh+z/lov5FL/bJ5Pf61FU+kXruJ+yDn3qxzrYO8S2UBJO80VhGGif7qESsX8P5U0U+cneTTj+hR2uMpMoxSdPxtGF9m89DA71arSzsb56duGQ2jJOCsWWEV6dGz+uGS8aUh0BbmE7RxkrO2C6Fqlkfoeu8HJ9oZIpG/20GzPD6Q5stWyILSdHi6OobMuLhZunRrLrE+VIKZFW9Tb3vaNrQPg9a6jtRaMOZxBgwONrrIksmCjsOzyV4ZCgRManOv4H2qpwY8hIcOCdgXghteFtpngCENNZPS0tzHQyuGfg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(10070799003)(23010399003)(366016)(6133799003)(22082099003)(18002099003)(3023799007)(921020)(260925021311599003)(260925021911599003)(11063799006)(56012099006)(260925022911599003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y2wrR3MyWTVBSllmYW5OZ3NaSEhwVFZYRXNMdEVrWmhJUVRoZ2hXSTRqMkUx?=
 =?utf-8?B?elp5citKNjNHTnVqYkRIOEtMWjB1TldGMGR4K09jSktrdVlSbWwrcU5MOVJG?=
 =?utf-8?B?T1dHOTAxOVBRRGJQZWh1c0g3Z3pPMGdNQkNsd1ZjelhDYi9MREpBaFlSUXp0?=
 =?utf-8?B?a2g2bGNyeXpCaWp3ZmlwUFdXZHlWOTEwdVZNam8vNTlnNHRlM1hXMm5rdFFI?=
 =?utf-8?B?Ui9qeGtaTytmTTd6YVdJZHZ2bUxPMGpBNlBxSjVPa0htNzlqSFQwSlJQT2sz?=
 =?utf-8?B?K0xobysyU2U4M1BaemxlTnM1Y3BZazZrT0pqVitwUXhqU3Fwa2JKajh0eGRt?=
 =?utf-8?B?ZFd1RytQMW9BQjJBRXQvNFhEdzBlZGhzSVEzdVdNM1A2OVptU1Z6UFhQMjZJ?=
 =?utf-8?B?My9PbG9SSVRhS0tNWG9Qa1RZTWNzT2gvOHRQcW1HNUk5czlaSlo3NHJTTUti?=
 =?utf-8?B?T0lkREFqbXZsSEcyK2FnQUlPeEErSEY5US9Oek80Z1BLQUZqMmVZUm5Bc2ZX?=
 =?utf-8?B?YVBmbGVYZ25zWkVKT29aZ3ZrdkNZMzZGdENIZjNTaXM3bFZYS2F0Mmc3cDMx?=
 =?utf-8?B?dzRIOW91Q1dTRDJyNE1GWlBRc0RxRG9LbkdhdjFZYzFBQ3lzNkFoNG1tbzBq?=
 =?utf-8?B?dXRYOGMzRmVaYTVSMzhJcVBiTW5rSEw4OWp2MkRiTUxNa2t2TkJMWitiOWQ0?=
 =?utf-8?B?bFZ3dk54a0wzY3VsSndlbGdjWVUvb1N2M3JKcVBVbS9KL3YyTGtBcGZ4SjNq?=
 =?utf-8?B?Q1ZIMW9NaC8xSFpTUHIxcXVtd1d2ZEs2WVlUMUtsVXczNXZMMU1sNm5DbXow?=
 =?utf-8?B?YXpyeDk2eERTQW1mL2ZPTnJmczlNamE0UzlNMndJUEt2Y0NFWW9HNnU0RzhQ?=
 =?utf-8?B?ZTZ0SmtaaURrVENDVWFCOUhBb0s1TmozMWt4WnkwRkcyMmZ3dE5TL09XeVBY?=
 =?utf-8?B?SVA3VnNRRk5UT2xFb2VjL0pjajNodjdGaVlhVGs1R01mczFsWG5uUEkrVEl0?=
 =?utf-8?B?WTd6Wm5wbURMdm9QODN2U3pyYXZJcTVmTGtWUElaTGQrU3duaDNzRVcwTHFa?=
 =?utf-8?B?U1RZaXIzQlJpYmNVNEdiNUN0S09TV1dCS2QyTXRhOFhlZTlUZ2dyVnBlcHlz?=
 =?utf-8?B?SEpEZjUzeUR5TjcyQy9md2M0UTB0enFZdEtZZ2tlMlVTdzdDRWtsREpGNS9T?=
 =?utf-8?B?R09KYWNoRTExTnpyd0VPMkF1WDQ0TUJSdFlaWlVQSUZJTHB1d0RpZHRHM1lz?=
 =?utf-8?B?bzNVUU5LQnpuNVV2RFg3K0dsT1ZnUWU5Z241TVVxUmsvYkc1UEx6NTZYMTE5?=
 =?utf-8?B?NFBIWUM5T0Nzbk5ENVE4RXRZbmJYY2dPbkM1cXBESGF6eVBjU1dIV1hmckxC?=
 =?utf-8?B?REFMTzF0c2hoN2oyR0Jzb0l5ZW42ak1BQTJRb0ZnSFZSblAxdEkxeXV4K1JO?=
 =?utf-8?B?eVpjYmlJYWFBd0Raa3RYZEFDSUpMUElyWFRIUGxqaDhpc21FV0xNMHVYd0E4?=
 =?utf-8?B?bG5nTHFaeHdleDRxMnllZXhWams5bjNkNXppUkJ2QzUxaExVTHozWk9ORlJj?=
 =?utf-8?B?dGozRXFVRkdxdWsrY2d0NXV5V3Y3TlVUOTZORnpydVhrV3hYeitZOVRrOEhx?=
 =?utf-8?B?U3ZoRG1JUXZqNkswRG9mZ29HUHhpblhLOEQweWpUN01ibFBXUkVPQkxHZXdn?=
 =?utf-8?B?T1pXaXBYTHVmUFJSTUh3bEtma1ltdTNOc3FPZ2RTeXkrV1B0Q1BGbjluaDF2?=
 =?utf-8?B?b0FrWnVjM1BUcWx4MTNnbGJoSjR2amo0UVBROWlVQWtqSHBzZFBXOXpZc3RN?=
 =?utf-8?B?dTlxd3FZZk1HZ0VJVWVSMG8yOXU0NDZ0ZVYwNGoxeW5oRWd3UDZlam1iOWRF?=
 =?utf-8?B?UG1MRDZsQUt5V003NFA2OWZpYmw4MVJaZXZodTkybmZKUUN4cGlQUGJQamZO?=
 =?utf-8?B?TnlLYXBXdEE0Q3BhL2ZNN2wzT3hSZkhzUzBtaEpWdEZhbGVPZzZRdElWaGZI?=
 =?utf-8?B?TlhZVExVMTQxaW1lVEQ2czZES3RZdWtQMTVLN3hnUURnQVZsNmwrVENwMFhn?=
 =?utf-8?B?TWh0anRCV0didVlZc09McTU3ZkhtYkVoVlR3MGNlbDZ4S0xySnhzc0gyTGQ4?=
 =?utf-8?B?bG15N1pEOGVmOFNrM0F5UDZiQzdIVHJ0N0dEeXdZLzhxZUxMVWU1ZHE5c0to?=
 =?utf-8?B?YWkya2ZIcVdFazIrbkcvM09zL01tanZUcjBLZjhVR25VdkF0TElKQU9MV2Nr?=
 =?utf-8?B?czQ3b1B0amNla3ZkQ0dsUVd3L2h0TnJYZW56eVJ0QnhubUZtSWJING5pZDJ3?=
 =?utf-8?B?b2YvZkxsUngxdStZNWdwYjViTUZqSHFKRDVya2JSTGJDTE5DVXQ2VklQUDdi?=
 =?utf-8?Q?J6ek1skPPtv78yRDD6kqRRm6tnkKOdlSBBk3GGoBUu13Q?=
X-MS-Exchange-AntiSpam-MessageData-1: K3nKewBTlc0AFw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09dcba57-d945-44e6-161e-08df4f7b0535
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:16:29.8427 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IzHLjK5zfRimHgcOvSpCuihVM4aErXDT4wjEc2Ia4dkc9hC9/zeZEI3vHPdeV9c4AZjn4Hs1Hr89OjRP/s5RBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4293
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

The return type of `dev_id` has a well-defined bit layout encoding
the bus, device and function IDs of the PCI device. Add a `Bdf` bitfield
defining that layout and make `dev_id` return it so users can benefit
from it and are not tempted to define their own BDF type.

Also update the current two users of `dev_id`.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Acked-by: Danilo Krummrich <dakr@kernel.org>
Reviewed-by: Gary Guo <gary@garyguo.net>
Reviewed-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/gpu/nova-core/gsp/fw/commands.rs |  2 +-
 rust/kernel/pci.rs                       | 34 ++++++++++++++++++++++++++++++--
 samples/rust/rust_driver_sriov/pf.rs     |  2 +-
 3 files changed, 34 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index d6926709a368..dd658c5fa429 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -89,7 +89,7 @@ pub(crate) fn init<'a>(
             gpuPhysAddr: dev.resource_start(0)?,
             gpuPhysFbAddr: dev.resource_start(1)?,
             gpuPhysInstAddr: dev.resource_start(3)?,
-            nvDomainBusDeviceFunc: u64::from(dev.dev_id()),
+            nvDomainBusDeviceFunc: u64::from(dev.dev_id().into_raw()),
 
             // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems wrong because
             // TASK_SIZE is per-task. That's probably a design issue in GSP-RM though.
diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
index 04a6d240afb2..078da469d98a 100644
--- a/rust/kernel/pci.rs
+++ b/rust/kernel/pci.rs
@@ -6,6 +6,7 @@
 
 use crate::{
     bindings,
+    bitfield,
     container_of,
     device,
     device_id::{
@@ -17,6 +18,7 @@
         from_result,
         to_result, //
     },
+    fmt,
     io::resource,
     prelude::*,
     str::CStr,
@@ -279,6 +281,34 @@ macro_rules! module_pci_driver {
 };
 }
 
+bitfield! {
+    /// Bus-Device-Function ID of a PCI device.
+    ///
+    /// Uses the same layout as the C `PCI_DEVID` macro.
+    #[doc(alias = "PCI_DEVID")]
+    pub struct Bdf(u16) {
+        /// Bus number.
+        15:8 bus;
+        /// Device number.
+        7:3 device;
+        /// Function number.
+        2:0 function;
+    }
+}
+
+/// Formats the ID as `bus:device.function`, like the corresponding part of C's `pci_name()`.
+impl fmt::Display for Bdf {
+    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
+        write!(
+            f,
+            "{:02x}:{:02x}.{}",
+            self.bus(),
+            self.device(),
+            self.function()
+        )
+    }
+}
+
 /// Abstraction for the PCI device ID structure ([`struct pci_device_id`]).
 ///
 /// [`struct pci_device_id`]: https://docs.kernel.org/PCI/pci.html#c.pci_device_id
@@ -700,10 +730,10 @@ pub fn revision_id(&self) -> u8 {
 
     /// Returns the PCI bus device/function.
     #[inline]
-    pub fn dev_id(&self) -> u16 {
+    pub fn dev_id(&self) -> Bdf {
         // SAFETY: By its type invariant `self.as_raw` is always a valid pointer to a
         // `struct pci_dev`.
-        unsafe { bindings::pci_dev_id(self.as_raw()) }
+        Bdf::from_raw(unsafe { bindings::pci_dev_id(self.as_raw()) })
     }
 
     /// Returns the PCI subsystem vendor ID.
diff --git a/samples/rust/rust_driver_sriov/pf.rs b/samples/rust/rust_driver_sriov/pf.rs
index 8f9958683528..c367c891abf4 100644
--- a/samples/rust/rust_driver_sriov/pf.rs
+++ b/samples/rust/rust_driver_sriov/pf.rs
@@ -34,7 +34,7 @@ pub(crate) fn submit(vf: &pci::Device<Bound>) -> Result<u64> {
 
         dev_info!(
             pf.pdev,
-            "Handle PF request {} from VF devfn {:#x}.\n",
+            "Handle PF request {} from VF {}.\n",
             request,
             vf.dev_id()
         );

-- 
2.56.1

