Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5051606A327
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MKbJFz1z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D34D10F0B8;
	Mon, 30 Nov 2026 14:00:05 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012062.outbound.protection.outlook.com [52.101.43.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77CE810F097
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 13:59:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K4qHM6sMThFbBBxFixA++rq5Y4INAdyzf6xfU5e9AnXTIPyJfT+EeF+sa08XHgeYOSBrNsJV7JJwCFZJTgCnlDc1t8QAoHivRi8PGYthxBGySaVp5khu83iIcPfcVUpiuiI/cYY9wmuRLtNAiy5L44luUqCYiPqECxJ3col2vacZ6kLmWgjGpaInDblfwmc6ChusS7GzT5KRTwagD9FOEbYM3s7arJnfl717jkNewUoeW0+8IKXDblVMso/c/NDmykB5xq1elhlFtiCuKN6rWu+QAlUbkbEV8Kit3SFx++fG0OC7fAkM8RnXBlmB3qKXC+0bT1nO696ymyb6Z4koRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F6TyG1/sd6pKof0d0DOHCV7bCXuO/ve0XLOqIZ1RrTM=;
 b=M3XGERfsMOQPRiYn8EsX7zKdlNyuW7WXi5p2noaOrExhlkAmUzgYH2lOr1i/Y7Rjal7rME7vFkzDVrFqg3jCXIQxjS5hhB5XHrX1Vlf6v1gCg0w8SbNAJUDne4YkrYVce/kCFQlEfTupGW7WutbMovoNpgFhEP8Z3JMvvqv2fGztLm7JyuFnnuxJbs2YZurJCbSI0PneW1zTVOqATUmFNjEZxUJEUb56NeIlAvJtwm48YtpUedysl3hX/EhSOy1X2TSLr8+Nr3B0pqsgqxgSnqskLmEk+tkk50R/rEcdeQ63+qnSXVxbjF4jj5Dt0XyqbLAVQ/zDz33Lldzvjt31vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F6TyG1/sd6pKof0d0DOHCV7bCXuO/ve0XLOqIZ1RrTM=;
 b=MKbJFz1z/vl++DYdv77CuHahrTjk1ZyRBMkAJFpInniHD8OE4N4rQCPHVXexH59L+Ms28yb89/Qp8cQtKbocpmXWNZfDIaNxMYkA5nwbodTpR1d3FuYS8/BRORuBX7kAYmu1d9pCTOr++9RMx6h8BKxh3qhgXVk1gBmU6ydJF4twAzDx9sWc+qUkmgX5gmzzcr1Sjf44BQK+26Vuu2KjyQTRscDZQ8a5y043PD3NnDZJGXf4T2OK09cz8Q9GYI3rV3DEfTFql3P4wUywyRliq3HTZdhntfXfT3LirNjfRbSGMsDE5XRrUJZ+nshmNqYCy/u2EfsBlf8ffdpFyQVKuw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CHBPR12MB790180.namprd12.prod.outlook.com (2603:10b6:610:33d::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:59:33 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 13:59:33 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 22:59:20 +0900
Subject: [PATCH v2 3/3] gpu: nova-core: gsp: send the PCI domain, bus and
 device to GSP-RM
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-gsp-dbd-v2-3-63473d4c2bce@nvidia.com>
References: <20261130-nova-gsp-dbd-v2-0-63473d4c2bce@nvidia.com>
In-Reply-To: <20261130-nova-gsp-dbd-v2-0-63473d4c2bce@nvidia.com>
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
X-ClientProxiedBy: TYCP301CA0027.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:381::9) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CHBPR12MB790180:EE_
X-MS-Office365-Filtering-Correlation-Id: af1ad567-4e89-41b3-205f-08df4eea2943
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|10070799003|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|3023799007|921020|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 54kw34LPEZfAhVnY3TK89iBB3HEJH6GvD3+mdR6Hne/eMg3TeuDPSlzVbdl9q0jbKBBkdRMbq3hCa2Cwu4apD1LarNVOGtpOvEvl3A1ckXZjSeAa7JtTmP1SmDXA7KGuW599jg7R8c2/0+EECwx0ObMIOUUq6/FXzg5EPNZW+9BOTisltZcX7w3E6P703iq+xBPfQug0PL4DtyjMi4376ysEH2Wz67G2daHZeYcHHQSg9i3qvSmyRvF2FcLtbZfG1eQIJ31YzzMXo1rxU1fw8weNEiT7/vrcSmxvvxvcxp/Zs7RkB7sNIjfcIfGdK5ESPwKnYS1HYpEIeJijKlACq2UpTIBp81ogKhj4iOHmgICno9j4qojMZTIxy9g3czvQe4mlHTQKFfdlkXkAABSbkCpCUN9x3GWfkW6EJui8SJN/70CfsSM70Io1POKef2w8fMW8cpJRTweKaFru9NB89dSoH998wfGOVS+u4noEd44QWSJ4SFk+149pdNMnvhQVAI/3pgMLUo8LDppvj+0aRegHWzf1Ejrh8zxRUD24FGmytf9GTYOg5TBG1+K+RzXO8KdYKO4wJpTVPLpDUjYBWkdO4X3H6+AtDXJr/dr0eGDLAnt0AQs4da40pOpz57Up2gU7CHUpjuZ8BzbZ8wF5RUmpralsN0CKz3nuw09EwLVzGFNx+9Enm0kThR7hHl1gKVTpDT2ovl9G3zm6BF6T6A==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(921020)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bXIwNTNaMU83Z2lpU0FBK2pabEZyVFVBdW8yWUxGMkVTa0dMaFVxbzlnMHNp?=
 =?utf-8?B?cjlSWWpYVERzbGhHSUN1TllmM2RjL29qR2pKemowQUVIVUVtdEZDeU10b29F?=
 =?utf-8?B?Q2NpRmRzWFdZL1h5VDdPeU9PUDJlWjh3TzlBMDFGQksycnVZOHFsLzZ6VElG?=
 =?utf-8?B?SXpSSnc0SGNubnNsaDJPa0Nmcjg4OGtVVmtid0xXWTlNRmJMajVCNXRxTGpj?=
 =?utf-8?B?ZlIxeitmdU5aVlZReXBFSlZxQ1dhUitCRzM4bTB5UDVoWjVJaTBnRG1hMGIy?=
 =?utf-8?B?YkR4eDlGbDFMTWtwd285L1U3NldTd0Y0bGU3RTBCaFJDQmI0SU82eEVVZDBa?=
 =?utf-8?B?K3A3SE5oQnZwT2tybG9PSTRlYU1Xa2l5QzVZWklnM3Z5bG5BdEhRT2s5ekIy?=
 =?utf-8?B?MElIbkFtZ0lkZzJGcm92Z0tGSmczUnEzemdSRExOV3JDQmxEVm1BeTZMcFpl?=
 =?utf-8?B?ZE5taXdzTVhGRVNDci90d3ZWekRDbXZPUkgva0Zqc1hpczRyZ3FNOW43VkFZ?=
 =?utf-8?B?K2NReEVVTUlmbmZaNVFua09pbGlNeWNVeTQxVmUyeFdpZWo1Y0pxSjhRbEVG?=
 =?utf-8?B?R3FydmZaSUs2d3ZsaEtMYnBmQk5VOVlNd2pDejdzRVVsbmZwNkJoTXg1blFI?=
 =?utf-8?B?cFRPdGI4eTB5RUtTWnhrd0ZZYzhBSDF5Yk9LeGJyV1prTnRuOW5xZEU5MkdI?=
 =?utf-8?B?SjcxaHUwY2pPTnBnNEZUK21ZRlpBZDBBRGZVZWxYdUZvSVBMQWtnS2Q3dFdp?=
 =?utf-8?B?N25Hb2tjOFFvTnhWbnVWZ2FIaFo3cjBkYUFJVlhkV3Azem5KaUxjMHdLTEFQ?=
 =?utf-8?B?VVJNbHNZelhVTGdSUXBrc1VxNGVmRkdsUEFTdHNNa3pHYlBXbWI3YTBHNVpW?=
 =?utf-8?B?UEZ2c2NqaCtVaGJhOEI2QlRRNVRjZVF3TFZhT2xUSGV4OFpwL3haUElyYUpw?=
 =?utf-8?B?WXpCTjF1R3R2N0VLdHJQZzhBeXNUV3RNdUxBR0VyK29rUzQ3cWdGc2Q0S1dz?=
 =?utf-8?B?U0QyUDFTbDBjdGRPOU9MWVF1UmNGUlZvZFNtNFg5ZTM5aUJVaDRyRUFxVHJR?=
 =?utf-8?B?WWphTlZvb3RUa1BXZVQ2bXNBTkpMMVBqZXpmQmNoTStXdjJ6cy9xOXUzVkd5?=
 =?utf-8?B?SHJ1QmhOV2YzOGJHUmVjTEV6UmhYMXU3cFVOS2lldDlvbVlxNU00OWZrTUdH?=
 =?utf-8?B?WC9EdmNDS3JjNUkzWDNCbUhtaTl6QUZodEFwTm5jMG9nVWNiR01yd240Vy9Q?=
 =?utf-8?B?MkVzblZZMExhNlBnRkk4M3NlZU0weCs0bjN5UEowc0dQaWdnK05Wbk03MG1G?=
 =?utf-8?B?dlZ0VkRreEoxbGE0WmxkalVXRkczeit0SnZhVVpLU0lOSkZMcGk3djBJVGNa?=
 =?utf-8?B?N2psKzYzVUcvZVlMRlVWMHZGemF2VkVpUDZJK0JpdVltK2xUTUxrTitZdWN2?=
 =?utf-8?B?ZzlGdHlVcDBOcm41RUNnSUFCQ3ViZHVKajduOTJseXRPR2Q1K3RLWVcxYk93?=
 =?utf-8?B?K3h6eEtqbHM5aHdLVzFjVTJxZVdrbmF5cDQ4cWo4MFJUalN5MW9iMDg0WUhK?=
 =?utf-8?B?V1RTMUVJR1lMcVdIRklkSktYUTNzeVBUUk12NHI5eDFlYmlKbk5iTDlNVnFX?=
 =?utf-8?B?aVVWVWlQalhpYko4U2dkd0ZEbzRWbDZrRXh0SHhoS0YyN2ZDRjhtaWNkZFl2?=
 =?utf-8?B?czBidG1raFVSQk1QRkRtMlh1SnN0YjFWeHJyRVh1WStFWHM5L291aStaTWtw?=
 =?utf-8?B?VEk3Y1lVN2tSSk5uck5RaEFVNmpyNHFXWnlQdVNoMGpEV09IN1JVUVl0RkNP?=
 =?utf-8?B?eEZKSUtGOEZoREFRMGdWV1g4UjJ6WG5Xek5XdnhyMTBMRmVxcThXRWJob21C?=
 =?utf-8?B?MVYraks0RC82T2VqT0RKVmoyN3dwK2FJN0hlWUg1czJ6VWdURHczYzVzS0h5?=
 =?utf-8?B?UnBtWVBXRk9qcUtRaUQwdlFzZkF4d0ZqZk56d0J2ZWxES0NhRFJYTGF1akRm?=
 =?utf-8?B?ZlZsU2dzWllsWDZvckQ4a2NCMU9FYi9JL3lYNFJRY0VQdXlHQUViWllJc1Vx?=
 =?utf-8?B?MzBVRnlKRHRsT2djWjhSU2l0R1lCdGUrSWZPcDgrRWN3VUpRNkpHblJHSnZM?=
 =?utf-8?B?MWRYMXpOMnc0SlIyWTUxOFNMSHU5cE9JN3diRVliVDl4Mi9sc3IyUkNEZFZv?=
 =?utf-8?B?cDI5TkcwZHhhUHo5MnJUS1h6bWFQa1dRekZtK2RvWmtQVWNERXVCTlNCSlFJ?=
 =?utf-8?B?bFRsajMzSFhYcDBBN2JtRkJJUmRvcGJBZDN0eFlaYWNyYXN1Z3JJeTd3bzdw?=
 =?utf-8?B?QUNaY2Z6L2d0OXpDN3pXUU5qNDRBSnZJVFJMMzB6VXIyUVdKUFI1WklCNTFB?=
 =?utf-8?Q?sO1m/SUZ/EDXSOnwkeKz5BJK0oyNG3oWVs1pwLu9mtXAB?=
X-MS-Exchange-AntiSpam-MessageData-1: SHRSKjQOn5FD/w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af1ad567-4e89-41b3-205f-08df4eea2943
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:59:33.3254 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6S3wCKMn1YVlbdBvgZBNdg8JQ9+KuUOSmm/yXAp8vBc7fyWx0+JcNsqm3JERYQUJjGUOeT3ZXwB7t7MeeQQxBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB790180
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

Open RM sends the PCI location of the GPU to GSP-RM as one word, which
gpuEncodeDomainBusDevice() builds: the domain in bits 63:32, the bus
number in bits 15:8 and the device number in bits 7:0.

Nova-core's system-info command sends the PCI device ID in that word
instead: the bus number, the device number and the function number, with
no domain. The two words are equal only for a GPU at device 0, function
0 of domain 0, so GSP-RM receives a wrong location for a GPU anywhere
else.

Send the domain, the bus number and the device number instead, in the
layout that Open RM uses.

Fixes: edcb134264f7 ("gpu: nova-core: gsp: Add SetSystemInfo command")
Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/fw/commands.rs | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 37b89e62387f..a1a5e0d5569e 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -88,7 +88,7 @@ pub(crate) fn init<'a>(
             gpuPhysAddr: dev.resource_start(0)?,
             gpuPhysFbAddr: dev.resource_start(1)?,
             gpuPhysInstAddr: dev.resource_start(3)?,
-            nvDomainBusDeviceFunc: u64::from(dev.dev_id().into_raw()),
+            nvDomainBusDeviceFunc: u64::from(DomainBusDevice::new(dev)),
 
             // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems wrong because
             // TASK_SIZE is per-task. That's probably a design issue in GSP-RM though.
@@ -377,6 +377,34 @@ struct GspInitRequest {
     }
 }
 
+bitfield! {
+    /// A GPU's PCI location as GSP-RM reads it: the domain, the bus number and the device number.
+    ///
+    /// The function is omitted on purpose.
+    struct DomainBusDevice(u64) {
+        /// PCI domain number.
+        63:32 domain;
+        /// PCI bus number.
+        15:8 bus;
+        /// PCI device number.
+        ///
+        /// Note: this field is larger than the equivalent one in [`pci::Bdf`]. This follows OpenRM.
+        7:0 device;
+    }
+}
+
+impl DomainBusDevice {
+    /// Returns the PCI location of `dev`.
+    fn new(dev: &pci::Device<device::Bound>) -> Self {
+        let dev_id = dev.dev_id();
+
+        Self::zeroed()
+            .with_domain(dev.domain_nr())
+            .with_bus(u8::from(dev_id.bus()))
+            .with_device(u8::from(dev_id.device()))
+    }
+}
+
 // Decode:
 
 // Should decode with UnknownKeyPolicy::Ignore.

-- 
2.56.1

