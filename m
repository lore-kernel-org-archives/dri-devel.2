Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9E6606A334
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QdDcDEjB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3C0410E908;
	Mon, 21 Dec 2026 19:56:49 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013055.outbound.protection.outlook.com
 [40.93.201.55])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8718410E908
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 19:56:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FyFxTAwqSbq3rCe7bOdqazkKJqpz0pXgbqFssTP+AwYqDJ1c9Ynj/9HRG5VsulWizP31HoHemoBrslr3Gzt3VMKksNqD7zOWOn225LLdc7V1OrDyhm5Kq+9IrpgZ3JRjmT8ARLZhIvVNXLrFvZOGg9xBt2mXagwf8jGBhy1mK1sxp5SbsZgCb+C++1espozYC0lSfLen/PfeZtN/0hX3MFaFhczpbIZef5qcEMEOs91YrZSdgzv7tbX5FbHEkmyYQ8QEflUCnmh64fUyHfjQagVJGZvoLwul0nLZcqGVYJ2e1EXLXqOaKcYZxtT72AI8yC1yTwaAaO8B4hB95pQWYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C/d8kNVKjSuLykI1+DDOGK6mX3I5OBKxsFT72dHw/eA=;
 b=ix9Aw0pR66eMk6VeXnezClgawlKT+YyeEQJ/3NO3GYwL7BfGE6rw21G2V0BP31M0k7x0dq3I6unmqRRV25aVvEZd0FqylmLbefKCdhxA3Wj8CamIooFmzgqrVal/Li3F9GGiZ1iTvgTW60kNkNiOv5rE3K6D/oTq6SAuomUEwjoVVjTcT21L676z9jvj5DYQ4vnKUsiXmJ74TFRQ4uHSyEd4meLA6WmAdGn+KAUgT/j3FwcshHGs7B24z2iPcBgvOcce/TmFbLblMWXRFG6KjGehW2SUxU/52Oui+/1o+l/5yBQnOjp8TK/qj+zM6p5VRsoi2gmBYPpTy8tR9mEAdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=163.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C/d8kNVKjSuLykI1+DDOGK6mX3I5OBKxsFT72dHw/eA=;
 b=QdDcDEjBZTa/iQCCGW1uY5jfdUaj17YuiZwbBNUAtXw2GmKiPkhLSmD/Mq7qHSYjF06gYk0c0Al3aTmzHY47ETddsCAlYcYb9OOdDwtwDCRFOAvWnmmZnKi6uoM8SitD+FEV9FKqcnvH9l7oV/aT+j2fkpzNPc4Vkv0qqGA0JZQ=
