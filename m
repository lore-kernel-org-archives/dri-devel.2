Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD78606A690
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 15:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mm6mqsKm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B4C7D10EC00;
	Sun, 29 Nov 2026 15:12:35 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010020.outbound.protection.outlook.com
 [52.101.193.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A1C410EC00
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 15:12:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HWGlGJ81cwtQ2QklvCpEbnEcQUAZgvgamlSRHkdENRHzGjZcw0xfmJ3KXztJbtXtVhEgqaYDAtYS+i0OIlY16y2WV8p/qNGmTcFs1Df6b70eklVR/nSuU25DVWc06blCaaoEWLTCAy/DL20GfeeZhtScLPhb+JYRdxFOj/LRwNxcnHcuPX91dBXJie+wUSc0j4ZnMfl0sEfbYot92yc0pMXTjQJdylq2TTLUsHACTyTIEoPgN4sruEvw8xm9ij6X48T+D9T9EMQ+9q39IRxEPbxDrtpp8MZW9X6BopQsn45JirbtF2jO0C7m7/Y+VswJK8PO3JKsva2+lueN9w68Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OnOiRJ4lLlOiVIVmT+IdSX5s8wSxi5M8Wmlemczpu+k=;
 b=xx+eqXO4kookKgUwQoZlfsTfEPv0IWUaMYZxMWWU+gt4dH5nm+kw2uVpCS+E8YzF3IOY3p1c2MZfLhtOmFXC+JuKTJL1YydlJ0vjyCOfL4jr7lA7aN91FNT+nvGCLZBL9gg7PYeQYRJ/3QTBgKemjJzueMkXSLWpnX1O1OKHiNKVkLuNwrm8cvxPromNZV5JIo5zWTzgQDgDWd811cksIcVcCOxUdVyCmzeMBkKZWfFPrg2rYFy2ZRaLzwdEhe8Vz4Vy3O05Rr04+KSC3JZKuHxGxQloZBRvJx2ZT2n0PLO8SDMd45+JzpZXp1inUZajUpCXUFwUcZagB9BNF1pUzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OnOiRJ4lLlOiVIVmT+IdSX5s8wSxi5M8Wmlemczpu+k=;
 b=mm6mqsKm2ALjlpT0QD0HhVMJcAhb7Pycygc+oI33S7GIADFMv+KmxWLsJuq3oSdnClpQ51SUXc0EbapLRBDyJcTOZaC6UFTjfkizMLYDTZpFB1MNC5ApKQzto4MBk4vhldm5TGcb4YMbHRY38BP8CRwv6AU4PI2TZbZG6XpFP620WqLQlDDffGdqzbOlLMMvip/FELYtHwfvFVmhrSuatXCCXVcqcX4TJNEEbY4PQh18a38bWfKLTtASfS00i0hVx4kLqwzwtqxrY2yVGZUzoh5EQAWBooVeD/kHo1OlVCJ2AckfF+JipikEpSYjg3CtNhjJjpA0o0nZbb8li/atXA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by IA3PR12MB524589.namprd12.prod.outlook.com (2603:10b6:208:705::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 15:11:42 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Sun, 29 Nov 2026
 15:11:42 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 00:11:10 +0900
Subject: [PATCH v2 11/11] gpu: nova-core: firmware: tlv: add method to load
 the file referenced by a TLV
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-r000-staging-v2-11-afd079026a61@nvidia.com>
References: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P286CA0048.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36e::9) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|IA3PR12MB524589:EE_
X-MS-Office365-Filtering-Correlation-Id: f19eda9b-0737-484b-5a76-08df4e2b1355
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|10070799003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261022115727099003;
X-Microsoft-Antispam-Message-Info: wqirxD13nkBFTGP4T+o7zHDeZ46O4lTo1NgfDz3P8jtz5v5OtTLvZLCYpVQrvoda9u/cenOK5q2G/lOURgzDssHkwVzR31ykZ7/mwtfTtIGoKdCCJVZ08GSC1/Y+vwD2jHSAO5zrdExkNSlas2izGhdpV6ARo7SFV1zFve6kRm9XDbpuZ8asu5qglxrbcRHQb0w9qWa9amzCK3JAT/ByoHEr6WFgMjf2MMxFonoIC75TKVFNFKV2fHNqrQkYOpnN9iVht3KA/gk2vbb+mmMXdr472ZJ4kc3TPZEhOcGlfLKId5CsIP2/obYjA7nXKtixw7hmc9nrvfU44zGp+n5UX+Nkku3cnCCI65Z9P8rOXFtzL8MBpYwt7nKimbYx1EP8rsxxDl2d7afFFjavqVNAzMGMipzcMVuBmlL/zwXcyysvpdmKuYzyoW8M7f7DS0dEfkFidS0egiGUhoQ/FfTnCeXTFKiFzXbrhfUvqpLLYlMzrwGcOg6iKFTjs6qeEsIDFRsO4VZsu2q6hRVsOAQ9mpj6wR6gHchfgk9eArURxhc+e839iJOC9tvTzlXK1oTUFt82viEjEHxZ5Nm8+MSdR9OsUTNAsXMpZXt5TqBcwe2LrmsvFHmEZUtqK0Mmy0HFCTXEgn3NIdBExdFYYZUyyA3aLd9duDBAxfu0sgO7m9E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(10070799003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261022115727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UUlIVTB5QVFHSVRyd2pJTldHclhMMERFenBsTHBYUk1aclhzZ3NKZkFGcnRC?=
 =?utf-8?B?QVpCWlh5N3Y4Y1htRHZtUVlpd1I1YTlCMzF4dUNvODlmZGVpbGcrenErYW1K?=
 =?utf-8?B?eEoyQVpJQWRPT01pdWZlL3Q0aGlQckRaN0I3amNtSXRoWjdMR2xORm1yZmxN?=
 =?utf-8?B?UjE0b3VVbHdPZE1WMUd0WnZBUTlJQjhmajNXLzYzZlFCbC9GS0txRENoc0Nr?=
 =?utf-8?B?LzZONnJuQ2c4WVVvUURPSk5reTNHZFFIYm01RVI4VkdvdmF4TS9pbjB1NjRy?=
 =?utf-8?B?cjFwdVpYUVlxcHNRcDQ3ZVRpMStnK0FmRFJQSVB2K2V4bC9FMDFzdmw2TURX?=
 =?utf-8?B?bzNpK3MrS3V6Z2tlSGVQcElwY01UUGxVbmVmSEUrT0RkQ3lXbjFXcVI1cUtj?=
 =?utf-8?B?ZzlrdnR6M2ZqRXZ4KzRMNzlPQXU3SC9lWE41MktUbHBKTHpXbkFaRHhxQkwr?=
 =?utf-8?B?djViUkFCdjYwUGhGUFdJblJvNkZ1TVZGbE9OTkNONm1BdUYvVXBuMDlCSzFz?=
 =?utf-8?B?RlYyMXRYL3Nra2ltcXJ5dWsyd2hENkM1T1ljUnB1aURFbWFLbTMvNHUvd2VY?=
 =?utf-8?B?WnJMTXNwOW5pVWJPamVhNVhYSVpQRzdTM3hwR2tSR3BWWFdCT3pnSHB4SFkz?=
 =?utf-8?B?b2ZPUEhNTldNdjZNOU9vVDVrYmlPbmVqUnUrMFZhTW9VeE5xWDZIeWV3V2Ru?=
 =?utf-8?B?cG5qUi93b2RJTmpyNGlsdEhrdkh0M3hQblNEK09YaENmRjNtTjdOemhZR1N0?=
 =?utf-8?B?RUVVUmFSakdJcVlqblA3dHhCN0pJMlJNa1FpTHVqWWlIVFFuWUVreU0vK1pj?=
 =?utf-8?B?d3dpSm8ybWFvSldrQkFvT2pPREg5Q1ZTOENYcFpNb2FQUDk3dW1DZVYvR3NG?=
 =?utf-8?B?QUdIRk9zeXVOWFhFdnJVcnlQSkFsRXNDN3BvaEp0SUp3dnk4bk9OT0d2UDNn?=
 =?utf-8?B?MDFYY09SaEIyTnNTR0k3OUJLZHIzbWVnU3ZDUXN4a2hEZjJQUWtQZ3Y1RDF5?=
 =?utf-8?B?YWZ6VkxrWWRWTGdQTFBVRXlnRUZZbDJ3cy9XWVd5NzVDaDZKV3hqS0t3bTF2?=
 =?utf-8?B?bklWTnJyLzJBNFZPVWkrWkhrT0dIREdRWlpEenFsMzlKK0VUT1RtanlwalRn?=
 =?utf-8?B?aU9EUGdsUDZGMCsyYVhtV0oyMnFndEhXdFFQSFpHQjIyODNEbDhkQzRoZFpQ?=
 =?utf-8?B?MGRMOExTNUhuc3FzajltdzdoM3RaUGZPd3FHSWk1QXZ1Z3JTZHM4Q2N5Y2RV?=
 =?utf-8?B?VnVRd21PNWdCNDBiM2t2WXBuSUdCalh3aXZJTTdVUDBmK2l3UEJ0ZGRYWUx5?=
 =?utf-8?B?UHhxV2JyUXZ5eVRPbS9TRmhzL2p6dEl5cXpQaUc0dmcrcUh5bDd4dTNnME5O?=
 =?utf-8?B?cHlneTdRdUt5RTU5aGN5WGl5L29COXdUV1h2V2F0d0ZzYkY2R00wSkRzTUhl?=
 =?utf-8?B?a2JUSko3aVNrNHBjUUxWemFwL2FRL214UlF0VDhWVnpEZGt5SERNWnVVSGZY?=
 =?utf-8?B?YjNwUzBXQWNtM1g1WE5OcUxmYmNlaWhhUDBobTZVUU54WTNObWxHN0lNdEpD?=
 =?utf-8?B?dXp6Q0ZUeG1kWmpFNGp6U2VwZUs5TGJpTFp5SEpRSXdIMlJHWi9PczZrSHNE?=
 =?utf-8?B?eUxQVVFHSXhlK3MzTFhhSXNWNXhqRExuRkxxVXltTUd0Z1hyR1NlQlNHOSsz?=
 =?utf-8?B?VFBqMGM4UXpCdTM5NmpOTnF6c0h4U1lxeURIUDJRMzUxeUEzdnQ2UzA0TFpz?=
 =?utf-8?B?dWowdVV0dk9ZZUNyOFFTZExWeTRxd0U0RW9NK2NuSEpEdGViMUZNc2Rla0p4?=
 =?utf-8?B?QndKVnhvcitRNXpxME1hTGlNdVJaM3Z5MlBscEpkTnkrOWMrNk1RUXNJVDB3?=
 =?utf-8?B?RFlIMjZwb0UvZ05vWHlJYkxKS1Bpb0xSRkV3SFBKeHlEWnZ1cE5QQlZsa3BS?=
 =?utf-8?B?UVZzYXNaVXpnUHlRTTVSeG0wSGJ3ZzRGSm4yTUFyY2lTTlBSTm1SQ0lTZnN1?=
 =?utf-8?B?VkdvZVRUWXZ1eERGQndtaXNaWHZLbHJ2cXdhL2pmNFRiL1oxWUhtbzkxZ09V?=
 =?utf-8?B?Z201bjMzanNsN1FHSWlRL0hlbGpOZEh6bFJTMWM4MVIvdllWdHAydE5TNlZV?=
 =?utf-8?B?K3g4dkRJOU05YWFiQ1hQRVlrTXY2TW5ZTVMzKzZpcnF4c1R4elhtM0Z2MDBD?=
 =?utf-8?B?NjVnNUxtd0ZvTmcyei9SVDNpS21ibzN5bDBjbUk4ZTlKdEdBVzRSR3dZUkp6?=
 =?utf-8?B?cUlqOUdxMUFmU3BmYVdmVFFCMFk4WVMvYVRJS0pnNkhxalhEdmEwYjBWMGRG?=
 =?utf-8?B?QWtSSk5XZktaSjJ0MkZuZzFIN3NYSjRFTVREa3RicWhaQVBDdVBlRFcwV1VM?=
 =?utf-8?Q?xL7zYFkFBvO/DbxlDSHjEl+9j+0ILxE3GlqSbkUvGwsh0?=
X-MS-Exchange-AntiSpam-MessageData-1: 2S9HVG383EeQmA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f19eda9b-0737-484b-5a76-08df4e2b1355
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 15:11:42.5748 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MO0J0Wa47zqQX86GtsWkWX6pVrXjQ/dQ1xqyKNiEzNA1Qxi2RANCdIVS/moHam8HrBu2wq/LNAbmg44s+sW3ug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB524589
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

The GSP firmware TLV names a separate file in its FILE tag and gives
that file's length in its SIZE tag. The GSP firmware wrapper reads the
two tags and loads the file itself, so no other loader can share that
code.

Move it into the TLV parser as `Tlv::load_file()`, which also fails with
ENODATA when SIZE is zero.

The r000 ucodes loader will be the second user of this.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/firmware/gsp.rs | 15 +++----------
 drivers/gpu/nova-core/firmware/tlv.rs | 40 ++++++++++++++++++++++++++++++++---
 2 files changed, 40 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/nova-core/firmware/gsp.rs b/drivers/gpu/nova-core/firmware/gsp.rs
index 341a8b19aa38..a2db7b6ba131 100644
--- a/drivers/gpu/nova-core/firmware/gsp.rs
+++ b/drivers/gpu/nova-core/firmware/gsp.rs
@@ -6,9 +6,7 @@
         Coherent,
         DmaAddress, //
     },
-    firmware,
-    prelude::*,
-    str::CString,
+    prelude::*, //
 };
 
 use crate::{
@@ -20,8 +18,7 @@
             Tlv,
         },
     },
