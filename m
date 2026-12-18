Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BD1606D8F4
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eR4Pt7/C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D56F10E7A6;
	Fri, 18 Dec 2026 19:22:24 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013060.outbound.protection.outlook.com
 [40.93.196.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 332AC10E7A6
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:22:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=agW/w+cxTL03sBVcThPrnva5U66sfGrVzv5S4T5gRa8ERkMGzOLXxqL8Aun09XH+iJ4ToYg7z6EBTPoF8rtRe5b3Slz8E4bgMO2ynEFT5zlhkRdD3pDlJKVUa0DW+yze5E+8oq8HivDOst3wPjrfTLrkpRHV22fDiJCw7MrP32Sm0GXVYAd7h0jB/OYmzDuLcJJU4FtCZ/EDzHFwt6EMVXtvDVgcgNYSwdEpyqMrvypz4pwPAHTYir8LIEtU+qEy9uk773LZzWBx9+PXR+Zpepp/zppyjWvu8ADH9211F2lVBiUkc5v7Fp8z5qZL/Az9cTJEdaBtTVUTQfKmYRBrgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rm/CFu5vyVqvXavJYxp1PeP3Rf+LA5Y3bZm9fDCNswA=;
 b=YDfLpC1v3QvIqtBWh4s3i0KwIyhBBk1Sbb+1IK2y2BLUkNhEIgIP2M/FrvqaI0K3QDcdAm8hea3B4CBVFjay/jBkvIetUDfABjUxRvmacH4M1Z+98eR84B93TMdmVsZAEEiiVHVDS5BN3x4M1g+SILlGgeLZr+/z0euJ/QNuzAafLM9vtVLqOJCbBW8yEp0JH+PDdqRj+0Pa6Ml7r2TW+NMvRz0qW6sy4B6CHTMgTUy+IL5pfWzdPSzi5Qk5E9OwOxGoK2irtC9bPg6jLTsL7XYP2i/chHPbfNVFVI2svrsDp4liJy63Ql4qorp2cnl/mfcgz0G/VAOGn7ylDEVuXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=163.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rm/CFu5vyVqvXavJYxp1PeP3Rf+LA5Y3bZm9fDCNswA=;
 b=eR4Pt7/C1HHbZvY13JMmlex0Nhew8pHkT7gHlrTZGOKYc5AMN6jEOsil/MZKvqKnjDSKlSutboAKixgUvBs+Xum/pWkSf+BIdA8iAoyoWhAyneGfFDu12wT+BYT69wl2yl8uJ3cTgeJQh7vOjeL2B+rWTPa+xVAHqtne0BAeVUo=
Received: from CH0PR03CA0295.namprd03.prod.outlook.com (2603:10b6:610:e6::30)
 by SJ5PPFC41ACEE7B.namprd12.prod.outlook.com
 (2603:10b6:a0f:fc02::9a0) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Fri, 18 Dec
 2026 19:22:12 +0000
Received: from CH7PEPF0000001C.namprd21.prod.outlook.com
 (2603:10b6:610:e6:cafe::3a) by CH0PR03CA0295.outlook.office365.com
 (2603:10b6:610:e6::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 19:22:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH7PEPF0000001C.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Fri, 18 Dec 2026 19:22:11 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 13:22:10 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 11:22:10 -0800
Received: from [172.19.71.207] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 13:22:09 -0600
Message-ID: <56f02a7b-6bfe-bc97-ec05-599a64e6d754@amd.com>
Date: Fri, 18 Dec 2026 11:22:09 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.11.0
Subject: Re: [PATCH] accel/amdxdna: Fix GEM lookup use-after-free in
 aie2_config_cu()
Content-Language: en-US
To: Ziyue Luo <yyymoon3@163.com>, <mamin506@gmail.com>, <ogabbay@kernel.org>
CC: <kees@kernel.org>, <gustavoars@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <linux-hardening@vger.kernel.org>, <stable@vger.kernel.org>
References: <20261218110517.39666-1-yyymoon3@163.com>
From: Lizhi Hou <lizhi.hou@amd.com>
In-Reply-To: <20261218110517.39666-1-yyymoon3@163.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001C:EE_|SJ5PPFC41ACEE7B:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b6e94ce-053d-4392-6e93-08df5d3c3705
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|18002099003|261102123227099003|10067099003|261026121527099003|261028144727099003|56012099006|261026140227099003|261021123027099003|261022075727099003|261021121427099003|261009223027099003|261022105027099003|6133799003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: 3xBu/cXOtiSMm19HGdX7OZYtNOYyX8bnjg/ZTytsvv2PKFVuq1p1Z+Bx7dF9iNHtKM7aPc/Oxs6Q/LrUGOXzqOt46uP389NsA34SVkhEYqqtuJF8yIJsexrVhR7UUTnwG2qcGwefAxS0ytLlDcc7yj0/7cwD8HWlfCRJHRjCbdWaF6sHjO4IknsCew5s6/emubrHTO21Ry5kaLL1h62G/0eHg1rv+LLR/4aG/+YvwU5nboWzWMgSP4R4mcmGp5UFSEb/G5I4e0DTkgEla+1iVv7A+LiSsa7TGJg7pM1UcJ4c1O/1LCFjCRnjFwcKZ+Fk2BqCbRORL2/pZCvN4ad+YbukmKfLqMZ8wL5bm/2D8AbFZwJUocFQmp4xNSef4jkZtXFoSiR8sSv7Z7GlXNFsAda/Hmx+sZY3EGWQpH12mRXs3J9nTeF0Neq9VePcXo6q0uPiN/e5oen3mWZH5DAc+gZpNT+ky3UaOtFM0+970WYjEzEUNXaUGJ/X74G1AMMUrUiv8P8ClVGCQlBoMl2XVCzc6A3JxzrY1KRN1B2zS6HvNyzlNwYrFTKmz7YVubijtFVIPOIs+LR2C5AjrEK83EHeeFOZZ/rgNNX3xZoYqlWC5CO2UPRL17kKF9NaYgH5bG2TZnLSUQ9zziAX8GWJLUo6bJOtNewzjarjA+5euc39GGQL1QTlJa/lS35OZop8dXV+wseOSUFE2ZLDJpR20A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(261102123227099003)(10067099003)(261026121527099003)(261028144727099003)(56012099006)(261026140227099003)(261021123027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261022105027099003)(6133799003)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: r2ROPlUcpaxsRh9y0bCkau1WndzRqhTlQjjFQLt5O3pPXY+WC/LBcNaXqqdn/mwE5DqFj5mcG9qJxYznx/WKVbeCGyxclVReAeDN6ejPoC4U0jgzpWqn1nYpOcAIrcUJkOka1HjHQ1AveB4sg1t1ivjtCAGom/XvzeEyxU4hhZskpRNYHMTN4lrFg3i627C/D4YKBAH8waX898kSE6BdHBVKs7+JkKCHKEUWNP1LTl6TQJiZlwpndX0sPAclVdbvHk7BpVILIPxNX/vWXRz4tvf88bcYpp2wdYzPmnsR8NMVgU+ABjbEUz7VQJAstajI+FfYz31tKEGEu4kH/VImwq8VLbZWw4jDTcg/r56tmd/948fCoqH5tD3pB2XHBxMJgu/zYiJaMeZz+2XU78xfLh05NN6PQFWvxH1uw1iq9TN9suBUYqW8tWzXoPd6JTvW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 19:22:11.0862 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b6e94ce-053d-4392-6e93-08df5d3c3705
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFC41ACEE7B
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
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/18/26 03:05, Ziyue Luo wrote:
> aie2_hwctx_cu_config() saves the raw userspace CU configuration
> (containing GEM handles cu->cu_bo) in hwctx->cus. Later, aie2_config_cu()
> resolves each handle via drm_gem_object_lookup(hwctx->client->filp,
> cu->cu_bo).
>
> While the initial call from aie2_hwctx_cu_config() runs synchronously
> inside DRM_IOCTL_AMDXDNA_CONFIG_HWCTX, aie2_config_cu() is also invoked
> asynchronously via aie2_hwctx_restart() from the DRM scheduler timeout
> worker (aie2_sched_job_timedout()) and from device resume
> (aie2_hw_resume() -> aie2_hwctx_resume()), both while holding
> xdna->dev_lock.
>
> When userspace closes the DRM file concurrently, drm_file_free() calls
> drm_gem_release() before dev->driver->postclose (amdxdna_drm_close()).
> drm_gem_release() walks file->object_idr, drops GEM references, and
> calls idr_destroy(&file->object_idr) without holding file->table_lock,
> and amdxdna_drm_close() then blocks waiting for xdna->dev_lock. As a
> result, aie2_config_cu() can call drm_gem_object_lookup() on a
> client->filp whose object_idr is concurrently being destroyed or has
> already been destroyed, causing a use-after-free.
>
> Validate the CU configuration and resolve each CU BO's device address
> synchronously in aie2_hwctx_cu_config() using amdxdna_gem_get_obj(),
> store only the resolved device addresses and CU functions in an internal
> struct amdxdna_hwctx_cus, and use them directly in aie2_config_cu()
> without accessing client->filp.
>
> Fixes: aac243092b70 ("accel/amdxdna: Add command execution")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziyue Luo <yyymoon3@163.com>
> ---
> Note: This issue was identified during an AI-assisted static code audit.
> The full call chains and preconditions (including drm_file_free() calling
> drm_gem_release() without file->table_lock before postclose,
> amdxdna_drm_close() blocking on xdna->dev_lock held by
> aie2_sched_job_timedout() and aie2_hw_resume(), and AMDXDNA_BO_DEV
> backing heaps remaining held by client->dev_heap_xa until after
> amdxdna_hwctx_remove_all()) were manually traced and verified against
> drm-misc-fixes and drm-misc-next. Compile-tested on x86_64 with W=1 and
> checked with Sparse (C=2); no hardware runtime testing was performed.
>
>   drivers/accel/amdxdna/aie2_ctx.c     | 42 ++++++++++++++++++++++++----
>   drivers/accel/amdxdna/aie2_message.c | 29 ++++---------------
>   drivers/accel/amdxdna/amdxdna_ctx.h  | 12 +++++++-
>   3 files changed, 52 insertions(+), 31 deletions(-)
>
> diff --git a/drivers/accel/amdxdna/aie2_ctx.c b/drivers/accel/amdxdna/aie2_ctx.c
> index 9c6b7353c..b474c156c 100644
> --- a/drivers/accel/amdxdna/aie2_ctx.c
> +++ b/drivers/accel/amdxdna/aie2_ctx.c
> @@ -931,7 +931,8 @@ static int aie2_hwctx_cu_config(struct amdxdna_hwctx *hwctx, void *buf, u32 size
>   {
>   	struct amdxdna_hwctx_param_config_cu *config = buf;
>   	struct amdxdna_dev *xdna = hwctx->client->xdna;
> -	u32 total_size;
> +	struct amdxdna_hwctx_cus *cus;
> +	u32 total_size, i;
>   	int ret;
>   
>   	XDNA_DBG(xdna, "Config %d CU to %s", config->num_cus, hwctx->name);
> @@ -954,13 +955,41 @@ static int aie2_hwctx_cu_config(struct amdxdna_hwctx *hwctx, void *buf, u32 size
>   		return -EINVAL;
>   	}
>   
> -	hwctx->cus = kmemdup(config, total_size, GFP_KERNEL);
> -	if (!hwctx->cus)
> +	if (config->num_cus > MAX_NUM_CUS) {
> +		XDNA_DBG(xdna, "Exceed maximum CU %d", MAX_NUM_CUS);
> +		return -EINVAL;
> +	}

The MAX_NUM_CUS check should go above the struct_size() computation.

And the same check in aie2_config_cu() can be removed?

Thanks,

Lizhi

> +
> +	cus = kzalloc_flex(*cus, cfgs, config->num_cus);
> +	if (!cus)
>   		return -ENOMEM;
>   
> +	cus->num_cus = config->num_cus;
> +	for (i = 0; i < config->num_cus; i++) {
> +		struct amdxdna_cu_config *cu = &config->cu_configs[i];
> +		struct amdxdna_gem_obj *abo;
> +
> +		if (XDNA_MBZ_DBG(xdna, cu->pad, sizeof(cu->pad))) {
> +			ret = -EINVAL;
> +			goto free_cus;
> +		}
> +
> +		abo = amdxdna_gem_get_obj(hwctx->client, cu->cu_bo, AMDXDNA_BO_DEV);
> +		if (!abo) {
> +			XDNA_DBG(xdna, "Invalid CU BO handle %d", cu->cu_bo);
> +			ret = -EINVAL;
> +			goto free_cus;
> +		}
> +
> +		cus->cfgs[i].dev_addr = amdxdna_gem_dev_addr(abo);
> +		cus->cfgs[i].func = cu->cu_func;
> +		amdxdna_gem_put_obj(abo);
> +	}
> +
> +	hwctx->cus = cus;
>   	ret = amdxdna_pm_resume_get(xdna);
>   	if (ret)
> -		goto free_cus;
> +		goto clear_cus;
>   
>   	ret = aie2_config_cu(hwctx, aie2_config_cu_resp_handler);
>   	if (ret) {
> @@ -974,9 +1003,10 @@ static int aie2_hwctx_cu_config(struct amdxdna_hwctx *hwctx, void *buf, u32 size
>   
>   pm_suspend_put:
>   	amdxdna_pm_suspend_put(xdna);
> -free_cus:
> -	kfree(hwctx->cus);
> +clear_cus:
>   	hwctx->cus = NULL;
> +free_cus:
> +	kfree(cus);
>   	return ret;
>   }
>   
> diff --git a/drivers/accel/amdxdna/aie2_message.c b/drivers/accel/amdxdna/aie2_message.c
> index 56b919b35..a0d637538 100644
> --- a/drivers/accel/amdxdna/aie2_message.c
> +++ b/drivers/accel/amdxdna/aie2_message.c
> @@ -498,9 +498,7 @@ int aie2_config_cu(struct amdxdna_hwctx *hwctx,
>   	u32 shift = xdna->dev_info->dev_mem_buf_shift;
>   	struct config_cu_req req = { 0 };
>   	struct xdna_mailbox_msg msg;
> -	struct drm_gem_object *gobj;
> -	struct amdxdna_gem_obj *abo;
> -	int i;
> +	u32 i;
>   
>   	if (!chann)
>   		return -ENODEV;
> @@ -514,30 +512,13 @@ int aie2_config_cu(struct amdxdna_hwctx *hwctx,
>   	}
>   
>   	for (i = 0; i < hwctx->cus->num_cus; i++) {
> -		struct amdxdna_cu_config *cu = &hwctx->cus->cu_configs[i];
> -
> -		if (XDNA_MBZ_DBG(xdna, cu->pad, sizeof(cu->pad)))
> -			return -EINVAL;
> -
> -		gobj = drm_gem_object_lookup(hwctx->client->filp, cu->cu_bo);
> -		if (!gobj) {
> -			XDNA_ERR(xdna, "Lookup GEM object failed");
> -			return -EINVAL;
> -		}
> -		abo = to_xdna_obj(gobj);
> -
> -		if (abo->type != AMDXDNA_BO_DEV) {
> -			drm_gem_object_put(gobj);
> -			XDNA_ERR(xdna, "Invalid BO type");
> -			return -EINVAL;
> -		}
> +		struct amdxdna_cu_cfg *cu = &hwctx->cus->cfgs[i];
>   
>   		req.cfgs[i] = FIELD_PREP(AIE2_MSG_CFG_CU_PDI_ADDR,
> -					 amdxdna_gem_dev_addr(abo) >> shift);
> -		req.cfgs[i] |= FIELD_PREP(AIE2_MSG_CFG_CU_FUNC, cu->cu_func);
> +					 cu->dev_addr >> shift);
> +		req.cfgs[i] |= FIELD_PREP(AIE2_MSG_CFG_CU_FUNC, cu->func);
>   		XDNA_DBG(xdna, "CU %d full addr 0x%llx, cfg 0x%x", i,
> -			 amdxdna_gem_dev_addr(abo), req.cfgs[i]);
> -		drm_gem_object_put(gobj);
> +			 cu->dev_addr, req.cfgs[i]);
>   	}
>   	req.num_cus = hwctx->cus->num_cus;
>   
> diff --git a/drivers/accel/amdxdna/amdxdna_ctx.h b/drivers/accel/amdxdna/amdxdna_ctx.h
> index 6e78bab8a..0ae1d9693 100644
> --- a/drivers/accel/amdxdna/amdxdna_ctx.h
> +++ b/drivers/accel/amdxdna/amdxdna_ctx.h
> @@ -92,6 +92,16 @@ struct amdxdna_cmd {
>   
>   #define INVALID_CU_IDX		(~0U)
>   
> +struct amdxdna_cu_cfg {
> +	u64				dev_addr;
> +	u8				func;
> +};
> +
> +struct amdxdna_hwctx_cus {
> +	u32				num_cus;
> +	struct amdxdna_cu_cfg		cfgs[] __counted_by(num_cus);
> +};
> +
>   struct amdxdna_hwctx {
>   	struct amdxdna_client		*client;
>   	struct amdxdna_hwctx_priv	*priv;
> @@ -112,7 +122,7 @@ struct amdxdna_hwctx {
>   	u32				last_attached_heap;
>   
>   	struct amdxdna_qos_info		     qos;
> -	struct amdxdna_hwctx_param_config_cu *cus;
> +	struct amdxdna_hwctx_cus	*cus;
>   	u32				syncobj_hdl;
>   
>   	atomic64_t			job_submit_cnt;
