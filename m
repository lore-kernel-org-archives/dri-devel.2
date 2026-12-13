Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3295606A329
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 18:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rFRIPaGf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FFD510E7C5;
	Sun, 13 Dec 2026 18:56:50 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012007.outbound.protection.outlook.com
 [40.93.195.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75F8A10E791
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 18:56:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v/Czn2yrvhn2m+3ip0LDDT3CcWbAm5KK932/4mkMX0w0+qoW6q8e2a6goukfGnKyVUZMHpd3f9gmxiA7sY1JrzMgTbMPkfj5Qq85v25zwhsHvyBsm6QwPPNtE5xfUTfoRfogXX+5lYfpl0eMsi2/ukDVZofpvHlJSkDIdlZzI6EydVB9jpkhlm7qZMybq10W3AQQ37A9kMsc65XZeKZJVj6TaI7nSBVV1Ejs0Fkac8T4iIqk3OzSzg5JV1khDGbglI07XUA1g+OX6WJG1SGtHnrGKgVKMBio3Wvx4jJm3QfDOPk0g+ApQkaWborXRTOudVC+jduZc0aFtnwz3e9X1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b+am34BsNy2GXWVWmun3XSmtJ7cjFmpq+SqhmJHfpqE=;
 b=yE0dC+6QIEUoxl+e+rs085B2HvL9s01EfKJ7T2Uc1cUMpPDZVKi3AYZuWIZNrnQ4yb4Ge6ZRdiOVde/vQmtm+LNguJ2o2iYg4R2RdC3//Uz2Zr8xmyWfjIGcCDuEmF+xKCP+VwQnOggwcuQMreapyBNVKP2pMxn2b2atf/HNYeshUP0hgF7Qu/kdTTAgdHn8HC77zaXeLHEPbIUFSvR1li082wdXznKiJOZ33nsr6oUXVivpel3Vdstcx2yMLKhVbzpzpV9FVxgSPPMzRLCvYj1Xl5pzRTEDX8xKLhqdA2rP0nXKs5SEhAd09lxOQQcnt+TmfrZhCJOtKz9vFF9a+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b+am34BsNy2GXWVWmun3XSmtJ7cjFmpq+SqhmJHfpqE=;
 b=rFRIPaGfoAQf09YrkD5ddIrUOb8jrJo4xpXYpMnO8LzJriVNq3j5wNr8BtoyNrzv6kH+umRyMyFC94g49KCBrpSTVOLFTGULfUHWGktPw/8h9OVdtJSyOSFdijfgiRQAcd1sPC7fqtVzr8LPXPSXYygOtKf+tLbqCOIgg2xyfKxymZ/KTJpAmWn2ml+bZlV6t3Y3YW1+a9X7BehGpWNm6r8cjGsbXGdmcOwtymI2N9VgsTcIvomJ+bKLqN1ILlHvqFkw4Sy895c0iMRQPiHNEiAJpDOqV1HLb3JrZfKokB5bLtRUBKS3MWGrRbk9RVdKhaWpH3tgfoX7ADrdtOpnNA==
Received: from CH0PR13CA0053.namprd13.prod.outlook.com (2603:10b6:610:b2::28)
 by DM6PR12MB4329.namprd12.prod.outlook.com (2603:10b6:5:211::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Sun, 13 Dec
 2026 18:56:38 +0000
Received: from CH2PEPF000166C0.namprd04.prod.outlook.com
 (2603:10b6:610:b2:cafe::25) by CH0PR13CA0053.outlook.office365.com
 (2603:10b6:610:b2::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Sun, 13
 Dec 2026 18:56:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH2PEPF000166C0.mail.protection.outlook.com (10.167.252.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 18:56:38 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 10:56:21 -0800
Received: from nvidia-4028GR-scsim.nvidia.com (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:56:16 -0800
From: <mhonap@nvidia.com>
To: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <piotr.piorkowski@intel.com>,
 <sumit.semwal@linaro.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>, Manish Honap
 <mhonap@nvidia.com>, Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v3 1/9] vfio/virtio: Release vfio-pci-core state when legacy
 I/O setup fails
Date: Mon, 14 Dec 2026 00:25:49 +0530
Message-ID: <20261213185557.4160807-2-mhonap@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C0:EE_|DM6PR12MB4329:EE_
X-MS-Office365-Filtering-Correlation-Id: 57d1678e-1c63-480d-5f19-08df594ad14b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|7416014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: N/R2UuQa+oU45X/5gP/kPqHZoYF+qJ1pn+Y0OQXExo8P7ADkDlW+hs9Wb0b2D/MKqUE/gvNznXtKZBuEKyA8hU+ZlfUHKY7jvJBWncIW6N/chkLUmtQgUryjriZ4Tayxp187S9KZrxpOPvPxqiBxhCWrrnfm/CvDiSRvUeOn/E5ZNEOScRWH/Svb+3kC4Q6RuZ4oXcV4tycWDqwzpWJsQcLmg4Rj65j9upKrY7VV0gGVVDVGOPWkb/jQ2Bz+yOIYKtp2TClL48dbjWy2dPy12M85/xmAd4jclwcJgtsOs5eY3gtzr/aK9tUW52KjPfoT45QsgKIpyIOd+AIPLNC6pBiksiZqI5L6IEC4Avv/MmOFeuFYbWMVJ0rRsqXg8Z63RhFQVqIdK3GR331Ti/EOF8/Lpcne41LPmKt06UR2dEeE7v2N8YfuL659axdfJ4u3fv3onaOEIv6sKNVM7s66LmgYt+nq9bkrTrwE/32Oj+4cC5NfR8NwDCBjVhSDlfErWOZMTHNCebkoEijR/FS0OgpWrZlt5gJuFaQsIEsNvbEhiH1BjQQKUTT+jJFjCQQJJk3JogPNkj0mt7klNcsj3HURgQVv7wQ3nMJH6KAF/Yd9mmF2ecSL7Ok6x4i1aEqtvPktNPcb1bVwIsWor1qKJmMpVZto5C1cZNYAG/az+elT5OzIRkhuplznelaMjxEW40/MRoYimoqchPeMkk9BxA==
X-Forefront-Antispam-Report: CIP:216.228.117.160; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge1.nvidia.com; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fQ07MzdBt+CZiR4+iGKEIOV5tRM5ERy01yGEBCxGn8gyMSc9KIRvCuVbV1pZ+UbnXbJVUd2mDHONNHyZp/vj5K7KqVy8RXKwnM2dphnZl47aA1kqq9OIng0+QnvVTaElxvPBJ87MYq4dmBamCb4mdRd2ZSpTc+5WfDsXbqegLWhm9Tr0DRqIXeat6YO23S47HkkRfA2a9SaAQzhlVPkYR46NuiixOutdAulOMa8/jTEW7dsWCKh6K6HDqzmfB+tZRURWsT91zO++3RlFiDVkMQtoc2NGJB+rAFYozBdqkhpb1Ic5A1fwE3CFfDvMsHcaNFxhfYsFWLUTqQmh+VSyg1710ybqUTOmvC+yaNy+aJFy2XFaHbljeRDMHAr0oO77uJT3N//DXAmFYUJHO/9ZstF53kmf5KZfEotKiGIQJi3rtXyQwifqY6kl9MkJPeq7
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 18:56:38.2248 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 57d1678e-1c63-480d-5f19-08df594ad14b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.160];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166C0.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4329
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

virtiovf_pci_init_device() returns the error of
virtiovf_init_legacy_io() without undoing vfio_pci_core_init_dev(), and
vfio_init_device() does not call .release when .init fails. Today this
only skips mutex_destroy() on the mutexes vfio_pci_core_init_dev()
initialized. vfio_pci_core_init_dev() will also allocate the excluded
range of the MSI-X table, which vfio_pci_core_release_dev() frees, and
that range would leak.

Call vfio_pci_core_release_dev() on that error.

Reviewed-by: Yishai Hadas <yishaih@nvidia.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Manish Honap <mhonap@nvidia.com>
---
 drivers/vfio/pci/virtio/main.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/vfio/pci/virtio/main.c b/drivers/vfio/pci/virtio/main.c
index 123ff5193812..d09d8b2c3577 100644
--- a/drivers/vfio/pci/virtio/main.c
+++ b/drivers/vfio/pci/virtio/main.c
@@ -69,7 +69,11 @@ static int virtiovf_pci_init_device(struct vfio_device *core_vdev)
 	 * The vfio_device_ops.init() callback is set to virtiovf_pci_init_device()
 	 * only when legacy I/O is supported. Now, let's initialize it.
 	 */
-	return virtiovf_init_legacy_io(virtvdev);
+	ret = virtiovf_init_legacy_io(virtvdev);
+	if (ret)
+		vfio_pci_core_release_dev(core_vdev);
+
+	return ret;
 }
 #endif
 
-- 
2.53.0

