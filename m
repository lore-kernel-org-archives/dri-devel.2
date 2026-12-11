Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0EA5606A330
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=hGq3QsHJ;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=hGq3QsHJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07E8411350D;
	Fri, 11 Dec 2026 16:08:22 +0000 (UTC)
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazon11011029.outbound.protection.outlook.com [52.101.65.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A4BC1113501
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:08:07 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=XyVlYX2mbNEz9gxjapO1BAnbvoNPW4C46UzTJwzkP2qFps96uRFBx7zGKXlFcYs2n5KgAr1COSPOM9cIzEKinupbbg02DUwwrdtqqsxVzjAyNmO38tq/kPDMPWph1hQXkiw6XIjHb+yPnK/zBOFdC3wqCCBWO2qBVDlUMy3Q4KIUNpJujqgm87TeFS5PTeD20r26D0NplTyema++6GUTVzhODUrdTfYqcu+a3wClT/Lyq6l7SrKKT26UqHbbP//9rbFqVqCYOHoP4GDSsbqMmVIdbmkodmTudxTPRkZwALu3YS3JlDwnphP+r2lg0U9MBXLxdoygcVrzzDPesxpT/g==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PrkwJQCm5yQe5FyF13Tnae+42pnSEpPl8OiyUyokfeg=;
 b=rUA2kgd96nxW90Sac3zbERjQmV0FqlJGldk/2y5jcYCWqRwgRmZlXvY4j+Q+wzxMjvm86yM9nhWMIzVmrM+ucqkSApDIwK3gHhLM1UTZbyLCl0DEfPPjfBljCGwKrzqRv187J2R/tIL0S2vZnBeT/oAdBKgcc4iRLgi08krfsdOss8QLwA/8IfWv3I6v6KaWIx99p89M0VrKnPwfkDfaAENv/G6YCSLvXG5nE8pJmZr5pAY6Jy27JAIsC93pu0MZPpIT/4lRWGSdgRensD8q5luhJ/5yPGll3FoCmuNhDdar4VjInMYdsRxv+Gg78t3cGK2PtAhDb784SoYofMApBw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PrkwJQCm5yQe5FyF13Tnae+42pnSEpPl8OiyUyokfeg=;
 b=hGq3QsHJEZxFOFsHgMhiYT/dyHweOWLmaLmOo5opLNMEvA46crXqjENZ5Q1sIkJ44eADUhJtr6kBKyhNX8/BB9MUpyDaQXfYXfbf+mxjvrFa1dx+6znVK/gbrLLtrOEOjWeLtX9cIgLjVhzIpbynpBAC34yncZlS/vV7DlxFNVc=
Received: from DUZPR01CA0021.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:46b::15) by PAXPR08MB6334.eurprd08.prod.outlook.com
 (2603:10a6:102:dc::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 16:08:04 +0000
Received: from DU2PEPF00028D12.eurprd03.prod.outlook.com
 (2603:10a6:10:46b:cafe::40) by DUZPR01CA0021.outlook.office365.com
 (2603:10a6:10:46b::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 16:08:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DU2PEPF00028D12.mail.protection.outlook.com (10.167.242.26) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 16:08:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s4GK0FWEYpZvnELlruEAyqeEWW5zop3mdy/dpzCpBYSWzHSXb14Bjv18n5UtYvMgMBI0d9jV0N6zVLdGNsx5byDToc8qhdrVfwdLCeDJXN2mWiNOypM4LK9bTSkPLsdvdj34v4e0lZX8Ql3uaMulx/VgcjumPHwYY/hZa4Yh5WXQMRrDcvzFz9YtobVkBMGJpLzGhUfUzowWJv8GOwJSNyBdmes6cBAtEAWfeWtZQnCQwAdGrWIS9IaZCKWLXMBG3dt77rFp5YfBoQP+UfaDOHSLvF+uDDAqYqwVmic6qDnpvJzJGPRBvIQqsiYYgzOUbq5zK8S4mC8cqk8PBcHaXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PrkwJQCm5yQe5FyF13Tnae+42pnSEpPl8OiyUyokfeg=;
 b=necOOTwXQKBE97vARkes4RUWk++mNAjKljwhwl8LJghP7/GajbuhaXTPkKLPhdaaqmXPv5uZHVCjbwdY4FwsaaOcUWg/569v69U6ftzo/NxEOy4U2ha6gyvbFaLQnq2jn74eYbvm1EhyFfh6lAmcpvtJY0evdI08BzMQehhgT5Cga65YpPsbilAdljB81e60m3SSTFeouBF0mSt3RKRnI20Yaj/VGtv0UjJd9V04UETaNdqUDLp9D60lmF4BJfXX2tsl+gvlzvCCFOekbX+l6y62bgerzoe53aiPIJnTUJiDDKg4fE8TZtJpAc+hahW6wh+9aos/3r0RqRy31zipPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PrkwJQCm5yQe5FyF13Tnae+42pnSEpPl8OiyUyokfeg=;
 b=hGq3QsHJEZxFOFsHgMhiYT/dyHweOWLmaLmOo5opLNMEvA46crXqjENZ5Q1sIkJ44eADUhJtr6kBKyhNX8/BB9MUpyDaQXfYXfbf+mxjvrFa1dx+6znVK/gbrLLtrOEOjWeLtX9cIgLjVhzIpbynpBAC34yncZlS/vV7DlxFNVc=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com (2603:10a6:190:53::6)
 by MA9PR08MB241936.eurprd08.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 16:07:31 +0000
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28]) by MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:07:31 +0000
From: Karunika Choo <karunika.choo@arm.com>
To: dri-devel@lists.freedesktop.org
Cc: nd@arm.com, Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 linux-kernel@vger.kernel.org, Akash Goel <akash.goel@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Subject: [PATCH v1 08/13] drm/panthor: Generalize partition mask parsing and
 fix AW defaults
