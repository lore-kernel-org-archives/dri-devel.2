Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A70606A682
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MZgVDHNh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D50F10E64E;
	Fri, 11 Dec 2026 06:10:32 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011035.outbound.protection.outlook.com [40.107.208.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8654210E64E
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:10:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZASYgtTi1DlPMS6YgV/Ewz3h5rwQEJMK1TgKxCGkcw744KYj/nYQ4EUJafJD4m7PFbHbIpTmxH+BVRrvKzOtpCw547QjOceJvGxZXwp6OXD6OYtZllHV3OUQ8fu4+LstRc91ueL1Z7diL/IMRiSO+u3fHUZilFBFyaSw3jVp9O0hugY5Jd1k5kz/ZOe9Ub57c0/04KmtAv7TqqLIXZg0xFsK6Rhma4m0xp9/q8IjcOgc+iVE/8pwNBLuhVbit+dpkb0m5yXTS7ubJ23AHfO10qKfHHCY+HcbtzOhKcKE8OfbreMvPqVPvtidhBMh1YSHNqPjChGgsdINVmVt6OBmXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YGyJ9+gJyCh6fN2SxAacA4feCnTpjkrrYp+3wqE/yqM=;
 b=vt5C29H60+sjx+t4BfNW1fjhemDEzkvZgYiquRjze6mY5BcN6kL/AF741AEutpM7mTLWXprq+3tRUZzgjh0SlTD/l/gUpnvpzTU9IDUa8GGrANKYmgilu0np37DzTdKTR6KeHgOExJIMrg1RNUk3EZhfU0GgCBJDAjAqKJ2PZXGmF6gVtNUiN9f74vbfPNxdvpzZSLPHuskPX22++wXfA7gzEZDFCYDWHalaIEwUHaJShrlIqcWXU/MvUtdCm1hd5IGRurZnb6iPtS0yZVQTQYpKrdZ/2hW+oIlMc5sezLmTgy+2k+Dy56yWUGSPiDaKizyflKi7Dpk1EI7BETHNbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YGyJ9+gJyCh6fN2SxAacA4feCnTpjkrrYp+3wqE/yqM=;
 b=MZgVDHNh09997xZL/K6/JCq7EP0URh44aZfy19NbS7/gcQT3sRCqqH7Wv33XtgdMeaeAWxXRq59tqbPg7NudhDjPt8iucxxjEZIRj2pN0si4VLt92JTX1nxWOwWcVPRdMu7cRbJMhZLR22BZOhq757yUkiSgvdNe33pnwWTkPip7jW4qsXwd+zz8s9lZZ9Y5iGSnV2rv57aM1Fb1s44g0yI2u579PtrktNa2KtXs/DHhxEw/26piN5KWZXasG5cuj17G7V8c1u7KZuvQY6Z48ABhxEHoJmSqkD1cVVfea1m9+Va437r39DmPFbxAHDQn3gKGq+g8znHvbNANbMijSQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by DS2PR12MB159464.namprd12.prod.outlook.com (2603:10b6:8:40d::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 06:10:13 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:10:13 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 11 Dec 2026 15:09:38 +0900
Subject: [PATCH v2 09/17] gpu: nova-core: gsp: define
 GSP_MSG_QUEUE_ELEMENT_SIZE_MAX without bindings
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-r000-switch-v2-9-0b869dcbefec@nvidia.com>
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
In-Reply-To: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P301CA0045.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36b::13) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|DS2PR12MB159464:EE_
X-MS-Office365-Filtering-Correlation-Id: f8189382-5c79-44cf-52a8-08df574d6af7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|7416014|10070799003|22082099003|18002099003|921020|10067099003|261021121427099003|261009223027099003|261021123027099003|261026121527099003|261102123227099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: yEMIRZsuS1tWhgJBvhTKFUixV97INlzp472eS1UXNs9/gykG28UCfVWo1V4YnvR0IqBceeCSdMbap4dmzWAJhrRpljgATp9thST3eSFxWidzfwaOXdw6iFhUda0ommVhW3GMpG7qTFJkYtV2/IRM1OUYFPPZCzFaZxUjL6L8ySHGX5w/+HgHe8MGtNaQfR7ktNG8TkxvWZTixVO1uJHAG9xv+7YHvTgOBNjtntxhbyyFWkp7gmHDnMjsDlCAQbwzroVkX9tJoMW9+xsPB7fylTR8Eq30J6FRx2IjXdQEQFAy5KsFgKJ/gUTC5WKJSP8MCCckPqU1Z6DncjTZfTnIFIajAJ+2gFJuzkoUE9RMq6aOV9FFcnpTdNYrhWFGqb7p8QS8LLNIzhBydLRhs+BYahXgcPE0PVZW8k4XF4w/JKYsQJJoFv3Mtyl1k+pnfVhoxz3wGA7VOFAPkYaJ18isCUGN3Vu56LIE/e6JzVtt5dgN5wnkLNRsuuVhagJd/SSPyoSbjqfBoFKO7ihPDQg4OsdJpHZrOSbgn9Scy9pI9gqwFZtUhp70HrrMez4N3sPA1MnWCMftXHz8AAq6jE+xmq7J1pN+ktE6sMdWQvMnGwHm9Wewh1c0lxFCHb+nsl+1Wb7DMtbi+4Z4Wd2AEYCcnN9b1uOg4R5OxfjeW1wafJ+/bkk0iWd5GWVeniUBaXvg0wXE3+spDrWucLtH5AHvQw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(10070799003)(22082099003)(18002099003)(921020)(10067099003)(261021121427099003)(261009223027099003)(261021123027099003)(261026121527099003)(261102123227099003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MVNzbTdRQ0RlQXFoeHg2dUNHc3hGQ0ptanpEbWNPcVZLODhhQnFpZTVUbFFj?=
 =?utf-8?B?dlljVUl4bGlNbXBheFlWRXU5VlRjWkJqcnplY3dHRk1Ba2tSUDZRYVFQUXJF?=
 =?utf-8?B?YU11YWc0SFFON3hUQlQzS0ZzQllZaEkrMmU2ZGo1NFFPdGNJRWNUUy9pNU5Q?=
 =?utf-8?B?U25heGh4d3d6VUl4RXdBVjIzWXdvc2Vwd0hoVjNwQlRJbnBHR1dRRlRpUzZZ?=
 =?utf-8?B?U1AwRmJCOW9MTmdHTXRFTVdtd0QyaDB4WGRGOGF1cmd2MFRUR0pEam8xazJZ?=
 =?utf-8?B?RnppeWdwV251UDQ5MFlyUGlsMkVXNDY2TUpEcW5LTjN3ZW5QSXFTZ0xiUEgr?=
 =?utf-8?B?MTlBeFNEM3VLUkEyZUlQdWNGYWlGVWxlN2dsQUdWajJiNkdDemxCL0QzUXJp?=
 =?utf-8?B?Yk5aSDdsbFVSRVdMSVQ1MVNNVktWZE9CUTFHSlpqdVprcmNsTzlmWWZIRzhl?=
 =?utf-8?B?V0FZWjVNRFBUTm05SXZiZ2NUelhQTWtnb3FqL1hkdER3amx6MWtGRzJENFl5?=
 =?utf-8?B?ZWNzZFBCVlArdG9Xdk5vZDVSWlZjYi93bkc4M1NRUlJjRnRxeC9HYW15WFpF?=
 =?utf-8?B?YnVOQmZGeitFaHgxSVAwTUkwQ1Y1UEMrVnN4REZ1aXZTQnpTdXI3TXY1eVZX?=
 =?utf-8?B?SW12NkFaN0RuNTdiL3o0ZkV2bm5wR0FMYW9Ba1BpTlcyTUlsQzdiM0p6UCsz?=
 =?utf-8?B?cmhBQng5UE5RcnZqNkJiTWdMTmpSWGdZaks0UDVqNENZaFNMRGdMdk9HL1N0?=
 =?utf-8?B?MTNIMDg0djNBcjNHaG50bXN2bG5TNmFreGxZdWpyNXZVL3FpTmpLdk5jOVk4?=
 =?utf-8?B?Y3ZJTFJwbkFjNVY3b2d6cEYrUGdYQ1pqckdMdEtiQlkrUlNNTDdNUEw1dk44?=
 =?utf-8?B?NmprdWZUQTlKWEkydGJVcFJyKzBKb1VNNElsTXU3ZnpsTW1YNXF1RCtlWlNV?=
 =?utf-8?B?MllLUmxhYWZWcUlpZXBXTGZYdUFSd09IaXJDejl0QVVWaENqUEhHWTB0N3Fx?=
 =?utf-8?B?cndPUEprbmNhR1NLaXNzRnpnVzZOeURXb2dHenkyV1lJY1BJY3dCTHM0YzVy?=
 =?utf-8?B?YW94T2VYQkYwNzc2M2VGd0c1VTlIYnJvd0o0RGVaWGJvYXBnQ3djdDFScXR2?=
 =?utf-8?B?VjdNdzZndFE5OUhMUzBJSlJZMnVwazhKVWFDTy85MXJZc0pzZEROTElXT2xi?=
 =?utf-8?B?UTVHQ25BaHpLQ0todFkrRW16aGVKNFp3Q0hNRTNpTDlYS3M1cWthQjNsdHFu?=
 =?utf-8?B?V0FGcFYvcnFEcTNKYm1Oa3BuOXlNY0xXUWh2RHZOZ0ZWYWZNZkV0Z2o5andz?=
 =?utf-8?B?Q1F2ZXRoWDlDWGE1d1ZINEdPbWVueTQ5SG9ZeG53a25IdGhkZXBIRnRWazNm?=
 =?utf-8?B?RnZNRDdoOERSMTh2bGovN0dpRVZjUWIxR1orckQxbTRkRzRZcXdQRHJoTkov?=
 =?utf-8?B?ek5DZGNrRjFRVE8wdDhZZWFWMmhyL2QzUDl3Tm9KS1oydVBnUC9UWWNNbnlv?=
 =?utf-8?B?dnVQaW9pb0M5NXo3azRlWkUrOG5MOVNmSmFQQmxwcisrRFZJMW1RL0RoZU5z?=
 =?utf-8?B?VGdDczVUMGZTT1lrSFBrUTE0WGl6cW93dndEVkh5YnY4TjN2bC95U0pUK1lU?=
 =?utf-8?B?YjV0YWFPUjgyN2VHdGVaN0RJU2h1V2VvRDBNczZWeHN0ZDBIWUhEc1F4QlQ4?=
 =?utf-8?B?UWcvN1hBTzB3WGovODllenVJMnRrTE1Ib0tuWWNRbTZoRE5IaVQydWVPVlgz?=
 =?utf-8?B?S2h0MnRRVFVVUGQ0SWJRd3BFckZ2cm5TK1FJMGhiT3lqYWl5UDlBWUprU2t3?=
 =?utf-8?B?L0luU3ltZldjdVZXa1g5MzlZaWFKZGU0Q1U5eDlLb0xvUGNpN1NraXdEQWZr?=
 =?utf-8?B?V2h2VlZtbklFb3IyemlHL0xpazJPTUMxVWlVeU1IQVNtYXVzcVJDUmFMY09r?=
 =?utf-8?B?eTFjMkZhWTQ2Zm8wNS9JOGVkQXpsS1E5dmd3NWx4d3FvRkN6U3JMUFRwbEpO?=
 =?utf-8?B?dHQ0NVY3dVU1NG5UOHZmL1ovdFV0U2ZQTjRVbmR3VGo1emVRVDFId1d2cmRa?=
 =?utf-8?B?Y1c1ZFRHT3BUd3hqdWNHbmJhR2Y3VG43cDNkSUo1SHA2cVA5SXFNSmpnZG9T?=
 =?utf-8?B?SUdXdWhtRTZpdkJjN2QxcVZIOGRqSC8zUDVpWDNmWHJRRVBjWkRoR0UzRW00?=
 =?utf-8?B?ZGFUb0cyaElybXg5TExMN0I5dnBBNDVkWXNIdWRGazFkay84d2xiSldOcEQ3?=
 =?utf-8?B?MnVjT1lFSlpxMXVhSi9ieGszczZMaUxqbDJUa2p1N1VSZWhWNjBWdVRPZU9r?=
 =?utf-8?B?N0U1SStPQUhuMzZrNFJnR2lveUt2K2lDckJDSVlQa3o2WHBFOHMydXZuTUNZ?=
 =?utf-8?Q?Lt221b79sUfa11ubV+8BWBHsRXidq0MK1+Rka8iqEHkQx?=
X-MS-Exchange-AntiSpam-MessageData-1: OfkaXlLXfP5llw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f8189382-5c79-44cf-52a8-08df574d6af7
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:10:13.1516 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T8sXGtrlWOJNk3oHUaiq9fr9bOnPmOSGV36K+74wLeJ0Bo4qeqEYMMI2JnsomtvcLg9VFnViHEWSOcjFytUPZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB159464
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: John Hubbard <jhubbard@nvidia.com>

The r570 bindings define GSP_MSG_QUEUE_ELEMENT_SIZE_MAX as 64 KiB (16
GSP pages). Starting with r000, GSP-RM no longer hardcodes this limit in
its headers and instead expects the driver to configure it at boot via
MESSAGE_QUEUE_INIT_ARGUMENTS.queueElementSizeMax, which both sides then
enforce on sent and received queue elements.

Define GSP_MSG_QUEUE_ELEMENT_SIZE_MAX directly as GSP_PAGE_SIZE * 16 so
we don't depend on the r570 bindings.

No functional change.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/fw.rs | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index ee861b47eeff..fe4e3e3d3283 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -68,8 +68,9 @@
 };
 
 /// Maximum size of a single GSP message queue element in bytes.
-pub(crate) const GSP_MSG_QUEUE_ELEMENT_SIZE_MAX: usize =
-    cv!(bindings::GSP_MSG_QUEUE_ELEMENT_SIZE_MAX);
+///
+/// GSP-RM receives this value at boot and allocates a heap staging buffer of that size.
+pub(crate) const GSP_MSG_QUEUE_ELEMENT_SIZE_MAX: usize = GSP_PAGE_SIZE * 16;
 
 /// Empty type to group methods related to heap parameters for running the GSP firmware.
 enum GspFwHeapParams {}

-- 
2.56.1

