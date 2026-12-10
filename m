Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB46606A335
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Uy+2W6Qp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19F79112B84;
	Thu, 10 Dec 2026 14:48:01 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011061.outbound.protection.outlook.com [40.107.208.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DEB0D112B90;
 Thu, 10 Dec 2026 14:47:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XJAwra9nzr6YhvyD6DdLrDHSOTPAbSliFtBWQTtTcgkVLx+K5xXxzc0AMxPAhxh+aPhVmxnTaUm3Wlc/hkcBthm8CdqeFop+SV7XF/3o2lYAOs1q9uA6OIvFFf1Es2ROvFZgOWWOPjRtg8vV/wLJLm1AO87tDm7RtE+0Gm8d3ZkflGuaWpsVPCSwoeagJxcRQ7NqmhimDFwDmZa0GBGTvaVwdl9fvllY0dbneDRsqSmc9VFX4OnkJDtuEtf4QTvImWbLjGTN+2euWv+k1nT7pjwTES1VB+nR9UaZ6z766NjqFx3J09iX0iA3prhSl47J3d32BtZKU5yFdC7UXUKk6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wkANHQqzOOjzTpcQQz44+zgNGYMsRki0IbP0Rv7wuzM=;
 b=QsJkiowryI9BbdWPppx5dW8dNfJ/NA2WuHP6aYynuSQeFpzWnP/5gwtsC8R+IJI4I3tsGVfVG/HBFynE8dRn0dOvzeoJztpgieWnPjtlROU5IPfx/VygIIQHnrJR6VGAQmxw8902+tnOvI2Sr+1NK2lwfmwVguXJ5kQqz0cJjck3q2xASLDLEnUr6UBLRb9umkmKBcD5uRdqv63blORQyCdT6CPoh2UHtOhaxIz0n3h6YrPL9iZVskc0o21VLe971cn//8eMmCEquH6wy6xowWasgq6xKihz9fKaKMDgsB72rv//7l3TfdQm2WKVS77XAa7AkYZFytxpnVP4OttKRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wkANHQqzOOjzTpcQQz44+zgNGYMsRki0IbP0Rv7wuzM=;
 b=Uy+2W6QpIvLFKpmbTsDOF2dKD0fifOkgHn4KV0INTF5MKTe3rNsmVIJGGGg/4znRV6c1ur1rzWtu3msEtLJFrwxWwzq2LszeFnoLox1+oiCv534SXo5Vv86T8z9cagTdKDminy9+9RiXvw9eRtAt18ZR2iMIfM/FZPZuCZ0nI8A=
Received: from CH2PR17CA0025.namprd17.prod.outlook.com (2603:10b6:610:53::35)
 by CH1PPFDB1826343.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::628) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 14:47:43 +0000
