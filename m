Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51841606A33E
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=emIqnhqM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10058112E09;
	Thu, 17 Dec 2026 08:35:44 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010061.outbound.protection.outlook.com [52.101.56.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA094112DED
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:35:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CM7ZIaD37AZ3zvbifO3BbQusTD5mKnDn+p+YwO3fI/4zhMkmBLFkiApnqoCK5s6atVgwns+w1Q2NEUzLkkLAc0n7fhbV0/dQPrAa3hSK+zJHCZ7kD5nebiJN8g9i5cUTuhIANsDWpIBllT7UtmwK3OCwAKqiBp6YKWqovEyhXDHjAaJjmI6A47iEli884YbRjdwvd0E7HFjbaG24Xsu3Ag7R32APgxLbSdBAT/Rv9xWYlVWZ8kI+gP3uCzUJah3Yv/A2f3nUR+S3tHGx84vM1B/bwpy8aXEVrT1/rxyhiWIdhHda1CnCsEFSdUOFLud1DXiBpZkxueXj0wRxnbb/vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YGyJ9+gJyCh6fN2SxAacA4feCnTpjkrrYp+3wqE/yqM=;
 b=rBiXEXo7fK5SNG2GlAyrWQ9pCYThtIvVvqM070MT8otYvw+45rPSisJ8UW6snvqs6DUNjxHXxlgQ9THromOezU8R6dlFqUBhF6ILeBRKH8kppBOXV2Be291zVf88qTfEEJmes5nBcCBFdG7ASUFwCz4DAGrppgtdyOTOD4rDYMr+JHGMF2kKgTwrDGweCY8xpzc80es97VLfrjc8HKzNZlty/4bA7h84QYuLRiYQFwUVOsWj8FgOCKFK9heEQzD47wJs4OAn/xuLwPyCvExTzJdBBv02ow8oVmgBFDJ9glrArnwiWT9rT6CjWJh34Db5KMd5XWuLduAY2uNG1yqKfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YGyJ9+gJyCh6fN2SxAacA4feCnTpjkrrYp+3wqE/yqM=;
 b=emIqnhqMUtXzOer7A+WxUbDCyPKYq6kyie4MGX6B9r3Q2/FzkKjnv3S/34lLKFD7Zk6O6ia8/0A2ub1LCZYYXD6RCS0mimA5mDR248QuJG2BURdjd88XxudzwhitIpnoClfEyIIe19Z5ysaspPhaK7C7iHZhoMdue7CZHKPT/MU+AgvALnfoYyv//YdA0TAR6FdOxMBtItbCHJwLaGNjJxoEc9BrNXOn63Hm+M37s6KhUdScMCjO+JqG+c3a0XenEsN9kVknxhRo8OU1/1aJGOcuEEVnQfQlfh24LyFWUrlkXn6G7MNWIfdJ3mcvMn6k4nnQinGPLxfk7Z/bUD/REg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by SA1PR12MB7247.namprd12.prod.outlook.com (2603:10b6:806:2bb::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 08:35:07 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 08:35:07 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 17 Dec 2026 17:34:36 +0900
Subject: [PATCH v4 10/18] gpu: nova-core: gsp: define
 GSP_MSG_QUEUE_ELEMENT_SIZE_MAX without bindings
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-b4-r000-switch-v4-10-5bdb5cfe3d4a@nvidia.com>
References: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
In-Reply-To: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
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
X-ClientProxiedBy: TYZPR03CA0008.apcprd03.prod.outlook.com
 (2603:1096:405:1d1::20) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|SA1PR12MB7247:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ddc34ab-bdfd-4d0e-09ac-08df5c18a761
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|10070799003|1800799024|376014|23010399003|366016|56012099006|11063799006|261009223027099003|3023799007|921020|22082099003|18002099003|261102123227099003|261026121527099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: bbZ4ebwTXQUuIwFUbI4clH322BOTs1j143DGEfc6VpSAXUh2KISReIx8/vR9A6sZAvD8fq55wkz03qA/O/jgWIk/+VabPgJo4EKHxvHWMBnk5oAlARk87pcKVI/rmKzc4XV5cp6h1cBPuX13HJTP0HyRKWcHRYUxGPnpJpnW2WrJl7BoiTWkZpjglQ6B2UiQ7gW1hHFrBrBB0ujIIvfzw+QybCqR3vd44wENAh919fH1K3EGNAPKZNSP71jx0iCKiIJnac7Y+gwS2XBgSYhu9e9VkzdzQAcvLsnqD+JUFEpfhsLm2gfq+rIqOvCyLC1y2ugKmyB5rl2xDwa/GQi1wZPswjr8r7C2ZuowgMybNaDBE3QijHmu3MuRIzE+9FviQyrkEVUxR/C4zj9CC+qMYslzuTdct7XIWLJXvQsNnYptb3SYolNl++VhWS5LMG6pHlJ8Cp17Rlc77ntD6LHzF3RAyX8waL8gO+4iQc0Q6Ul1RhL1O1AOF2A7yzF5BJPCSPZcl9g3msRH2pvL2ByJiEu4PdodjY2ft2ZRkdYv0NNc2DqxY6TIDfYrvef5z5SGrN/2vP6CJ27ETvlhSJz+cr7tZ9DCvz59as/I8IkqGmoIrkMn8bnFpLZ7HoMchq9lyfbhezV86ssDJS6Z+8FSNa5A4LxSHYnZq0WrS0hpX0sAzvivWjp7v/vWFUYZBfKo8N7Ab1XRovEbxeffTXaxnA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(10070799003)(1800799024)(376014)(23010399003)(366016)(56012099006)(11063799006)(261009223027099003)(3023799007)(921020)(22082099003)(18002099003)(261102123227099003)(261026121527099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TGU4WSt0YUJWd3FndWkvN0wzdUtCV3VVSVNKdWM4bmFvYkF5TVIySjFzMUs3?=
 =?utf-8?B?QTdiRWE3WFZJOWtwcGc0RFVlYkFVMzNzOHRzQW9qRFFvRVViTUV0bkNSVnY5?=
 =?utf-8?B?aHEweWJ0dVdjWEZaSHdsMW5qZ2tFb0ZrVi9QWHphNStST0k4RFA4U3pwZVAr?=
 =?utf-8?B?ZHQ1cVRVSlJ6Szg2YzFmdW9va1FDTHYvRi8venQ2YVA1amZQOXEwVnl4RHU5?=
 =?utf-8?B?REFPMEJmMTBQV1pXd2pLaUhoNDNBQmxnS2tOUWVPZXlMNWhKNEk2a211TGNH?=
 =?utf-8?B?NTYwenhTdTV6ZHpPd3F2ODBscmlSaVk4M1NCV1BDM094ZkNUdjRBVDQ5ODFX?=
 =?utf-8?B?WElsWUd5bXQvQStyRjl4WTdlK0hkazArU1R3RjgreTBJSDJud3V4RlBFdVpB?=
 =?utf-8?B?STYwaWN2YWthbkRTdTFJNjFidDY5elBTWnZacndkdEtlcjV2T3hzSlZyN1J5?=
 =?utf-8?B?WEZmUjlMS2lsQk9PTGRFdGp2OE11aDF6TlhvMWNKTUFjdDl4bkc3Sm1vUDlU?=
 =?utf-8?B?Z1hCbXArL3VVNldwWXRTQkVGaUdQVlg0ZWFHUWQvaTVhdDlkRGc0Mlh1Z3Nh?=
 =?utf-8?B?T3VORTNickREYXduZ1ZmVWNDRlZyRzh6aXI5MitjSHIrUVEyTlNmSmkzR1NF?=
 =?utf-8?B?RmRQZHdwOG1NamtVUUFiZ0ZhT1dyQTBpMkpnR3RFWDlqazR3dTZ4T0w5UU1M?=
 =?utf-8?B?K1FiRitKaDl2Y1pKM1Znd0c0ei9BZEJ0aUY1MVltcGpBdEx1b2VGY2xLSndM?=
 =?utf-8?B?N09FdE5LYllpcUFTTVVtaUxJcEVGN2VmK1Y0ZFk3TzUvWUZWeVRJVTZmckRl?=
 =?utf-8?B?MUxzc09hTHpubS9aVEVMTUYwRUZGamxtZjRudWV0TGdKb1RNYzRBUnFxeExC?=
 =?utf-8?B?VkJFaDM1MW45SUZET0Fpbk93R2pYbVJBQzBvRzNhc3U5ekdOQmlFSUlOT1li?=
 =?utf-8?B?VFk2ZnZuMXQydm8zTUhSaWFDT1JjTjhwVTBUais3Vmppak9QRUxIZjZGMlNk?=
 =?utf-8?B?cTNjQlJ5WXB5TlByYWoxajB5L0xEV1NTMXQ5TzUwQ3VMejBIaitkZEZjSkNO?=
 =?utf-8?B?NWp4VFcrRDNweWxKcmhBZ3FaNG9uZjhCODFDdUo3R1AzcW5VcWg0WElFN2JX?=
 =?utf-8?B?dmFkWldubi91aS9nS0hrenFnRU5EcDBjVkFHYkZzZElmRGhKSWdvTld1VUxI?=
 =?utf-8?B?OEdvanN0QVEzNEQxMFM4WUp3em03bkRtT3E5TTVReGdpclBpaUliSkZYb3pi?=
 =?utf-8?B?ajR3Q0xQZkp3ZWFGN2RFOGd5Q21adk5GYWlLYjJmSjFFMjBLZnFYUW53VEtm?=
 =?utf-8?B?dEZYR0hLYUlXdlZCdXltTURadk9rSm11N1c2TTBhT3NOVlozdi9CV0tlaHFE?=
 =?utf-8?B?aUJTQVd5bGtCLzJNZE1vb2JvSXI3RUdjWXhJc0YzMWRrUStmYWpXMGdOMktZ?=
 =?utf-8?B?U1hjWXdUd2VqTUs3L2pscWhtL2YrTXBRUGJYRE9SVTIyZGRGSWNYMVkvV3dw?=
 =?utf-8?B?blJZZnRpRG8vVDZlc2RqNlJIKzZUTzNsdjdkRDB3ZEFDazgyQUw4QldIWGI1?=
 =?utf-8?B?b1ZpVldkUEhzaG5SNG12alRHOW04ejM3R2NXODFkTkZSSzNKMXlVdkRQbk9m?=
 =?utf-8?B?ZmcvNUhmZTBFa0VJL1h3d29SWjkxeFBlRzM2NTV0VWIyK0xMUEl2TDJidDNY?=
 =?utf-8?B?MEdqWWZSNThLN01jczJMSG1GbEdEU1FJSDF0SVJOVVNDVmxobTUyZnY1cGJi?=
 =?utf-8?B?K0puZE1MU3dSaXlaUDVUOXp4WVR5Uy9odUovWUNJb3dZUUwxcXE5TTAxdTFK?=
 =?utf-8?B?RXZMenZDemZmazAzZWZsNzA1TWg5czE4OGQrQ1hUbHdxTkY3T2wwdjdwM0cw?=
 =?utf-8?B?a0lnUlpXRmlLaklVYjF4U293azFCWWc3c2RVaEl1WlFvampHT2dRNDZmY2pv?=
 =?utf-8?B?OWNFTGRtS1NDd0FqQlVWWk9hZWZtcXpqMmprbEZCZ0pnNURjVG1hVjh5V1Zr?=
 =?utf-8?B?NHlMS3dudFJiSUV1YnBRUVhvUmdjSWt5WUd1NGI0a3V0cnlNUVVNNlMzbVg0?=
 =?utf-8?B?dDF3a2JMd25STks1eTZLU0IxcG9pUUQ4U0tGTjJJR2puSGllNEdUQjlxU2sx?=
 =?utf-8?B?WEM3NXJtREpBdHZ0SERMeVhIdWo3cWR4WFpqRGQyTlNuWktRVVg1ZmM3NjNY?=
 =?utf-8?B?M2hGelp5OWM3aEdGKzFsbGpIRC9OeGVWbzFLbWlUQUpSWFViOWR2VXA2UlVX?=
 =?utf-8?B?SUpUbjJNUC8wRWhWa2dFaWY5MlEwL1BReWtJVTBuN1FOTFVhRGhyS1JqdzRH?=
 =?utf-8?B?cGJ0LzhXMmgwejdYS2QvdEtwaWJlM3ZkdGU0S082ZWlyR2gwbWZCNi80LzFi?=
 =?utf-8?Q?LiSaFBPjR5F4FBcK1kLy61z4WrOOoVUgcKABNhjkhKQCN?=
X-MS-Exchange-AntiSpam-MessageData-1: 1OKQLL9Ytaw8jg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ddc34ab-bdfd-4d0e-09ac-08df5c18a761
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:35:06.9094 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +ruFA7+C1kOomMxGZ/W631QM/0yc4AOGYCCVDPW+V3UjN6VG5tt/1nh2pEqLvQXJE0AOmQgg5imB2wbhZ18F+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7247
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

