Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37725606B1E3
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FuIvqxv2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9A31110E700;
	Thu,  3 Dec 2026 12:09:44 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011053.outbound.protection.outlook.com [52.101.52.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B21A10E6D6
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:09:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QJDQOi6RzPEuT6iQBCuPe4m5yaUuU9rbN3dCLvylTO3YYmQFeyra/EQlnJkx3t7G60cDG4qYvjSLWG6YRVBSrt2ER/VTKRIslo6jCyV6hoZB2p4KEyQZFxrjwlxDwIn4GHOIA45AnB3HFnNoywlriL57k7t0/PnY0wYp6orpG0OP78iANb4QOO4uKPu8o3TTEpk1APmpmy9bD61BkMK8goje07t6JTVBA3/HDXfGuF+HKGcEHEaOJUnXxCKi24useLRGV8zA6AomIYoM7rNXS/Qr3t99WQqpKWMjFt+3QkwbzOF9r+aS7ndx4/lS3QTASUIiRNBYSPmiYpGuLku5yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ziduvFu0+00hvgK5vhu1ypCJ5L2iazuegUqVLShb9DM=;
 b=IRCRa8cdS/1sUs2MKKKW/CeZHA9YvIW24RSPA1ZmfBX8CmLKt4hwPT+Z2nJqsukHJUCDHxz700MMEynsUSr0+79n5TETV19ERDrOlb3tL7/xFm+JaJCzv79EiBFTz3j8fH792p9NA7onuMwzWTThpN7AYOL366ZikxzXR9FPJtSBA0WY55Uf4LvWpLuZjTb4yAJ30vVoltGyL3NlJk56ARKXRUBIXbNYcRRDFlDCrmJPft7SGDLiIzJY0KDLwiFUbgIACuRCXjAQnrpJZhAXMwhWKdH48I5cNLoYhN25myqT9L9cJCg8KVfbkuCnCDae1yPEHBfRUA+KuObpCtPB+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ziduvFu0+00hvgK5vhu1ypCJ5L2iazuegUqVLShb9DM=;
 b=FuIvqxv2yYg646uyX4RdmlnNZzf3UInYXYijKGh6UbspiZ6YV9ixLQ0XAkTaA+r2PUOYRB++/0xFUYXYsJokAtvxM+etJQE5r5WpwinMtTVOVstmA+8hxsoQpZwXeL88tEPB7JL7XnFFG6wwpv+iIsMydJxVanwQgmWxZWmTdg0JLJfOUALz0ZPQDgWS3G4pEi3PJEhQSl2YQd++QUoQVGTCxdbBgWdN1+zfy/dFVbMHURs4WMhe/W7M5r7CPeMhLDkJm33TMr7BTyUMTYTl2zgeXqbLyp0poAkt8Dyl84ItL75fBha4QT+yuwnnaysKVDUTo/Aw7C3D9/fGkGpY2w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by LV2PR12MB999073.namprd12.prod.outlook.com (2603:10b6:408:352::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 12:09:35 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 12:09:34 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Subject: [PATCH 00/15] gpu: nova-core: switch to the r000 GSP firmware
Date: Thu, 03 Dec 2026 21:09:17 +0900
Message-Id: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKGbZKJbZGBgoFtcnlmSnKGbbJlsnJxiZmGaZGCpBNRUUJSallkBNjA
 6FsIvLk3KSk0uAZmiVFsLADE05QxyAAAA
X-Change-ID: 20261202-b4-r000-switch-c9c3cd685b09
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
X-ClientProxiedBy: TY4P286CA0083.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36d::15) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|LV2PR12MB999073:EE_
X-MS-Office365-Filtering-Correlation-Id: cb5d4e1d-c4f4-4d4e-f7f5-08df51364b6c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|10070799003|7416014|376014|18002099003|921020|56012099006|10067099003|261021123027099003|261028144727099003|261022105027099003|261102123227099003|261021121427099003|261026140227099003|261102130727099003|261026121527099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: StGbsrzu6criZDa5lVKt1E8c8g/OEdQ9+mD+7Z0zbEySLua+WXp2poCr1OhYAuuofs48W31u8IWY74Rueypq2rmDXfEbLa4macUWyN+ZQmQ1+BEAI77BSLzUwGt0H2VAJaBA/n9QNat+41I674jX/L5lsB+FYKrHp7eQeZuW3dp9PiI7Go+s/VpdTzxx/twZFq673dxcCr0lLsJNb3NE7GaE4LYBzwOLL+Uxrk1iNhKbyfTrHCmJpPNEEkMZuaquU6T01WAoGk6qiY/+Bf51iYKbnN94aA756SSYdrlko6D0UD4v5LxsOK7SvGyCYBZv5p8Qi6jznDiqqL5o8o46VxFIMveOFrLBwprR4ZZ3k8BlQCRzB4Yvj/t/JkPc6HwsMy/hX6bfa6La3vIGtHxXMpW1h7tGkvjYH5fNtIlNE3d1bj4CQw4mTi39iRVwquozL+FRkSG/kOqZSK0jj8EFC/Rg7BihjMvlFNjtp6inlDx+xdF1r7pOdTg13weTjpNaBJWBbdrEreb+oDI+v7WPX0Cj+QSCi8XFE67XAO04la6KdJ3bzbWM35tJdheEQIC6EwsvbvSYf3EzhX1luVGHFAhZXB0tjuH2JfInt6TJ9yX/HUOTzOClP8ttIMGWFKYDIWEKqwP6CDmnRnxP5kvTOzU/6XyW98t4zsXHcqRQdRxqvpVAej5c+3CpN7V/hlhqZLeoDzMweX/wnpgRS5Heig==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(10070799003)(7416014)(376014)(18002099003)(921020)(56012099006)(10067099003)(261021123027099003)(261028144727099003)(261022105027099003)(261102123227099003)(261021121427099003)(261026140227099003)(261102130727099003)(261026121527099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VGFGTHgzZC84RFYrekFGTDlWVHpkWStHZVBRL0NZQkRyalpwUXFZT3M0NnUr?=
 =?utf-8?B?Qnl0Z3R5WEFmYUt5akZ5SWxJRkc5OFJIYkdXV2FhcjhURlk2Q1BYVmRNTC9X?=
 =?utf-8?B?THMveDF6WHBjbWVHV0JNMTQ0bFV4OGoraTZIQWZ4ckx1WVBYQnBtdDVKcCtE?=
 =?utf-8?B?T1JZVCtCUm8vc1UrZG83cWIyY2xSYXF4b0NSZ0krOEowazN3cGNibXo5MGxl?=
 =?utf-8?B?ZU81UU93aWowOWNHSUdBVUNiQlhmLy91YXg2N21RTDZQc0pKeHJDU2t6ZVRD?=
 =?utf-8?B?ZzN4dStpOTI0UG83aU8xbmE3M1Y4d1ZTWFJmV3cyYnJSR2ltRmFrQUxuakp5?=
 =?utf-8?B?dUNnR0JjTC9QTzJXNlJxUWxaQi9JNThrV1YwcWhoNFltcmQreEZnci8rdnVM?=
 =?utf-8?B?UXZQWWk5cXE3bXFKTDVpZkxZMmR0ZjhMd1NXaTY5dkgrVUpFejJBa2ViMVM4?=
 =?utf-8?B?WXpGN0xxc2svemJ4dmQrblFRWmJvQkNSVS9MZkM2MElycThVTEprNmNUcHpt?=
 =?utf-8?B?VGhhZW9FSHlkb3dxaHZ1czR4Qmd6OG9uUjBpWjZGRC9LZjV5VXNxV1hUejU5?=
 =?utf-8?B?aG5wbTlFTTJPK3kwN1dmcmRBdksyLzdDVVVZRlNmeXZCeXJtdDlhdlNCMXVh?=
 =?utf-8?B?dXNtZEx6ZHZZRHFhZmk2R0YvUGRad2tvcm5aMVduVHJQcGRxKzZBQWRnUVhw?=
 =?utf-8?B?WjY2NVFTa1Frb3k0NU9DWVViWFkzUVJYL1BMSUdqU2hzaTF6NEF6SG14WTRa?=
 =?utf-8?B?NjM3d3pmOFVUNUVFTzh3aFN2cEwya2lTODNuQnlldnRHMWJZQ1BrRS9qUktv?=
 =?utf-8?B?cHZmMW4vVEVLbVpFUzdrZWNJdTFQTk03alZJcmJkS3p6SXRZOFppUjJuaWFm?=
 =?utf-8?B?anBaS0wzTFoxRFpjVkt4eEV0TmRKem5leG9NY1R6WTk2SVpodEh5ZmdGWmFj?=
 =?utf-8?B?Slh2VFBCcFQ3U244Z1RyVEJGTy9NcDcxUzdkZnN0U2RlaTNqSjVRU0NKZXA0?=
 =?utf-8?B?cGQ1N0ZmYUJvVmFZbEFXWU5US0Z0RXZPcEJyeXRDZEtMNkVURlM1bDNkY3kw?=
 =?utf-8?B?QXJrT0hVODRROFVLSG96akxCandKdk5Gc1lHU1BSTmI0VEN4djdmenVoajdE?=
 =?utf-8?B?YnJRSnBEMEJ5ZFR4ZHVTWTZDdExtMlJWalV1aFV1TS9iWTNoQ1pYN1RTTFpw?=
 =?utf-8?B?NnB3OS9jakI0OUliOVlWb1hBMzVUOHlYMnJwTTE3TERLaFRpTVgrTysxYU9p?=
 =?utf-8?B?c1NvcVhyNlJjekpqUVJJaG1yL0g4OVR1a2FucU9vVlJvV3RnWVVScWtTQ0Iw?=
 =?utf-8?B?a2dnK1huSnV5bmpacTBXL3ZZTmF3ZVpmSUhxcW5GVTdjUHhZeEJzSUM0ckI5?=
 =?utf-8?B?bXFSS25kWDQzcW5oSUF0OHhoWUY3clJMd0h6cVNhdXoyL3h5YnlBSlNtRTJq?=
 =?utf-8?B?RU5yczVKLy9rOFN1NWtTd2hXcTRpem1ubmJvWWFvUFRjN3hnSitGUTVTcU5I?=
 =?utf-8?B?UFlnRUREY1hTWEJUcTMyenZOL1FaNnR0dUJFbWc0c1pHYWZmcFVRNktTUEg1?=
 =?utf-8?B?M2FEY1VLVm1WREdZdTZqa25JL1A2U1pEWG9UVThEMGdiaVRvK1FuUEJvV1Vk?=
 =?utf-8?B?bmlQejJxYnZrSG1hOG0zL2VEbnRWL0RybnFLV1N5RExwTHZISnBjQThGUXdV?=
 =?utf-8?B?RUVvTlFwUC9jNGpaM1dYc29vZmE4L05wK3kwV0V6MFJ1TlVscWZBdnA1QzFt?=
 =?utf-8?B?VkJrWU8xVkFLVk9RK01hVzlGNUhyOXBqajFUN2YrajJLTjVCOVFScysxMHNZ?=
 =?utf-8?B?ME5MUHFXZk85NGcxeGVwYUJhaitqQkhyN0VXdGF0SFRFVkh0Qk1uemRMZGNQ?=
 =?utf-8?B?ZFkrWXBaa3FsaUdhM21JdUFWSkFQdkNDZmUwQThDcGI1VDZjZHhCeGFvQlNr?=
 =?utf-8?B?akgvQXM2YWdiT3F3TitQNlh2cFhya0ZVRFYzclBKV1ErVlNhd0I2ZFlvQ2lG?=
 =?utf-8?B?NXRZcXJEbi9xdlEyQXFjNDJPcmJqVXhOb2pkd3pNYzB3dmlPbzN3RWt6TkJR?=
 =?utf-8?B?VkllN3hJeGRDUUk4RkxGL3BoSENDcGRnRlloTWZ5WktxQjFsRWlEaTMzNjhk?=
 =?utf-8?B?L0ZaWVN0VEJlNDJBM0hNTUZGb0d1K05hTEEwellDVklhNDBwYVRzWXZFQmhz?=
 =?utf-8?B?Q0dzMXZ6bnQxWno2UUNlWDFad204WmxqK090b0lxbkcvdFRxSHVvV0ZmVmJp?=
 =?utf-8?B?cDZVWVZkSmNtSGVVWEtqbnpjVXRXb0o4bGx1RldWOU9ZazdzcTU4MWhqUDJ0?=
 =?utf-8?B?YUZ0TE9XOFlMK2pLS1hVaHpucmUraGV3bkN3R3NRV2tCQ09KM0F1YW5ZbFZE?=
 =?utf-8?Q?csVZfewbIZzPnHY8FYsQ6u6N21xg5hrKyBjMUZU6NHEOc?=
X-MS-Exchange-AntiSpam-MessageData-1: igXV5ApLS+0HXA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cb5d4e1d-c4f4-4d4e-f7f5-08df51364b6c
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:09:34.7613 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sr0yw5CKPIOzU5fnecZJvXeq5rusY1rZBjarwFzyx165vbP5KowblKYpInNQKgU4ppvjyakYtWmbIgR6hmWXlQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB999073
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

This series completes the work started from John's r000 series [1] and
switches nova-core from the r570 GSP firmware to the ABI-stable r000
firmware interface (used by OpenRM 6xx and later).

Because the driver boots a single firmware format, the incompatible
parts of the protocol (queue pointers in BAR0 registers, MCTP/NVDM
element headers, GSP_INIT/GSP_SUSPEND GMC commands, load-and-execute
events, ucodes and state monitor buffers) must switch together. To keep
that switch commit as small and reviewable as possible, everything that
can either run on r570 or be compiled ahead of time is landed first, and
the removal of r570-only code is performed in follow-up patches:

- Patches 1-6 add the remaining r000 building blocks (GSP_INIT with
  SR-IOV VF info, GSP_SUSPEND, and the ucodes loader).
- Patches 7-11 prepare existing code and bindings for the switch while
  remaining compatible with r570.
- Patch 12 performs the atomic switch to the r000 GSP firmware.
- Patches 13-15 delete the now-unused r570 code (GSP sequencer, r570 RPC
  commands, and r570 bindings).

The tree right before patch 12 has been tested to boot on r570, and
patch 12 onwards has been tested to boot on r615 across Turing, Ampere,
and Blackwell.

Based on drm-rust-next.

[1] https://lore.kernel.org/20260918010719.1176945-1-jhubbard@nvidia.com

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
Alexandre Courbot (3):
      gpu: nova-core: gsp: nvkv: add const constructor for Key
      gpu: nova-core: gsp: re-export PowerStateLevel from gsp::commands
      gpu: nova-core: gsp: zero-initialize FMC boot parameter structs

John Hubbard (11):
      gpu: nova-core: gsp: add the GSP_INIT command and its reply
      gpu: nova-core: gsp: add the GSP_SUSPEND request
      gpu: nova-core: firmware: add the ucodes firmware loader
      gpu: nova-core: gsp: define GSP_MSG_QUEUE_ELEMENT_SIZE_MAX without bindings
      gpu: nova-core: fb: increase Blackwell reserved memory sizes for r000
      gpu: nova-core: gsp: drain the message queue while waiting for GSP suspend
      gpu: nova-core: firmware: add r000 GSP bindings
      gpu: nova-core: switch to the r000 GSP firmware
      gpu: nova-core: gsp: delete the GSP sequencer
      gpu: nova-core: gsp: delete the r570 RPC commands
      gpu: nova-core: firmware: delete the r570 bindings

Zhi Wang (1):
      gpu: nova-core: gsp: populate VF information in GSP_INIT

 Documentation/gpu/nova/core/falcon.rst             |    2 +-
 Documentation/gpu/nova/core/interrupts.rst         |   30 +-
 drivers/gpu/nova-core/fb/hal/gb100.rs              |   23 +-
 drivers/gpu/nova-core/fb/hal/gb202.rs              |    4 +-
 drivers/gpu/nova-core/firmware.rs                  |    7 +-
 drivers/gpu/nova-core/firmware/ucodes.rs           |   65 ++
 drivers/gpu/nova-core/fsp.rs                       |    3 +-
 drivers/gpu/nova-core/gsp.rs                       |    9 +-
 drivers/gpu/nova-core/gsp/boot.rs                  |   72 +-
 drivers/gpu/nova-core/gsp/cmdq.rs                  |  366 ++++---
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs              |   21 +-
 drivers/gpu/nova-core/gsp/cmdq/rpc.rs              |   42 +-
 drivers/gpu/nova-core/gsp/cmdq/rpc/continuation.rs |   10 +-
 drivers/gpu/nova-core/gsp/commands.rs              |    7 +-
 drivers/gpu/nova-core/gsp/commands/gmc.rs          |  174 ++++
 drivers/gpu/nova-core/gsp/commands/rpc.rs          |  284 ------
 drivers/gpu/nova-core/gsp/fw.rs                    |  530 ++--------
 drivers/gpu/nova-core/gsp/fw/commands.rs           |  473 ++++-----
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs   |  385 +++++++
 drivers/gpu/nova-core/gsp/fw/r570_144.rs           |   31 -
 drivers/gpu/nova-core/gsp/fw/r570_144/bindings.rs  | 1060 --------------------
 drivers/gpu/nova-core/gsp/hal.rs                   |   13 -
 drivers/gpu/nova-core/gsp/hal/tu102.rs             |   12 -
 drivers/gpu/nova-core/gsp/load_exec.rs             |    1 -
 drivers/gpu/nova-core/gsp/nvkv.rs                  |    9 +-
 drivers/gpu/nova-core/gsp/sequencer.rs             |  353 -------
 drivers/gpu/nova-core/sbuffer.rs                   |    1 +
 27 files changed, 1266 insertions(+), 2721 deletions(-)
---
base-commit: d9da44362d77bcbf1f5bfd2ba1c514e776fdb07c
change-id: 20261202-b4-r000-switch-c9c3cd685b09

Best regards,
--  
Alexandre Courbot <acourbot@nvidia.com>