Received: from BL6PEPF0006C3DB.namprd02.prod.outlook.com
 (2603:10b6:610:53:cafe::92) by CH2PR17CA0025.outlook.office365.com
 (2603:10b6:610:53::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 10
 Dec 2026 14:47:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL6PEPF0006C3DB.mail.protection.outlook.com (10.167.249.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 14:47:43 +0000
Received: from alysaliu-dev.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 08:47:40 -0600
From: William Palacek <William.Palacek@amd.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Matthew Auld <matthew.auld@intel.com>,
 Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>, Sanjay Yadav
 <sanjay.kumar.yadav@intel.com>, Joel Fernandes <joelagnelf@nvidia.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 <linux-kernel@vger.kernel.org>, William Palacek <William.Palacek@amd.com>
Subject: [PATCH v6 2/2] gpu/tests/buddy: add range-biased allocation tests
Date: Thu, 10 Dec 2026 09:47:32 -0500
Message-ID: <32ddafcbf610be471f94a328b4699c220dd79881.1796913888.git.William.Palacek@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796913888.git.William.Palacek@amd.com>
References: <cover.1796913888.git.William.Palacek@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DB:EE_|CH1PPFDB1826343:EE_
X-MS-Office365-Filtering-Correlation-Id: b6b35054-c5ec-49d4-1f0d-08df56cc8c0b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|376014|1800799024|23010399003|10067099003|56012099006|261022105027099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003|261028144727099003|22082099003|18002099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: /grDtLqB2VXPWTyx9Nd6j2EzyR80KStWNJITVX25XfJa6ERh+7/N2H9SkY2rzgC1kxX916mR1opNzx0srH6sbFJi2RY4CtowHbjyGhLr6/Fxl6PLrzgBpvpW6wT4qetpVpn9Mop8OClZzAVrtvYKxB2hChv+oSz0zaWcU3bbQ2n5RwasT945NOfUjL1FJvx+NurIFtmlXu4vcocteSBQ+adC3XDhcSOwc5Xbh98SpLXqxbj9BKR4dZY7ei/SPAjYVEiBzidD1MSTAx50d6die+pifyUNDbZmSRItbuAOfM+b74VOKvHRx8SY2KjG3dWXyxDlNHVooNQhOEzyhm7LGfpPdOl54SUw/DlNPGiPtIiSC+5Voiun33j1gjlVaJElhJmIhh6QpWhzE0541XPcf/EFAt6b/KA/7NJx6u1Sil2tc78AZvN+y+2jO5gxLUhtE++GE4ZkvsvlI3onCnoTWkEgFR1E2irDkxj2+77iCjEmSg0Y46EvGy05YuE9ZcL2cjE+lMqWMiikEL+14Pw2jwKS6b/89Rk1mhFFtNe5U7lolgqRcCnpLo5fqysAGKOm+v19omSs6KFJ+yUnPTanR2VjpKXoz4g94PV0DssfDU40JCzCik70LOALB0IHfvLVU8Rw3irDN/TrnMAn13w6lcXxwXTa+/G6lE7+OY5oNE8/oF+Y56MwPSnwKp41muyEa7E6ZUOWMya3ERvg31j+9A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(376014)(1800799024)(23010399003)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003)(261028144727099003)(22082099003)(18002099003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: o50wlB3HVgdM3E+z9eWsU2db4YPY4ByB/0Zh+ZFpUHJJbKbXXYqLv92sx+I6pL2pMSfVri8IJhL0EjxefE9whsYQemczcvqlECOQNtRGcGwxHyzLmZ5/eVssltO1IYvT2Gm2m1Boye+rCJBm2Jg05PIknRGEpVnTLDG/r1R5rVvnivtmyd5jJ57FtthM39fctd0oI2kJS+Xepib9oBoi6BT7ZV2OG1drTJY/Ucugsd2wQ23WwCbbaHV2wJ/B8nmyjq+wHvWsfGdEPKQorX6gBLr11JWEb+meb4beSnXkR4iCEyi1w6AiXOKJrbuBiCqM9AQdz/kEwdArfgNFR21cq7KZsiezwwsfDUOBjdL9napQOZ13XqoViWNmbcd665s19otQb0Mvrw9nJuVUeIjwaOGScV4QSFU4xLTQhIkfRqVZubKQaaq13QT04dOoak9f
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:47:43.2312 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b6b35054-c5ec-49d4-1f0d-08df56cc8c0b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3DB.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPFDB1826343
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

Check that a range-biased allocation with start > end fails with
-ENOSPC.

Check that a range-biased allocation of either class, given one free
block whose lower half is of the requested class and whose upper half
is not, gets the lower half.

Fill a 1 GiB range of a 4 GiB manager top-down with 64 KiB range-biased
allocations that request cleared memory, as amdgpu does for KFD VRAM on
NPS4 partitions, check that each one is placed directly below the
previous one, and report the time taken.

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
Signed-off-by: William Palacek <William.Palacek@amd.com>
---

Notes:
    v6:
    - add a test for a free block of mixed class, for both classes; it
      fails on v5
    
    v5:
    - no change
    
    v4:
    - add the start > end test
    - drop the before/after times; with Sanjay's pruning the old walk is
      already fast on this test
    
    v3:
    - times for the new base and lookup (1103 ms, 2 ms)
    
    v2:
    - check top-down placement

 drivers/gpu/tests/gpu_buddy_test.c | 122 +++++++++++++++++++++++++++++
 1 file changed, 122 insertions(+)

diff --git a/drivers/gpu/tests/gpu_buddy_test.c b/drivers/gpu/tests/gpu_buddy_test.c
index 9aaca2fc6a02f..15fd0e2679536 100644
--- a/drivers/gpu/tests/gpu_buddy_test.c
+++ b/drivers/gpu/tests/gpu_buddy_test.c
@@ -283,6 +283,32 @@ static void gpu_test_buddy_fragmentation_performance(struct kunit *test)
 	gpu_buddy_fini(&mm);
 }
 
+static void gpu_test_buddy_range_bias_performance(struct kunit *test)
+{
+	struct gpu_buddy_block *block;
+	LIST_HEAD(allocated);
+	struct gpu_buddy mm;
+	ktime_t t0;
+	u64 i;
+
+	/* Fill one NPS4-like quarter top-down with cleared 64 KiB allocations. */
+	KUNIT_ASSERT_FALSE(test, gpu_buddy_init(&mm, SZ_4G, SZ_4K));
+	t0 = ktime_get();
+	for (i = 1; i <= SZ_1G / SZ_64K; i++) {
+		KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, SZ_1G, SZ_2G, SZ_64K,
+								SZ_64K, &allocated,
+								GPU_BUDDY_RANGE_ALLOCATION |
+								GPU_BUDDY_CLEAR_ALLOCATION |
+								GPU_BUDDY_TOPDOWN_ALLOCATION));
+		block = list_last_entry(&allocated, struct gpu_buddy_block, link);
+		KUNIT_ASSERT_EQ(test, gpu_buddy_block_offset(block), SZ_2G - i * SZ_64K);
+	}
+	kunit_info(test, "Range-biased fill took %lld ms\n",
+		   ktime_ms_delta(ktime_get(), t0));
+	gpu_buddy_free_list(&mm, &allocated, 0);
+	gpu_buddy_fini(&mm);
+}
+
 static void gpu_test_buddy_dirty_tracker_performance(struct kunit *test)
 {
 	struct gpu_buddy_block *block, *tmp;
@@ -1606,6 +1632,99 @@ static int gpu_buddy_suite_init(struct kunit_suite *suite)
 	return 0;
 }
 
