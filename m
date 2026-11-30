Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BAA606A688
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ksYGuG4h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB11810EDE7;
	Mon, 30 Nov 2026 09:29:13 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012043.outbound.protection.outlook.com [40.107.209.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AECE28953E
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:28:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BCaicgiewtd56QvYLwzfFelA2LtLCspydpRiuCiJ7pqEKoAkSsbsK8sWob/oyJ25/rdyR+9Ipv1z2mBhDG5KIVgizYGVjUPfqJ6ecQuvMiIsiHfS4XXXfGj1m1u/fCsc6IR/zgKqTShILtI5tOSHN+OnmITOq7dC50lRZD3Zb8FVQQFt/353rMnViocgzsvrhYJSK30A99JlmW/q0dZVaEArYgosj2mYzxf0TFDCKZo010r6UVwyrSI1/euxcx3Dp0xUgLGGKSsd7F0+qkCKBsAaglIkzqp8fWH16J1WMbT/CyfDGKrqN2H2KfMw9Ebt9qKbPwYm0PtXbA1RjUF9QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JSGaKwFA3Iq/kB+lxqFZyxmwtuwdAT/1mU03c+3KFe8=;
 b=ucqrHU4d172n0AEvA9yZCA7cTEqjZbJSiUkc0EalpJh9210tdzzSeTNkodN9BdTCLwmyWbNdnEY3dl7KR0+IU7tpqWrmI/1h1IClCefjAqbKDmveki7adFvEniXaPBm8KY5pat95aGUWreB/EaguNUakPtT9S/thZ5OYmakRDUtxFeb+h2vQdYBYGl+VN1HSjMHcNoNcrieOn4vbWXeBJSlIo5EYWBDBNTocVZTsobPi6Y9zSouN3BenmvgxK/ANSVVnduVmeWC1FSsat0aJUjX1DZAI9ALNQgR18PULbCwSW7gNFrm1IUTnqJX2MKa5DXKCoedn5dxpNVurnVwN9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JSGaKwFA3Iq/kB+lxqFZyxmwtuwdAT/1mU03c+3KFe8=;
 b=ksYGuG4hi+lQrzWFPsoXHwblhBDueJYdeq+phO0J9KK7REesQfdJ4AJ/VT6eaQS7M5QQy5Ey8uuzYyLG34hHwGUnKBVmDN28WyRdgCsS4vu32bGNGtV9gzhCoi/7EUjZ8j9otYYFJnQ06Itb8kwERERrR4apUFbi8D872EBR39oyasZaanynzrrFozH8jmjl0SqHYHbzMVWIk/laBIgFZRpmc0spSa0F4tVvdaoMOg6quBXtwGi186i7t1J8+fR7M8Acno4bVU7wLBlJeOCs3tH2DRELI1QRtVPb0cePFDfyK9BBTQb0PfSreaBrrMILxEq1SxoBxG5/uL66sxKe8Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 PH0PR12MB999113.namprd12.prod.outlook.com (2603:10b6:510:38f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:28:48 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:28:48 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Mon, 30 Nov 2026 18:28:26 +0900
Subject: [PATCH 02/14] gpu: nova-core: use correct offset for imem in
 `BooterFirmware`
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-falcon-v1-2-cb94f87b5674@nvidia.com>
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
X-ClientProxiedBy: TYCP286CA0087.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b3::18) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|PH0PR12MB999113:EE_
X-MS-Office365-Filtering-Correlation-Id: 3dbafc5c-71d0-4da7-20d2-08df4ec45641
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: hbvFjXivKxBtyyFi33OI/wC8K9iuFcX0IeTuwWeJbl508MWlnA75l5QTBbsbU5rncxgiTQQjS2l4ThGjyLzEtm7U8F8RS8jDEiS4ynvrl6W7mxke5oVxn9W001i/Tg2sA4ikySoTj7rEBNPkUZcTh8WvcgliJef+dawaljob1OdZyQD/97OI5RPIXC0EA9FDB7EcAgsNmDVjSX66NL+e1waQDiuN26Krmn663qZDAyCt/PloWqH0WNUSjTvKjALKDhT3fg+6c7cLmHfXupqjCOW9J41bOeBa0VObF9LRhY0rbC9ZjjFfykFH5MdhyaEk4SWOyDmcnlesx32bfd2lNohMyeuYlj4nb6AU/WYvlqVWRv+kbCQABZuldukOKhOWvzlM5mylwbEL7xzmUDgdnSumsJcl0vy62or8r69Z2ScsM2mm8cZACyAtp8vHgJ76uRkLQAEuxRTZcUCa/3epeLmRvgKYs+lbMEbws/KeH964PYyr1g9LtYQ5PkUR3N4GK/01cK96Ghx9/Wpz7ld9BKJbGVdTD5eyjZ5sF1RDuwDTUIeSK5UUZWWdwKri/Ch3pBbxi4RCabCGRMMkohnFCH0wLW3Rk21GiDcaHo+7Bi8Q7Sl49sMplOlTgoemCm//HRC0gvh0QlOz6WBeHpzojeEPImoaHfq0mnNpuPMkjXk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dWkyZS9RUGtCNmV0SDNlRFVCSDBpT2hSVTAvbTNEUGFiUHBqZXhCTzNzTmcw?=
 =?utf-8?B?K2p1c1dwU3F5WkxEL3FMV2NPTmdEVEpMM053L0hNZGpweXRkVW9kV0FsTDdK?=
 =?utf-8?B?ZUIvTStBakxMYndUY2x6dEtMQzJFczE1N0ZCUngvOFhZYzQzWTM1N05abnpr?=
 =?utf-8?B?N3hpK3pRMGJtUVZ5OFJkODN0SDl0cmN0a2xBb1F2dTlsZFZsVFdoUC9NUStK?=
 =?utf-8?B?SGFGaU5yVW8xTTZhV0JzOUpMblRwSE9GbEUvRUMwV0oyYTRnWXY2V2R4QkVL?=
 =?utf-8?B?aUprQXNOTHQ4cno5NE1KdU9zSlNkNmEvRTdHcTJTRnc2Z1BRSTlqNSs5WnIr?=
 =?utf-8?B?Nm9LUmJNL2l4NmwwUW5EbGhoeWxaZkFnQ25wWkQxaW5DYWhIS2tDdGVjOVIv?=
 =?utf-8?B?cldmb1JSMlVzcVFIUlNEUUFIY3ZWTkV2bmc0dWJqWTZsOTdFS3hGNUJYR2F5?=
 =?utf-8?B?WE9KZiswMmlpYXc1S0ZpdTRBcUZzaVpxWjZqRU9TMURnbURyazVZSHFQZW9S?=
 =?utf-8?B?R1hvVjdNQ0xnY1dqeTQrUktoMm5xdWlpcGdZdDJ1bFg5TU9mQW00VmZON1Vu?=
 =?utf-8?B?MkxHdDJMaTZDYlRzdGcrSmNyZEVlTUlaNmNyY1BaNnBWbE9ta3E3S3NmT05B?=
 =?utf-8?B?cnFCQUdnZHljUElsdENiemlDOWdQdkNqYWJ3M29DbE92S1ZOZTRzNFZ6bHd6?=
 =?utf-8?B?dnY0Z25nQVpqd2hhamFMdWsrMDJDVFhYaDZlWCt3emYvTUl2dFc5dmRpT0NE?=
 =?utf-8?B?bkYyaVBZa1hmZzNUSVlJVmNqMUxlMk5LR0k5SExKbktPZGNUUndIcVkrZHRv?=
 =?utf-8?B?YTlLZjM4SWZNem1wcGZMdCtJUlVlWGFGeHd0eWFMdXgxdUR3VXhEKzhDQWNC?=
 =?utf-8?B?T1llY2ZmdUQ3MW0xdnV4MHlLT3ZQSTNGRXBzamVLTEV0dDgvOTd5VGxzYlNR?=
 =?utf-8?B?dlAxZTByTWJuWm5tcmdCR1hUNkk0OVZpQmViTUxtTURYcG9TQnVsYnlNUS9B?=
 =?utf-8?B?UHRxdDkzWnI2UjdaTWVKZ2JGUEdPTEsxTkI4U2tBNjZVWFlKMjdhL2I0L2M1?=
 =?utf-8?B?ZDFnbytERlE4eTA2N2NXM3B2WEJWbXRtdHBtNmg3L2RnemNNTmRVT0FkNEh6?=
 =?utf-8?B?dTg3WXNQZlZqMzlOQjFjQnYvbitFYytTS3JhZjBveUUrWkZzQnRHaEMwd3RG?=
 =?utf-8?B?S3pmcUIvNFE0cUtQWmU1MmRsZUFSbjlJY1JxL1d5Q0s1N2NWZ05HUUh3VWJo?=
 =?utf-8?B?YXZSOXZ1ZklXdERSeU8xbFNnUmJlRGJLQ2NtTGZQZUxzV3I4MTNHeG8vcUcv?=
 =?utf-8?B?UTRRTVIvdVQxaVBUZVZDVnVVS1cweFl0aDZkcW9aT0FvenlhWEx5eVdmRzBt?=
 =?utf-8?B?ZlNNbEhnVW53OThiUE5UVG1NQm5ISFdjTHdTTXAzQjJKZFNEK3BCVUFoWmVp?=
 =?utf-8?B?MmRkMG1udGlka0ZBM2hUSDF1NjZLdTZMemtNYVNBRXBGT255ZTA4blJYODAz?=
 =?utf-8?B?L3NPd3V4WEc3ZzFTcGptcEc5bHNRVGt4TGdXYXEzUGFKUVhKbzV6L21CS0RZ?=
 =?utf-8?B?QnExc3Z2cnlCZ0poZklOcUljZ29remZqT3Voa0g3Wnloem12cERpd2E2ZE9m?=
 =?utf-8?B?Zm9OWXVTYW9YSVduZ2kvN255VDgyMFFGTVM4WkVRdXJwekdNa0dRT3FydkpP?=
 =?utf-8?B?ZTlDQWkzRkNnTWt4Q24xa3E0N0tQd243U2dCMDlBeU5LRzY2bjVaWHVhQTBD?=
 =?utf-8?B?TlZXU2RMYTZCcStmOUh0SWl2RG91ektLdENRTGxrM2UzbFBEUzM0RHdkMDV5?=
 =?utf-8?B?LzlaTGJmaXE4L0NwMGFSK3VwQ1ZycGZSMzJjVHJZYUU2TXVSZjN3TEoyOE1r?=
 =?utf-8?B?UStxTVhsbmZhY21vSVBJV0ErbGdkRTB1QXU1WEg0R3lzdkZZaEZYZjY0TWhJ?=
 =?utf-8?B?enJEdlFNOUNxbFdlUWdBQk14a0NBdDNNNjBJSFFQTlFMNkc0ck1qTVpqKzJX?=
 =?utf-8?B?R3grWE1BWVVzMnBQOUtXakhNUnFjNktjWlFpY0pUbG9wR09zYVR3d1dkMjBm?=
 =?utf-8?B?dEszRHkxcGNrUXRRN0o0V1gvTGkyeHIzTlM1cTJhTU9wenhPMGNMK0g5U09n?=
 =?utf-8?B?UStEZUJNb2VTcmdjTytFZ01ucG91Q2FvTU82eU5iM1dXQllwSTJjT0k5am1i?=
 =?utf-8?B?NjdiVTZGaVZvN3hSYmxpdkdhUnVGNHZXWlpTSnppYjVNMDVZMFRYSkQ5amhT?=
 =?utf-8?B?cERsUFVHMisvODk1eWtOTmg2eVVHYkZGMnprbnNyeXFncUNYZFhLTFJqakY5?=
 =?utf-8?B?REV0ZWZkRmRFRm9ZMHNERmN6bHhwNHRadjFHOUhSVGM3azltaVdBTUYxaGlw?=
 =?utf-8?Q?oJjQi5wSTyWAtwEJ3DujEACHKVcQb2sqoDS6GZ4QP0Fz0?=
X-MS-Exchange-AntiSpam-MessageData-1: gxO2l8FQIdNJiw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3dbafc5c-71d0-4da7-20d2-08df4ec45641
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:28:47.9398 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W0syOFX4D/MLtAfRww8G+7t/trhUgTqVVX+0sj7bzaC1ZEtUEmqRrznwsmdYJl2/JRPe2eig4KXYdA02Qw3HZw==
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

This is zero in all current firmwares but conceptually it should be
`os_code_offset` not zero.

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/firmware/booter.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/nova-core/firmware/booter.rs b/drivers/gpu/nova-core/firmware/booter.rs
index a52c965093c9..7a0163a00285 100644
--- a/drivers/gpu/nova-core/firmware/booter.rs
+++ b/drivers/gpu/nova-core/firmware/booter.rs
@@ -152,7 +152,7 @@ pub(crate) fn new(
             (
                 app0_code_offset,
                 Some(FalconDmaLoadTarget {
-                    src_start: 0,
+                    src_start: os_code_offset,
                     dst_start: os_code_offset,
                     len: os_code_size,
                 }),

-- 
2.56.1

