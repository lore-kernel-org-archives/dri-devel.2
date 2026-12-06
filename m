Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72193606A683
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 12:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rti3Adld
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF2E610E96E;
	Sun,  6 Dec 2026 12:39:40 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013032.outbound.protection.outlook.com
 [40.93.201.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 25DEC10E95D
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 12:39:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K4ERUWwO2O8TI+ncnzBQoSVN6tqYViZcqeaYFMPg04dpYRnmgTPlsZQlmE36phC5lypOi0ydaRIe/Ox9yRoefCArtdcFpq8HfaTgbdXIJCfbcjLC3Ab/qGZAK7VEO3zx9CMaQcXEJqbCvGNG3zpk3TeRi01lWJJGxHbg6GmtrIxnE3ZdUhbx89aCxTy9nQ8uJy42QzT2agVV0ZIagpnUo2cmj9LCr/NIwUWqyf1m3kqpAlzxWUhET6YgbHwKyGQ8UIZPgEgTJqoIxqec7Mf1d4MUGKxHrEkFb/7A37HUzaZXB0f0yv1QlpwzP5/ROyai1D9hrtnZvtA3nyY/eRhWSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ovF2LfO/fwOdVeqwE2UT2gfJfJHncIUy/uLDv81tiNw=;
 b=Vc5OIEUmhTcAUZoIMJkId2k8LNANGXtb07Bi7GvRJVTrxhLNRwW+WNr++QeEerDQmdfKQETC2KZU6y2c+QCwPniiH6cHxhjYfH73MyqWcy6/YYCb4ryYN7M2I4W0sgnUuHHVPWDwol3OQU79jKVuONYb3zWyojUKzy5PKl7KHD42/ZKoBPxsUKTK0kkzr1YRpYOrjamIEsTJ4ajN6iRrgYK045Ltji2taF+nHKMRQJ8tJOpni5QamlBF/PsdlWP+iQ3CeETpGAU5oT6Wfl+HtJzOXgHrW6VNkEmIdZqd4GTeMxtr5AfbrHIgWE8+9tsv0/l0frRHA2pKrXEi61z2kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ovF2LfO/fwOdVeqwE2UT2gfJfJHncIUy/uLDv81tiNw=;
 b=rti3Adldfp65rSVv4hvgtLhx9P0Yb9cjxhwZhMaUat8mXbJ90OmRGJgVpVMvO89eM0Yo6qEoZOzJR9/MvaBl6n3rA8GRL2HEU3gAKLoPgadwGUwd4gybJPZLZsRBCEGgzszqQzRwXQ6LvFqaH35RIvaxqRViJiylA1yezNS53+/sGe5xt8q2arP8nYzwMNWkIEj61i5MNi5E8oWrGVk/bsdWrd03zmSll2nyGIKVmh6PwbIEzIPMrW64fEY2p5+lvAICE9W9J8tjIAdaSDFDwe51GllsGPddbL2SStVtTAHz82KzUizzKRNTrLGBCTXK1Ycx7pUR3Mluc4VVumK1gQ==
Received: from DS7PR03CA0200.namprd03.prod.outlook.com (2603:10b6:5:3b6::25)
 by MW3PR12MB4459.namprd12.prod.outlook.com (2603:10b6:303:56::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 12:39:26 +0000
Received: from DSM2EPF0000000A.namprd02.prod.outlook.com
 (2603:10b6:5:3b6:cafe::28) by DS7PR03CA0200.outlook.office365.com
 (2603:10b6:5:3b6::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 12:39:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DSM2EPF0000000A.mail.protection.outlook.com (10.167.23.4) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 12:39:25 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 04:39:15 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 04:39:11 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <mhonap@nvidia.com>,
 <linux-cxl@vger.kernel.org>
Subject: [PATCH v2 3/9] vfio/nvgrace-gpu: Return 0 for a successful resmem
 access
Date: Sun, 6 Dec 2026 18:08:37 +0530
Message-ID: <20261206123843.1727988-4-mhonap@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206123843.1727988-1-mhonap@nvidia.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000A:EE_|MW3PR12MB4459:EE_
X-MS-Office365-Filtering-Correlation-Id: 6a2ec482-5e75-4464-d152-08df5395f674
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|11063799006|10067099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: t9dgP9juMaEAuPXTQsjY5h5qcM4VJOvqyYKFoqEgbMwrIfavv+aIcnzq0Ca8m4e+LrR2fbIkWUB37AnDOlrDG1bBYzNRtR54OLcBVPjsnVwF+gyHr9MAN5VC7+KMHzGEmNb/MQStgqt1hLpBUrYMKU06S0OQXuuVdnZ3xamqz2n2YxLBiyscJ5/F9Le9nB8EOmFHAFF+0Ra8MxpQzdjb0YSnqFsFYA1E2rpVWoCGK8vm2Nv3Wegz9MC6ATRoqYKPGUE6uzhVOgODOtTwLdUfmyCzFQL6EqtoUOElSk9+MobEKmLILKKiXYb09bNFcljRQk6+E0B5e1D2SSpcoPib7XNEYXFSU4bURiRMqabFa16YC7vBXykX4C+jjKjqwZSQUz9G3hzhXx3C5uN2QjaWLXLzZ2254J1bFu3GurNkSg0Vf+1AbrdRJTPsK1BLKLhFyy/WWyHFMvF/a3dQtyDtGzhcIkZfyN5oexn7kuKlNBnjk883ZN5J7JwPPmbVKS9VxbdNUD46tbr2PMQRbJ4QkaU6J4UbwEujmNbeDiHAnkHrxXViJu9HlXp0m9HRl/wltrl5D7oZcvjipFh9igwcSeDeoKZCQlJVRI425MsiVMzLCgNiae2zY6ORVl0LKJH5GR/SNgCtplgvIdGEMBZ0zB8HOk5jvnRT7/f0gP+TC9ZJ51Pe+Onh1xwKWy+p0m3u/Y4SjGKQ/aPUKnWmW+kd+Q==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(11063799006)(10067099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VFSDMSv/9TQ59tkCOd+HFnFTlWf5JyzzovTO7s0l+HSvBrmVMBqVN0pIGbKLm4bc3/t5rilQDO01F0Dovxv3E5KGQHYQ4Nr9/j8We0ksXbqSIV+Y6vR52166yCpiWO/YhESnKmhN6leyqIw5D9Jj44LzSnL7Jw852Et4xENDs6WUFIlwZgZFfQD8NhQ6xCvmzBGMh2VOLzXKaZ3JrUrdgyiZrdM3OadlJRMw8e+QlJfvBrNvhnwd3lTr1rcJC9EkUz64uRxJjriFKXQYKBY74QWa/uzQ5UXqCH5HYScnRlWU1DqCp1lvi6tcNnmUb3mjc5Vk6y4PqXKcaqbxKrki1jraNwJlNkzCguqmkM1xuYFHn3qvnQkehIsClPjOF5bbaxtVAxUYBffSak5+TB4nQIJxRE9bj3vogHkofzqz/fi6r3NkcGWLJOby+bhEbncP
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 12:39:25.8696 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a2ec482-5e75-4464-d152-08df5395f674
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4459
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Manish Honap <mhonap@nvidia.com>

For resmem, nvgrace_gpu_map_and_read() and nvgrace_gpu_map_and_write()
return the byte count from vfio_pci_core_do_io_rw(). Their callers
treat any nonzero value as an error, so a resmem access returns early,
without advancing *ppos and without the 0xff fill of a read past the
end of device memory.

Return 0 on success, as the usemem path does.

Fixes: 701ab935859f ("vfio/nvgrace-gpu: Add vfio pci variant module for grace hopper")
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/nvgrace-gpu/main.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/vfio/pci/nvgrace-gpu/main.c b/drivers/vfio/pci/nvgrace-gpu/main.c
index 5ddec340b73b..40bdb83cd8e4 100644
--- a/drivers/vfio/pci/nvgrace-gpu/main.c
+++ b/drivers/vfio/pci/nvgrace-gpu/main.c
@@ -757,6 +757,7 @@ nvgrace_gpu_map_and_read(struct nvgrace_gpu_pci_core_device *nvdev,
 {
 	unsigned int index = VFIO_PCI_OFFSET_TO_INDEX(*ppos);
 	u64 offset = *ppos & VFIO_PCI_OFFSET_MASK;
+	ssize_t done;
 	int ret;
 
 	if (!mem_count)
@@ -784,10 +785,12 @@ nvgrace_gpu_map_and_read(struct nvgrace_gpu_pci_core_device *nvdev,
 		 * BAR through PCI_COMMAND config space register. Pass
 		 * test_mem flag as false.
 		 */
-		ret = vfio_pci_core_do_io_rw(&nvdev->core_device, false,
-					     nvdev->resmem.ioaddr,
-					     buf, offset, mem_count,
-					     0, 0, false, VFIO_PCI_IO_WIDTH_8);
+		done = vfio_pci_core_do_io_rw(&nvdev->core_device, false,
+					      nvdev->resmem.ioaddr,
+					      buf, offset, mem_count,
+					      0, 0, false, VFIO_PCI_IO_WIDTH_8);
+		if (done < 0)
+			ret = done;
 	}
 
 	return ret;
@@ -900,6 +903,7 @@ nvgrace_gpu_map_and_write(struct nvgrace_gpu_pci_core_device *nvdev,
 {
 	unsigned int index = VFIO_PCI_OFFSET_TO_INDEX(*ppos);
 	loff_t pos = *ppos & VFIO_PCI_OFFSET_MASK;
+	ssize_t done;
 	int ret;
 
 	if (!mem_count)
@@ -922,10 +926,12 @@ nvgrace_gpu_map_and_write(struct nvgrace_gpu_pci_core_device *nvdev,
 		 * through PCI_COMMAND config space register. Pass test_mem
 		 * flag as false.
 		 */
-		ret = vfio_pci_core_do_io_rw(&nvdev->core_device, false,
-					     nvdev->resmem.ioaddr,
-					     (char __user *)buf, pos, mem_count,
-					     0, 0, true, VFIO_PCI_IO_WIDTH_8);
+		done = vfio_pci_core_do_io_rw(&nvdev->core_device, false,
+					      nvdev->resmem.ioaddr,
+					      (char __user *)buf, pos, mem_count,
+					      0, 0, true, VFIO_PCI_IO_WIDTH_8);
+		if (done < 0)
+			ret = done;
 	}
 
 	return ret;
-- 
2.53.0

