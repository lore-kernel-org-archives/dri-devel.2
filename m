Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFA1606A69E
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=C5m+DEuR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D154310EE24;
	Mon, 30 Nov 2026 09:30:49 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012043.outbound.protection.outlook.com [40.107.209.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F74E10EE02
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:29:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xvkRA/aExMZ4VhG/me5zISIA1ADKeG/P15KCB3XnYwni25sOsFjtqgVeVZINEMXv94OAhZ8zmi+MLODXjx6UITrNII4H/E+WmjQQ628S3anWdV7jhVBP9qW/45NIJgiZnRo6qOT75tjb7Wa3VlkZdJNDBnc+I+m3xSOr39xaqVAnE5Oj4VVvb+rds8Hlb9WH246efLRh4IwPdEIAQa4MfvQd6N2bmv80eu3R5r4cVboeugMde93nZ53G0z7RKeBm110yNb8hno+asRN10VqJeEc6yR84dH2V1zny/dz4W8GPuCSHvk1n4mheJ+A0Kt0uNnNVYoMFYsFqDEeiYXF4Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QMZX3NjE707Wfj0GamdCBXAFwmK6CK7N7i1BqgNdALE=;
 b=TQolh4r0qbltcy+Z6iEnKbvccQzlSS3Cyi0y1mjZ3OcUKxAvTqjsk8o6LzliuqLS+y8ojp1Oi59FAQgAfn7NaS9U+Mrrq78Ccqp659a2YlXu7F3FkZkYWxmEzWgCJm1jpQcSU0HjG5QCt9p4e0OEW9VVQBkZfabKG75/0CJL8t/u7341IcS/H+vQDIDCMjoVtDKl/HktN9onuWXXw21BKKWyemS8JgW1XAdsZbuF658kQ4XmECjeCDKZf+Vfcf4WxgNpnnhUiTFAzI+3cqDHrz75xb8bCbBKtMdDf6/xbpfJJ2VjPAUCqy10TUZDYkvpZIUg56iuoGUr9sYfks7pog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QMZX3NjE707Wfj0GamdCBXAFwmK6CK7N7i1BqgNdALE=;
 b=C5m+DEuRP5APRwawUd/pHFYrMuHyLrKEVJUccoaE/INI6gyjlaKQjShtkMMyD+ijBVfOjxWLBVeRUp7UlXgAoYuk9D3RLMhYlcTMjQ4UPhlLXMksZFNdeyoZ+YNGc1Fc0iMRLwVTLE2ywlZ69SLL7rDGclj6x2IMeKGpPvQisKGbSO14NUZfV02QJQ6YoBYpw5Z3V9xfdpT2Ny7Bw0Dh8Rs8x3yaBg2qGSne/VAIUTpRxoS80Z36O+OyAbxNfQkgHNYAA6GQ0cwARaipoXa205SR2eXQ4Ju2A8MsksK0IiWj8pBLpucBHFik6IPC5rCcjuWSjVdNJShW58SvvBXSyQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 PH0PR12MB999113.namprd12.prod.outlook.com (2603:10b6:510:38f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:29:18 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:29:18 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Mon, 30 Nov 2026 18:28:34 +0900
Subject: [PATCH 10/14] gpu: nova-core: gsp: fix resume_gsp_rm()'s error
 messages
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-falcon-v1-10-cb94f87b5674@nvidia.com>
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
X-ClientProxiedBy: TYCP301CA0007.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:386::18) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|PH0PR12MB999113:EE_
X-MS-Office365-Filtering-Correlation-Id: eb4e9884-1b6a-4a1b-3a50-08df4ec46861
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: skuXgy7UaD6seYaaI7wYOAmb7MM4EdGD3osZdC9SPqNfTcs+GM5z3bfN9NwNNUAuD/KuPqj974QVJaDV94eq7BIcj/xdgb7MNSpIqh4Z8Iq5wUcfL2OEUAqVIeMnFlhqyCf95dNmNqZx2EpuFSpdtT9PoXI5/xLmBIiz1m/yKKRslpHhw2Xa4xkX8yJQ8BtbMKA/XBp08IWq5hOzyBZo1mK9mGfL78+ERRvtscvsi3FY8mroR5HGrMm6/bypQZUpDh3aPEv7DFN73cQsZfCfCgPBqNApnM8iMuJeetP3Y4dsWeeK156D2V7EozGhzfDP2irRCmOd1fmO8z0Hx/oV9Fid8eO2Hur+uHI6QGTMowHdLjYOzvoPPuXQWKREWd2KpHyHfLArir6L1/39oMcLZPZq9oN8Q10LGJieaBykxCV+pZSrTS27LoHyIyhE4my2QY6uoYIa9ZBS6a8jLVFOeQBxeYGcWWyXyAvVll4IupYGd9Wyv/mhASEsFf1ozDvgTW9NbVXS1ocjMXuQtsJTq0HqfDJGTM9eQjooz4styCyWTi78nv4jJ0jPvP/Qg4y1ktQ39IzW+9NccxusUsybMb9j4KF6G/7NT6Go1HgIDZe9gmON+lBZ0CJiu/UcLDXimXLgkbJ0q6OUV5ZXi6Ao9yAm1kd5S4lEuhxTLx3SNho=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eWYxVDlZOUFWS1lkeUlYNlVDditEbUQ2SUtrM1l6VDVCOHBEQko2Tk9iYUdR?=
 =?utf-8?B?TEt3Tm5wMVJJUFNwOU5YRzNYV2JkaHBYRkZYR3VWZ1dZY3FHNzJLMTNYMDBJ?=
 =?utf-8?B?UUpzeERpcTRTRC9MOE8yUTNYeGR5bTlXT2Y0a1EvdEJxWjNPdkRSZUgwQU5T?=
 =?utf-8?B?YTRHOUdtWC96Vk5YQlpjRHlUOUJiUm5IUU1ZWE1TcWVwRDdlemViYUJ3TnJ4?=
 =?utf-8?B?bTNVSXFlWW4xOFE5NFBoWW95eDByVFV0clhjeVliUkFrK1VxdUQvelpzcGJn?=
 =?utf-8?B?S0luWklhWmpVRjZGMHdBb2hFNlg5SmVTSlFTcG5PRW9xWGt3aGZTWHNVUzBZ?=
 =?utf-8?B?VTNtY29TKzdlc3VpNjgvaWgrUXMwTm9WZ0lOMWlldE0rcU5LOFU5ZXBiamt3?=
 =?utf-8?B?eGlkQ2dFS2syN0hLVHREMUdGVDA5dVRzaWU4M2RpK1dVMFQzZmcxZTEzVC93?=
 =?utf-8?B?TEU4ZFBXZXhQbXp3TEtBRDA1V1pEYXZCWHJZS05qR2lwU3gwWElWMHpqUElV?=
 =?utf-8?B?SnEvUnc2OVZTOFRaMGpYcnI5WlNFT2JzRWR5UENJQ1lZcjlUQ3FXSkx4dzNv?=
 =?utf-8?B?VVNQZHdYVSs5R2dNMzVjNnFwcmtTK2cvdTlBSFo4bEE5a1lESW5DeXEyQ2Jw?=
 =?utf-8?B?T0xMc0g0Q3NGTVczMDZXWUNEeU9FdHdhc1NlRitSTXZ4QjRsdWpLM1Z0SUQ2?=
 =?utf-8?B?MW9tUkQxMCt0aUNrOEJKMTNXU1RDbklVbjN0SGhDWERraHdIMGpnTkRwSER1?=
 =?utf-8?B?YlFWNmw4bmsxMExucEJPOGtiZElnYXRuNkxsZ0IzcHhKVzhkbForb3p4dHJm?=
 =?utf-8?B?QTRyYWpNWldSNjhlTzF5VnR5d2ppQU92QVh4V09hMGFXWllqL3VqSzZRbWtR?=
 =?utf-8?B?UmlHcENGZlJUcFhWUC9vSjVHbG16K3RGNXlWKyt6YkhwVWR6V1R2V1k4OGhZ?=
 =?utf-8?B?VThXeVRsZ2NrMmJTNGpjUDREUldjNEd0TDRFWStEVzFaWEZsaU5DOStGWnZ3?=
 =?utf-8?B?Rk5XajNYTmdLTXlQaGRpdUZ2WUN1U0M5aWtiSk9PYkliRTVDdHhKY0Vic0Fi?=
 =?utf-8?B?T1gzVno1NWh0VXdnQkJjVjcxUDJtQ1VPalROa1N3UUlOUWljMmdLdlRzMGdO?=
 =?utf-8?B?STBXYkRoOXNaa0NEVkpXbUpWVjBTQXd0UTA4VTdsaU5JTGk4bWthMlg0cDRx?=
 =?utf-8?B?WWxuejNSd3NoWHdCU3BwTTh2cnV0amJDd0dpczNJVytlODV5SzI5YklQeVBj?=
 =?utf-8?B?a3BqVjBia3hNV2t0Mm1MUldzSS9zMkQvc0l4ZmNzSlFGT1d5NVBGdTJIcFg4?=
 =?utf-8?B?b0VJY1Jnb3ZkVER4V3lMYjFCQkhYcGVLYzZNQWlZL082ZkRqQ1BNa1B5SzFT?=
 =?utf-8?B?VW5PVEhMbzFWR01CcXUyaGhibnlFczZubmZkYlVnVU1jcmxiQ3dFMVpDRVVW?=
 =?utf-8?B?d2ZqYmx1a3RsNE5JK1hCYVV6NEFaSEZDc0V4VDVDRVNudHBKQ3dzQklLNEF0?=
 =?utf-8?B?SUlGQ1BaV3dMT0ZCcHRFZy92ME1Sa2p6U09QNXFEZmo1UWgzdmVvS0pXY0Vy?=
 =?utf-8?B?cG5Tb0pjMHR5RlVwcjJDK3JzYlhxZUdYWG84cVJxR2szV2luaHlrN3pvYm5U?=
 =?utf-8?B?ejVIQmlGRnJTdGZGMXkrM0JVb3plUDNqcVplakg2Ni91Qzd3ZVFPbkdkdU91?=
 =?utf-8?B?czZjM0IxcFRBbDZOZVhReklKb0lURGtxeW9zVjZDNkQyYnArTGI2c3g5N1g4?=
 =?utf-8?B?MU9ESStxMUpXVEk0TWNyYjVNWDdTMjIvUnBORWViNXBIcVdzT0h6bEZUcTJa?=
 =?utf-8?B?dkh0K3NFUk9RM2dVek8zNmVhOENZMDZqc0FaOTc0TVcrbnVFUi9JTU04L2R3?=
 =?utf-8?B?Wm9qY0JkNUxBYnFrUWRqenFERWJVZWpzN2ZoUGF5NUxydCt6dGY0OENkTDVT?=
 =?utf-8?B?a0IvWU1DZzZyM1B5Z2xZSEp6R1Q1Sko2NTFBZkZXTWdrOHovQ3JpS2VMSFFo?=
 =?utf-8?B?ZzliN3lJYlRDZzZLV2RyYXlHcTE2U0lUVURRWnl5YzBDVnRmVzFVb3pJMnlB?=
 =?utf-8?B?SkdkcGVsSnZIUlBYT3ZSYW9aY0lPcmZ6bUVQZ0Y3bXhWSXJZaEhRVVBmMytT?=
 =?utf-8?B?b29NUjJyODdWdHZoWWRudURKc25UV2tKbVZna01pWDdKckdEYWV6ejVUNEdm?=
 =?utf-8?B?a2R2cG1UKzFFSFZRWUwxQTJCMEM3S0tZeTNMVGkvSGhGN3BGQi80eEJPZTVz?=
 =?utf-8?B?VmdUYjRKNS9lTVMxWkNNWFZQMVdvbXlTdW9ocThWTi9scjYybUtIUnAyRGd1?=
 =?utf-8?B?S3BLUWwzQmx4MU5GcTJ5eUZtK05rUGNvSTNtT2I2a3NpY3VDeGJvY2MySU9h?=
 =?utf-8?Q?Nou8OkRmjktDMwNKoXWflTbwgXRDwQ+PzvJFDq2oMoU0b?=
X-MS-Exchange-AntiSpam-MessageData-1: /Zknzr5yF8+iHQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb4e9884-1b6a-4a1b-3a50-08df4ec46861
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:29:18.3553 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EMGkeM91rs8eFzE87948MIdyO56fXSknca2VMKEBuPvp6jL4FfyUHmzuxHiJEuCQ/My6QM/NovLQEBCfVcmq2w==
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

resume_gsp_rm()'s error messages have two problems:

* Both messages open with "Sequencer:", which assumes that the function
  knows which code is calling it, and that this will never change. This
  kind of tight coupling is almost never desirable in well-structured
  code.

* One message prints the SEC2 mailbox value in decimal. That needlessly
  complicates looking up the error code, given that Open RM documents
  those values in hex.

Remove the sequencer's name from both messages and name the GSP-RM
resume instead, and print the SEC2 mailbox value in hexadecimal.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/load_exec.rs | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-core/gsp/load_exec.rs
index 68bca8c87a36..ac5eb8b7edd7 100644
--- a/drivers/gpu/nova-core/gsp/load_exec.rs
+++ b/drivers/gpu/nova-core/gsp/load_exec.rs
@@ -55,7 +55,11 @@ pub(super) fn resume_gsp_rm(
     // Verify SEC2 completed successfully by checking its mailbox for errors.
     let mbox0 = sec2_falcon.read_mailbox0();
     if mbox0 != 0 {
-        dev_err!(dev, "Sequencer: sec2 errors: {:?}\n", mbox0);
+        dev_err!(
+            dev,
+            "SEC2 reported an error while resuming GSP-RM: {:#x}\n",
+            mbox0
+        );
         return Err(EIO);
     }
 
@@ -64,7 +68,7 @@ pub(super) fn resume_gsp_rm(
 
     // Verify the GSP's RISC-V core is active indicating successful GSP boot.
     if !gsp_falcon.is_riscv_active() {
-        dev_err!(dev, "Sequencer: RISC-V core is not active\n");
+        dev_err!(dev, "GSP RISC-V core is not active after resuming GSP-RM\n");
         return Err(EIO);
     }
     Ok(())

-- 
2.56.1

