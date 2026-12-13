Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68680606A329
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 18:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WikPTubH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDEEC10E791;
	Sun, 13 Dec 2026 18:57:02 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011061.outbound.protection.outlook.com
 [40.93.194.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC09410E791
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 18:56:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=thSR+hm+vs90MEePztdXc9wPZuWFxYEyPb5ZHviOUzAZTyw11CSGCdALK6Pd9Qb7mQjw/pzp8nOcMc99UmnYetRxbcMWMX8YlC6xPL90rRsok+3UYMCWPVaRBC9ZAytCeGiMCSNrw1Z1bf2oNF8zvRvEsnzdh/BFpZZuFJxoD9fg5qmxQW2diKHFzZeU5MysB76HJ/Vf7CC2e6mfqqujWzsMP4tIe95Mwb7S58nbwq7Yz21NkSn54JQ6NG5LWdGS+xqPXuiesyjjteDo9mQYg2e9HG/YDWD0PbF8U97+SLNI8NayooM7PmKFk1pdGxk7JHDCUHUCvHNSXmC/QND2cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8JBdG41ocoD7CakFnLPiYqpnHeUSNUIislnw7h4ZN/M=;
 b=rjZfwSI3COlhsDPEb6/iPNYnLWSxPn5t8CiIQ9Y+3z5tNCYGmLltIQNHf0MJHTru6rCGa//jnXQNWNd5e1tduLIIVCQ8JpQilLYZxL+0Baar1wiLvH4EeO09HhaPhGLdEvkkifEMIqnm4OEZU5nv4CVrxLq118Aw3VjXzdc2h523vfgJk0UZenDxtxd6vuM3ls1QBFBRyP0kCbQnm5/cecqGw+XLRYObAnVZL6cFf+M5Jp8jmTqs6AMnV87gk2WX14JiGdCpuJEm0Y77TFMgvB1Yq/WMN/3rxxfd0UAxlo1Ro43iB21jhhhcyjaJzP0hSQsj8rTBCnH51tKhM2sOCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8JBdG41ocoD7CakFnLPiYqpnHeUSNUIislnw7h4ZN/M=;
 b=WikPTubHUkHix+mtfvl7YUsKam68RU21hUI1kTZPH9jgEE+wm1sdC1dtqKvcS1RJuwgczluLLNMgsJVewdcIM217j2Pz7uqH/V4RG1GVtZuhMF1EuFCwrthdOBWM3urB0ltOSGVa0lYRi7AjK9gvB0s5XwF25l8+7wdvkH8itM536ApeuqnuLxEW3tGHPAIVkoWmA3UUz8+Q25/+RifiPcilOrRgFpvWdenP7LD0PC/9uF6mfHAJhVhpq0ul7zH0fPzeFc/+YIR6dg1TELM3p2ssvCcc+uGTVob5HF+5A3nswxlvfF9TqgyN9dibSxTk5KdOjnZT+1jcpiG50a7Pew==
Received: from BN9PR03CA0580.namprd03.prod.outlook.com (2603:10b6:408:10d::15)
 by PH7PR12MB6418.namprd12.prod.outlook.com (2603:10b6:510:1fe::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 18:56:50 +0000
Received: from BN7PEPF000000A9.namprd05.prod.outlook.com
 (2603:10b6:408:10d:cafe::a1) by BN9PR03CA0580.outlook.office365.com
 (2603:10b6:408:10d::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 18:56:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN7PEPF000000A9.mail.protection.outlook.com (10.167.245.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 18:56:49 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 10:56:34 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:56:30 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <piotr.piorkowski@intel.com>,
 <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>, Manish Honap
 <mhonap@nvidia.com>
Subject: [PATCH v3 4/9] vfio/pci: Refuse ioeventfds at an unaligned BAR offset
Date: Mon, 14 Dec 2026 00:25:52 +0530
Message-ID: <20261213185557.4160807-5-mhonap@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213185557.4160807-1-mhonap@nvidia.com>
References: <20261213185557.4160807-1-mhonap@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A9:EE_|PH7PR12MB6418:EE_
X-MS-Office365-Filtering-Correlation-Id: ab2930bf-493d-4a6c-88a2-08df594ad83a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: gkOpHPWwfI9nUchii3zK/72oEfCbF8F3PTfxnxzpL5p1bM4do3RfrjfPj7nxhRdT68lJu1zIr3DtSt48iENO3bwURATCmkPq0qdu4BFu5QLp6jVZVmIoHXKJIAih+GGAqYeIbNMm8PZc/ryie0cSNJq65X2qUXIxHelNWqTV9qoEm0y+d6HDJiJ0LC54YU5qbS5ugcELMoQ4WA6Mek6+7+6k/AqouuNvvBLNJLxQIKJOi6Uuy05dpcvpx2RvPJ2WWgeARmArX5MyjnusuPHJ9AjbvdGmEkMjLgsA2P7Z44MGnTh/XWxoADWFFdBeQQICPO6sVC9IGOJWQQxVJvdvg8hmsIw12P/0/HUlY4F+S2uZVHr1etaQh/NHN6SeI4llfM5k81w+iV74uD8DpFs2qDoG+L89QpW7zU7krbUHZYlPiifb5HYeJu8GGqmntMZf/V/Lm9tfu3mEnokLAYiSABNWkFTIRld0Wk4lqLLqQhUnE6CziUGIZZGyJE8moLo7ax41nUPotMXOG3flQK9ow2AYWF6jRtpirRZ4un91gQENbzb9l0S7r/mlh/hQ80q7xblREi2lfiN2lP3JySfnhWHZ9HGHQ9IC/9fPG4o6/1Dd7NXsqkySnfXtpST5XEcMikTjGxRrHsTjtdvvWeSiLY+cBNRi9DIU2nWmzsro5IP+G/rsLBxnQk/qN2HTQVrVmj4PGvYAttgPndtqn5EeSA==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 82AN6IXWolJXQmLDXE4Jlmfk9xmCg0FKh0aE3vcd8Eb0iWfR13r7AKPlYcanQo+G+a+q6prQc+/dlOP6RC8kvggtlMuoiLuZB5b0k6IR3pNPtctm8lpgl4Ynzac/uu3qGe97/4qUALm5Nw6keYZH7Y3Vx+BAFVyud52KZBFrqqmnnF7H2tmRa9vig1eJdwjXY5e/GN05vObxF7gY4h9EVMvFbQPfSsaGzyugDG3Xv1rmUEXy+fJuudDD1qsh9xf+XwgguAb3IsNusKcLNQ3f3HnxVOG9b4VRFjfRqJk7cVFiD6JkGPc4zRx3CGXszjBIB0SuWsumZbnPb+WbnfSCdZQyXXnogzdziOC+k5utEftPpzXCKg7KUE+ObDDM51Dc5uwlGi0X9zguLSbyZ/Oe2vneIdXQVLuB70T507EilrP5VMKoocRZquhyilXd1qhs
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 18:56:49.8374 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ab2930bf-493d-4a6c-88a2-08df594ad83a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6418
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

From: Manish Honap <mhonap@nvidia.com>

Sashiko review and code analysis show that an ioeventfd can make an
unaligned BAR access. vfio_pci_ioeventfd() does not check that the
offset is aligned to the write size. vfio_pci_core_do_io_rw() does not
make such an access, because it splits every access at the natural
alignment of its offset. On arm64 an unaligned access to Device memory
raises an alignment fault, and an I/O Request carries one dword (PCIe
r7.0 sec 2.2.7.1), so an unaligned port access that crosses a dword
cannot be a single request.

Refuse an unaligned offset with -EINVAL. This also refuses an
unaligned port write inside one dword, which x86 outw() can make and
the write() path does not make.

Fixes: 30656177c408 ("vfio/pci: Add ioeventfd support")
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_rdwr.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
index df8848087681..5cd033b78093 100644
--- a/drivers/vfio/pci/vfio_pci_rdwr.c
+++ b/drivers/vfio/pci/vfio_pci_rdwr.c
@@ -414,6 +414,9 @@ int vfio_pci_ioeventfd(struct vfio_pci_core_device *vdev, loff_t offset,
 	if (bar > VFIO_PCI_BAR5_REGION_INDEX)
 		return -EINVAL;
 
+	if (!IS_ALIGNED(pos, count))
+		return -EINVAL;
+
 	if (pos + count > pci_resource_len(pdev, bar))
 		return -EINVAL;
 
-- 
2.53.0

