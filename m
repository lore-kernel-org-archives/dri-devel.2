Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2FC606A682
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 02:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nEr9g4oq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4C1010ECC9;
	Mon, 28 Dec 2026 02:20:44 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013039.outbound.protection.outlook.com
 [40.93.196.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9EA110EA36;
 Mon, 28 Dec 2026 02:20:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JunlttasG/bWcukjUiSc0VZm56FBjdg3lz/0mVjGpvuzLwvQzqxKw2iIr++2XRi8Wk+OpdjEuXf30vm8h51CQCjchv5EAJgQ6vnby9d1sy57Vqgp64m4njCSFUFggjGTT6xp8J7YW+ysWFHq4F07u33WtYSdpRZVskz+mmIBjFyHQZ0sFuITb+RwE27hhndt16u/+9n0sw+q+PhWuAzF0OVe/AHQdNfvcNE95PxiqdXcfu3DABNd1c0lW42eHdj123KSGUYzrzC8SBm+RU4L8NivTqrY1vU+LtAoUkpl4AdM9fdoLu5fUJxBteJO5Dy/Rn6mj6CHQ2CAaLoUKWm2yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6iYaj2hPIU4bF7RDa8jqxJdnuuXQroX1RDZZQkvdXdw=;
 b=IOGx9gDUZ99lbdkMgnUW7OLcFEPWdYLwm15ebefYno6ioddZJQLw2fxJ5kJP3Wv59vwXPmcav9wTeqajFMWlXkyFtCiks3FLafGG0FB8kWf4akEYlLLGJfYEtRuN43Q7fpV3Cdh0RFKtGiQdBHOi+HCyLh9QLeCCniC+IkNO3kvhPCIoAsYPB3Pv/dHsQwYmoGrMycgXlQmmIVa/EWnMrMV3W/SRNLj+Vo1hjVNj0FXrsqNNjdxIwwhjgtTY+p2vEBlo8ennSyyWa6aJxzMuuye30LovfxRKF53EVtjVHdG71g25ePEO/J4Yzvwt9J3rl3u6/dhAtATM57pAw9qXMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6iYaj2hPIU4bF7RDa8jqxJdnuuXQroX1RDZZQkvdXdw=;
 b=nEr9g4oqlCevvHDflwSGCgGiu13DDsJkvVB9inDpXJAJ8DGZH5fplp+zIKIr0MVI6zyZLAQsFEiTE9dj+GnSO8R6b+d/VAPJ958A2q7glMMHlWekgr7Q0T00djJXGY6jDmozVHm4w3+WSpAHNKAbBF/ZwPM6Z1RQYCZRUltbzpM=
Received: from DS1PR02CA0013.namprd02.prod.outlook.com (2603:10b6:8:452::8) by
 FT1PR12MB100801.namprd12.prod.outlook.com (2603:10b6:170:35::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 02:20:28 +0000
Received: from DS1PEPF00053451.namprd04.prod.outlook.com
 (2603:10b6:8:452:cafe::33) by DS1PR02CA0013.outlook.office365.com
 (2603:10b6:8:452::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 02:20:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS1PEPF00053451.mail.protection.outlook.com (10.167.23.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 02:20:28 +0000
Received: from alysaliu-dev.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 20:20:27 -0600
From: William Palacek <William.Palacek@amd.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Matthew Auld <matthew.auld@intel.com>,
 Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>, Sanjay Yadav
 <sanjay.kumar.yadav@intel.com>, Joel Fernandes <joelagnelf@nvidia.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 <linux-kernel@vger.kernel.org>, William Palacek <William.Palacek@amd.com>
Subject: [PATCH v8 2/2] gpu/tests/buddy: add a range-biased allocation
 performance test
Date: Sun, 27 Dec 2026 21:20:14 -0500
Message-ID: <883b8cc05482aebc3c1af4f87cd953569d5090fa.1798424024.git.William.Palacek@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798424024.git.William.Palacek@amd.com>
References: <cover.1798424024.git.William.Palacek@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF00053451:EE_|FT1PR12MB100801:EE_
X-MS-Office365-Filtering-Correlation-Id: 59d9ab2a-2362-414f-85b0-08df648923f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|261223233116899003|82310400026|23010399003|376014|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: lBzmx4A3ELsyYKN7yX68PYCEGmSNiPGdXvjDeZK7RtOsFM3fFA7GlQihUWmHMbF4LVx/nqa/F+jdjI2AfJt12SQ78WIWZLHWteoyOb4FI88qID3HzrrrLyPFdfdXy8SyMBcWADhCGhJHVFnoD+G8RaCajIbNv5YhXuI9BrqK7auIwZP+IqyVeV5cEkPlH3jsVDWcn/orc8hXWpmTO6rg6I2WmYT/JW+E+1BeM2LQJAUbPWdxr5gpE63tnI/zD6mn3Xg/J0ac2ZIVVJNR5hmDod9T/F+Gq+zWcsK3SBuYErbptZLOG8qSleoRAxvVEu6gf8atPLjTpJXi01R6Hg/pOxZMxgqBe0bi7ycOaVgHykuWUy76isQsi6mNRV+9pQnZv1D78izvsCty0EJlIhEDoLGSSfD6PUxoeIWLZxwcPSo6QNZ9DRRvq2xWSxrDwhZ5Sw3PLkZW5V1XQLYulp4UrlR6NcCLPcjSJ6TmnnlPof3mIG3HzUPwdDO/mKvqEL11TGRwF1n2bZgVRN+WuVKfgwAUm1khEj4V9ioxwssMPtLEFlae6qzhOZhKkrVEkQF53/eqcJUUVctU9L9CIw2eGfI5RsuOqLVuLEPunYAfPKFHvVZf9lstoUYyV/OmdHuJegJt7ZQd75pqph3WNeY4ib063icD32IkcrRiquZJhelGVM92bQufNvTLgzDtUFN/ps+saJ4/qtapJ0gqxE8rEQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(261223233116899003)(82310400026)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: IAMPfddNUkPiYeIeJ3n4afQzBf9x+1qQTAKCCST1VkGDhlEWxa6dDSgE3FDluqwW18o3auY9kL9YuBaXi03UvMdCU83uOTU5D8j3yQV+vh3oy3r25ns6NrYcQBFoZwGZn+svmsO/zWri/LRkLeMD43csH/52Z8gbyuLCFP3sdYfv7NkcjZWuwPAqqsHrI6Wh/p/7uACo5gvEmV81sjdQGMHc+v1rK3z6N+dDu0Q5stMRvgQUdPVpcogFMn6HTtzPrQxaO5fBAUabijt8Wvx2eri2fDr3A9aiJ3Xc+xHDF42XRgol/gabunyH96c1L3FJlK2sYSuH1PSENSBRPhNKAMEE5OISTWp7QQoOXmpTbEYLsbECV4ijw7tQFff5DIeiwUvSFpOExK6j80JWpgnQoeLoUOdxgyYCF4Mo5pkd/fpQoz8nwgUUcjzVLTfoiPcz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 02:20:28.5233 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 59d9ab2a-2362-414f-85b0-08df648923f0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF00053451.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB100801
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

Free every other 64 KiB block of a 1 GiB range of a 4 GiB manager as
cleared, as an NPS4 partition looks after its buffers are freed, then
time 4096 dirty 64 KiB range-biased allocations in that range.

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
Signed-off-by: William Palacek <William.Palacek@amd.com>
---

Notes:
    v8:
    - unchanged from v7
    
    v7:
    - keep only the performance test, now timing dirty allocations among
      cleared free blocks, the case patch 1 speeds up most (Arun)

 drivers/gpu/tests/gpu_buddy_test.c | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/drivers/gpu/tests/gpu_buddy_test.c b/drivers/gpu/tests/gpu_buddy_test.c
index 9aaca2fc6a02..bf68139087a1 100644
--- a/drivers/gpu/tests/gpu_buddy_test.c
+++ b/drivers/gpu/tests/gpu_buddy_test.c
@@ -283,6 +283,41 @@ static void gpu_test_buddy_fragmentation_performance(struct kunit *test)
 	gpu_buddy_fini(&mm);
 }
 
+static void gpu_test_buddy_range_bias_performance(struct kunit *test)
+{
+	LIST_HEAD(allocated);
+	LIST_HEAD(cleared);
+	LIST_HEAD(dirty);
+	struct gpu_buddy mm;
+	ktime_t t0;
+	u64 i;
+
+	/*
+	 * Cut an NPS4-like quarter of the manager into 64 KiB blocks and free
+	 * every other one as cleared, then allocate dirty 64 KiB blocks in it.
+	 */
+	KUNIT_ASSERT_FALSE(test, gpu_buddy_init(&mm, SZ_4G, SZ_4K));
+	for (i = 0; i < SZ_1G / SZ_64K; i++)
+		KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, SZ_1G + i * SZ_64K,
+								SZ_1G + (i + 1) * SZ_64K,
+								SZ_64K, SZ_64K,
+								(i & 1) ? &cleared : &allocated,
+								GPU_BUDDY_RANGE_ALLOCATION));
+	gpu_buddy_free_list(&mm, &cleared, GPU_BUDDY_CLEARED);
+
+	t0 = ktime_get();
+	for (i = 0; i < 4096; i++)
+		KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, SZ_1G, SZ_2G, SZ_64K,
+								SZ_64K, &dirty,
+								GPU_BUDDY_RANGE_ALLOCATION));
+	kunit_info(test, "Range-biased allocation took %lld us\n",
+		   ktime_us_delta(ktime_get(), t0));
+
+	gpu_buddy_free_list(&mm, &dirty, 0);
+	gpu_buddy_free_list(&mm, &allocated, 0);
+	gpu_buddy_fini(&mm);
+}
+
 static void gpu_test_buddy_dirty_tracker_performance(struct kunit *test)
 {
 	struct gpu_buddy_block *block, *tmp;
@@ -1701,6 +1736,7 @@ static struct kunit_case gpu_buddy_tests[] = {
 	KUNIT_CASE(gpu_test_buddy_alloc_range_clear_guard),
 	KUNIT_CASE_SLOW(gpu_test_buddy_fragmentation_performance),
 	KUNIT_CASE_SLOW(gpu_test_buddy_dirty_tracker_performance),
+	KUNIT_CASE_SLOW(gpu_test_buddy_range_bias_performance),
 	KUNIT_CASE(gpu_test_buddy_alloc_exceeds_max_order),
 	KUNIT_CASE(gpu_test_buddy_offset_aligned_allocation),
 	KUNIT_CASE(gpu_test_buddy_subtree_offset_alignment_stress),
-- 
2.43.0