Received: from MW4PR04CA0334.namprd04.prod.outlook.com (2603:10b6:303:8a::9)
 by MW4PR12MB6756.namprd12.prod.outlook.com (2603:10b6:303:1e9::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 21 Dec
 2026 19:56:34 +0000
Received: from CO1PEPF00018864.namprd03.prod.outlook.com
 (2603:10b6:303:8a:cafe::8e) by MW4PR04CA0334.outlook.office365.com
 (2603:10b6:303:8a::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 19:56:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CO1PEPF00018864.mail.protection.outlook.com (10.167.249.152) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 19:56:34 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 13:56:33 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 11:56:33 -0800
Received: from [172.19.71.207] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 21 Dec 2026 13:56:32 -0600
Message-ID: <b43c180d-5512-b26e-63f6-d8a82c4b0472@amd.com>
Date: Mon, 21 Dec 2026 11:56:27 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.11.0
Subject: Re: [PATCH v2] accel/amdxdna: Fix GEM lookup use-after-free in
 aie2_config_cu()
Content-Language: en-US
To: Ziyue Luo <yyymoon3@163.com>, <mamin506@gmail.com>, <ogabbay@kernel.org>, 
 <kees@kernel.org>
CC: <gustavoars@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <linux-hardening@vger.kernel.org>,
 <stable@vger.kernel.org>
References: <20261219041644.2148-1-yyymoon3@163.com>
From: Lizhi Hou <lizhi.hou@amd.com>
In-Reply-To: <20261219041644.2148-1-yyymoon3@163.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018864:EE_|MW4PR12MB6756:EE_
X-MS-Office365-Filtering-Correlation-Id: 36fffbc4-b132-4bf1-b402-08df5f9c83ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|261026140227099003|261021121427099003|261022075727099003|261009223027099003|261022105027099003|261102123227099003|261021123027099003|261026121527099003|261028144727099003|6133799003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: 8MNOrEPVDQA5m5jVxGZP+7YZrlPA2N5f7rsWXuPCopm63LauYSx0NodPwQrs15N2GEQYMIx/qLiZZe+tb1KoKF3PDcsHwhGIpIFjR+0VcMhkx11rbRNr1lXv9ty0aav6X+sgfy4kR483Urq3LH/f5MwatsMcjTD/TIkQppYZQcHuOR/wvkp3mYB0NV/LZdpUwCg5RKxmNSScZptnAgVFASmwDLRpvSgcH9JoJqJgDeW5c2tElK+7zj5+J7rrKEWogiAShTSFcNgqJT/7Ed60E5/Yj+DVHjRGVriXC63zUYrjASKzxg+iGyebDXiTzeVilro2Br63EOn5eUd/ySOTYIoyz/wTefzRskvcBprrI2Qw3e0+rzHKvV3TWx59tT1fyaCqDuZDboL+FHMlF4EGzzLm9IB2RsAFjOgywBy+XEARuIxUf89FCivnwrr6POIKflr3ezbgbrSAA+vEkozTaB2DXTxY9molySYcEfRFg/0YfZErj88mpvcGvTlMnLghV/fWIuDVk1EWXkdcH9Ssde+RgTZoclYxetLWBKJkh+7GKrgzQI2H2jYpbrVWWpvubm4PADbPAemhljzw1MjgRywo9YKabcoa54N9dB2aicfc36sNvYvkt019a2R2Hl2I2cT8GcQNPFFw0vvIV7JQsoKY7mhjcVp16cKc0PPKRS/1JxgCa2GG/R0heZ1xYgN2Pn7NHn3R6IBRu8p/N9gBXg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261026140227099003)(261021121427099003)(261022075727099003)(261009223027099003)(261022105027099003)(261102123227099003)(261021123027099003)(261026121527099003)(261028144727099003)(6133799003)(56012099006)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VxsSWWs3hDtje10tHwhPX66sfFZ6MatYxkztOI8nrMi2rrtH0LOrLHF5fC4OuoQrruL526M4KU5L+QaIrUh+nSHlo1Y7fqtr5BVEfFlsr6hLeK0/ldzwoZwYl5Jd5sAy8eAwJXkOVtfLX4GcPSDkCAtxWTdAs3s2gPvkPkVkM9VmgJ49BNbgM8fZA/vPTO1dtfmG4e0Z0JYbgftttJ20NtoloOdbFjA8i6jLgWESQ74uPxI6qwSia/FOPJd2EgdE1OPOaX2h/1bqm4z7V+GSAZLlcIncFyB5aag8GIAkxvNImlPEM+RNMne6pOIQvTpJDbaPg1UExIqLsJ+dYvrXjhq0JZ7Tqqo98BaFloQIC0w2eBIqSoh90keeM+LDAMb1dVtAZ7+aNpLhlQ9rRzGfCVmPoJbyj1Md909Yq1QYSrNxS2W36Mx1A1/YMFwQyiPt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 19:56:34.1263 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 36fffbc4-b132-4bf1-b402-08df5f9c83ea
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CO1PEPF00018864.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6756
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/18/26 20:16, Ziyue Luo wrote:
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
> v2:
> - Move the MAX_NUM_CUS check before struct_size() in aie2_hwctx_cu_config()
>    and remove the now-redundant MAX_NUM_CUS check in aie2_config_cu().
>    (Lizhi Hou)
>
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
>   drivers/accel/amdxdna/aie2_message.c | 34 ++++------------------
>   drivers/accel/amdxdna/amdxdna_ctx.h  | 12 +++++++-
>   3 files changed, 52 insertions(+), 36 deletions(-)
>
> diff --git a/drivers/accel/amdxdna/aie2_ctx.c b/drivers/accel/amdxdna/aie2_ctx.c
> index 9c6b7353c..84bf9bff9 100644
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
> @@ -948,19 +949,47 @@ static int aie2_hwctx_cu_config(struct amdxdna_hwctx *hwctx, void *buf, u32 size
>   		return -EINVAL;
>   	}
>   
> +	if (config->num_cus > MAX_NUM_CUS) {
> +		XDNA_DBG(xdna, "Exceed maximum CU %d", MAX_NUM_CUS);
> +		return -EINVAL;
> +	}
> +
>   	total_size = struct_size(config, cu_configs, config->num_cus);
>   	if (total_size > size) {
>   		XDNA_ERR(xdna, "CU config larger than size");
>   		return -EINVAL;
>   	}
>   
> -	hwctx->cus = kmemdup(config, total_size, GFP_KERNEL);
> -	if (!hwctx->cus)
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
> index 56b919b35..5dc2140d6 100644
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
> @@ -508,36 +506,14 @@ int aie2_config_cu(struct amdxdna_hwctx *hwctx,
>   	if (!hwctx->cus)
>   		return 0;
>   
> -	if (hwctx->cus->num_cus > MAX_NUM_CUS) {
> -		XDNA_DBG(xdna, "Exceed maximum CU %d", MAX_NUM_CUS);
> -		return -EINVAL;
> -	}
> -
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
Reviewed-by: Lizhi Hou <lizhi.hou@amd.com>
>   	u32				syncobj_hdl;
>   
>   	atomic64_t			job_submit_cnt;
