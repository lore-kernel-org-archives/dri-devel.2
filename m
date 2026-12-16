Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4A1606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gdr7ajBR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B357210EEA2;
	Wed, 16 Dec 2026 19:55:26 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011046.outbound.protection.outlook.com [40.107.208.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E972C10EEA2;
 Wed, 16 Dec 2026 19:55:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s5/97sCz2NjD7hBzAxCSMAdM9SFRj98EGp7rbgQ/tOZQfGlxWOOo7SgqhAS6D3m8pUFyPWJFe1M0usK/dD3JztDhPpcSmx7st4x+rdLKL6yV8tn/64QKStIyT5yPgWeLtT5gRjkNO0wwmnEFx1sxsOzrZ4HD305Ww3K059HfWfi2kQO8PWeAXmRniKciiRnH3Lrcq95BwhK3mRMtJqwBzYYtxzyJTjeSh8GsD5B+UIjMvI+f7Q7OltHJWhjxlf4EtlYN8GL20stmNPIKUdtnV+OVdhRqK5NLeo9QLj0azSPWYtJK5uEHoqc23yHdrQP+099gT7ZY3/qznOsBwBZlOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VtyggJZU/PCdWfgSFnMjobGVd+QN5uxCDlZVA7Y5apQ=;
 b=Sgtpf/i5DqCaYZW0P8clMvDJcoR/4TeJe5aX97KxSgU+oumg9YYKm8TQxh96Y8auxpTP8W92MzLuggFIrGwaf3Yzk7egDEzCVnR3JncMAZln/cyhIUe/8g0Hl/jPu4TYUEqEr9SLHrVvx1X3wk9Xqayqrs3t5ckpMjCRkW4KXspUcFkGXH+FoncG2GgbP+IPMkhTK95Gw18aAGWjEsAFbTV1xg/EBaRL3ema/6RWTZUTVfVEb7fA7Eetb77JY1Ci5svS+dXRc7EBKNRIvNyN3QXRH9BwWaZcC3u3q5CquT2ZO5trqSfQPxufv73zYNcKWLwCuKNLxkMtCDmg5MlkFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VtyggJZU/PCdWfgSFnMjobGVd+QN5uxCDlZVA7Y5apQ=;
 b=gdr7ajBRI+GWyQpkx8WL1T48N2CGUVE72OKUpQbj1LFwES0LSVLiJW0fgmXsvf9SFb3wMxGCyPRLq1n4s1BOogPBzUM3j2gZgcc6TLEvu+2bqB52fLlq4D0A4H3sKb+ZEaC3WbqLkHLGC4nYDbllLUtxRvmxesepewmCkE9Er5c=
Received: from DS7PR05CA0006.namprd05.prod.outlook.com (2603:10b6:5:3b9::11)
 by LV8PR12MB9231.namprd12.prod.outlook.com (2603:10b6:408:192::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 19:55:10 +0000
Received: from CY8PEPF00000051.namprd05.prod.outlook.com
 (2603:10b6:5:3b9:cafe::96) by DS7PR05CA0006.outlook.office365.com
 (2603:10b6:5:3b9::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Wed, 16
 Dec 2026 19:55:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY8PEPF00000051.mail.protection.outlook.com (10.167.247.54) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 19:55:10 +0000
Received: from alysaliu-dev.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:55:08 -0600
From: William Palacek <William.Palacek@amd.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Matthew Auld <matthew.auld@intel.com>,
 Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>, Sanjay Yadav
 <sanjay.kumar.yadav@intel.com>, Joel Fernandes <joelagnelf@nvidia.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 <linux-kernel@vger.kernel.org>, William Palacek <William.Palacek@amd.com>
Subject: [PATCH v7 2/2] gpu/tests/buddy: add a range-biased allocation
 performance test
Date: Wed, 16 Dec 2026 14:54:58 -0500
Message-ID: <fcbaa71a30db325a16af5ccb66251e2e8c3dc3c9.1797446027.git.William.Palacek@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797446027.git.William.Palacek@amd.com>
References: <cover.1797446027.git.William.Palacek@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF00000051:EE_|LV8PR12MB9231:EE_
X-MS-Office365-Filtering-Correlation-Id: de90f48e-4d01-4df6-dfda-08df5bae7e0b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|56012099006|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 9l+bW0zpMk62SP3Fc8rDS1BVV5BDBITcmCqDJeOmbx/igr3q9zo8RKnyaK5ysMU5mXSclNLUydE1uZMHrhsf8EPGiYMy7TyJyImmN3GHTogXZX3DmyIcupzGYxI7jHzSc1n/PoBFNHUNWnaN2UmZw7q0wsgFfkDPFhob5A+YKA03e2ziBp5qu2XsBbtcDeN5ypPLsqLsps+/c3gBMOqFq+H5ESZ24jZKofrrLoahepPCk8FzPOb1DH8JFgKzT208pVwA5vQeqOi2kuaG8bTDsQgyfk+N+as9rBs0IgZfzeDB1qZKNQ9mA6I7xsRfCFaDI8jFLtTonEfuYXiNzRaIpmMIgzX2PUjLvD6h6Idy5FML4Juc+F3MkSq8n4gJTENJIMcd07T8FctXjdNkHIxVVyT7zDUB8lEHlcc+ROShPRqm5dE9OsofYzxt+oMw4Dn9RWfOTaa5lukBpH7z1zNI8ePn/82Cn4Jwk6maEYXAnLaG2+sLu3ZUtLErYPa/Ojc9gWjARMbS0+fRZJxvyd5rvowXJ6Ykw+RK17k1pb4rT+7/qEu6C6ggoYCl0jfPDwBvYK/LhvemIjp2o8lsvsw7IVNADqYdLnwVyZY+d7RvbY7kN4kZrTpCN2oWXaeBEZauBeyMrVF9gNCy3VYZJ/JANExOvNoXD7G1hVsCL/h3vvbdenUfT9kGet5CE+uWdiIc8WvAJSvH/5fv3XflyRTfCA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VQ5hD49aymfuqlbr/yLMVQzJV79cAlvRO8iOTP8T6LQzz6jrxYW8h33x96dK3n//imubFu4+8K+W4YM9/V+gPHpHphGVVu5ZKa0pxtJbDkkxvHdLLm5+bbSJUlz/KAIJQsfCBp191cJc5WkaBh+z++m06f5oz4ya3I+C3EdZBVEWIod4mq7BOVy21MKCilxvFt/NZs7DPR0npCwux/kyA+HJ/4ymMJcPzS+IDq8gVOtWqnoOWbxix0vHmlSuGwBXjcyGAiJ4UbEbnibLpvsosvje4Z+lBjZaG8FgIz4LbpaH+WM6xSjlAEtXb2s5TInDTVUN/0u9cMdE4hDmwZUFG5FmzER2dD0cbRh9cW9m8Lm8ogT04aJZn6TMm9pUn4fqkLlQoPeqoD7CJrIMpjnMiPmUiAQMv6yK4cwDS6oNZkEXJ1lC1SYep5cxVy25q2RY
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:55:10.6120 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: de90f48e-4d01-4df6-dfda-08df5bae7e0b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF00000051.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9231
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

