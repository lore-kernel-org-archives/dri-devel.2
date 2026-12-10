Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C5B606A327
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=P1uC6ewJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55442112B8E;
	Thu, 10 Dec 2026 14:47:53 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011042.outbound.protection.outlook.com
 [40.93.194.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8CC9B112B89;
 Thu, 10 Dec 2026 14:47:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a1QeFNjzN3JxIKWOoJT1lDGb8rUzAjyQ5iE/GNugP5w+pz0mKPXDg8+arO4ynLLKtAXN4QzR8td/glzBr6LIsjv0BD9yQP3KPGH1f/u6N7pKbNl7XgYK1R7tjn4JS94hHkeTMVwcq+quUhs4uQBMidBieDoQ3VXdAEmplQMHb5Ylnr+5JksDYUxavwiWqeFAjASdg97gqVaVmkEVeSnYj9GS2m2q3m7GWGz+MK/BzwSnJ0TYg47vM32Fc4MRb0xMswAd+1OAuF25KXPlGbhTcg9OwhfC2T4wCI0KGiLmcNXa0L2Eq6dt85yDLFVUsY8LEBYI+iyvZoQ9+zMFsNDAmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cHQXhC4PaUTYYtUGenBhnydScYULqTH1WHQBaAnvd2o=;
 b=S28EMnESDzKBWUu+e71lGQ61sHg3iCk0L/aLNTIwQcfDTr30wrzn7Bt/Chv8QniDDWn603Bx50t+2l2wMUUxKcYNBpuG+qR7AlMV9WQlVoYTU60yiq9WZ3A07DGpIA+xDkS8ILBUwRGh/2pg5EHHxMlQH5A+E+ILOi2vJR6k2/OiqGHgnE+XLRJf87SDioCu0lexfZ0/mCkEIZcsfHEwCmLXOTlS6L3mDzZgcD6t+vIxcgd2af37PVCUoVv4gtlrNVaO0cXi312hNKQChGJRDLH04PyWYM58JIfesAivrnlZEsdJboXk8QTexDYPE8F+Wo97OYlizN21aGF+GmLrAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cHQXhC4PaUTYYtUGenBhnydScYULqTH1WHQBaAnvd2o=;
 b=P1uC6ewJBzvindczuaur+Hcgl2IFFcunjtIivLt0dCLmVlxogTERTd+VJmxhomrEFJwJLtXqmFQrFfeEydWfN7w8O5vUQRam7LrlpshrOY0/kZrJyEFFCzuKiy1n+1lhoNwts2maPFsrAS3IqoHpS4H1Cep/5CqOtmaYfQCVmfY=
Received: from CH2PR17CA0023.namprd17.prod.outlook.com (2603:10b6:610:53::33)
 by BY5PR12MB4209.namprd12.prod.outlook.com (2603:10b6:a03:20d::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 14:47:40 +0000
Received: from BL6PEPF0006C3DB.namprd02.prod.outlook.com
 (2603:10b6:610:53:cafe::94) by CH2PR17CA0023.outlook.office365.com
 (2603:10b6:610:53::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 10
 Dec 2026 14:47:40 +0000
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
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 14:47:40 +0000
Received: from alysaliu-dev.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 08:47:39 -0600
From: William Palacek <William.Palacek@amd.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Matthew Auld <matthew.auld@intel.com>,
 Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>, Sanjay Yadav
 <sanjay.kumar.yadav@intel.com>, Joel Fernandes <joelagnelf@nvidia.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 <linux-kernel@vger.kernel.org>, William Palacek <William.Palacek@amd.com>
Subject: [PATCH v6 0/2] gpu/buddy: find range-biased blocks in the free trees
Date: Thu, 10 Dec 2026 09:47:30 -0500
Message-ID: <cover.1796913888.git.William.Palacek@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DB:EE_|BY5PR12MB4209:EE_
X-MS-Office365-Filtering-Correlation-Id: 21a563b4-fe8a-406c-e9a4-08df56cc8a35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|376014|82310400026|23010399003|18002099003|261028144727099003|10067099003|56012099006|261022105027099003|261026121527099003|261021121427099003|261026140227099003|261021123027099003|261102123227099003|261009223027099003|11063799006|5023799004|13003099007;
X-Microsoft-Antispam-Message-Info: xf17PlB3NR6/ca+9lqCuSjJfJ7nDLK07ZWBrmr3xfXS911byUi6DtiMJtLySp8ApCQMNR4as3YLkvdIs2uR6hZ7dijIXqBOT/dcGWB3WpLqe1y0+r+NIe8hxZJ6YkdC+2YzI6KDJrhr/Tx6HLH7ee+/xJLgPLywRyOrRsERjOxUIceLEjxcrNE532NNV2UNHetVncUzeDif6Ccp5Vl0C9o25xFenNFgtYLgszv8tgJrXCuenCJFieVe1nJ6mgKzuHXn3Q4IpDJKOtV7tqtMnLSM2V8kXicoRkr6Ac+SHQuwzz40yqF56lDMw52U8102TGzsA5oE6iuZ3SICR9JwLH4XLj4j39vwy9EdP4Osves9Rg6nVKIn+QJ84BTwZmanLwIU8mTdbfTBeXfEtUDy5MyfatxuxSWDpbDo7UKXDHSuqy1DdCJUyC6QsXWKJF6Ao/OrKTxqbT75xR8Xima7GQsI/2gr2SC2O+O/Yyx1Ny9TH6+gsrDoSb6ClvUSIzt9ykSS4QSDSb5O43QPGZhIF21nsKsigYg1SCMpVRQ+fw5GO+KTKufiHCCD951oZsteSg2jZuw0cBuyJU8NnhFFi8EPKPf4SatGVo9Q8sSpGpolHcLVvN90+gtNcJit2YAypjbZuXzvlwC7r63EZ/AWYmA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(376014)(82310400026)(23010399003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(5023799004)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wJC6Nc5qPY9O/q7I9OSAPTMyuPHKV3RijbYO1xOS0ccioSSvGBQWfWk5G+p0I6LP2TLQq+ilLU3DvaqPlqTd/7AE8IkXMJ6xFO3swieaYqpYhPRAYlmDklnOk3DTnT3AZ8uuIlDLYFF4kb+QWLAsCQhfyStL2oubA2CS1GFodxYyz+cfZfKNuzmkI9vzIfd7dOQ7ZQdEB23bReH/4uwOD+dU2dhRpFOvxakp8zMkfrhTggPzcsd1HZmbHBppaHWtg+6oLv7/JbehIDnV6+FqblEeSBJLkgBc/mbfl/H0i3BJT7F9dPwbI/DsZ1eaE9L9uPmoh8AccAgQ6IwCe8j/7HLucJJFxFB6BYO+ylA2KOgqGxY+AX+UND5Ad5KsSOdqEQJktJU5mXNh0wn/t0v0NTsE3Gkjck83bXnF+5phBVNqHltPHcLnPwr0Vminwkgg
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:47:40.1574 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 21a563b4-fe8a-406c-e9a4-08df56cc8a35
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3DB.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4209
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In a range-restricted allocation, the strict pass of
__alloc_range_bias() still visits every free block of the other class in
the range: a dirty request among many free cleared blocks steps through
each of them. Under NPS2/NPS4 amdgpu restricts every KFD VRAM buffer,
and every buffer allocated through a partition's render node, to its
memory partition, so these take this path.

Patch 1 replaces the walk with a lookup in the offset-sorted free trees,
on top of Arun's range guard code, and drops subtree_max_free_order,
which nothing reads afterwards. Patch 2 adds tests for an inverted
range, for a free block of mixed class and for the NPS4 fill pattern.

v6, after Arun's review of v5, with his rework of the guard:

- before splitting a free block of mixed class, the first pass halves it
  down to the request size with the dirty tracker

- top-down requests, and any request while only one class is free, go
  straight to the pass that takes either class

- the clear-first search runs only while cleared memory is free

- requests that are not top-down take the lowest order with a fit

- renames

- before/after numbers in patch 1

- rebased onto drm-misc-next

v5: https://patchwork.freedesktop.org/series/179088/

v4: https://patchwork.freedesktop.org/series/178969/

v3: https://patchwork.freedesktop.org/series/178108/#rev2

v2: https://patchwork.freedesktop.org/series/178108/#rev1

v1: https://patchwork.freedesktop.org/series/176957/

William Palacek (2):
  gpu/buddy: find range-biased blocks in the free trees
  gpu/tests/buddy: add range-biased allocation tests

 drivers/gpu/buddy.c                | 364 ++++++++++++++++++++---------
 drivers/gpu/tests/gpu_buddy_test.c | 122 ++++++++++
 include/linux/gpu_buddy.h          |   7 -
 3 files changed, 377 insertions(+), 116 deletions(-)

-- 
2.43.0