Date: Fri, 11 Dec 2026 16:06:30 +0000
Message-ID: <20261211160642.652431-9-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160642.652431-1-karunika.choo@arm.com>
References: <20261211160642.652431-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO3P265CA0012.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:bb::17) To MMZPR08MB669593.eurprd08.prod.outlook.com
 (2603:10a6:190:53::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MMZPR08MB669593:EE_|MA9PR08MB241936:EE_|DU2PEPF00028D12:EE_|PAXPR08MB6334:EE_
client-request-id: dd29aa17-2354-4f0f-b387-589f5178120a
request-id: ee289c22-9ce1-4051-ae03-08df57a0dc71
X-MS-Office365-Filtering-Correlation-Id: 7e601b9a-ff18-42dd-d67a-08df57a0efae
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|11063799006|6133799003|18002099003|22082099003|261102123227099003|56012099006|261022075727099003|261026121527099003|10067099003|261021121427099003|261009223027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info-Original: iAWCYAvnlTX5km2nChT4R7MMCgbUoZ6tgqgk4Dv3KJPy2fEBfpWtnyf1goTMItgUepAwcSqaD09uUCfwUV5H/aXV+hFG9WVT638xkv0N7j1i1LX9x1oFP1WTEse2zcExz0tkb4sPqgYSjHB/dYpJt/fgzY2G6AVF1O2mHbt7Lril8bdkbP75BiG7tH4dFqwqcOtJnvw2PppzNPXZN50ZOyvX5pyem2sNj0Yyl3Kc3OvpTVh1aO8kmLaFi34rk5RSLnEbSSeetwGQav5cIMcjfuqZzmE0CRA4WXJD3EZw0yDC/rKYsghIVKTR7U4/khOFYtsUAbwpgMspw6iR+bhl8uPXQaB41xxrqye6Abr2x6ty57ZkBzHQikyjjMDT1Dq/kZjkq++7BSdLUyP7j0UInkIQt4MhhNoNPlMSFrjgKuVj5GhUZY3IDtFij1W7+BNkNdxI/8c6BI8MvyywlkSZBBrhbXSkfC9E+9zFp2oQooTrJlnRb44qwR5XM64kOhkXDr8zrjBE4T5Py5Ws5XpQSU+s5gtisaBCdzbkrf5MDgAJRY0uMyNFTy7oo7K5bsH0nvjwE/d9Mza0pfBjV59woxzky9nDOUd/vbUPAed08bEmH9xVdfTTCHS5J9HzurPIvJ2IY4R7ryN0D2JAvf9hmQlUUExTOQ50a3yKXkXvlMA=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(11063799006)(6133799003)(18002099003)(22082099003)(261102123227099003)(56012099006)(261022075727099003)(261026121527099003)(10067099003)(261021121427099003)(261009223027099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: KX3JW/cwwcq6K/KGvUdIWEFpBKra8cXXeVpOmvstERL4Av8b5oBTaRVb+FPTd/XRJTKBv9m7DV1PrtJAl5QN8wv/fqmooJmmnfTHgAmMPYHTxx1amGYvOQabq1Grm4AZV09RQKbx58/e2fRF7fI14yeqcK/9W5Y/BzC8LzzQoBiN2+CR+nE3Ra9Rn2DIbxPAJ5JCvkSg3Qc1sFoo7PtFp159HCC1Lim82XRA3n6yXRzV+2O6lAh/J5k1UT9x2LrQj3b6me7WASOhuqtS8peQ4AOpYiFbUkBxiAhVhPIPwBHQ82XhC8iqrrAXgzMBuKmV1xr3WIn/k/GD2PUBWV8v4g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA9PR08MB241936
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DU2PEPF00028D12.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: ee289c22-9ce1-4051-ae03-08df57a0dc71
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|35042699022|36860700016|23010399003|376014|1800799024|14060799003|82310400026|10067099003|56012099006|261021123027099003|261022075727099003|261009223027099003|261102123227099003|261026121527099003|261021121427099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: zYIh69IE6/YPOjcsUBaYSK0z2u3WJi15nJzRXFrldUGGxddUOg5Z9SqgBkIFJay29r1aPTUs/X9msKco29xr1C0A3+QK7Js0a5bRn/bXXdC/OBVtgM8Nh8p4XqWhHlVsOHmo0f7yWAz1Dt4SxsjLyoBwB0/Vepv1FPRQO1x7n6ot99GIvddGzjR5s4d42hNHRoXdr/1EIv26qDMHtDZlcHTS+zG+4iOOAmsDVKI2HyJfxmtTpUSi7DgDjrbzN7x9LwvU05mYyws9GJ0rZf8rZcAhd6WlYqHhA3Cj3JUy3HL8dsO5oxt4e9bkr3XPDuze3LZ9hUPT/Xb0KCtbi+CvYOpRiFjk/I/RlPPD+P8gVNCCOiZvumvWnvmVsO79GwqYbZzHezbEeaCWfrX0Xo4hdKy90VKwD7kqvcB9hu2qKR1v8AMDua8x+VV0OgdtGS0Tt8Cf0dx0DNsW8NeezLYg7TWDN4CvjERp9qylMFqIJ7HP8JkTnkqpGgCCUM+ekqCQc7QAk2IqfTZNU+ubLxhZINopl7iO6EnqDcAaCtNtLZcn6lXiEe8Tr7cVpCzxmuiZKHkttOllLovxxxqIo/I6NMmPxsOMQSNvs5nm2Gc4Q1JF357Md6Jrz3w0TqGBNxZdIfNxbOUvpmnpcl5H5NJhp1Qf/z37PKBtURIpIYf84J7Q82S/p14zuoJ3/b2vmO4HiCFWAWhLyNi6QqxiivfuKg==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(35042699022)(36860700016)(23010399003)(376014)(1800799024)(14060799003)(82310400026)(10067099003)(56012099006)(261021123027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026121527099003)(261021121427099003)(18002099003)(22082099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GuimbboS7khffRZ/Ho//H34+MVvMp7Jk2p8MHdDcEN5Ay+wVEE5O38QeOZjAc2ZBzdevf71p20js8hZ8gQPIHQd2tMwtfD+qATkOCrsnuk27KGL4gkwwBm6mZK/tVZ9EzoZfXTpgqqndBNZ82eve2qwDFuPOgP65ZLztSxmaUNf3gg43kJITQMwAgZt4jM3ejmuSbvlqe9xRNLpL2nhaA7ZLzezWxTmhEGagvWPjKjK4uLlwPXYmfoh8GJLgvEfQ8UW8Cacg7RTbTfuA5BBj4dBYsHASac2/hXcUAVyZCAeOx0NYnTE7dnOuxolBFk9PcP/2mjKfhxMOQe7FkAwU52GnyCE+7nNL3fGUe91uL590i2wr7TYxd+RMARGw15wRINEeXsQe1rwj+t/VKEVBtdw8Z+0dcNIRftYXuhZo8Niq62hKF/3xsVOBcH5Yvn/e
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:08:03.6393 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e601b9a-ff18-42dd-d67a-08df57a0efae
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D12.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB6334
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extract a helper to read a u32 mask from each configuration node
referenced by arm,partition-assignments. Index the masks by partition
control ID and check for out-of-range bits and overlap across
partitions. This lets slice assignments reuse the access-window parser.

Apply each partition's access-window mask in a separate helper and
check that the selected windows belong to its resource group. On
non-partitioning GPUs, give PC0 all access windows in its resource
group when arm,access-window-mask is absent or zero. On partitioning
GPUs, leave the partition's assignment empty in that case.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
 .../arbitration/panthor_arbitration_drv.c     | 128 +++++++++++-------
 .../arbitration/panthor_resource_group.c      |   5 +
 .../arbitration/panthor_resource_group.h      |   3 +
 3 files changed, 89 insertions(+), 47 deletions(-)

diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
index 67610b41bd60..26d47de9ae0b 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
@@ -12,6 +12,7 @@
 #include <linux/of_address.h>
 #include <linux/of.h>
 
+#include "panthor_am_discover.h"
 #include "panthor_arbitration.h"
 #include "panthor_arbitration_sched.h"
 #include "panthor_partition_control.h"
@@ -97,9 +98,11 @@ static u32 arbitration_get_sched_aw_mask(struct panthor_arbitration *adev,
 	return aw_mask;
 }
 
-static int arbitration_dt_parse_assigned_aw(struct panthor_arbitration *adev)
+static int arbitration_dt_parse_pc_u32_masks(struct panthor_arbitration *adev,
+					     const char *prop_name,
+					     u32 *arr_ptr, int max)
 {
-	struct panthor_arbitration_dt_info *dt_info = &adev->dt_info;
+	const u32 max_prop_mask = GENMASK(max - 1, 0);
 	struct device *dev = adev->dev;
 	u32 seen_mask = 0;
 	u8 seen_partitions = 0;
@@ -138,6 +141,7 @@ static int arbitration_dt_parse_assigned_aw(struct panthor_arbitration *adev)
 					     DT_ASSIGNMENTS);
 
 		pc_id = ref.args[0];
+
 		if (pc_id >= AM_ARB_MAX_PC_COUNT)
 			return dev_err_probe(dev, -ERANGE,
 					     "partition %u >= %u not supported",
@@ -150,33 +154,44 @@ static int arbitration_dt_parse_assigned_aw(struct panthor_arbitration *adev)
 
 		seen_partitions |= BIT(pc_id);
 
-		if (!fwnode_property_present(ref.fwnode, DT_ASSIGNED_AW))
+		if (!fwnode_property_present(config, prop_name))
 			continue;
 
-		ret = fwnode_property_read_u32(ref.fwnode, DT_ASSIGNED_AW,
-					       &dt_info->default_aw_masks[pc_id]);
+		ret = fwnode_property_read_u32(config, prop_name,
+					       &arr_ptr[pc_id]);
 		if (ret)
 			return dev_err_probe(dev, ret, "Malformed %s",
 					     DT_ASSIGNED_AW);
 	}
 
 	for (int i = 0; i < AM_ARB_MAX_PC_COUNT; i++) {
-		u32 aw_mask = dt_info->default_aw_masks[i];
+		u32 mask = arr_ptr[i];
 
-		if (aw_mask & ~GENMASK(AM_ARB_MAX_AW_COUNT - 1, 0))
-			return dev_err_probe(dev, -EINVAL, "%s[%d] entry exceeds max AW count",
-					     DT_ASSIGNED_AW, i);
+		if (mask & ~max_prop_mask)
+			return dev_err_probe(
+				dev, -EINVAL,
+				"%s[%d] entry (0x%x) exceeds max mask (0x%x)",
+				prop_name, i, mask, max_prop_mask);
 
-		if (aw_mask & seen_mask)
+		if (mask & seen_mask)
 			return dev_err_probe(dev, -EINVAL, "%s entries overlap",
-					     DT_ASSIGNED_AW);
+					     prop_name);
 
-		seen_mask |= aw_mask;
+		seen_mask |= mask;
 	}
 
 	return 0;
 }
 
+static int arbitration_dt_parse_assigned_aw(struct panthor_arbitration *adev)
+{
+	struct panthor_arbitration_dt_info *dt_info = &adev->dt_info;
+
+	return arbitration_dt_parse_pc_u32_masks(adev, DT_ASSIGNED_AW,
+						 dt_info->default_aw_masks,
+						 AM_ARB_MAX_AW_COUNT);
+}
+
 static int arbitration_dt_parse_properties(struct panthor_arbitration *adev)
 {
 	return arbitration_dt_parse_assigned_aw(adev);
@@ -220,13 +235,60 @@ static void arbitration_retry_pending_requests(struct panthor_arbitration *adev,
 	}
 }
 
-static int arbitration_resource_init(struct panthor_arbitration *adev)
+static int arbitration_aw_assign_apply(struct panthor_arbitration *adev, u8 pc_id)
 {
+	struct panthor_arbitration_dt_info *dt_info;
+	struct panthor_resource_group *rg;
+	struct panthor_am_info *am_info;
 	struct device *dev = adev->dev;
-	struct panthor_arbitration_dt_info *dt_info = &adev->dt_info;
-	u8 seen_pc_mask = 0;
+	unsigned long pc_aw_mask;
+	u32 rg_aw_mask;
+	int rg_idx;
+	u8 aw_id;
+
+	rg_idx = adev->pc_rg_map[pc_id];
+	dt_info = &adev->dt_info;
+
+	if (rg_idx < 0)
+		return 0;
+
+	rg = adev->rg[rg_idx];
+	am_info = panthor_resource_group_get_am_info(rg);
+
+	if (!adev->pc[pc_id] || !adev->sched[pc_id] || !rg)
+		return 0;
+
+	rg_aw_mask = panthor_resource_group_get_am_aw_mask(rg);
+
+	if (!panthor_am_has_partitioning(am_info) && pc_id == 0) {
+		/*
+		 * For non-partitioning GPUs, if arm,access-window-mask is
+		 * absent or set to 0, assign AWs to PC0 by default.
+		 */
+		if (!dt_info->default_aw_masks[pc_id])
+			dt_info->default_aw_masks[pc_id] = rg_aw_mask;
+	}
+
+	pc_aw_mask = dt_info->default_aw_masks[pc_id];
+
+	if (pc_aw_mask & ~rg_aw_mask)
+		return dev_err_probe(
+			dev, -EINVAL,
+			"%s[%d] (0x%lx) must be a subset of AWs assigned to the resource group 0x%x",
+			DT_ASSIGNED_AW, pc_id, pc_aw_mask, rg_aw_mask);
+
+	scoped_guard(spinlock_irqsave, &adev->assignment_lock) {
+		for_each_set_bit(aw_id, &pc_aw_mask, AM_ARB_MAX_AW_COUNT)
+			adev->aw_sched_map[aw_id] = pc_id;
+	}
+
+	return 0;
+}
 
-	/* Unpack PC to RG assignments.*/
+static int arbitration_resource_init(struct panthor_arbitration *adev)
+{
+	u8 seen_pc_mask = 0;
+	/* Unpack PC to RG assignments */
 	for (int i = 0; i < AM_ARB_MAX_RG_COUNT; i++) {
 		struct panthor_resource_group *rg = adev->rg[i];
 		unsigned long pc_mask;
@@ -250,40 +312,12 @@ static int arbitration_resource_init(struct panthor_arbitration *adev)
 		}
 	}
 
-	/*
-	 * If arm,access-window-mask is not defined or set to 0, assign AWs to
-	 * PC0 by default.
-	 */
-	if (!dt_info->default_aw_masks[0])
-		dt_info->default_aw_masks[0] = AM_ARB_MAX_AW_MASK;
-
 	for (int i = 0; i < AM_ARB_MAX_PC_COUNT; i++) {
-		unsigned long pc_aw_mask = dt_info->default_aw_masks[i];
-		struct panthor_resource_group *rg;
-		int rg_idx = adev->pc_rg_map[i];
-		u32 rg_aw_mask;
-		u8 aw_id;
 		int ret;
 
-		if (rg_idx < 0)
-			continue;
-
-		rg = adev->rg[rg_idx];
-
-		if (!adev->pc[i] || !adev->sched[i] || !rg)
-			continue;
-
-		rg_aw_mask = panthor_resource_group_get_am_aw_mask(rg);
-		if (pc_aw_mask & ~rg_aw_mask)
-			return dev_err_probe(
-				dev, -EINVAL,
-				"%s[%d] (0x%lx) must be a subset of AWs assigned to the resource group 0x%x",
-				DT_ASSIGNED_AW, i, pc_aw_mask, rg_aw_mask);
-
-		scoped_guard(spinlock_irqsave, &adev->assignment_lock) {
-			for_each_set_bit(aw_id, &pc_aw_mask, AM_ARB_MAX_AW_COUNT)
-				adev->aw_sched_map[aw_id] = i;
-		}
+		ret = arbitration_aw_assign_apply(adev, i);
+		if (ret)
+			return ret;
 
 		ret = arbitration_sched_try_start(adev, i);
 		if (ret)
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
index cb16663f9e19..a037f1b523e7 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
@@ -444,3 +444,8 @@ u32 panthor_resource_group_get_am_aw_mask(struct panthor_resource_group *rg)
 {
 	return rg->resource_info.am_aw_mask;
 }
+
+struct panthor_am_info *panthor_resource_group_get_am_info(struct panthor_resource_group *rg)
+{
+	return &rg->am_info;
+}
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.h b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.h
index 7aacf8d39eaf..c07e355c41fa 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.h
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.h
@@ -7,6 +7,7 @@
 #include <linux/types.h>
 
 struct device;
+struct panthor_am_info;
 struct panthor_arbitration;
 struct panthor_resource_group;
 
@@ -24,4 +25,6 @@ u32 panthor_resource_group_get_am_partition_mask(struct panthor_resource_group *
 
 u32 panthor_resource_group_get_am_aw_mask(struct panthor_resource_group *rg);
 
+struct panthor_am_info *panthor_resource_group_get_am_info(struct panthor_resource_group *rg);
+
 #endif
-- 
2.43.0

