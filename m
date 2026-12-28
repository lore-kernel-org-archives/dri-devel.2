Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA4E606A696
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mzM10hRL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6BBD210EF04;
	Mon, 28 Dec 2026 14:25:24 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010041.outbound.protection.outlook.com [52.101.201.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B03210E64C
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:25:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pjKhmCWV5FVp3aJpYFCXxGHIghLIxWC46rx4tza3KxuH06J+zWuUET/Rzdt4heBlCPY6Y2vjhj4nXoWDRz/v5NpMwP5kQ5uZleu8VEZo+IDQboVry2L/wdyUajle16jOu/eIvdsX39B5dS9RGXz7X08ymRhNRiP1yG1L4DXTNoPv+S8HNnloiC5qlvHPKpeCkMvNWJVAWGV266NqMrch1In9sq+BZvMWB/cLJo/TlufxkSQn/AlVYHhnZ4t38DwMeAwjt/CoT5wDnCIc5uui0mjqR3AHL7GoKDZeHc1Tuz4J91o5urISM0BE4NesCkDFhLvwX3XXXOE0aaFlnR0EeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8b9P33UyzBDOQXMdvOHRvqlacCuy1zyphjK89u3i/hc=;
 b=UqUf3kTvLqjaMLCk0Q58KeaYuq9APnAZ9yr0GBqskUY40DvqZnFm6OdVkyYTEaLaIE8SmlnwrcrN1xiV1kGfBAZ80R/Mou9+A2QvrW/V347heCwPZJ2lmUDPe1h2IGiUeLTLnf75DOaFSdORRcQsiGRJUbgYfSqtPkuJ+5S+EXOeR6RzQSTC2Y0bVfZtCPwASDSqO1PjfUJo+p6MYYCKQ9r5diJ2+UtGAISxeVd2m5DJNhfEKhYJpFd5jXWOkuBkR8B5qRpoBOuL3R0gfOrAYwMlMO0j9xV1e6BdkqCSYEY2eK3WcaWmhY/Ky6drU9DyOSLsv/hyShpxFstXWrDhGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8b9P33UyzBDOQXMdvOHRvqlacCuy1zyphjK89u3i/hc=;
 b=mzM10hRL58FhLXYM5tEiVbIl/lGQI5sATN+Qkv/b686vsQPAkCrt6SfRw7+XHeIupWl2yYf3Hx+Gnwsl6RZSFj4cmzbUauVTzN1YXP7x+XaY6UicZtX3428tyTgOG2IbYykHxq50N/SZjOIP2NZP1stuYOMNLFKI0yysRnbOuFJaVk4r/+QA3cMlb3fkL86JvkngUAAhoWebAPGEWa8nFDqJ1Dd1qfh/X3XvaxFZzcNRHD6dLxPXnIG7U1wyBIemkElfHWkS77ycFN2Gb5xCeWHjmNFPKro6rleDKcwTgLsd0w56WiqeLebredF37IjUtx2OldCx52I83/rqVsa+cw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by MW6PR12MB7085.namprd12.prod.outlook.com (2603:10b6:303:238::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 14:25:06 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 14:25:06 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Subject: [PATCH 0/5] gpu: nova-core: boost clocks when booting GSP-RM
Date: Mon, 28 Dec 2026 23:25:02 +0900
Message-Id: <20261228-gb-clk-boost-v1-0-d420211c3024@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Oyw6CMBBFf4V07RhaoDxW/odh0ceAVaHYAlEJ/
 24Blyc5c+YuxKMz6EkVLcThbLyxfQB6ioi6ib5FMDowYTHjlNECWgnq+QBprR+hSJJMsZQpyTU
 JJ4PDxrz33LU+2E/yjmrcGn/D4WsKf8ZDI1J4BGW7zoxVJFIu04w2MS3zTe/Qe7GPqKJjAqMgU
 9CdgC86q+zwgZlCDKXmmWQJz4tEXfrZaCPOoUrqdf0BrrdvAeUAAAA=
X-Change-ID: 20261218-gb-clk-boost-8335c242cb6d
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P301CA0048.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36b::19) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|MW6PR12MB7085:EE_
X-MS-Office365-Filtering-Correlation-Id: 5853da6d-b763-42e2-f325-08df64ee5eb8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|376014|366016|23010399003|261223233116899003|18002099003|10067099003|261022105027099003|261009223027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261021123027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: wd6r+D+0TaAFADlGffoeTJUOw/iFzVDjoWSnyk8XkM94vqY9o7Ech18NXYcIm96l3swBpHhHIgYtRH66loMlS8bW3MN/bri9BGGaHPGQtfXV6epEIZjQKULmBKEQj+/xejqyWlUbQRfWQCcTDAlMeCP5OVtyO63WuM8gby4zofo6j9A/ioJfj0gLTeXhfv6qS1dPIkcXtrA5KCx3PZfW2S59K/mQLovQZQvKqwF3NNSP7G7SnHOE6KNGnRUowTI/bNI1Pk7HsngK1ClIIdgFZLBQ35Jowc1g2xxwkkAcjRRCfwSuMJ4QRJx3buwag2+0AghHRJueuVePOlkzXbrWIRSs5ZBYM8tmJbXFdooKOUzzHKziu6nA22AZtUKVh/4f1xgaf+rJ140+UTMrJTD2cCotbL1AVA9gPyn/a33yV/IhQ/5N2KEHyp0aAQoTOq7+1npunk+7LfOUf5IH82vdwAJmqd1S2pt2E5jMm0Ei9I9W6otMSxmPmDOIU2YhOIrdGvpwG6e9lvb0UzxhUZRvUvPOq5XiPLy+8Jp85P+qrl+fGo/9LnoNQtVHW4DOo0tVF4GMBJm5wANzWccldtAbrzLS6mkT5icTW1qBbVTCElCILdjjMVTWhZxtk6ie8dTjcNe7a59ZbWJxLNxwDeS8n//ikqSspf7ZcJPmUK6tn1U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(376014)(366016)(23010399003)(261223233116899003)(18002099003)(10067099003)(261022105027099003)(261009223027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021123027099003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UjFQZk1WUDdlNVRXcHVSclhJN2ZwQW15cU5EVnJmNWZTb2NqamJ5SmhwUVgy?=
 =?utf-8?B?YzZjamlGR1VyblB4Ni9TNVpBdHUrMGx5REFhVHZrNjA4TW00clMxT1pWTWR1?=
 =?utf-8?B?cnZ1RTNlQUpoUlUraXZ2YmtEcXdES1lhTGFabU10a3h0UGtHeUdXNkJwVVdY?=
 =?utf-8?B?eDBDK0dtZEwvWmwvR1FKMXdtVmg1WW50aFFwam1iQlpZeXFsb2lDUFdKV3JB?=
 =?utf-8?B?YXB0c05Zc0t2SXZCU0QyZVpTc3hrcDVNNTBLWlNzUkZqZ0lUNUhVZDU2QWZS?=
 =?utf-8?B?dUdEdEZYeFE1ZTNURlpxTmtBaGM1bk92WDkzU2JBc09VSGtWUnNqQWxGeXFz?=
 =?utf-8?B?cEIyVG5LK2JYVmlPZFUvcW40Sm1NYzYrOEF4YTZod3lSU0JiUUZRNW5vVXdE?=
 =?utf-8?B?cVAyMWNwU1RoZklTNm5nUmMxcVdOb1JYMzAxd1MyL0pFNzhjMS95cUZPUTJO?=
 =?utf-8?B?RUFEZlE2R25BNGpLeDNoM0xFRWJ0c2VwSC91ZmF1VkZQSU1TMFRBemh6TTdw?=
 =?utf-8?B?b1ZFOWJzWk5LUStFQkNWZUh0MmNtNjN2ekNNVkNCUERuRG1RVHVLM3FSK0tQ?=
 =?utf-8?B?M0hTaEdaLzYvRGJhck9ITGIrYUYzZFJYK0V5b011aERNUmtJS0VNMG9LZ3VS?=
 =?utf-8?B?dmRxZU1yY04rM0VKLzBZd2xKRUdjdWE1LzREdlRsaDZ2RjVwbE45RENsN3Nr?=
 =?utf-8?B?ZWo5dVF5bkVoMHF2OUtHYllLQytUUHBrdTVURGQzcjR3SnlXd0VaN2J0N2FR?=
 =?utf-8?B?eHhWbVQ4TlNHSmNIQWZYakh3N2RMSnZ0U2dLKzRtdGcwRU9pM2R4Zm9FdVIx?=
 =?utf-8?B?S3dsYzJhd1dvczRyNGEyTkRDdm15QzRYa0xHelcydGtFVkUrM3pWamxZbzlM?=
 =?utf-8?B?MEkvWFdHNjBwV0UrYkFubGhwSWxDWXVtbDRLRHdtaE5EejZ3L0dPUXBPdFlq?=
 =?utf-8?B?RUEydTNlVkpmRy9MeXRENE9xUCsyS3c0cFRPNXBJL0NzNitYdWM2UCtkUDBl?=
 =?utf-8?B?alV1ZWNGczc4cU5sNlBRZTY5OWxFUVVtUTNoclp1QzRvWm9GM0JOZWF3aS9P?=
 =?utf-8?B?TkZZdlM5eFpzdk1uNURsR3drU3lJQWhGTmFhWFVEcHV1a1FjZFNBZHcwT1lp?=
 =?utf-8?B?N3hyZkhSNUtHSmMwTXNtK1huMnV4U1h5em56R0Z0WjhwNzlnZ1VNNXVYOVNo?=
 =?utf-8?B?eEtSZHhyMVZ3dHh5UVpxL2JxTGFKYW5YdDBJamovazZXVVNtNWNCbzFGZG5K?=
 =?utf-8?B?a0tvUUUvdVMwU2lRUExuQVM2dnB5am94RlJtcjFvNUh4NEtjeUxuOWJPVVFo?=
 =?utf-8?B?aFpFTGVaRVJ5WUNOTUo0eUw4UUo5OXRpQy9lYytGaTJxQUpNdVRGbWZxbnhk?=
 =?utf-8?B?SmJzNmZxcVBWVjg1Q1NCTlVtRHdBM0ozcndETjVMTDY4SkdQbTVWSGRaQVY2?=
 =?utf-8?B?d1BWZG56MGJJZ2V2UExEcUllcFZaQStQWkUwS0FzSGZXNjhSQlc5c0lWcU9R?=
 =?utf-8?B?MFd3MUhpQkFkUE9PQVVaRDdOVHQ5a2xJL0xQWjZFb2FZKy9BcFI2NVJCdVBL?=
 =?utf-8?B?UXJHWDRDbXpRa3BnOFlLclRNNkl1dlU4T2V6bEROSmpCQXpISzh3bTJ4UG1M?=
 =?utf-8?B?ek9MZHNucitiZm9oSlF4VDlHeG94ajQxQjBPRGRxc29oa0RLM3RUdUZlU0Z0?=
 =?utf-8?B?OXRxN2I0YjR1TFZQaVNFamVLZWk5d24wTC81YTdNRU9RcG0wWFBQczlpTC9p?=
 =?utf-8?B?cFNaRVJ2WktKck1UTUZNVEo2ZlhTZ25WZ0VTWU9nZGl4bjBUNUN1ZFR6aS9V?=
 =?utf-8?B?dktLUE5rUHNURWRkM2lvVVFjK25EQ3kzdHpJdWVyYXR4Tjh4bzdtM1hLdFVR?=
 =?utf-8?B?ajVkWEs5b2dwRlM1RWpQNDRJWWVnK2k1Rk5oM3pFQlRjY1NDVWt1UlN0S3ZS?=
 =?utf-8?B?UmtTUVp4TXNQUmhwaGVCTU11NnB2cTBpd3hrelVHZzFFbE5jR2YyR1F2NkRQ?=
 =?utf-8?B?dEprbmwwWGh5MWtieVRjS3YrNng5ZXdHbzBKTjBhNExYY0dYdzBCbjludWlV?=
 =?utf-8?B?L00wMXpCUnFqNExEdkVScXJpLzE0U0gvRi9QSWYrSUxOWkM0NXFGY3J2dFJp?=
 =?utf-8?B?QUtVUkRBZm80NU9mTXB3QXljTEhOelR5M0NoSi9VZWFQYzZ1RGFvTEhKNzVB?=
 =?utf-8?B?Sm9Cem05YWRXQlltZkJNUDBZbUtjai9sTm5scnpvcEc2UzJyb21WMXBZMXlF?=
 =?utf-8?B?MTVRa1k1R2NFbHQ2Vmt1MjZjRy9hUGpjejdZN2UrWnlSL252YlQvc09aS2tC?=
 =?utf-8?B?VzZOWTVNY1RFNVVtTlo3UlRmUEpONGpkWmUrZ01la0lNOU5NRGluUTlFbGZW?=
 =?utf-8?Q?PRbsLoccs5sOCw2RdGngo6JBZl9/jGihe5pVseopd+UA+?=
X-MS-Exchange-AntiSpam-MessageData-1: kT1liJn/+XYdOw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5853da6d-b763-42e2-f325-08df64ee5eb8
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 14:25:06.5783 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7gsQ6bDmGH4NiESyDEho5BErMRiOztRshfRfoV6wTdXRfSOENwrKxt9RkuiqMQVGGyZK7J4kPV6UqjPMm1OhDA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB7085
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The first patch enables clock boost on pre-FSP architectures. For these,
it is just a matter of setting a flag for Booter.

FSP architectures require more work. Patch 2 lets FSP commands not be a
multiple of 4 in size (as is required by the following patches). Patch 3
distinguishes transport-level errors from error codes from the FSP, as
an FSP error code can be used to signal the absence of the feature, not
a fatal error.

Patch 4 adds support for a new FSP command to query the availability of
a command, while patch 5 adds an FSP command requesting a clock boost
and uses it before booting GSP-RM.

This series is based on drm-rust-next with [1] applied.

[1] https://lore.kernel.org/all/20261221-b4-dma-zerocopy-v1-0-9d65b236783c@nvidia.com/

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
Alexandre Courbot (5):
      gpu: nova-core: gsp: boost clocks when booting GSP-RM on pre-FSP architectures
      gpu: nova-core: falcon: pad EMEM messages if needed
      gpu: nova-core: fsp: separate command status from transport errors
      gpu: nova-core: fsp: add FSP command capability query
      gpu: nova-core: gsp: boost clocks when booting GSP-RM on FSP architectures

 drivers/gpu/nova-core/falcon/fsp.rs      |  40 ++++++---
 drivers/gpu/nova-core/fsp.rs             | 140 +++++++++++++++++++++++++++++--
 drivers/gpu/nova-core/fsp/hal.rs         |   7 ++
 drivers/gpu/nova-core/fsp/hal/gh100.rs   |   4 +
 drivers/gpu/nova-core/gsp/fw.rs          |  13 +++
 drivers/gpu/nova-core/gsp/fw/commands.rs |  15 ++++
 drivers/gpu/nova-core/gsp/hal/gh100.rs   |  19 ++++-
 drivers/gpu/nova-core/mctp.rs            |  11 +++
 8 files changed, 227 insertions(+), 22 deletions(-)
---
base-commit: a46b451f01976c7ad7c32213ffd749511b4eeb14
change-id: 20261218-gb-clk-boost-8335c242cb6d
prerequisite-message-id: 20261221-b4-dma-zerocopy-v1-0-9d65b236783c@nvidia.com
prerequisite-patch-id: ff85993fd5a42253d268b70587f1d00ffb8dbd42
prerequisite-patch-id: df57cef655ff7bf595e9bf2ca006a48d45b1acb2
prerequisite-patch-id: 72a0038b022e11e1edd39bbecf161b65d978aae5
prerequisite-patch-id: 708e7a3d8451513c0cc76ae400b006471dfdd6fc
prerequisite-patch-id: c7eb48e27cdfa10be7d151b7c5f6ab9fe50d2559
prerequisite-patch-id: 99c63a13cb1278aee9b5b030800067cf564a2446
prerequisite-patch-id: edc31512570ccfea8b273790c912cfde6242e564
prerequisite-patch-id: d57ff9438e2376f8aacd91205ad2a82c1a7846bc

Best regards,
--  
Alexandre Courbot <acourbot@nvidia.com>

