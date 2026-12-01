Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAC5606A685
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ChhZKDnd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 431CD10F603;
	Tue,  1 Dec 2026 08:16:05 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012000.outbound.protection.outlook.com
 [40.107.200.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 51C8410F5D9
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 08:15:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KM1zqKSl7756V8AHq3pX+mR9zbaWOYntJVhW6x8+hdj1J/n2woV52z+3jI5T3OYBH/PlLw0c4rozrwSJijR+L/eN7F1CzyN7L0EMk8XUhJw0mUp9unuDJSbRosYa0U4nsTpJ6k0j/MCB6/vVrrYWNiLMVWHErljWvkVE2AKIhTnDS6jyzlAtTPCNQq9Tl52SqsItmSn83jGilOvXHRh4DnvVq26qlFCKTIM0AUtuor2lr28WO1c91bsT7oLCU1GEKwy4S62KDHEezCFqBj5wyRy/USQjzfo6vNSUMybUpNtVMxMvzSByLqP/q5xkLveadPOa5xTmOmI+YUTvzg/JUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WmLGkFxU69RaAAMoIftB6f0eHi3TLBJLffEK5qVono0=;
 b=NAVYn5/urQzphBvhm/Idkze6DSHEZ/H7PfpRRbbW8//PXLAAkAE/9CGdqEVANxI5aIKe5siQ0iRJHE81WsC4Nhx14rRrTrcA48B8Z0z+U0+lzzN8oanD1cqKkgQ8xAl5GeRMTm8VI4kRuLtvLtRDtfehe4TIw2j39+DMMZ+Y7axLx00wk4RyfQW4bTfnRRx4NE+6Cfxii0jIyqXBmh3wt2G3pkv2e1f7ckQqRisnUVDnvTPXZr3WpZ74xXdk4I6BV8pxyX+8bJ1dsmOzM4wQxmJERX42IrJZlYt6muIM4coBIPJ5PVKTvUZqtD2w+KsZHGVd1T0E4bry64AyCpbuag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WmLGkFxU69RaAAMoIftB6f0eHi3TLBJLffEK5qVono0=;
 b=ChhZKDnd+gkE+n78baCSDzYWrvaqzeOvY4VUeO3vcwL7r6UbMsHY2uF6El3JsemKZBiLUekK1GvlWKu+LK4hvT0DaimIyb1q0lph4lV71ULAt4Mcc/DZBgbQ/A5yTRSY2JtKFz/6Oka7DZI/SQSCJVifU8yDevrquUu6Czukne6Jq19/f+SmYq3OGu2QCB995Osf9d5VIXEVm16oR4eACqChMaXxer0QQ8XoNmc2U2KlMvSxvjkp/0ZsYIiR+8FrsaeBThv27xK8I4lvNU10IUI/4PKx/bCpIYDc3jjD7gn+DjjHkVQceMmH13pg4fHjlrkAk+MlagoLaQfoLzPjYg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CY3PR12MB9606.namprd12.prod.outlook.com (2603:10b6:930:102::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 08:15:51 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 08:15:51 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Subject: [PATCH v4 0/6] gpu: nova-core: gsp: preparatory patches for the
 r000 firmware
Date: Tue, 01 Dec 2026 17:15:46 +0900
Message-Id: <20261201-nova-r000-staging-v4-0-de45770a47a1@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XNwQrCMBAE0F+RnI1s0qY1nvwP8bCm27qCqSQ1K
 NJ/N9WLouhxYObNTUQKTFGsZjcRKHHk3udQzmfC7dF3JLnJWWjQlVK6lr5PKAMAyDhgx76TFoy
 rW2MslbXIu1Ogli8Pc7N95njeHcgNEzQ19hyHPlwfp0lNvV9+UhJkSdhWVDiwpV77xA3jwvVHM
 R0k/UIU8I3QmcC2gdrmElbqgyj+EkUmjEFHDpdkzfKNGMfxDgnBC19LAQAA
X-Change-ID: 20261127-nova-r000-staging-905c7f559e47
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCPR01CA0166.jpnprd01.prod.outlook.com
 (2603:1096:400:2b2::6) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CY3PR12MB9606:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f33776c-f036-4bc7-1065-08df4f83501f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|366016|23010399003|11063799006|261009223027099003|18002099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261022115727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: rQvYW/cDwn1Tf+1wBiS4LGX7H4vZP3WYfIWHpNH2TVTAzRkt/gn6vcLns9s6P1N9QLhdhulLIfzet6thsncNdmuJuvAfZlQhSWtcPX0Z5CBACUWy7pX9UxLyCPYhA8QnVEbK3icU4sP29k+8FiTXb0oWUHe0RPiKa6pIa6qNkK84CjKWKYRIsmhzm5PojxAkWzODsLQgBUR3E8dBHIs8qkCwgitkQcETm22h87IG/ti8sC3UpeGHJiqMQRc1xUGLY4uzHn7lha20yGx8YxEYbNRFVMXuafP4RrZt9h5m+Iq4E+2s9WkO8TJd3CaLybK1UtW7BhViYo9s3vipFAkspLvf0JmUJ57Puab1xdK7227oQ6Xt6Q8zqpttOgwfzZthCAEEgWOoINhAWtbe0fY+mQiTbcmPgV2CimTW4fgmnWdy8Y4fnBWOt5hN05XB59TS3V7RrUhF5o2Q9boQRBzFuP866gv86jVo+K50vG/oklO8bBTHMzq4r/a684EQCLJmu1WuE/tThZL5dIYPtAGf/H2Yjdtj2f4l13lfW5wKkuxIT4V1BTfgTxVgItssK3lcpdUJRM7FkhPZdmPtR1SweWYAvNCMR2jrQSzcINC8VMU91aF3LzqbY24/fkBca1IKQRJ9wiGB6lnH4B4HePjEEThFs0JuYzxdSKXOvlPPrAA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022115727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VkxqVzA4S25ESXpVTXFxUXh2YnZkSFlGcUNFdGJsVjRRdTZGMFVCSEMyNkFZ?=
 =?utf-8?B?Z2FVUmJDcjBETm5ScGs1ajJVMHdndGdLQzZkS0pvM0gxeHpxajNOZGRQUFQ5?=
 =?utf-8?B?NWRYUXczbG1veVJ2eVFuOHk5QU9xVHZZTUJTY1EyYldXMW93cGxVSXdGOFJz?=
 =?utf-8?B?WE1HVFljQ0ovZlFiT0JLOWZuVTQ3UHQzZGNmajRkYnNydjc0NEpuUGx2UnJK?=
 =?utf-8?B?MUNWK0xnUVdBSmlCencxWVpGaUpaWFBTbmJ2bjhnblhBMHI2a29LeU1KSEpU?=
 =?utf-8?B?NmYxbU5xbGpaOFY2ZGtLZXRNc2ZCdzYvYVVXVzUxZGZXT1pWTUNYaEJ5RWN1?=
 =?utf-8?B?M2FJa1A0c0hVVVdUZUFQbEs4WTU3SEZtTVVhb3ZHM20vSzg3ZHAzd0FsaU9S?=
 =?utf-8?B?c1FUQkZlNDhBenVSdkNyK1E2NXp0YWZTemJBclR4cWRiZ1ozOFBDamwvbEJy?=
 =?utf-8?B?QkZtbldtTlhyY1krMDNHUm85NjlOT1Q0QTdjN0lWVGNoSDNhM3VYSG1BZGNz?=
 =?utf-8?B?OVpaQ0ZxaHFKSnJHa2lGK2xWS1NtZlV0SE4vWE9YQ25JTzVuMjhKRjRNUjdG?=
 =?utf-8?B?amZlZVh4aDJZYzVnT0dDV3BabWlqSE5PRjRKejZxTkpqd2R1T3Fac051WEZT?=
 =?utf-8?B?ZzR6ZXJQVkJUTHlwQ1Y0a1JmSWU5b1BIOFNRZjN3VWJFWmRJYnNJUEdicVlM?=
 =?utf-8?B?Y0tSNVhsdVBkVmpoTGFZZmJMZ0FvZkJwUzEwWGltUitpWmt1WXRnOEovR2ZD?=
 =?utf-8?B?K3B4YTl2Znc1QVpTOVJvRWlIZG5xNEoxY3M1UVFkekcrd2tBdFdNMEw1UzFM?=
 =?utf-8?B?aFBnVW1xNWJNQTZ1TmMvR01Xbkk5N1lDRkduNWtBQ1ZaTDcrWlZYQm40LzhW?=
 =?utf-8?B?bzVoMnMwamo2T2VaME9PcG1RWGt4UFZ4VWJGY0MyNDNISHJvYXF3ZWowTk1T?=
 =?utf-8?B?dG1GZHJhSEhhM3E2UUlUVWE1M29mYlk3Mjd4NFYvUlRoaFhPY25ac0NxY3B4?=
 =?utf-8?B?M1hTT2pyNngwbUdaSlh4SW8wbEZSNGVmS3FCTTJGNlc1UVkzczhQb2diOGYv?=
 =?utf-8?B?OGMrTFEzTWFzOHFRRGQwQUk0bmJIa2g5Zm1ELzFmanR3bGJCWmNSTGI0WDBw?=
 =?utf-8?B?VHoxYjFpUWI2NXYxM0J5NzlpRThBZXVXamZnSkh6MXRwcTVxWWhESnE4Z2F3?=
 =?utf-8?B?cEVoZ3dObjNwR3psdW9xTlFScVEwZW0xWTh2UWtDWUdrd2dWTHFzWWdQbzFI?=
 =?utf-8?B?Q0xwODYwNFZERnY4ajF1blZmS3FuMW9TdloyWXJhWXRwZTUzNU9LVkpMeVhY?=
 =?utf-8?B?YndPZjFIRk04MnZ0b0NqM1BsTStpTXpoOG5jWHJiVHFsVjdDZXlHd1B6cDRm?=
 =?utf-8?B?TTdjaXpWdkFaVGh3dzFVT3BxazZ1SlhBOXp1VFJHU2owbnhLK3drV1dDZ28r?=
 =?utf-8?B?cDZoTEpiaWRFYjNCaVlDcVpZTEFhUjcwQlFWS3AyM2JPYi9KbVZzeEtWL2lK?=
 =?utf-8?B?SnozK0tmQ2lBeVFKbkppN0VOZkF2eEdqK3FkTHdqbmx5YTU5QkJ1WjA1WWgx?=
 =?utf-8?B?c3JaaGZYYWpGTStVd0Z6OTNFTkcwZC8raW80aUYvWGpDdjQ3RldxYWYrQnlW?=
 =?utf-8?B?aFg3ckZncE9PVTREWkJ4czZNSnBiTmN1VzJZbjJaRnRBaUwyaDV0N3NCc3Vv?=
 =?utf-8?B?NUxUTkRpL3lvTURLclFPdkwrendzUWdNK1ZiM3kyVlUycXZLcVJnMTh4ODFD?=
 =?utf-8?B?aW9pYy9VZ3pBbTFGb1FhVnlwdDdmWm9GQ2tvbVBweW82SjZvRGNITGZLYXE1?=
 =?utf-8?B?S2pKUFREcHp5dEFpWkFhL21MMWRhL0FSY1EzOHlFREVTOG9jUFU4cXVRbS8v?=
 =?utf-8?B?VW82MHZBK0dYenN4Y01BTDdZQmxqWG1PODczT1FSbm5RZnZrVHc0U2tpY3do?=
 =?utf-8?B?Uk43SlBQOGdBeU13ZXFCam5kejVVSnA2cHFEekg5cERNWnhiS1FKMVJ3cnhN?=
 =?utf-8?B?THV2ZDBFMm84U25iZWxmd1k1T0Z3c2h2QW9USDdTQk12eVhITS96WEF5QmRz?=
 =?utf-8?B?Z0w4WHJNK3g3L2ZYMFA0bkpacVpMaG1jaUViaVhLbXN0VTRBeUd1ZTVlSW16?=
 =?utf-8?B?UHZtdStWUVVBVVBSaVZrUCtOMk51dnduNmg1MW1sTDJiNkowdGIrbU53TVdl?=
 =?utf-8?B?aDJkZ1ViZTZIUGNYak9sVUJLbGVwLzR4MEcyUWthZS9lNmpSRC9qRDF3d2lM?=
 =?utf-8?B?NnhMay9NYW9ZWkM3eVZvR21GaEdieG9SQXBuNDhIMmFsQ3E4UGZoSjFqb0or?=
 =?utf-8?B?SysxcHNQVkJyTVVTejRack81V2NjSGNVdXozSUcya2c3MGVEN2c2NWwxT0tC?=
 =?utf-8?Q?NwC6HPcwjZ+Z6C4LqL9rh3fblqfZh2jCYPNvGKui/hiXn?=
X-MS-Exchange-AntiSpam-MessageData-1: a2EkVU76G/7XKw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f33776c-f036-4bc7-1065-08df4f83501f
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:15:51.5897 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FF+dkKBVX4fuEPp5Hm5yv+XHdt9TmJwwphF0qfiDBAkmdvcgkNHgT/o2Qsv9EXH1XYwtJbU0VC5GPNOcMHxEmg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9606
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

These patches come from John's series switching nova-core to the r000
GSP firmware [1]. They do not depend on the switch itself, and both the
rest of the r000 work and the vGPU series build on them, so I would
like to get them in soon.

Patch 1 adds the r000 queue element header. It has no user yet and was
previously posted on its own [2].

Patch 2 moves the loading of the file referenced by a TLV into the TLV
parser, so the r000 ucodes loader can use it.

Patches 3 to 5 prepare the log buffers code for the extra buffers of
r000, without functional change. Patch 6 adds the LIBOS3 log buffers and
the state monitor buffer. These buffers are valid for r570, which still
boots with them.

Based on drm-rust-next.

[1] https://lore.kernel.org/20260918010719.1176945-1-jhubbard@nvidia.com
[2] https://lore.kernel.org/20261117-msgelement-v1-1-b918ffae5e7b@nvidia.com

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
Changes in v4:
- Rebase on drm-rust-next, dropping the 6 applied patches.
- Move the TLV loading patch before the log buffer patches.
- Add patch 6 (LIBOS3 log buffers and state monitor buffer).
- Link to v3: https://patch.msgid.link/20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com

Changes in v3:
- Move MCTP_MAGIC to an associated const. (Eliot)
- Drop unneeded `#[allow(dead_code)]`. (Eliot)
- Use `assert` instead of `static_assert` in const block. (Eliot)
- Use `from_safe_cast` instead of `u32_as_usize`.
- Avoid unneeded saturating add. (Eliot)
- Remove unneeded `u32::from`. (Eliot)
- Convert `core::result::Result` to just `Result` when moving code. (Eliot)
- Use writer to write the init arguments. (Eliot)
- Deconstruct `self` in `is_empty`. (Eliot)
- Remove unneeded `map_err` in the TLV code. (Eliot)
- Link to v2: https://patch.msgid.link/20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com

Changes in v2:
- Use an anonymous const for the queue element header checks. (Gary)
- Import offset_of for the queue element header checks. (Gary)
- Derive the zerocopy traits on the queue element header. (Gary)
- Add patches 5 to 11 (log buffers, msgq TX header, TLV loading).
- Use the defined constants in more places on patch 4.
- Link to v1: https://patch.msgid.link/20261127-nova-r000-staging-v1-0-4eaf6e3c0942@nvidia.com

---
John Hubbard (6):
      gpu: nova-core: gsp: add the r000 queue element header
      gpu: nova-core: firmware: tlv: add method to load the file referenced by a TLV
      gpu: nova-core: gsp: logbuffer: add LogBuffers::init_arguments()
      gpu: nova-core: gsp: logbuffer: make LogBuffer generic over its size
      gpu: nova-core: gsp: logbuffer: add RetainedLogBuffers::is_empty()
      gpu: nova-core: gsp: logbuffer: add LIBOS3 log buffers and state monitor buffer

 drivers/gpu/nova-core/firmware/gsp.rs            |  15 +-
 drivers/gpu/nova-core/firmware/tlv.rs            |  40 ++++-
 drivers/gpu/nova-core/gsp.rs                     |  60 +++++---
 drivers/gpu/nova-core/gsp/fw.rs                  | 177 ++++++++++++++++++++++-
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs |  97 +++++++++++++
 drivers/gpu/nova-core/gsp/logbuffer.rs           | 127 ++++++++++++++--
 drivers/gpu/nova-core/mctp.rs                    |  27 +++-
 7 files changed, 489 insertions(+), 54 deletions(-)
---
base-commit: 3adb5e862907afa3d6793e06b882937cce33e6d0
change-id: 20261127-nova-r000-staging-905c7f559e47

Best regards,
--  
Alexandre Courbot <acourbot@nvidia.com>