+static void gpu_test_buddy_alloc_range_inverted(struct kunit *test)
+{
+	const unsigned long chunk = SZ_1M, mm_size = SZ_4M;
+	LIST_HEAD(low_dirty);
+	LIST_HEAD(barrier);
+	LIST_HEAD(high);
+	LIST_HEAD(res);
+	struct gpu_buddy mm;
+
+	KUNIT_ASSERT_FALSE_MSG(test, gpu_buddy_init(&mm, mm_size, chunk),
+			       "buddy_init failed\n");
+
+	/*
+	 *   [0,  1M)   dirty free
+	 *   [1M, 2M)   allocated
+	 *   [2M, 4M)   clear free, one order-1 block larger than @end below
+	 */
+	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 0, chunk, chunk, chunk,
+							&low_dirty, GPU_BUDDY_RANGE_ALLOCATION));
+	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, chunk, 2 * chunk, chunk, chunk,
+							&barrier, GPU_BUDDY_RANGE_ALLOCATION));
+	KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 2 * chunk, mm_size,
+							2 * chunk, 2 * chunk, &high,
+							GPU_BUDDY_RANGE_ALLOCATION));
+	gpu_buddy_free_list(&mm, &low_dirty, 0);
+	gpu_buddy_free_list(&mm, &high, GPU_BUDDY_CLEARED);
+
+	/* start > end: nothing lies in the range, so expect -ENOSPC */
+	KUNIT_EXPECT_EQ(test, gpu_buddy_alloc_blocks(&mm, 2 * chunk, chunk, chunk, chunk, &res,
+						     GPU_BUDDY_RANGE_ALLOCATION |
+						     GPU_BUDDY_CLEAR_ALLOCATION),
+			-ENOSPC);
+	KUNIT_EXPECT_TRUE(test, list_empty(&res));
+
+	gpu_buddy_free_list(&mm, &res, 0);
+	gpu_buddy_free_list(&mm, &barrier, 0);
+	gpu_buddy_fini(&mm);
+}
+
+static void gpu_test_buddy_alloc_range_mixed_class(struct kunit *test)
+{
+	const unsigned long chunk = SZ_1M, mm_size = SZ_4M;
+	struct gpu_buddy_block *block;
+	struct gpu_buddy mm;
+	int i;
+
+	/*
+	 *   [0,  2M)   allocated
+	 *   [2M, 3M)   free, the requested class
+	 *   [3M, 4M)   free, the other class
+	 *
+	 * The two free halves merge into one mixed order-1 block. A 1 MiB
+	 * range allocation of either class must get the lower half, not the
+	 * higher one of the other class.
+	 */
+	for (i = 0; i < 2; i++) {
+		unsigned long flags = GPU_BUDDY_RANGE_ALLOCATION;
+		bool want_clear = i;
+		LIST_HEAD(barrier);
+		LIST_HEAD(low);
+		LIST_HEAD(high);
+		LIST_HEAD(res);
+
+		if (want_clear)
+			flags |= GPU_BUDDY_CLEAR_ALLOCATION;
+
+		KUNIT_ASSERT_FALSE(test, gpu_buddy_init(&mm, mm_size, chunk));
+		KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 0, 2 * chunk,
+								2 * chunk, 2 * chunk, &barrier,
+								GPU_BUDDY_RANGE_ALLOCATION));
+		KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 2 * chunk, 3 * chunk,
+								chunk, chunk, &low,
+								GPU_BUDDY_RANGE_ALLOCATION));
+		KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 3 * chunk, mm_size,
+								chunk, chunk, &high,
+								GPU_BUDDY_RANGE_ALLOCATION));
+		gpu_buddy_free_list(&mm, &low, want_clear ? GPU_BUDDY_CLEARED : 0);
+		gpu_buddy_free_list(&mm, &high, want_clear ? 0 : GPU_BUDDY_CLEARED);
+
+		KUNIT_ASSERT_FALSE(test, gpu_buddy_alloc_blocks(&mm, 0, mm_size, chunk, chunk,
+								&res, flags));
+		block = list_first_entry(&res, struct gpu_buddy_block, link);
+		KUNIT_EXPECT_EQ_MSG(test, gpu_buddy_block_offset(block), (u64)(2 * chunk),
+				    "want_clear=%d\n", want_clear);
+		KUNIT_EXPECT_EQ_MSG(test, gpu_buddy_block_is_clear(block), want_clear,
+				    "want_clear=%d\n", want_clear);
+
+		gpu_buddy_free_list(&mm, &res, 0);
+		gpu_buddy_free_list(&mm, &barrier, 0);
+		gpu_buddy_fini(&mm);
+	}
+}
+
 static void gpu_test_buddy_alloc_range_clear_guard(struct kunit *test)
 {
 	const unsigned long chunk = SZ_1M, mm_size = SZ_4M;
@@ -1699,8 +1818,11 @@ static struct kunit_case gpu_buddy_tests[] = {
 	KUNIT_CASE(gpu_test_buddy_alloc_range),
 	KUNIT_CASE(gpu_test_buddy_alloc_range_bias),
 	KUNIT_CASE(gpu_test_buddy_alloc_range_clear_guard),
+	KUNIT_CASE(gpu_test_buddy_alloc_range_inverted),
+	KUNIT_CASE(gpu_test_buddy_alloc_range_mixed_class),
 	KUNIT_CASE_SLOW(gpu_test_buddy_fragmentation_performance),
 	KUNIT_CASE_SLOW(gpu_test_buddy_dirty_tracker_performance),
+	KUNIT_CASE_SLOW(gpu_test_buddy_range_bias_performance),
 	KUNIT_CASE(gpu_test_buddy_alloc_exceeds_max_order),
 	KUNIT_CASE(gpu_test_buddy_offset_aligned_allocation),
 	KUNIT_CASE(gpu_test_buddy_subtree_offset_alignment_stress),
-- 
2.43.0

