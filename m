Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7030F606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UUFc8TOY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D42F610EEA0;
	Wed, 16 Dec 2026 19:55:18 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012021.outbound.protection.outlook.com [52.101.43.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B8AF10E42D;
 Wed, 16 Dec 2026 19:55:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jgZ5KMeB3ZtLNz2/D9A8TLEvpX0N/v+OgEw2KbBix4ftTdW9b6mhONhzhL1A+UAHhJLne0kX2EQNgWeNeqXjXsg3Kk/F766TSm15k9+ANf7R5vVq7MQSzxjGGEIGI/Eh7q7kgPhsSSvSxgZUs1wuGR3sPG23gqw3Qs4OVRAZPM4VgDhak9CWYZYWtiAy10NR7FzPTXFW0BW4MsiLkOdOI/KoTuHQbDY6nm236ufgq4nCR7JacYlAPB+j4CfvXzt66CMypvdouViGqoYmz5HxAs1355Ev7DpIAB6DoMDQB9ADGnf8oKJIFPxx4cxPR2sYUNLge7yRZiOYf/4Ifoe4mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XdR3hp6eAeJXutTi3W6tPzMvckQ7yNzBNg3q5bvYs78=;
 b=XZRAt8R4rbp9+Nu1T+7I4zH2sGT/HL1//yhNcP9LR3ZS3iwSpNpNbsBcBIaCBIvs5Yk9sO4/BgIR13HiLcyE8hHy4BMdtjTeZNR63uhOghmK1tsMpgItk3YlQyPThl48kOlpavlUUxElAJ2Qz3cMSUgTbU9RcRPegqfpf21xXysFbyVWnUVa6R/eIzFbBpz44UEE4L6hgJQKZFqCH8CyjnPI3TXN82Tz8mi1cpfIpiNwsbJrQr4O/DFiI3zTuJOeFSor9AWPxShbdcUe+qaxqKYfs0NZH0owpSMjV/HF+hY5YuLzaoLK60xdJao9D9rn7iu29dBd/iMh4gMb4U6/FQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XdR3hp6eAeJXutTi3W6tPzMvckQ7yNzBNg3q5bvYs78=;
 b=UUFc8TOYauQK5c6xNf5VZefFXyZ2jBDqvGISA1ynYHEKT6SSELLRRPuKlZNiNliMKB8UfSPTd2+sgDq3rAjOFXAbK0C+Cr4nihuR1D1mPeC4Jq/fUrEm+XMKhzaNBgg7yJgJxMcLS2de6NAKUAuAbIGHod/Bq2STAJ0Y/Td8lVc=
Received: from DS7PR05CA0029.namprd05.prod.outlook.com (2603:10b6:5:3b9::34)
 by SN7PR12MB7345.namprd12.prod.outlook.com (2603:10b6:806:298::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 19:55:09 +0000
Received: from CY8PEPF00000051.namprd05.prod.outlook.com
 (2603:10b6:5:3b9:cafe::98) by DS7PR05CA0029.outlook.office365.com
 (2603:10b6:5:3b9::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 19:55:08 +0000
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
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 19:55:08 +0000
Received: from alysaliu-dev.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:55:07 -0600
From: William Palacek <William.Palacek@amd.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Matthew Auld <matthew.auld@intel.com>,
 Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>, Sanjay Yadav
 <sanjay.kumar.yadav@intel.com>, Joel Fernandes <joelagnelf@nvidia.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 <linux-kernel@vger.kernel.org>, William Palacek <William.Palacek@amd.com>
Subject: [PATCH v7 0/2] gpu/buddy: find range-biased blocks in the free trees
Date: Wed, 16 Dec 2026 14:54:56 -0500
Message-ID: <cover.1797446027.git.William.Palacek@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF00000051:EE_|SN7PR12MB7345:EE_
X-MS-Office365-Filtering-Correlation-Id: 93f376fa-ba7a-4e19-6153-08df5bae7c8a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|36860700016|82310400026|18002099003|10067099003|56012099006|261102123227099003|261009223027099003|261021123027099003|261021121427099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: jxVPlit1nzbJwzyZz3F/I/aqOZuVO+/LptW/TmAzJ9ACggHuo23DRzWYEMjSjWgQ4S1o+Nf44W6JkNtZFNOwfRy+VVWJ8q7iJgIlVGNWodJd5V4xQDYXvWHZdKoyPJyC+yQxVcuiODDkelJ2GTXQJM5CWqjDyjo33krdSvu2awZX+yynntyEUqOHBSrxOGJQjFFs7rLFFAygu1z2xjoS7xxsykEvKdv4DbSInaA4HtHvVvvCA3YD5vtDVJxmDkJxTzbka0acwDTInXu4odBGMP+OTAcf2maGu3Iv/R1B3Q5scP5DZxEezkgh6O6iKXspZlKw8ZZc47Qwy3pxBuekPOOQI8bZFzUUpzHKkFDxCPVJvw0KTv8+GZUNKyidTash0qQe0aHamXirqpdA5y8l4K5vvOFvrT7Ng/4cg9TwycKm/WzSX0ZIYaquydEBxc7sCemf0VrU1z7aLqwI5/mr/9wpTBUt0xXDLXxVKtn2P7olYaoyjIcqeOcSXZsTKdpQ5kpg0m6i1m9oeyxlpDE8vj4n+vIXOhocRfH7qO6sp1uPB9hSF19QzlQjUZVqTyYIEo4852Jax4qBLfrr9wtraUhFnB9MBwmwpT0xho/HGMNuTsEi1TQruuWQF9agt0nChvomV4szeF0gP6ey4vigoQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(36860700016)(82310400026)(18002099003)(10067099003)(56012099006)(261102123227099003)(261009223027099003)(261021123027099003)(261021121427099003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zE65sraFa+nebM2Qc07V1IttFbfU1f6pR+0/cTNQAgf3CLy62LnWMedUocFGtyPmnJtI8ULkqY+UwPsxC6Wr7QgbatCJ7FFRlDKEUiZCifpf+1dgxWJzA6Q/Z7BTKo51zXq8ly4osN3aF9OXaidcxI6YElzAqm0p5HbGBHmjK+htZqCpaucTQusKo2HA048ZyANsvTzEWz2IheJAQM5GDcoCD8prPggxH2AfQJH35lHm63haFBBcQIQ6xQyZJvUwmUpSxG2BbPd/2+0uVhpdI0jpx4H95/4iLwNfTDEeyURZjYnhzDHdcdg1WE6YQQBNOCiTUexLFBoyVGGInY2v0q3DXQnTvuFte34rD5/l5hkaHHB8j6wGkRD0uSJGgKEp5AccSbf47QR4E0wXyPy52/TwfyRMyudKFhjUhG+LxDW2/LcScmLIbLf5UMNZ4wkP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:55:08.0886 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 93f376fa-ba7a-4e19-6153-08df5bae7c8a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF00000051.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7345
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
which nothing reads afterwards. Patch 2 adds a performance test for
dirty allocations among cleared free blocks.

v7, with Arun's changes to the guard:

- subtree_block_state is a bitmask, so dirty searches skip subtrees
  without dirty or mixed blocks; this fixes the case v6 made slower

- the slot in a mixed block comes from one dirty tracker lookup

- patch 2 keeps only the performance test

v6: https://patchwork.freedesktop.org/series/181139/

v5: https://patchwork.freedesktop.org/series/179088/

v4: https://patchwork.freedesktop.org/series/178969/

v3: https://patchwork.freedesktop.org/series/178108/#rev2

v2: https://patchwork.freedesktop.org/series/178108/#rev1

v1: https://patchwork.freedesktop.org/series/176957/

William Palacek (2):
  gpu/buddy: find range-biased blocks in the free trees
  gpu/tests/buddy: add a range-biased allocation performance test

 drivers/gpu/buddy.c                | 429 ++++++++++++++++++++---------
 drivers/gpu/tests/gpu_buddy_test.c |  36 +++
 include/linux/gpu_buddy.h          |  29 +-
 3 files changed, 344 insertions(+), 150 deletions(-)

-- 
2.43.0

