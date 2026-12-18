Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338B660A2603
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VeUoKP98
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9AFAF11366C;
	Fri, 18 Dec 2026 12:37:53 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011015.outbound.protection.outlook.com [52.101.57.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 38CE811366B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:37:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bYUc0dFnHmUSBeCKeu6dYXgEpxPxSs3byzYUFjKTWgccivnjljBr1Az+L+pT9bqRpkESmfakGrL5F9tX9grYRTSWJvPtybBlIUFI/S7cRarrKeJlyykyvEdLNWJ1fCK+6yU1DjCNHnMA8J4qwXrRj/h4EWbJ0MJO7+4pokLiLK7Q45Z016vYyY9hH4Pa+1K6Cu7by39GTHgo9WCTRTETxms2h+dPiAwQeryRCPMd2igU4Cpr4bqwvPsVDBDSkuSUReWVXgiLHDpAmSoHumaBcRnu4HvM11ANnOaWtB2Agmwv9W9pv4pzPVnhczJUKYcZyfpOnHPxj1cNBt2H0IKfKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/dlDioks472u1L2IQyGyNVhKgDL+oHLhxktAt76Dqo8=;
 b=TvalJITI+0MyrqNOdJtXGgK9ZCiwm16pxYMzX6u+8i4Yu0bZf1lY8rbyoPfXcp9gfa8D9Tq0kiLNcOxP57A2zgYcORrji8Og29HkD1yJ5vAemk0uX6hJJMMxAZ1rIj1FyA6Xr5IMtj+WpsbHk7evgzhvGH4Y3V5R7hTy68nemuexwipoMfTJ125fj/DK/d9tPUyCvQwHz5EWlbKnHwNVcUzjIla9Tj8wgZkuBdNoP9o3ZBLQwyjQzxWKnby/Y3G9oYrfpkBKpZDKFt7Ryr5ACpYQnHeEaG/Z1oYuJaw8s7K4u7InxtrbdKDhBt6TxY1z9V7hBgmNTM4bceLZOpO3jw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/dlDioks472u1L2IQyGyNVhKgDL+oHLhxktAt76Dqo8=;
 b=VeUoKP98i/zGNywCDIRIa9NOlBXpBNjmMZOE/H0VSo9vnGZebFka/1+1zn3P3K3LICXRehL4ctlH2AxIqxJ/1Jx6kndKyMqN8jKTWoO18Neqq+f2NNnXYTi78ajU94z7DXncn9m2v6ylubdGLRleG02PAkVrQ4RfnrOpNl7pisILUT5tXzr1fX/67ivg3iiFvFDaH2a8xNhE2Bk48ei2zI+lSG5bmrgKXdiEs3AtLbNBHej8nvNyOYMmwRWeR8BJO4fkEScptPZG6ZE0dJyEJMEgtoBA0qaf0jtFZkTsnAj90GuJC/VDhd0USRHEBjogGVwRQv253c4g9RvxuOBVOw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by LV1PR12MB028288.namprd12.prod.outlook.com (2603:10b6:408:515::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 12:37:43 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 12:37:42 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Subject: [PATCH v2 0/8] gpu: nova-core: r000 follow-up fixes and cleanups
Date: Fri, 18 Dec 2026 21:37:38 +0900
Message-Id: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12Oyw6CMBREf4V0bU0fvHTlfxgWtVzkGmyxhaoh/
 LsFdOPyJDNnZiIeHIInx2QiDgJ6tCaC2CVEt8pcgWIdmQgmci6YpI4xRhvbdfY59p5mB1lkJVe
 yyTSJpd5Bg69VeK429uPlBnpYLEuiRT9Y914XA19yP3n6Lw+cMsoLnqcKygIkP5mANaq9tndSz
 ZvewWOMt4fv5jx/AGpocmvUAAAA
X-Change-ID: 20261203-r000-followups-5937581a3f5c
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P286CA0090.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:369::17) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|LV1PR12MB028288:EE_
X-MS-Office365-Filtering-Correlation-Id: 961a8939-65ac-418b-2fa3-08df5d03b5b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|7416014|23010399003|366016|11063799006|56012099006|6133799003|18002099003|260925022911599003|260925021911599003|261102123227099003|260925021311599003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: gAF9520vop9Jj7TL0Q/QVKhkFRnH6ZKT1R6hKx9X1GXeU3OPXS0WLYduwR+FJ8YdNcb23HXf7QOm4UQlqFzhfCZoNye797dro6tivauNivEaDWZDqbAW46RqByEmD3FO+KYQ+IZHD0Q6RlHVTM2C9wg2ApjtKEEQRG440bG84uUgzASl+Yt9lkIAcH+lqF6k0kCRgLCBj+8pGFKV5LeEVYEjAErk5XWmHqohENph1TJLxTJzUl6ZzY0nwPOos12dxxTwVS9rd8BSFM+xn4/lF1218nSQJra9TVJ8fKM/W8Y8tde+8qC2CcUC4jIjsjinjWa/IUYWJFgC2v3V2IWv85jc09WEbcikIC31vLhoHAO77W0TB160Jvp1WTmS0oX+mrYaNnbcawaUFwmleKU2b/1hWZlbgaDpo3u3gf56HDXemCiFTI0mDifLR5+g55lRbhUJeZz4OI7I5RMZK25ZirBNFGbWj8GmkrtACc0X1EtxXw7Psj2hCpubbZZeB/zYdZ8iJILexyZBysIbKt1KXwmsGMaTPKOt0aMnz9P29xWbDLPQweApiBntD69t4RPjU9Yg/Og7lXKR6ziOQSa17fA2FqNyLDKwhGzipuoXKionnGGj2pNdPF9q8OBi65QdzLO8z6d/N/uOmI6hqtRi66UGIUnSU7C1dw3NsBexSA4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(7416014)(23010399003)(366016)(11063799006)(56012099006)(6133799003)(18002099003)(260925022911599003)(260925021911599003)(261102123227099003)(260925021311599003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z0RnYzh4dVo3YzAxdktSK21MU21Gc2JQSjVqVEg0ZEZCTVdkUkNhbDhFa29l?=
 =?utf-8?B?QWZTSkwrNGVkUW0rS2JRa0ovREcrN01DL0gwa2hrbTJCcXdTWHBacnBTZGJu?=
 =?utf-8?B?V3JlNE9ZSkpqUVlBL0FUT015cDl3blVNL0huTG9lQU9qeFk3K2NKWHF1YWkw?=
 =?utf-8?B?REYrYlpqMmFEcTM0TStNNXpNYVF3NGVwanhlS1RkQldlVUhzZDdNVUJ3TFY3?=
 =?utf-8?B?WVFZRXR6QUtlZzVHYzZCR0N3aVZ6ay9EVlRRcmZEcm5nM2dPUlFtSWRZdGxP?=
 =?utf-8?B?K1NybmNUa1IrVE44MG1HTWlIQVpNQXFDbGFUZDRQUUFmNlFlMXJRWER2VWdH?=
 =?utf-8?B?b1NqZE5tR0xER3Jxc2ZxR0lkNTVRQlUvbkhNRlN6RnE2bWR6cnlGY1FodDlM?=
 =?utf-8?B?d2FqeVEyQ2dKS1lIVENaR0JuQjlNZVRLZUdmM2RyZzBSVXBaY0RtYWFadmcw?=
 =?utf-8?B?VE5ucG9vbU1scjhRWS9DMncxczdlKzBFYWNQamkvZEovQlc0QWJKMGpIMU9Y?=
 =?utf-8?B?VXB5cEhCTkZ3VDJzVnlZUUFwb3dIOEJtaWgydlg0RU9MTittWURwQU5URko4?=
 =?utf-8?B?SzJtTHBRM1JhT3BheGFSdURyU2dZUmdkQk9kVVo4R0VWWmNJQlZxSWE3VG56?=
 =?utf-8?B?ZGFMbVphZEkyU2Eyd3NDUkl0R0dhN3RGSFVFVXg3YnFOT2l6Tlg5dTA0ZTlC?=
 =?utf-8?B?VE5iOHRKSlY1eEpRMVJSUlFWQms2Zk9MYU12aUJMTGUvdHJPS3JDOFZNcHJY?=
 =?utf-8?B?MkxBTkhqM2xpUXpUQlBBQzkvUkZwL25zWGloaTBuTFhhak5VWTZqU2NLTHNV?=
 =?utf-8?B?MlNaSFNJSHA5a0taZzBneFRycE9mREw5TWIyb0p1WUxHQm50ZDVqbk1HTEd0?=
 =?utf-8?B?VDR5TEYweGwwNVRMRDlEbE1KYnBvL3M2NU9rdDFhRklvSkFEKysvaW1QVjd6?=
 =?utf-8?B?M2RaNTdMUXdkRlZ6QXlBUWwyZVNxWkk4c2pPaDZGSVZ2UGJ3TDJhNjNmY2dp?=
 =?utf-8?B?Y3JTUkN1ZjBFUVozaWJ3VitDS0JKTDBBNzBJZEtSQ1Q4TWpQMjNOeDRkMi9G?=
 =?utf-8?B?OXlEL3Y0NEJVV3dmTklpWDZZcmJIelFWM0ZQR3YvZytjQm14dFhPTFNMYW1L?=
 =?utf-8?B?MzdLT3doajJZbW9LUitDa2Fua3Y5c2R2ZHBYakVmU1N2bG1GUkhSOVluQmhD?=
 =?utf-8?B?MzhJWkNKRTA5OUZDa2dlYVprZlFaMWJ3L0ppQTh2LzZKeGlOMllqZ0p4L3Bx?=
 =?utf-8?B?WmRtcEY4MTJRc3Z6ZlVwU3IrREpIdG5DTmsvWndpanhkZmhsOXg1dkZrenR4?=
 =?utf-8?B?aXp1ck9NVVI1VUdLZjhUZFUwT0JWRmcrcDFJVHhUOHFoMzY3TGc3MzBFUWhk?=
 =?utf-8?B?WG1lMXJBSVkrQ2NaVFBkazRUNGRqWDNUY0sxM1YvZWNnRFhnK1lpVzlVUThQ?=
 =?utf-8?B?bXBzbVdiSFV3TFpqODd0dkV6RTVpdmtzdlNNN3ZTZEdVYktCb1V3U3hJY2Iw?=
 =?utf-8?B?YkFvUFdqdm1NcFF4RUJ4ak50WmhEc0RiWE40NFhzVVBURzczblFVMm1Hd2Mw?=
 =?utf-8?B?dXNMbUM0TTdJdGtXWlpyb25FYys1bkpYcnRCQzM3bnZrMWxnMzFiYWZQUnk5?=
 =?utf-8?B?UHVFSWlqYlAwak9KTGVzSlVHdHhXRkFrNTRxWkdneWZiTFhoVFd0Rkp5eHFx?=
 =?utf-8?B?TU9MOXRnaWEwRUt3NzVSbnduQUY5Yld1dThnWUExZFd5YUpXazZNOFlRb3VJ?=
 =?utf-8?B?b3h6TW1qeWdnTCs2TTBDMlJqaTltbkNDYTBkMGtWY0RaMUd5a05BY3BsZzU3?=
 =?utf-8?B?SjVBUnhnSVpraWsxbFh3dDg2eUdKdlk1dFV6TlF5VEJMamNWUGRjSlVDS3VD?=
 =?utf-8?B?R05MOGNIZHZ1R201SXJFSlUvMHpzVjJpQjJSNDUxd2NOT3pwWUhiWk5lYVdQ?=
 =?utf-8?B?cklTZUIzQmtibWlWR1JyOUJtSVVkOFhIVXdnT3hHMy9ndm1wRmJoSjZGZlZN?=
 =?utf-8?B?WVhZNVgyT0dUZHRDQ3E4NnNyU1Ntams5aTdlZXJPcFpYczY1MDduRk9qS0hQ?=
 =?utf-8?B?RVVJUzdEUnN2T0hqa0JtOGxqb0RNNlpaanArcitQeTNubWFJZ25EYmFIYjJK?=
 =?utf-8?B?YTdZTEVZZTBWWS9uNE5xV0xkQUZZZWNjVWhVUW0vMmVMbWJCczhPSk93T2Ra?=
 =?utf-8?B?dTVDZXlBSFFmYnNNdHF3dW4rTFFINXQrTnJxQlUrM2wrZXZVbklQNGxXeGlO?=
 =?utf-8?B?dU02K3RnMWdmSFRRNExUSDZTUW9QLzJNeGdqbmZnc2JXc3RyVHBjMGNndlF6?=
 =?utf-8?B?V0pwbnhTSmlwbzZoM3orK2xMdzZ4bXJvUkxHcHRER0g2dDdzWEdyekNkWWF5?=
 =?utf-8?Q?Bz6uzQc0QhTfoQXh1q3lhdn2F+GbZ3lg1OrKKmLf0P4tY?=
X-MS-Exchange-AntiSpam-MessageData-1: KfMxSAb5C/xK5Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 961a8939-65ac-418b-2fa3-08df5d03b5b5
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:37:42.6304 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hTQkq1OdQSHuSkeDzWcKn7hS7L9pUzaG8Nmxwq3buLKNLtnAWovCx0CeQr+WUZTMNQzls1SAaDT8KEtgz08lew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB028288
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A few follow-up patches on top of the r000 GSP firmware switch to
tighten message queue handling, align the FSP boot layout with OpenRM
615, and tag the constants that should move to the firmware TLV
metadata.

Based on drm-rust-next.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
Changes in v2:
- Rebase onto drm-rust-next.
- Add patch bounding Cmdq::drain() with a timeout. (Eliot, Sashiko)
- Add patch tagging firmware-dependent constants with TODO[TLV]. (Eliot,
  John)
- Keep the TODO[TLV] tags on the FRTS offset constants. (Eliot)
- Tighten the RPC sequence number documentation. (Eliot, John)
- Return the GMC length check result without an early return. (Eliot)
- Add patch logging unknown message functions at debug level. (Eliot)
- Remove QueueElementHeader::nvdm_type(). (Eliot)
- Use dev_dbg instead of dev_warn for dropped messages. (Eliot)
- Correct the description of OpenRM's handling of unknown NVDM types.
  (Eliot)
- Simplify the load-and-execute event handler by logging unhandled
  events before calling it. (Eliot)
- Add `Fixes:` tags. (Sashiko)
- Link to v1: https://patch.msgid.link/20261204-r000-followups-v1-0-17164ae87e31@nvidia.com

---
Alexandre Courbot (6):
      gpu: nova-core: gsp: cmdq: add a timeout to drain()
      gpu: nova-core: tag firmware-dependent constants with TODO[TLV]
      gpu: nova-core: fsp: compute the FRTS offset like OpenRM 615
      gpu: nova-core: gsp: use dev_dbg for unknown message functions
      gpu: nova-core: gsp: cmdq: consume elements of unknown NVDM type
      gpu: nova-core: gsp: boot: ignore events that are not load-and-execute

John Hubbard (2):
      gpu: nova-core: gsp: match GSP RPC replies by sequence, not just function
      gpu: nova-core: gsp: cmdq: reject GMC messages with inconsistent lengths

 Documentation/gpu/nova/core/interrupts.rst | 16 +++++-----
 Documentation/gpu/nova/core/todo.rst       | 11 +++++++
 drivers/gpu/nova-core/fb.rs                |  4 +++
 drivers/gpu/nova-core/fsp.rs               | 20 +++++-------
 drivers/gpu/nova-core/fsp/hal.rs           |  4 ---
 drivers/gpu/nova-core/fsp/hal/gb100.rs     |  6 ----
 drivers/gpu/nova-core/fsp/hal/gb202.rs     |  9 +-----
 drivers/gpu/nova-core/fsp/hal/gh100.rs     |  9 +-----
 drivers/gpu/nova-core/gsp/cmdq.rs          | 44 +++++++++++++++++---------
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs      | 37 +++++++++++++++-------
 drivers/gpu/nova-core/gsp/cmdq/rpc.rs      | 50 ++++++++++++++++++++----------
 drivers/gpu/nova-core/gsp/fw.rs            | 20 ++++++------
 drivers/gpu/nova-core/gsp/load_exec.rs     | 13 ++++----
 13 files changed, 139 insertions(+), 104 deletions(-)
---
base-commit: 4c6c8016103647fb3e65f99e79c089ada317940a
change-id: 20261203-r000-followups-5937581a3f5c

Best regards,
--  
Alexandre Courbot <acourbot@nvidia.com>

