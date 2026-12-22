Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B06606A337
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NhsmaVi8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8AE4710FBB6;
	Tue, 22 Dec 2026 17:22:43 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012005.outbound.protection.outlook.com
 [40.107.200.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9CB310E5BD
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 17:22:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l9H0K8dPOPExHCtoI+Hy4zVnNyl08xHzjkcjvoH7bcsOTk4dUxB49jBbMNiDjlXBovf69Oe5WMMa+fxkgH9xx5Ea4njPQPwXpDBqV7kAt6pL0xVivjT/tYHFcs6V22CXZSlL5bZ8zK1R2I8WNE5AkV2E6LQm1nKn7+qd+ENEpz6W3d9gJjLjGBsKacOhPBBaAE2L5tYypelJZmt76cxUVrTQe145SUlFpgdT0hd734OqSdEHSW3b1FRZod5Dq9zzL7QeTJU3Yt/TT2KJbIFOvLrI/+nkwEL+NqgAW9cE7Kg48+gvPaF+crnIWWZbika0ZfHfj5KI2sqzUwKsp2Y9cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z+CfEuukBbZQGtzjzUPr+x0vps/9eBeZ/gv7XZzGUFM=;
 b=rAyobMHTjC/ruSChNLH3vUKVyhpZdR4BVUGgyzao+OXO3jMOaOHp8w4ww6Aw5wajaFPtcweqgzySpvDqPv7RefijEeGZt7LxqKKi1AuCO5kZGbAaBo4slylo87ycfdd30pE6U/blsD9XkmyMfLtj5OwlVfg0WT+kP7CZRBf5AVqSJylWZrIwuYHZy+ZeAdvkDup5zsM486pJ4P8p158OgMaWyFq8KwMOhvASKWgPYsiJz5XEEhaB9aAWlXU0a99CT3CUrvAEPWkPphTrRoqx0vSqx6Ny3ffDGYkuDxwWXPzF21+wZMB/WOAQlIK5wkJgfCEMTD545HhTtMC+RY4yXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z+CfEuukBbZQGtzjzUPr+x0vps/9eBeZ/gv7XZzGUFM=;
 b=NhsmaVi8eQ1fvvkOn+M8hIEXJTf4LiEYEZJiyFdObgKPtOVxXfY/fBp/BInhsggoe0WR8JBAut6N94qfYGkaqIaHicbHms83k66paVLkTE3OgRjwl/VSpfbAO6xqaN85yDiXyWHWBI26E+lOT9m77kc89ltee2r2U7BLGP1OUII=
Received: from CYXPR02CA0056.namprd02.prod.outlook.com (2603:10b6:930:cd::17)
 by LV3PR12MB9259.namprd12.prod.outlook.com (2603:10b6:408:1b0::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 17:22:30 +0000
Received: from CY5PEPF00000E82.namprd05.prod.outlook.com
 (2603:10b6:930:cd:cafe::3d) by CYXPR02CA0056.outlook.office365.com
 (2603:10b6:930:cd::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 17:22:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY5PEPF00000E82.mail.protection.outlook.com (10.167.247.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 17:22:29 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 11:22:29 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 09:22:29 -0800
Received: from [172.19.71.207] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 11:22:28 -0600
Message-ID: <07c433cb-34a3-36c4-a65b-d57dc63813db@amd.com>
Date: Tue, 22 Dec 2026 09:22:28 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.11.0
Subject: Re: [PATCH] accel/amdxdna: validate element_size in
 amdxdna_drm_get_bo_usage()
Content-Language: en-US
To: Li Sheng <wirsbf@gmail.com>, Min Ma <mamin506@gmail.com>
CC: Oded Gabbay <ogabbay@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
References: <20261212065048.366739-1-wirsbf@gmail.com>
From: Lizhi Hou <lizhi.hou@amd.com>
In-Reply-To: <20261212065048.366739-1-wirsbf@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E82:EE_|LV3PR12MB9259:EE_
X-MS-Office365-Filtering-Correlation-Id: 135aee08-74ca-4e73-48a8-08df60502841
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|82310400026|376014|36860700016|261102123227099003|261009223027099003|10067099003|5023799004|11063799006|56012099006|261026121527099003|261021121427099003|261021123027099003|261028144727099003|261026140227099003|261022105027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: AbFaU1XZJ1pDBCSxCTlXs8RrGTUSoR6QcFAyD5jueAvFuc7zRYLexn3umDHApXPiNDDF82YoIRTemetokQlPYUeVGpSHMWA7pBt2jJw1TaM741HF/MEXQcq3xPvH/EF587JMgpomNtxwGqp3Q1o66YL8OScsAHfyqjg6BWlSyooPfQNDMraCWQfZtZ7RiaRP1hO6tsO3JmbHmVEx+Kc8NwzzxOxlbAxxcfUFLe1z1cD75abulJ4glHBi78aiF+D1KEnPZ7iNpIRNQ5WfRfVqgm/H8/o6dhy38XVQbs0gQ9GWjNHXuwbT82ryQUotQJ8pqCKYic+NYQqlj4aILjxGLikom7p5A6Z+Z3RWmmj66qaKQcuUIOcD2/Mg4TzicY+36CRNf0LAGABcisVXJS6IBrn0j7S+U3HCXG1NFwGXnL8lgCuJcdVRFKUOgojLEOYj5vlJtUu1VlYeUAisQ7WeSZWCIFSPbJ5/HVxzvNiIvEb8WytQ/NPCIm8I5eVqyoPqR6+xL2x7rzUe3MXE6LaYczqnzI7iZXNTO7BB4h2G7oCP7VkLVlKDtgi2QPcczMqgAMgkH5BOmxpKVeUQ78542TWNtGoCKHtPJOFOFeKpaVUTbU1atwz6pban7KVz5hZrZWs0CH/AiLWmFljg7XMJd2epZfwh1zKfyujtxsyPXBysxmFsMCoRkEqklZF1sTTiEzfOPhBrcn5T4emamYOXow==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(82310400026)(376014)(36860700016)(261102123227099003)(261009223027099003)(10067099003)(5023799004)(11063799006)(56012099006)(261026121527099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022105027099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: a1btdteh3ld1GpbiudDbZuRx8aWb3/YsvPPS0JzfD5khef6Jd0qbxf5dJBzyt0h2geemeOe6I3PAwF/EMcG5Zt+OJ03zOTmwDQIA696pk8lePZUsb5whkC/Ms0PRnAJzRaT8z/ZJcMWo2AcZeHXMRb4CNvwf5j3DFascAOE1b09B/+/1fnoPAP4/1fWwEjUUDFkD889Bsqwz5OziniAuy7cV4va6Pw9PErBlcB+TMTQ1TSmMO+VmPFPL5yoVzH8n0/wM6Ji0gmc3uDDOB5muQ/Ujs/hI13GcqJe8cu6bCk0Z1lRYeOLJpOyexoNajcH+5XQCQzkk/c4Ng5nH/doLCwy6QyHbFJwqKp8vOeG6k1+4H7/TygB98tq48BG0JQnahvN/7My35PpSZjYIth+hkfDpzSyCGO5sCjkbgT0Iv/dW5CbMFKRwzLlwMaK9wDGN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 17:22:29.8038 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 135aee08-74ca-4e73-48a8-08df60502841
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E82.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9259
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/11/26 22:50, Li Sheng wrote:
> amdxdna_drm_get_bo_usage() copies min(args->element_size, sizeof(tmp))
> bytes from userspace into an uninitialized stack variable tmp and then
> reads tmp.pid. Because amdxdna_drm_get_array_ioctl() only rejects
> args->element_size == 0, passing an element_size smaller than
> sizeof(tmp.pid) (1 to 7 bytes) leaves the remaining bytes of tmp.pid
> uninitialized, causing an uninitialized stack read (and allowing
> if (!tmp.pid) to leak whether those bytes are non-zero).

This does not seem to fix a real issue.

with element_size < 8 the caller gets either -EINVAL or a zero-filled 
result for a nonsense pid. Nothing is copied back that didn't come from 
userspace, nothing crashes, and there's no state corruption.

So Fixes and Cc tags might not be required here.

Lizhi

>
> Zero-initialize tmp and reject args->element_size < sizeof(tmp.pid) with
> -EINVAL.
>
> Fixes: 1f513a3ec3a9 ("accel/amdxdna: Add per-process BO memory usage query support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
> Compile-tested only with W=1 (CONFIG_DRM_ACCEL_AMDXDNA=m).
>
>   drivers/accel/amdxdna/amdxdna_gem.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/accel/amdxdna/amdxdna_gem.c b/drivers/accel/amdxdna/amdxdna_gem.c
> index f14484bc3..954c8a8b7 100644
> --- a/drivers/accel/amdxdna/amdxdna_gem.c
> +++ b/drivers/accel/amdxdna/amdxdna_gem.c
> @@ -1531,11 +1531,11 @@ int amdxdna_drm_get_bo_usage(struct drm_device *dev, struct amdxdna_drm_get_arra
>   	char __user *buf = u64_to_user_ptr(args->buffer);
>   	struct amdxdna_dev *xdna = to_xdna_dev(dev);
>   	struct amdxdna_client *tmp_client;
> -	struct amdxdna_drm_bo_usage tmp;
> +	struct amdxdna_drm_bo_usage tmp = {};
>   
>   	drm_WARN_ON(dev, !mutex_is_locked(&xdna->dev_lock));
>   
> -	if (args->num_element != 1)
> +	if (args->num_element != 1 || args->element_size < sizeof(tmp.pid))
>   		return -EINVAL;
>   
>   	if (copy_from_user(&tmp, buf, min_sz))
