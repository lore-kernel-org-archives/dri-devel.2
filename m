Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99B6606BB9E
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oaqHy0sc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4923F10E6D6;
	Thu,  3 Dec 2026 12:09:49 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011053.outbound.protection.outlook.com [52.101.52.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76F8B10E6D6
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:09:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oa3kRFnESku/DPWmhDI95meUfZ94a3+7qMsLPpbDkdMveZ0lkyAyW1Afzrnv5bsy0wy384vFU187AwkPWsEoQRRa9IVtJHCBLzyqWPJR7WM8eXfsAEyLu3o5BOM+ut7ryIV1Prr9vyykHBeUZFnFMgXGndYejcI7qG3/gwKVhficSinQniJvNXxvE7ehDJoJn+5Vxto/J+zaC5YjLBy1mvwMY36/K+IYwJnT3L0ge2k58rZA3edYIU0cODbVeIxOmH8VwZG3W0fdKx/qdXVfk6JMhD0EKUD8iCzVic82upO9Iuj+XVOOcbQeMhoLlS8DkVeU4vCmAJp2llYCbo9E6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GZeC18spuOZqt+4DU/oSjrm3LINVr9EufOAcazIKnV0=;
 b=aY3nWlMfbmxxg1tdGhU8Zu/AHmsqcUSJDlVk5+YM05PV+DiymDFYak4LGSHnMr1P1TiJkfeiGO34kuIWRW37torat4g/TqQ26GxdMSHvWakBFXIeWy1NOB53S91xl6glfwpYNDUpHogPjEfSxjsDQIKKAgZQLG5y5c3mRrho136HY81ymT/Tgi6DK6GpB5CNxnoA+TQU0Vj9FtJQYz7Z7FyrIQbm33HPPQYoPUzqjM8X8Fhv82jaRyImhhgk4EuXvw0Sg6auYe6qqIbcBI28Da7oGDC679/cQDgW+l3qiaVGy9Y/w23IoAlbSOLi4Rdr6CEsLNIgpFMG3LUF9tLPzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GZeC18spuOZqt+4DU/oSjrm3LINVr9EufOAcazIKnV0=;
 b=oaqHy0scrgPZP81I1hgfRd0l63DAkdhup96EGkOdX/Mcp5I+L4zbvLhcEbE3vlQ77g9Ela/qacC3h4+ozpEHSZOqt13SzLvJK5gsZLoZvxNHywzW93HaWKj8H59QAvYvsc999sYOnLtiVuNmZ4kcqEP+4Dy7pNRQ3fFvJv0yXKal2Zpu9onVw6ppHF7kmwMx8VWSP5PJL8T00nMh2X3tplagvZA1b2QRlJnKSYjO8Y29KAxk1d7qv9BnFPeS20gv63MZ7iUkO4sBpf+r7gJ3IMfxw5u7Th/gN84zvD7bzaKUSXDki+4IHisMpMAtc/u5yDZxSrdaANgNVDm1GYxqtQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by LV2PR12MB999073.namprd12.prod.outlook.com (2603:10b6:408:352::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 12:09:38 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 12:09:38 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 03 Dec 2026 21:09:18 +0900
Subject: [PATCH 01/15] gpu: nova-core: gsp: nvkv: add const constructor for Key
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-b4-r000-switch-v1-1-b1463ec6dae2@nvidia.com>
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
X-ClientProxiedBy: TY4PR01CA0047.jpnprd01.prod.outlook.com
 (2603:1096:405:372::7) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|LV2PR12MB999073:EE_
X-MS-Office365-Filtering-Correlation-Id: 05de52a0-8b36-4367-c019-08df51364d90
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|10070799003|7416014|376014|22082099003|18002099003|921020|56012099006|10067099003|261021123027099003|261102123227099003|261021121427099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: z7g31PwaTnJrYdt2kphg5VpuAFkJnvN1RWDia6uk+YJnwl+JfgI9eO4jT73dv3YrRDflc587/DjgBkP/vrz/G9op6aeACZ3cAE6xntO0DMFNcEOdNmokqhREQVD97SsaGJR7QQcHP+60A3cgwXn6CCMYoqU7oH5rBHo8SLkVfsha/Xfg5RoEQz6OClNauX9PavowSrqUIPHAEgViIUUxPOrvzywLAVRZzEdalnyxu31b5DKZHmKTv+DOCfWRKWLiKwOVCGj8mHsc5KeLxGAe/J6vpGM/ethxJYWHtE42JcnG7izI9dAE/mMQ944Azp37xT3JffXlIiVBGV1AKN14hm4penzHeLYZTzDx6mPeFDQ88RD3qhlD+8W0l21abjkTH9lloQAW/MJMF7lVYTwriv/i/nx24SyS+nZxg1T7z1QsRMOcHhwmpnWc/D6fAS/KVY+17xZpCyQifldYe3dhTcaliE9bhKNU1kRHx5IiHx8hW+C1zTvwOcFw8ZIMHwx3WPeFVPQyH7LcuUGgewxBtPVSVq+Wq9/PcAtDQ2tSDCQZCo1xRad1WdGzw6hhFsOeEqbE8FDdnWu2TDTR+kw7RBDA3awhaGLL758daIkd7UQzKCzans+X/kDgKDPzIYYVtlC9tSDbnx8Npyb5GYw379uZWfTAtGE1pHLz83x0hh11F9tbfP+y44fhpum3VJlAdfSH+yM1OVlPKozRSRu/kw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(10070799003)(7416014)(376014)(22082099003)(18002099003)(921020)(56012099006)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aTUwYm9rQzhocGJnbGsyRmlQQ29PWGdZbVFNdWhHZmVUUUd2bWZ0bG90akVQ?=
 =?utf-8?B?TTUwcWplclk2emxqL29aMFo0bHpGL2cvclJYbFF2VFZrT1VOS2thK3hpK3c2?=
 =?utf-8?B?QmtJaHJhWDVla0JMQzJrNGhqNkJKcEpEYnE5VEs5Wjc0dWlNdXI3RTVRZlRJ?=
 =?utf-8?B?dTlmU2FqcDZNMk9SNG5VcE5vd0NhUHo5bXpRclY2c2ZYdThwTWVoN3EvRDQv?=
 =?utf-8?B?YUsvblJ0UVhYUERtK3IzRmprVXVCM1JsY3hmYmFnenFESmJxRHZIUnN4OG5P?=
 =?utf-8?B?NFZWcHpidGwxU3laREJlM3hoSHRMUTc2dXIrSVgzdHR3bktNY3AvL0tNMzFx?=
 =?utf-8?B?a1Y4eFRQWXNyYUJXTEdtZlEzVElYYThsTnpNV29EL3ByUnRoOElLc0hWVnMw?=
 =?utf-8?B?YjRCRTZmYmFDYk9SVnNJTjNDTWxZb3NSaW1mY0NzMjhlNGl6NnF3NGlsRlBz?=
 =?utf-8?B?amhFODVFRzhiWkRMTWYxaU8ya0FKTEY0VGZ6NFBvREZsT0RVbEQ3WWdubUh6?=
 =?utf-8?B?dkcxcU4yM1hxUkllMURLeG9SeXBET29vRGdQa3V4b2FLd0Jodk5zaHluTURy?=
 =?utf-8?B?NjVjWm50dGRrQ0F3RW4rYUZjUlkzcVRQdklMSDJHZHg0K1lhdmM1clZtQ3p6?=
 =?utf-8?B?Sm9HK0ZvYk1wL0MwZUZOZ2pYMnFYMWdLYklzRm93M1pERzdqc3FFME5PeVNX?=
 =?utf-8?B?dFl2VjJReHczOGMzd3JGOEpvZ3JiRXByaVlIbmdzQ1MxMEZFd0RIUUpFMG4w?=
 =?utf-8?B?QlRrN1grSkM3LzI5dFFQcHRTOTVxNFVHYm5zaWF3UWJOVE94TzQwSkxPajJ2?=
 =?utf-8?B?UmRYczhseGM3eEFkMWxPbzg1YWVsazc3MFVvU0xxZnIyYlUwamt0L2YwYzRn?=
 =?utf-8?B?Ujk1UGI2QTRuVm1ueFJMcGliWWI4ZjFSL2xCOFBnUW00Sm1JcE5ZaXFoRzNN?=
 =?utf-8?B?VnFkNWxvc09LK201V1hxTE8yUzl0U3Z4V2RYNHdaeTMzTHhuYXVEMEdmQzFN?=
 =?utf-8?B?am9jbExRQnRzcFJqa2pRT0ZYbFhvNFFqazkyMUlrd2MzL0pDQVhWd3FLOStJ?=
 =?utf-8?B?dFlvTnhpZldxR3FiNUFPc3pYUVhFcGQ3bCtLeHBrWW5sOEFaM1c0U3ErZWlm?=
 =?utf-8?B?VmVvK0U3VGFadjJHT1JKNEhHTnFUR1dKS2RNRnpSdm1JbEV4ai9kdm1LUHRu?=
 =?utf-8?B?S2lGRnJWeFk5Y1EvVjJ3TkU4YllCTEpDYXprMVR6a3h3MGV6elZ5aTB1SlFO?=
 =?utf-8?B?Q0lZelBwZ2IwbWRRUDhIZFVZbUViOGRtVW4xWG9sNENFRzlwbDNYdVZsQlZL?=
 =?utf-8?B?RWtZVDFWcDFhQVZhOG1WUWpqNEVuQ1dJZ3YxcU1YNW14VXk3T1pScnF4a2pW?=
 =?utf-8?B?QWg3TzJGZGdtVGZ3WmZFTkx4UDFwTDlpcE9sVTRqM1d0NGRmNUFtMS9TZGEr?=
 =?utf-8?B?ZWI1bERYc2RaZEJ6NzBNM250UlQrZlEydStLN3YrWHFjejVDZzJMUS81bDUx?=
 =?utf-8?B?RmhKcFhqR1J5N1NQQVJiZVJYN0kxcmMyZkh1QXhmNVhTc29jc3o4N1R1TUhp?=
 =?utf-8?B?ejdEMXpxb3Z2RFFNNHZ0Wm5nZTQ4SGpnSHcxU1JKWXlmQTR1REhqQ0c4bFFo?=
 =?utf-8?B?OWZySmlIb0IwNmVBT0dyTU92N0ExdnhGbFNRWEJQR2NlRFRsYUNQaXE2UGti?=
 =?utf-8?B?akVCQjFPaTAyYSs5eUJOc0lmWU5Wb3oyWEhEamF5eXhTZlQwMC9CUENQZlhv?=
 =?utf-8?B?RDlnWCthbXZsWU5YSGl1djAwZytuSlQrSU5jZkZPeXl1Q205VUVVVjhzaWN3?=
 =?utf-8?B?clVsZVpGTTFIUU15K1NyTmRXcHJzRnIreHRMSVFSV0oxSVZub2UzSzFtdFMz?=
 =?utf-8?B?S3kwSzdydTdXNjRYQ01hTVpSaVFaY0ZIbGF1REttWFVtTTVGUGtHeWVuak5O?=
 =?utf-8?B?bFhTR1N4U3BWRFMxRFRPbXowWjhwYms4SHNvNjEzUzFVWmJHSGhpNFZaTnNn?=
 =?utf-8?B?amRwY0UvSUdJdVZiMm5hSWZsWlh4Y0ZNUFlnZTNsaXF0NmZzQ1dSL0xoVmlu?=
 =?utf-8?B?cnMza0llTEEwbVQwRXBZaHdyQWMrQW4xM3VQWWZva2EwbWUzMWNRTTlWbSth?=
 =?utf-8?B?MlozVjZRNEV4ZlZRK01oSS9SdS9wM1dLVDRxZElZeVVKc0IwY3pnWUF1NGVy?=
 =?utf-8?B?TUxad3hFOGtXVmF5RjZWMGdIc0Q4a2FrVmZYaGxoTHdjVGNZczVBWXd3OFNm?=
 =?utf-8?B?eDdSaWJYeFh2VnN5aDRGN0dmRHM0bExiZGhzNCsrTVVLK1loanBOd2NySlo3?=
 =?utf-8?B?MXhWdXViUmZMc25TMzZWQlNrdzF4d0VmTTErWS9pL045VEtOTTgyOHFpUTJ0?=
 =?utf-8?Q?FvYN0aBn+xFDng1iOgCuq/Y3h2M02DcfpPZRbpehL+4Ui?=
X-MS-Exchange-AntiSpam-MessageData-1: 1UuidzMkOz5spA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05de52a0-8b36-4367-c019-08df51364d90
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:09:38.3026 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1IWvDG2iw5ucoHS4p5G2O8S6Wr4bFWNvWM3eGOWVcoBHM6ygz2hLF/9Q6j9jTGhgHYt8CYufBwCx/bNdpbV7Tw==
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

It is useful to be able to build keys as constants, which the `From`
implementation does not allow. Add a const `new` constructor and use it
where relevant.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/nvkv.rs | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/nvkv.rs b/drivers/gpu/nova-core/gsp/nvkv.rs
index f81a9e60d89c..20015b5b0509 100644
--- a/drivers/gpu/nova-core/gsp/nvkv.rs
+++ b/drivers/gpu/nova-core/gsp/nvkv.rs
@@ -50,17 +50,22 @@ impl<T, const KEY_ID: KeyId, As> Key<T, KEY_ID, As> {
     /// The maximum size in bytes we allow to materialize on the stack while
     /// encoding or decoding a [`Key`]. This is checked at compile time.
     const MAX_STACK_SIZE: usize = 32;
+
+    /// Create a new [`Key`] from `value`.
+    pub(crate) const fn new(value: T) -> Self {
+        Self(value, PhantomData)
+    }
 }
 
 impl<T, const KEY_ID: KeyId, As> From<T> for Key<T, KEY_ID, As> {
     fn from(value: T) -> Self {
-        Self(value, PhantomData)
+        Self::new(value)
     }
 }
 
 impl<'a, T, const KEY_ID: KeyId, As, const N: usize> From<&'a [T; N]> for Key<&'a [T], KEY_ID, As> {
     fn from(value: &'a [T; N]) -> Self {
-        Self(&value[..], PhantomData)
+        Self::new(&value[..])
     }
 }
 

-- 
2.56.1