-    gpu::Chipset,
-    num::FromSafeCast,
+    gpu::Chipset, //
 };
 
 /// The GSP firmware image, its signatures, and the GSP bootloader.
@@ -48,13 +45,7 @@ pub(crate) fn new(
             let tlv = Tlv::new(firmware.data())?;
             dev_dbg!(dev, "loaded gsp firmware v{}\n", tlv.get_string(b"VERS")?);
 
-            let size = usize::from_safe_cast(tlv.get_u32(b"SIZE")?);
-            let mut fw_vvec = VVec::zeroed(size, GFP_KERNEL).map_err(|_| ENOMEM)?;
-
-            let chip_name = chipset.name();
-            let file = tlv.get_string(b"FILE")?;
-            let filename = CString::try_from_fmt(fmt!("nvidia/{chip_name}/gsp/{file}"))?;
-            firmware::request_into_buf(&filename, dev, fw_vvec.as_mut_slice())?;
+            let fw_vvec = tlv.load_file(dev, chipset)?;
 
             let signatures = Coherent::from_slice(dev, tlv.get_bytes(b"SIGN")?, GFP_KERNEL)?;
 
diff --git a/drivers/gpu/nova-core/firmware/tlv.rs b/drivers/gpu/nova-core/firmware/tlv.rs
index 7b879f13a61e..59807ca702ba 100644
--- a/drivers/gpu/nova-core/firmware/tlv.rs
+++ b/drivers/gpu/nova-core/firmware/tlv.rs
@@ -4,6 +4,7 @@
 use kernel::{
     device,
     firmware,
+    fmt,
     prelude::*,
     str::CString, //
 };
@@ -13,15 +14,18 @@
     num::*, //
 };
 
