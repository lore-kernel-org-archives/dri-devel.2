Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3094E606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jSBMQb5F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C63D10FB7A;
	Tue, 22 Dec 2026 16:49:20 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010004.outbound.protection.outlook.com [52.101.46.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC24E10FB7A
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:49:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pFNXZ3RXHj+AxZiBUfUcq7OqTPQ5tIklFPnIognn5o0LHNSPlyjCrPu2bhXhgaHdMcg2N3Q9wLuHJB4S8Qvd3nawdUujlzl9yQVuw138GXhHxMmOIY1BPxE8TgQF/pycKyFkDLNJexCJQcM4nE1KnI+/ti44JHLga9KG35nvmgGMpGFufYqgCggo52hMUJrxYmiOSoNvRUkoc05TAHZgzVOJFYbcoe7LW1zexfbjzKOpA6hmFob+T2KOUdJ2sWPF/FqQcCMuOXp9JkUXky2r80bJAsza/bZaHJZspWmLC8CIFRlvsmX7vBRUxxt/VAg90+DrDmuZYPr6fdq7kEZ5XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4QZZWcaouIs6BKcdbsA4fw1jUgyE8UsLdqHiUkif5uI=;
 b=dbDUbpeslNGBJM2MHL0/MX7u5sYeuT+GWnLUCNToH30lqwH+pMzuvR6umdgRDzksrXf0Dg6G4zpLsdrXzo0bIPUpfwyKZoW8auhpkSA+XsPkx36Lw9b0rE2Bmn4prf6AtpSjy+T6oCOSbxJMzIP0xB0YkUF+lx5H8B8k1W0Fu54nrwmyuSbs4rnaTrasRhkFWLXyvSmyG5rBgMGsx00MAvY7hSImpPdnNYFFq9mI9zTt4k+8n1gzLN2v4P0lX0IIcEbNep/0v3G3u+08Y7hFT5b0/HIrqkJxboU/GGzYNOf7dc072Lslk0TbTmmWvS8OiVMTi+lGGjjtF3qcvnsFgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=163.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4QZZWcaouIs6BKcdbsA4fw1jUgyE8UsLdqHiUkif5uI=;
 b=jSBMQb5FZYBMyMCkwDsrHnel1DQBDIiIhmBHLQ/4z61PjgexhLlk19FYx0ZS6KzNyECbeZXNoH36r9RFCwJtthHCKqgk3ZnCYQL6aEpPN+XjXH+gwBz+9YT8rALipJOeuBpoKH60u5HJZEBb8SmAMGd5H7dtr1STV5n3B1g5AVc=
Received: from CY5P221CA0201.NAMP221.PROD.OUTLOOK.COM (2603:10b6:930:a::39) by
 LV9PR12MB9830.namprd12.prod.outlook.com (2603:10b6:408:2ec::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 16:49:09 +0000
Received: from CY8PEPF0000004F.namprd05.prod.outlook.com
 (2603:10b6:930:a:cafe::9) by CY5P221CA0201.outlook.office365.com
 (2603:10b6:930:a::39) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 16:49:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY8PEPF0000004F.mail.protection.outlook.com (10.167.247.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 16:49:08 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 10:49:08 -0600
Received: from [172.19.71.207] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 10:49:07 -0600
Message-ID: <e8d7acdc-4964-d17a-7fa5-ba1258f44311@amd.com>
Date: Tue, 22 Dec 2026 08:49:02 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.11.0
Subject: Re: [PATCH v2] accel/amdxdna: Fix GEM lookup use-after-free in
 aie2_config_cu()
Content-Language: en-US
From: Lizhi Hou <lizhi.hou@amd.com>
To: Ziyue Luo <yyymoon3@163.com>, <mamin506@gmail.com>, <ogabbay@kernel.org>, 
 <kees@kernel.org>
CC: <gustavoars@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <linux-hardening@vger.kernel.org>,
 <stable@vger.kernel.org>
References: <20261219041644.2148-1-yyymoon3@163.com>
 <b43c180d-5512-b26e-63f6-d8a82c4b0472@amd.com>
In-Reply-To: <b43c180d-5512-b26e-63f6-d8a82c4b0472@amd.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000004F:EE_|LV9PR12MB9830:EE_
X-MS-Office365-Filtering-Correlation-Id: 3eb8698f-cdfb-4b90-e909-08df604b7f78
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|56012099006|11063799006|4143699003|5023799004|6133799003|18002099003|22082099003|261028144727099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003|261102123227099003|261021123027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: sBF/P/+INWo7lLjgJMVIHu9TQPq68rxYUKsDcwqn+J9AqNxeW0FyoonlQywWevi3+u/VjAyKUHi126YI16/6Wm6Vic7ei8fuZpPG0yixdKPuMhQent2aCm0NPLmBYG2tZfA7Mxovw1UdiGIMkljvHWxnTg9RpjWzuPIkUwNBeUomfTpi9r4bjmt67x346qrnxo7zh3TPv4QOUZbixdjkMs6b4zOgMlUUPDq3GXlEe9nZy93D4Lru68f7W4hd1McRo+Xxvkz/gIQ/wvzhhOPcYARXFjYWvRF9yP0a3JQfb6HSFojkGPdPp68WScOFfHrhR0KTTyeN+f4FIv5Zh7iYybmmM7fkMtAV4aF2dqfprKCPbNGHnY/ClEKC2O1szRE0NzGwQMw3H0vfZtQYsGhOg8noGpgsaFq4Y7mExpmGOGgX4+1u8pTxa+jcSHkh9VW4dOcHNKQXie8Xqr2DvMy6+Lo/8ubZIWtZsg8U1bDyIs8ObGvMHXOQCrwttbi5LBCBZxdTSNtYw6rQbGHfB1mUIRFnbjuViSyMRWWKc/D8kipSsPOSUJS5+IJsC585EKeh2Pt2GUF+WIYuiZeZUjODR8eI177MzIFeTfPHyKWl/jnsjh969B275EAqDpgtQYIB3o0I8gmfetVJBQgdydL4ppmwqv2/v3O21xuoeCol7HdoJwR7aT+o5VPvbR27UFrIodqVGi9SxwGZIkFE3qEDIQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(5023799004)(6133799003)(18002099003)(22082099003)(261028144727099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: y9VZyyusrSMIjgzk/0w4NG8t9cKxJKRDj6IKAoWBkQknZ/P5rcdQCRhdFYLBgp21GNVhwng5gO8dCjCZynIHXW9hxMTiPVxK/xhXw0dzZ1o8B3pR2GLhDbzpKCrRsv5ohTVnnEMDD3bjK2sSa9d/PTr9Zy9RYiJA9FBCvLpyGyJ7tS5EFNybm3BL3OatDAevpnmJ4cwvzRahKAhOtzOEYwtkhQJyVkJwNAAdSXXiwXrPS92FkQ01r4+XiS6c9BGjvg6+mhxtFXjck8VXlpy2hoOO4KI7KazrEXIqmo2lpvhSis3MfNpjdEoz4H2tLLk8+JjLNb8anq0qsfqwU2ANLEqM3t+xYG+Gxq/tlHDX9gKySnKO6EXgSEluwfZs17fRsEDrbCmk9cDwwO8mqTULFxX0qUH3cbK6Y4aggrJ/cLRsRhBPqNtE6e/7wC8o3wdz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:49:08.6429 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3eb8698f-cdfb-4b90-e909-08df604b7f78
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000004F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9830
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to drm-misc-fixes

On 12/21/26 11:56, Lizhi Hou wrote:
>
> On 12/18/26 20:16, Ziyue Luo wrote:
>> aie2_hwctx_cu_config() saves the raw userspace CU configuration
>> (containing GEM handles cu->cu_bo) in hwctx->cus. Later, 
>> aie2_config_cu()
>> resolves each handle via drm_gem_object_lookup(hwctx->client->filp,
>> cu->cu_bo).
>>
>> While the initial call from aie2_hwctx_cu_config() runs synchronously
>> inside DRM_IOCTL_AMDXDNA_CONFIG_HWCTX, aie2_config_cu() is also invoked
>> asynchronously via aie2_hwctx_restart() from the DRM scheduler timeout
>> worker (aie2_sched_job_timedout()) and from device resume
>> (aie2_hw_resume() -> aie2_hwctx_resume()), both while holding
>> xdna->dev_lock.
>>
>> When userspace closes the DRM file concurrently, drm_file_free() calls
>> drm_gem_release() before dev->driver->postclose (amdxdna_drm_close()).
>> drm_gem_release() walks file->object_idr, drops GEM references, and
>> calls idr_destroy(&file->object_idr) without holding file->table_lock,
>> and amdxdna_drm_close() then blocks waiting for xdna->dev_lock. As a
>> result, aie2_config_cu() can call drm_gem_object_lookup() on a
>> client->filp whose object_idr is concurrently being destroyed or has
>> already been destroyed, causing a use-after-free.
>>
>> Validate the CU configuration and resolve each CU BO's device address
>> synchronously in aie2_hwctx_cu_config() using amdxdna_gem_get_obj(),
>> store only the resolved device addresses and CU functions in an internal
>> struct amdxdna_hwctx_cus, and use them directly in aie2_config_cu()
>> without accessing client->filp.
>>
>> Fixes: aac243092b70 ("accel/amdxdna: Add command execution")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Ziyue Luo <yyymoon3@163.com>
>> ---
>> v2:
>> - Move the MAX_NUM_CUS check before struct_size() in 
>> aie2_hwctx_cu_config()
>>    and remove the now-redundant MAX_NUM_CUS check in aie2_config_cu().
>>    (Lizhi Hou)
>>
>> Note: This issue was identified during an AI-assisted static code audit.
>> The full call chains and preconditions (including drm_file_free() 
>> calling
>> drm_gem_release() without file->table_lock before postclose,
>> amdxdna_drm_close() blocking on xdna->dev_lock held by
>> aie2_sched_job_timedout() and aie2_hw_resume(), and AMDXDNA_BO_DEV
>> backing heaps remaining held by client->dev_heap_xa until after
>> amdxdna_hwctx_remove_all()) were manually traced and verified against
>> drm-misc-fixes and drm-misc-next. Compile-tested on x86_64 with W=1 and
>> checked with Sparse (C=2); no hardware runtime testing was performed.
>>
>>   drivers/accel/amdxdna/aie2_ctx.c     | 42 ++++++++++++++++++++++++----
>>   drivers/accel/amdxdna/aie2_message.c | 34 ++++------------------
>>   drivers/accel/amdxdna/amdxdna_ctx.h  | 12 +++++++-
>>   3 files changed, 52 insertions(+), 36 deletions(-)
>>
>> diff --git a/drivers/accel/amdxdna/aie2_ctx.c 
>> b/drivers/accel/amdxdna/aie2_ctx.c
>> index 9c6b7353c..84bf9bff9 100644
>> --- a/drivers/accel/amdxdna/aie2_ctx.c
>> +++ b/drivers/accel/amdxdna/aie2_ctx.c
>> @@ -931,7 +931,8 @@ static int aie2_hwctx_cu_config(struct 
>> amdxdna_hwctx *hwctx, void *buf, u32 size
>>   {
>>       struct amdxdna_hwctx_param_config_cu *config = buf;
>>       struct amdxdna_dev *xdna = hwctx->client->xdna;
>> -    u32 total_size;
>> +    struct amdxdna_hwctx_cus *cus;
>> +    u32 total_size, i;
>>       int ret;
>>         XDNA_DBG(xdna, "Config %d CU to %s", config->num_cus, 
>> hwctx->name);
>> @@ -948,19 +949,47 @@ static int aie2_hwctx_cu_config(struct 
>> amdxdna_hwctx *hwctx, void *buf, u32 size
>>           return -EINVAL;
>>       }
>>   +    if (config->num_cus > MAX_NUM_CUS) {
>> +        XDNA_DBG(xdna, "Exceed maximum CU %d", MAX_NUM_CUS);
>> +        return -EINVAL;
>> +    }
>> +
>>       total_size = struct_size(config, cu_configs, config->num_cus);
>>       if (total_size > size) {
>>           XDNA_ERR(xdna, "CU config larger than size");
>>           return -EINVAL;
>>       }
>>   -    hwctx->cus = kmemdup(config, total_size, GFP_KERNEL);
>> -    if (!hwctx->cus)
>> +    cus = kzalloc_flex(*cus, cfgs, config->num_cus);
>> +    if (!cus)
>>           return -ENOMEM;
>>   +    cus->num_cus = config->num_cus;
>> +    for (i = 0; i < config->num_cus; i++) {
>> +        struct amdxdna_cu_config *cu = &config->cu_configs[i];
>> +        struct amdxdna_gem_obj *abo;
>> +
>> +        if (XDNA_MBZ_DBG(xdna, cu->pad, sizeof(cu->pad))) {
>> +            ret = -EINVAL;
>> +            goto free_cus;
>> +        }
>> +
>> +        abo = amdxdna_gem_get_obj(hwctx->client, cu->cu_bo, 
>> AMDXDNA_BO_DEV);
>> +        if (!abo) {
>> +            XDNA_DBG(xdna, "Invalid CU BO handle %d", cu->cu_bo);
>> +            ret = -EINVAL;
>> +            goto free_cus;
>> +        }
>> +
>> +        cus->cfgs[i].dev_addr = amdxdna_gem_dev_addr(abo);
>> +        cus->cfgs[i].func = cu->cu_func;
>> +        amdxdna_gem_put_obj(abo);
>> +    }
>> +
>> +    hwctx->cus = cus;
>>       ret = amdxdna_pm_resume_get(xdna);
>>       if (ret)
>> -        goto free_cus;
>> +        goto clear_cus;
>>         ret = aie2_config_cu(hwctx, aie2_config_cu_resp_handler);
>>       if (ret) {
>> @@ -974,9 +1003,10 @@ static int aie2_hwctx_cu_config(struct 
>> amdxdna_hwctx *hwctx, void *buf, u32 size
>>     pm_suspend_put:
>>       amdxdna_pm_suspend_put(xdna);
>> -free_cus:
>> -    kfree(hwctx->cus);
>> +clear_cus:
>>       hwctx->cus = NULL;
>> +free_cus:
>> +    kfree(cus);
>>       return ret;
>>   }
>>   diff --git a/drivers/accel/amdxdna/aie2_message.c 
>> b/drivers/accel/amdxdna/aie2_message.c
>> index 56b919b35..5dc2140d6 100644
>> --- a/drivers/accel/amdxdna/aie2_message.c
>> +++ b/drivers/accel/amdxdna/aie2_message.c
>> @@ -498,9 +498,7 @@ int aie2_config_cu(struct amdxdna_hwctx *hwctx,
>>       u32 shift = xdna->dev_info->dev_mem_buf_shift;
>>       struct config_cu_req req = { 0 };
>>       struct xdna_mailbox_msg msg;
>> -    struct drm_gem_object *gobj;
>> -    struct amdxdna_gem_obj *abo;
>> -    int i;
>> +    u32 i;
>>         if (!chann)
>>           return -ENODEV;
>> @@ -508,36 +506,14 @@ int aie2_config_cu(struct amdxdna_hwctx *hwctx,
>>       if (!hwctx->cus)
>>           return 0;
>>   -    if (hwctx->cus->num_cus > MAX_NUM_CUS) {
>> -        XDNA_DBG(xdna, "Exceed maximum CU %d", MAX_NUM_CUS);
>> -        return -EINVAL;
>> -    }
>> -
>>       for (i = 0; i < hwctx->cus->num_cus; i++) {
>> -        struct amdxdna_cu_config *cu = &hwctx->cus->cu_configs[i];
>> -
>> -        if (XDNA_MBZ_DBG(xdna, cu->pad, sizeof(cu->pad)))
>> -            return -EINVAL;
>> -
>> -        gobj = drm_gem_object_lookup(hwctx->client->filp, cu->cu_bo);
>> -        if (!gobj) {
>> -            XDNA_ERR(xdna, "Lookup GEM object failed");
>> -            return -EINVAL;
>> -        }
>> -        abo = to_xdna_obj(gobj);
>> -
>> -        if (abo->type != AMDXDNA_BO_DEV) {
>> -            drm_gem_object_put(gobj);
>> -            XDNA_ERR(xdna, "Invalid BO type");
>> -            return -EINVAL;
>> -        }
>> +        struct amdxdna_cu_cfg *cu = &hwctx->cus->cfgs[i];
>>             req.cfgs[i] = FIELD_PREP(AIE2_MSG_CFG_CU_PDI_ADDR,
>> -                     amdxdna_gem_dev_addr(abo) >> shift);
>> -        req.cfgs[i] |= FIELD_PREP(AIE2_MSG_CFG_CU_FUNC, cu->cu_func);
>> +                     cu->dev_addr >> shift);
>> +        req.cfgs[i] |= FIELD_PREP(AIE2_MSG_CFG_CU_FUNC, cu->func);
>>           XDNA_DBG(xdna, "CU %d full addr 0x%llx, cfg 0x%x", i,
>> -             amdxdna_gem_dev_addr(abo), req.cfgs[i]);
>> -        drm_gem_object_put(gobj);
>> +             cu->dev_addr, req.cfgs[i]);
>>       }
>>       req.num_cus = hwctx->cus->num_cus;
>>   diff --git a/drivers/accel/amdxdna/amdxdna_ctx.h 
>> b/drivers/accel/amdxdna/amdxdna_ctx.h
>> index 6e78bab8a..0ae1d9693 100644
>> --- a/drivers/accel/amdxdna/amdxdna_ctx.h
>> +++ b/drivers/accel/amdxdna/amdxdna_ctx.h
>> @@ -92,6 +92,16 @@ struct amdxdna_cmd {
>>     #define INVALID_CU_IDX        (~0U)
>>   +struct amdxdna_cu_cfg {
>> +    u64                dev_addr;
>> +    u8                func;
>> +};
>> +
>> +struct amdxdna_hwctx_cus {
>> +    u32                num_cus;
>> +    struct amdxdna_cu_cfg        cfgs[] __counted_by(num_cus);
>> +};
>> +
>>   struct amdxdna_hwctx {
>>       struct amdxdna_client        *client;
>>       struct amdxdna_hwctx_priv    *priv;
>> @@ -112,7 +122,7 @@ struct amdxdna_hwctx {
>>       u32                last_attached_heap;
>>         struct amdxdna_qos_info             qos;
>> -    struct amdxdna_hwctx_param_config_cu *cus;
>> +    struct amdxdna_hwctx_cus    *cus;
> Reviewed-by: Lizhi Hou <lizhi.hou@amd.com>
>>       u32                syncobj_hdl;
>>         atomic64_t            job_submit_cnt;
