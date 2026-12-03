Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2BF606CE02
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Orr03XlM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E04D2112837;
	Thu,  3 Dec 2026 12:10:13 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010045.outbound.protection.outlook.com [52.101.46.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF582112835
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:10:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xn/KBGNHt5X1tZKn1UbzKMsYgD6Qw17CmpjLgaluiFIeRJKZ4IPm6t2C9KZwMNrGVWzvpDRzQ0Ns6dn6Cdm9rLBlPkadx+RXD7mgQ0ohx0q/ndfD38yJJs0SskC8x9JQmku1LoVKeXZFpd30QU3aV2b1uNInFqIRwuyI5xKB1opzUEZrb3McT4b7IYuhFEE21tulThjBZ8Tec9vGHgjfYH8Oqvg6NOGI2pNPv/5DZIlIb7F/CXl0XbueJ1G4cHurGEkiL2EE1pofoeYq6fq/SoyhVxx4i/eTt41ljLWPP3G4DY656rbR6jlU3hv6+w27p/Crc+Wah5OqHjT2aCmOow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2wIt/CziTonBtS6UcsoYPSe001RumXYUUJTljzrpPu8=;
 b=iq5+VU2AwYjq6/1STEf/vROBUamwEU6Qa29QqVHGDIUSxKTgwKKdUvR7gXfl5NlzeFRf2iqKIc51i8USqqbRzr9eyhcQwq7saeq6+p4guENdbxZKtuLXsr+RTBrfKSB5UrrJkEBZpZ1fQzwCL/H0AGieAjgTFNUL99AS9DiMbresYWjMH8xItHGNJezukTKPKBpm3TB91U9n2gymbhgYyKoaVcr987pPy1Ar5d/BeRXm/qLfD3jOBaoLaE/P1BzQvYhe7Z4HAhcj2dQv1tSXX1qE4Y/PVfgrxDW5d/4quFgMFn3FZ9CMgPtUPVFoDfRTsXtHz5564C56DeN8T+CcUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2wIt/CziTonBtS6UcsoYPSe001RumXYUUJTljzrpPu8=;
 b=Orr03XlM1+BNQcVDwsuVRUV14iBx0z4WgbPm4gDf7hjdTVccZ/7JG/aNMnPMm4UQE/mERFvjSPbtNl3D9vsYZ26qRFVzY5EguP3+QLRkWSD+xeHQLnFv+7ZSwoFXIGQk7X+KypgWHjgnUOemkACueOVSaxEqTzHtb/9k4tT3jyd6aHyfjIEglPwFzvVegtxnFNAXtGudYwGX9XSpVxQ4cFLHgldFf7Oo3l9Kp1R++sIxRTlNioHG5JyXLG9K+zSrzPBeQMJGU8R5WdGWPLdCxMx9kfaWIfpguEFGMq49HJVLoei3UVbrDh0nUUJI3zC7ykcR37c4cxtkKHN4XEjgOA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by IA0PR12MB8984.namprd12.prod.outlook.com (2603:10b6:208:492::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Thu, 3 Dec
 2026 12:09:54 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 12:09:54 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 03 Dec 2026 21:09:23 +0900
Subject: [PATCH 06/15] gpu: nova-core: firmware: add the ucodes firmware loader
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-b4-r000-switch-v1-6-b1463ec6dae2@nvidia.com>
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
X-ClientProxiedBy: TYCPR01CA0179.jpnprd01.prod.outlook.com
 (2603:1096:400:2b2::14) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|IA0PR12MB8984:EE_
X-MS-Office365-Filtering-Correlation-Id: 60c12ced-23bb-4d8a-72a9-08df513656f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|366016|376014|1800799024|7416014|11063799006|6133799003|261009223027099003|18002099003|22082099003|921020|10067099003|56012099006|261026121527099003|261102123227099003|261022115727099003|261022113327099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: r8ohH0YSQ6CfPGAiMV8A0C9GbP745tJ9d8D3qUQOuoy5mKki52eMPZWx4TcyrppUNdIIefpI7e7RTfOQYgU1B5wRbRNjO0vBTIKoBuZITvUO3UBUVG9tQ5Ef5TkdMJA/4OXeN+BkfA/yDM2O9yndSfEWVn7WJnPW/jj9idZ7h8BKiJofsZOu9OtttwLRwDc7IvQ5UDW438tVOSEYiQRWwy363Hdmjeq/9CT6rZC7h7a0Im+gnLlmAmFlarLMYebN94AGeezm+eglkORRTcokTGMO7Eq90WsQx1Khry91kyINufUKXBONK/yqTcEX3KcLQ7EFstMecAMxdbXpDA1IMsna5CdLU8u1lkAXPF1+mUJ2ro9pWeo6SD+ACUa1TUcSHTUqSbGg1Czbo03FxkDQm8UAeuXEm0CqeoZv3WgK/ZHTxmqKOEQUVj+tU2Xk3iwaPy4xkx6eQlNVzM/aaJL2eaWmRz9/ywt+Iuy9paUpd75RK7hahXD8mro8CQ0Ml9nZjb54ZdlwLWXrPoASrCrJLZFTyokqbdd9+SS7KfVxZDCreS2xlR3CA+9oFU0iIdHuUAc9yHVYojQ0FKEwCnT9ekPW/GE74U9d0+GSywh2Nmmv6cIAwQd1uXdMITCc51+fJIidEX4uAZbasTbTea8Z4y26V2kuzn8SmniFRZtEDvjZy6J66orf+HoHzmIT95w4eXGClVTro9MfFKE8XS3E9g==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(366016)(376014)(1800799024)(7416014)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261022115727099003)(261022113327099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aDQ4Q3RBbVlxUE1sdW1Md2MvT1Bia1hnYTJ4TTBvU3Y2NXhrTnRFSUZUOTlX?=
 =?utf-8?B?NWJDanNmKytCcmhZOWZ5TjhlZkR6cXJDZjlVSXJHeGpDQ2VCaTJQd1FnRmJz?=
 =?utf-8?B?N3hDcUVtQm5HSEc3V05DalhsdGFzUUQ0SWh6VnU1UWxVTFNDRHFOMXdwOWQz?=
 =?utf-8?B?c0tFK1hXRjQrRUdRMzhQODNuMGsvb0UrZU42azM0OXdBTTVlVmo3b1VTOUk1?=
 =?utf-8?B?Nm5MM2hIZlVPS3J6RFQ2THkwSzVydWk3eGw3enRmMWJVSC9oTS9TMnY1QzBU?=
 =?utf-8?B?ZU9FWTlyaTdoS0hWdlRzaEZkYUI0RjdYamFpWjlieVhGY1RZOHpldlpyTGtm?=
 =?utf-8?B?ZEpQd0x2Yk5PcmFQQi9BKzRPaE91VlY3azNtUmIwdEsyOXdieDlRK0xrc3FI?=
 =?utf-8?B?QzZ3OENEYWJEb3RQdCtyVUNCeVZVcXFmT0M1N0UwOW9KMWtxY245eDJxdEVF?=
 =?utf-8?B?eVJPMllNRGd6K213SWIvdUxOZ1p3NGFyMFpVSnVJY3FQUmNxWGlsTHRleURv?=
 =?utf-8?B?NVVtcElnUFBwd0t5cTdLRm80bU1uYlA0VlBSbFcwRDFrbnZyRUp0ZW1sSUxZ?=
 =?utf-8?B?dzl2UWVzTWgrTE1id05EaisxS3dFalZzUzRjRFBEMWZqYXRoTkZ5VzdONlE1?=
 =?utf-8?B?bXkwWFdPOXJKanhINUd2RlJ4RWtxNjFQMG9ORXJ4NUdkR3prOGxGTENpM2RU?=
 =?utf-8?B?SmJSc1o4cmlXQmhPQ1d2Y2traGNZWmpqaFcxSkJzM0tMbkNqUmQrSE1uM0ZN?=
 =?utf-8?B?NGprRFVPSDViUEZ1Q2Y5c2F6TTdFaW5NNFI0NWhWNG92MXozL2lTNHI4ek5r?=
 =?utf-8?B?VTVuSlRsNC9mRXYyQ1RjYWMrR096K1dsS1ZuNzNjWmhqeGkzcllVYW02emhs?=
 =?utf-8?B?T1U4Vm1FM0xSNUI2eG92WHAvSjFvbEcvRHVvblE1ZlB3RWhBcWxlN29VdlAr?=
 =?utf-8?B?TU9WR0p0MHY5S3BHeXhVZms4Q09iN2dHMGxvY0tFc1ZNRkdJbk5lTVlOdHQw?=
 =?utf-8?B?MXgwcVlSVVhXT09Oc2lBZEc4Zld2b25iTTYvMHl3aXBSK2UxbUNtL2dOYVAr?=
 =?utf-8?B?dDZQUEJuZjNOM1hFNXc5ZmRmUnlWaVpwQkUwSTdJUnBVdHdPYmpBWU1HWXhJ?=
 =?utf-8?B?WGJOd2FjaHAzY2xZSmpUS2RjQmxnVU56amFlYlRnNHFSK3VTZHM4MXpLRWdI?=
 =?utf-8?B?SmFvSnlCd2JVdk5xWkNrOW5ka3NtRVpISnBPVGp4cW53cnNwWG95THdLZjF6?=
 =?utf-8?B?SEFYWjhBMTAvYlIwOWQ1MGJkSmdCamxaZnFLK0FIWUVkcE1FWlZQa2ovS1BE?=
 =?utf-8?B?cU1wSFBxeDdmd1gxbVBCTkM0NHdYTTM5SGtkM0U5QTJzQlMzS2I4YlhHWVVC?=
 =?utf-8?B?Skx4NGZiR3FQVk1xckxvL1ZnVmtLYUJ0cytGZ1NiYTJ0VmRGOElSdllhSkU1?=
 =?utf-8?B?aFl4T0V6U1cyVkNFMlZjc1ZYcDQyR05NMVlQb2RoOTdlelFXRHVSaGc1SzdK?=
 =?utf-8?B?TDZIYWxLRkhtSnMyRDUwelR4L0pDaWJlR3JIYTloODNUM2J5TlN5SFZ6Y2tN?=
 =?utf-8?B?VHBpa0JwS0pLMzdWWFI2VGN3V1VkcDdZTmE1M3dZS0tMK3JXTlF2UWo4RkhC?=
 =?utf-8?B?RmxkV0IyMXg4dFlaTDFUekNjUmF2enc0VXpvVzM3QzhTOCtIeDNQUzIvbTYx?=
 =?utf-8?B?RjJ3a0FWV25jQUdTc3lnS2puME0yazZtT2F0cUNXQ1ZGVTRYZG5xTnRtOENl?=
 =?utf-8?B?Nkd0aHBMV2ZFZ0V2K2FuZnUzTGx1Z0ZXbUFEbXZUQ0RWdks2QUYyb1o5K3R3?=
 =?utf-8?B?VDdaNGRsYTVJTjZVODMzSVVmNmVQL1U2NWZLREFtczAyNUhWYUdlV0VEZk1y?=
 =?utf-8?B?aHEwajA3Q0xmZkMrSG9GMUhvWHRDUVY1R1FVRTdYRFE3RHZRanRMMDk2OEho?=
 =?utf-8?B?UEtXVDZ2Z2N3bjU3V2tHcG5pQTJiVlNsbXZGWDhTRGNLYTlFMmVGZWhHazFs?=
 =?utf-8?B?aXVNYnZsVGpKRzNJV3FZSUhyVGZ2dklzWHZsSFpWQlpmRy9TbityZ1hqdVRn?=
 =?utf-8?B?Kzg2TFpURlUwajNwRXJJV0J4RjFwQmJiNTVndDRrcnYyMkRDRjlhOEV3b2J2?=
 =?utf-8?B?WFIvbCtZSEhxeU43aVo4TUtCQVVGc3gvai9NYnIvb25PVkQrT3RtM1FSMTQv?=
 =?utf-8?B?SjQ1b3ZLS1FYMEEydDR4R2hxeHdTZithUDRQQ0dFZ29VekVZQnAxaFZWaUZI?=
 =?utf-8?B?VVI4T1RRLzJrM1ZZeDdjYStxOW15dGZ1MDlyUDIza3pDVUl5RTFhcmo2TXNI?=
 =?utf-8?B?SFA1Sk1NVXZHQklKMGQ5MGlQUzJmeUJKYmE5RUFqUjZad0RUWjE0dHpDd3p3?=
 =?utf-8?Q?fERPeHD+4/BUDc4IwZ4drtxVL9DPwl9zSmLxUUh8eej5O?=
X-MS-Exchange-AntiSpam-MessageData-1: J/oh5Wuw33EsAQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60c12ced-23bb-4d8a-72a9-08df513656f7
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:09:54.1577 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: of5ap3VhdcJSBOsVbiCegGfcmoWFNhb0O08W/w7tlWLm3EPilXahabitf3w0vRHkK4cvLjsfj8BObKOMfiwblA==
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

From: John Hubbard <jhubbard@nvidia.com>

The r000 GSP firmware includes a ucodes image, microcode that GSP-RM
loads at init time from a buffer that the driver maps for it. The image
is described by a TLV whose FILE tag names a separate file and whose
SIZE tag gives that file's length, which is the convention that the GSP
firmware image already uses.

Add the ucodes loader on top of the TLV parser. The loader maps the
image through a radix3 page table, as the GSP firmware image is mapped,
and the image is required on every chipset that nova-core supports.

This is part of the r000 support, and dead code until the switch.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Reviewed-by: Timur Tabi <ttabi@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/firmware.rs        |  1 +
 drivers/gpu/nova-core/firmware/ucodes.rs | 66 ++++++++++++++++++++++++++++++++
 2 files changed, 67 insertions(+)

diff --git a/drivers/gpu/nova-core/firmware.rs b/drivers/gpu/nova-core/firmware.rs
index 97d6b1d83967..7b216dff1d30 100644
--- a/drivers/gpu/nova-core/firmware.rs
+++ b/drivers/gpu/nova-core/firmware.rs
@@ -27,6 +27,7 @@
 pub(crate) mod radix3;
 pub(crate) mod riscv;
 pub(crate) mod tlv;
+pub(crate) mod ucodes;
 
 /// Structure used to describe some firmwares, notably FWSEC-FRTS.
 #[repr(C)]
diff --git a/drivers/gpu/nova-core/firmware/ucodes.rs b/drivers/gpu/nova-core/firmware/ucodes.rs
new file mode 100644
index 000000000000..153bb5172903
--- /dev/null
+++ b/drivers/gpu/nova-core/firmware/ucodes.rs
@@ -0,0 +1,66 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! Loading of the ucodes image, the bindata blob of microcode that GSP-RM loads during
+//! initialization.
+
+use kernel::{
+    device,
+    dma::DmaAddress,
+    prelude::*, //
+};
+
+use crate::{
+    firmware::{
+        radix3::Radix3,
+        tlv::{
+            request_tlv,
+            Tlv, //
+        },
+    },
+    gpu::Chipset,
+};
+
+/// The ucodes image, mapped for GSP-RM through a radix3 page table.
+pub(crate) struct UcodesImage<'a> {
+    /// The image and the page table that maps it.
+    radix3: Pin<KBox<Radix3<'a>>>,
+}
+
+#[expect(dead_code)]
+impl<'a> UcodesImage<'a> {
+    /// Loads the ucodes image that the `ucodes` metadata file names, and maps it for `dev`.
+    ///
+    /// # Errors
+    ///
+    /// - `ENOENT` if the metadata file is not installed.
+    /// - `EINVAL` if the metadata is malformed.
+    /// - `ENOMEM` if the page table cannot be allocated.
+    ///
+    /// Errors from [`Tlv::load_file`] are propagated as-is.
+    pub(crate) fn new(dev: &'a device::Device<device::Bound>, chipset: Chipset) -> Result<Self> {
+        let firmware = request_tlv(dev, chipset, "ucodes")?;
+        let tlv = Tlv::new(firmware.data())?;
+        let image = tlv.load_file(dev, chipset)?;
+
+        dev_dbg!(
+            dev,
+            "loaded ucodes firmware v{}\n",
+            tlv.get_string(b"VERS")?
+        );
+
+        Ok(Self {
+            radix3: KBox::pin_init(Radix3::new(dev, image), GFP_KERNEL)?,
+        })
+    }
+
+    /// Returns the DMA address of the level 0 page of the page table that maps the image.
+    pub(crate) fn radix3_dma_address(&self) -> DmaAddress {
+        self.radix3.dma_address()
+    }
+
+    /// Returns the size of the image in bytes.
+    pub(crate) fn size(&self) -> usize {
+        self.radix3.size()
+    }
+}

-- 
2.56.1