+/// Returns the path of `file` in `chipset`'s GSP firmware directory.
+fn gsp_firmware_path(chipset: gpu::Chipset, file: fmt::Arguments<'_>) -> Result<CString> {
+    CString::try_from_fmt(fmt!("nvidia/{}/gsp/{}", chipset.name(), file))
+}
+
 /// Requests the GPU firmware TLV `name` suitable for `chipset`.
 pub(crate) fn request_tlv(
     dev: &device::Device,
     chipset: gpu::Chipset,
     name: &str,
 ) -> Result<firmware::Firmware> {
-    let chip_name = chipset.name();
-
-    let filename = CString::try_from_fmt(fmt!("nvidia/{chip_name}/gsp/{name}.tlv"))?;
+    let filename = gsp_firmware_path(chipset, fmt!("{name}.tlv"))?;
 
     dev_dbg!(dev, "loading firmware image {:?}\n", &filename);
 
@@ -198,6 +202,36 @@ fn iter(&self) -> TlvIter<'_, 'a> {
         self.iter().find(|b| b.tag == *tag).ok_or(EINVAL)
     }
 
+    /// Loads the file that the `FILE` tag names from `chipset`'s GSP firmware directory.
+    ///
+    /// The `SIZE` tag gives the file's length, and the returned buffer is that long.
+    ///
+    /// # Errors
+    ///
+    /// - `EINVAL` if `FILE` or `SIZE` is absent, or `FILE` does not hold a valid string.
+    /// - `ENODATA` if `SIZE` is zero.
+    /// - `ENOMEM` if the buffer cannot be allocated.
+    ///
+    /// Errors from the firmware request are propagated as-is.
+    pub(crate) fn load_file(
+        &self,
+        dev: &device::Device,
+        chipset: gpu::Chipset,
+    ) -> Result<VVec<u8>> {
+        let file = self.get_string(b"FILE")?;
+        let path = gsp_firmware_path(chipset, fmt!("{file}"))?;
+
+        let size = usize::from_safe_cast(self.get_u32(b"SIZE")?);
+        if size == 0 {
+            return Err(ENODATA);
+        }
+
+        let mut data = VVec::zeroed(size, GFP_KERNEL).map_err(|_| ENOMEM)?;
+        firmware::request_into_buf(&path, dev, data.as_mut_slice())?;
+
+        Ok(data)
+    }
+
     /// Return a slice of bytes.
     ///
     /// Returns `EINVAL` if the value is empty.

-- 
2.56.1

