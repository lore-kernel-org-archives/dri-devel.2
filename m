Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D0D9606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sk8VXmEB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C29A0112554;
	Wed,  2 Dec 2026 22:01:02 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012060.outbound.protection.outlook.com
 [40.107.200.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B8BF11254E
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 22:00:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v7r46sMuDYxmKDSXgMsAHLZqecyxEHGqsuASgGK73BWYerbQBquzTPN2IG6lrq9PkqDwtzwCMXY8DgzTTFK8HLp8qWqhJt5dBxlDkNKZbpTgXBYVCp/QYyMqimwT0ALFly9ppG1aHT9Z7K6MYwB/VeljnlD9MCTYr1EFgFqDJGybwsvh1QtMVhUzkB58DGBtAsdu3ZNDpejJ/cZVxJ8DeO14+Dzc/cJDdpqP5GNA/mpRMXS8pqQPlTmRHdpaoQjW0u5BqK49+V3b+lTzqdxFmZhNHSi4yAUKYvWrz9JzlqtCSEmP4ujwfz63HsUp/O/UlSwXDgglN3PBxiC/xmkg5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ohG4fV0tPAaDGnutCyyqk+hptQIoAlS8aPzzHy7CMXU=;
 b=zGIJDb7gFCUsoYm/2BLtLbNSIZLpEqOtmk3+/FJWafxRpjlNELi+F6q/t9zRuj3ZPv1OimqbDFv0C5mKZggU/7cs9nTCbGAg/8fg75vHGLfXsQaSXjs8Wrr0o+e1ZroUf5BtZnDzkveNBaJl3nSaB0pF5KPEptijyqPszk0hoYlixAf0mwuCldHSNY5voutkPsmYzr2SZuYVY5rUKYLiRAKJCRRn6Hx7dPQLBKxg4zUSPkwm5SMl+HOckI4x7ByaRqU5/vShXMf7olO+s2Jm4Uh+8W85dLIS6yxvA3Rfsk4fqeBUQyc4W+ImKeJFNv3bJKWgQsBtvn3YfD94rmt/Vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ohG4fV0tPAaDGnutCyyqk+hptQIoAlS8aPzzHy7CMXU=;
 b=sk8VXmEBGJEr2uxcCjHAVLoalLqkThUc0sNc4WTimUxkGhgYiFcl6sF9tFeIMpYJVcmijv/QDOAYv5CA+gQTkvWTrCxRsjZcH/zxx8LWQ7glDmmzEsIJayHbezk4A2chII24pbkfBV/a72y9eUc9m+G4E4uvaE4BkGF4iOkAbOg=
Received: from PH7P220CA0032.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:32b::31)
 by PH7PR12MB5855.namprd12.prod.outlook.com (2603:10b6:510:1d6::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Wed, 2 Dec
 2026 22:00:47 +0000
Received: from BY1PEPF0002695D.namprd05.prod.outlook.com
 (2603:10b6:510:32b:cafe::43) by PH7P220CA0032.outlook.office365.com
 (2603:10b6:510:32b::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 22:00:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BY1PEPF0002695D.mail.protection.outlook.com (10.167.244.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 22:00:44 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 16:00:44 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 16:00:44 -0600
Received: from [172.19.71.207] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 16:00:43 -0600
Message-ID: <067283a4-71bd-da44-ae46-14a45031314d@amd.com>
Date: Wed, 2 Dec 2026 14:00:38 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.11.0
Subject: Re: [PATCH V1] accel/amdxdna: Downgrade user triggered error messages
 to debug
Content-Language: en-US
To: Mario Limonciello <superm1@kernel.org>, <ogabbay@kernel.org>,
 <quic_jhugo@quicinc.com>, <dri-devel@lists.freedesktop.org>,
 <karol.wachowski@linux.intel.com>, <max.zhen@amd.com>
CC: <linux-kernel@vger.kernel.org>, <sonal.santan@amd.com>
References: <20261202210255.3268104-1-lizhi.hou@amd.com>
 <acef1d27-1c92-431a-a006-ddf0dea9b9dc@kernel.org>
From: Lizhi Hou <lizhi.hou@amd.com>
In-Reply-To: <acef1d27-1c92-431a-a006-ddf0dea9b9dc@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695D:EE_|PH7PR12MB5855:EE_
X-MS-Office365-Filtering-Correlation-Id: ff8aba56-e0a1-4c98-b25e-08df50bfb6fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|261021121427099003|56012099006|11063799006|261009221727099003|261028144727099003|261009221227099003|261009220027099003|261102123227099003|261009223327099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|18002099003|22082099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: bnZKhcb3/EBpDp3S2P6Zytqd/1/o3VQh64ytbUKoLq0kcOrePcoSnbAgjATHB7N8KRG+0Dj6nzOvKaBV7P7KCEMhm4f8lfSx5bR1NfNoYYBJVgCQHL4ZDqh3JIRCfFKInLkVxiVYvv9gCkjH6wruOZWL7TCSh5APr+P7YfiXlnpZAPKwEUg7f0pnCs8ljVrfT5LUVd3oxgq98Z5aQSSZNiCcu3G73OXc+qxX+orR3HpG+GDA5J9DBvmeI784zshm3EAK5ilrV+dm2ZR831o7QASoO07xR+bceFlhFdlQARl2Tof+tXSlmz0zDBjZkaVrQ6pYxumUm5HAucO/Y89MBmgdp62kOeqn8crnNHry8irQOkki+0CF76PNcXmPEaShmaNjAMDJmmyGnqDaYUTIwrPNWvX2+Fl7yJM8C1oo327sC40m08H0V/yeIhtDOcb6YAqeCpnYdkQ2BI5TRU6qgTyPsTFmaoDwQe5H1F5hn4Tx59YKJeIwmT9/R3gtkbcWt7GQzHFhxZ/F3ERCOHKxoAOpo830pJXcb08BcfookV51usbZYxYDdyQT/QuljDUdfY43vt7GemcKmKxNKX2camPLRpSsr83W1f4y5/OxG8PfvjvoiXq54v0MxxikK/ueHozsfG555vCQVMWiq+L6Rd5FKQFjihMrJanRkivC/Ec+iHhseZnjBasbUGLq/ayvzdyrfbLh+1M+jgIln0RF5Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(261021121427099003)(56012099006)(11063799006)(261009221727099003)(261028144727099003)(261009221227099003)(261009220027099003)(261102123227099003)(261009223327099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: w6PfYEcoC2zH7mGDmVmigRkBIwvIxzP+oZM3D6ijzIXJj0Trngt2DBNH3N9WdR/2pbRqo4YQLoSxvskGsm4tQ27og/Rz2+1/DO5NsM7GYylRP2f9TJ8ucHC4Y+2TgmRWU2uv7D+yZQyUMPI6+TAYTj/DLQa43QS7vxxMMVjb7h1TrjCn/O3IvFcr5LrONHiXvXrmRkmsMiWkD+st4xoFZwuX4oq+3XXz6SUxSj5Zj5nJ5yzZwDPf7f0eblxHA7Qz8aBGT0EfTGgExv451w27GKh2bjEYfC4tvrqsseEOY0RL7cuGmBK2fRn7kBWidqKyEPPdSyJgqiZI4n2B6SBhApHIse8DIAmQVg1+WEKCdWJ2EZ7Kn1TbDrFo8VB9UnwsiOk6+7sLJtORlIg/NdjUH649QRlV4V3UoGegDFpc4AVKdf+rsm7s6tK/khLA/23t
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:00:44.7930 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ff8aba56-e0a1-4c98-b25e-08df50bfb6fd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0002695D.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5855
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/2/26 13:11, Mario Limonciello wrote:
>
>
> On 12/2/26 15:02, Lizhi Hou wrote:
>> Many driver messages that report a rejected ioctl argument are logged at
>> error level. Probing optional parameters and passing bad arguments is
>> ordinary user space behaviour, and the handlers already return an error
>> to the caller, so these are not driver errors.
>>
>> Downgrade these messages to debug level so they remain available via
>> dynamic debug without spamming the log.
>>
>> Signed-off-by: Lizhi Hou <lizhi.hou@amd.com>
>
> Thanks for that fix.
>
> Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>

Thanks for reviewing. Sashiko reported few more. It is just direct 
replacement to DBG output. I will add them when I merge.

Lizhi

>
>> ---
>>   drivers/accel/amdxdna/aie2_ctx.c     |  4 ++--
>>   drivers/accel/amdxdna/aie2_message.c |  8 +++----
>>   drivers/accel/amdxdna/aie2_pci.c     | 20 ++++++++---------
>>   drivers/accel/amdxdna/aie4_ctx.c     | 32 ++++++++++++++--------------
>>   drivers/accel/amdxdna/aie4_pci.c     |  8 +++----
>>   drivers/accel/amdxdna/amdxdna_ctx.c  | 14 ++++++------
>>   drivers/accel/amdxdna/amdxdna_gem.c  | 16 +++++++-------
>>   7 files changed, 51 insertions(+), 51 deletions(-)
>>
>> diff --git a/drivers/accel/amdxdna/aie2_ctx.c 
>> b/drivers/accel/amdxdna/aie2_ctx.c
>> index 0a6be8ba8e3ce..aa14f7157f970 100644
>> --- a/drivers/accel/amdxdna/aie2_ctx.c
>> +++ b/drivers/accel/amdxdna/aie2_ctx.c
>> @@ -548,7 +548,7 @@ static int aie2_hwctx_col_list(struct 
>> amdxdna_hwctx *hwctx)
>>         hwctx->num_col = hwctx->num_tiles / 
>> ndev->aie.metadata.core.row_count;
>>       if (!hwctx->num_col || hwctx->num_col > ndev->total_col) {
>> -        XDNA_ERR(xdna, "Invalid num_col %d", hwctx->num_col);
>> +        XDNA_DBG(xdna, "Invalid num_col %d", hwctx->num_col);
>>           return -EINVAL;
>>       }
>>   @@ -953,7 +953,7 @@ static int aie2_hwctx_cu_config(struct 
>> amdxdna_hwctx *hwctx, void *buf, u32 size
>>           return -EINVAL;
>>         if (hwctx->cus) {
>> -        XDNA_ERR(xdna, "Not support re-config CU");
>> +        XDNA_DBG(xdna, "Not support re-config CU");
>>           return -EINVAL;
>>       }
>>   diff --git a/drivers/accel/amdxdna/aie2_message.c 
>> b/drivers/accel/amdxdna/aie2_message.c
>> index d95a18af9b091..078a53586e844 100644
>> --- a/drivers/accel/amdxdna/aie2_message.c
>> +++ b/drivers/accel/amdxdna/aie2_message.c
>> @@ -402,14 +402,14 @@ int aie2_query_status(struct amdxdna_dev_hdl 
>> *ndev, char __user *buf,
>>         if (buf_sz < resp.size) {
>>           ret = -EINVAL;
>> -        XDNA_ERR(xdna, "Bad buffer size. Available: %u. Needs: %u", 
>> buf_sz, resp.size);
>> +        XDNA_DBG(xdna, "Bad buffer size. Available: %u. Needs: %u", 
>> buf_sz, resp.size);
>>           goto fail;
>>       }
>>         size = min(size, resp.size);
>>       if (copy_to_user(buf, buff_addr, size)) {
>>           ret = -EFAULT;
>> -        XDNA_ERR(xdna, "Failed to copy NPU status to user space");
>> +        XDNA_DBG(xdna, "Failed to copy NPU status to user space");
>>           goto fail;
>>       }
>>   @@ -452,14 +452,14 @@ int aie2_query_telemetry(struct 
>> amdxdna_dev_hdl *ndev,
>>         if (buf_sz < resp.size) {
>>           ret = -EINVAL;
>> -        XDNA_ERR(xdna, "Bad buffer size. Available: %u. Needs: %u", 
>> buf_sz, resp.size);
>> +        XDNA_DBG(xdna, "Bad buffer size. Available: %u. Needs: %u", 
>> buf_sz, resp.size);
>>           goto free_buf;
>>       }
>>         size = min(size, resp.size);
>>       if (copy_to_user(buf, addr, size)) {
>>           ret = -EFAULT;
>> -        XDNA_ERR(xdna, "Failed to copy telemetry to user space");
>> +        XDNA_DBG(xdna, "Failed to copy telemetry to user space");
>>           goto free_buf;
>>       }
>>   diff --git a/drivers/accel/amdxdna/aie2_pci.c 
>> b/drivers/accel/amdxdna/aie2_pci.c
>> index cc53c1fc39443..a6564aec0d5b8 100644
>> --- a/drivers/accel/amdxdna/aie2_pci.c
>> +++ b/drivers/accel/amdxdna/aie2_pci.c
>> @@ -668,7 +668,7 @@ static int aie2_get_aie_status(struct 
>> amdxdna_client *client,
>>       ndev = xdna->dev_handle;
>>       buf_sz = min(args->buffer_size, sizeof(status));
>>       if (copy_from_user(&status, u64_to_user_ptr(args->buffer), 
>> buf_sz)) {
>> -        XDNA_ERR(xdna, "Failed to copy AIE request into kernel");
>> +        XDNA_DBG(xdna, "Failed to copy AIE request into kernel");
>>           return -EFAULT;
>>       }
>>   @@ -680,7 +680,7 @@ static int aie2_get_aie_status(struct 
>> amdxdna_client *client,
>>       }
>>         if (copy_to_user(u64_to_user_ptr(args->buffer), &status, 
>> buf_sz)) {
>> -        XDNA_ERR(xdna, "Failed to copy AIE request info to user 
>> space");
>> +        XDNA_DBG(xdna, "Failed to copy AIE request info to user 
>> space");
>>           return -EFAULT;
>>       }
>>   @@ -921,7 +921,7 @@ static int aie2_get_telemetry(struct 
>> amdxdna_client *client,
>>       elem_num = xdna->dev_handle->priv->hwctx_limit;
>>       header_sz = struct_size(header, map, elem_num);
>>       if (args->buffer_size <= header_sz) {
>> -        XDNA_ERR(xdna, "Invalid buffer size");
>> +        XDNA_DBG(xdna, "Invalid buffer size");
>>           return -EINVAL;
>>       }
>>       telemetry_data_sz = args->buffer_size - header_sz;
>> @@ -931,7 +931,7 @@ static int aie2_get_telemetry(struct 
>> amdxdna_client *client,
>>           return -ENOMEM;
>>         if (copy_from_user(header, u64_to_user_ptr(args->buffer), 
>> sizeof(*header))) {
>> -        XDNA_ERR(xdna, "Failed to copy telemetry header from user");
>> +        XDNA_DBG(xdna, "Failed to copy telemetry header from user");
>>           return -EFAULT;
>>       }
>>   @@ -952,7 +952,7 @@ static int aie2_get_telemetry(struct 
>> amdxdna_client *client,
>>       }
>>         if (copy_to_user(u64_to_user_ptr(args->buffer), header, 
>> header_sz)) {
>> -        XDNA_ERR(xdna, "Copy header failed");
>> +        XDNA_DBG(xdna, "Copy header failed");
>>           return -EFAULT;
>>       }
>>   @@ -1029,7 +1029,7 @@ static int aie2_get_info(struct 
>> amdxdna_client *client, struct amdxdna_drm_get_i
>>           ret = aie2_get_preempt_state(client, args);
>>           break;
>>       default:
>> -        XDNA_ERR(xdna, "Not supported request parameter %u", 
>> args->param);
>> +        XDNA_DBG(xdna, "Not supported request parameter %u", 
>> args->param);
>>           ret = -EOPNOTSUPP;
>>       }
>>   @@ -1100,7 +1100,7 @@ static int aie2_get_array(struct 
>> amdxdna_client *client,
>>           ret = amdxdna_drm_get_bo_usage(&xdna->ddev, args);
>>           break;
>>       default:
>> -        XDNA_ERR(xdna, "Not supported request parameter %u", 
>> args->param);
>> +        XDNA_DBG(xdna, "Not supported request parameter %u", 
>> args->param);
>>           ret = -EOPNOTSUPP;
>>       }
>>   @@ -1121,7 +1121,7 @@ static int aie2_set_power_mode(struct 
>> amdxdna_client *client,
>>         if (copy_from_user(&power_state, u64_to_user_ptr(args->buffer),
>>                  sizeof(power_state))) {
>> -        XDNA_ERR(xdna, "Failed to copy power mode request into 
>> kernel");
>> +        XDNA_DBG(xdna, "Failed to copy power mode request into 
>> kernel");
>>           return -EFAULT;
>>       }
>>   @@ -1130,7 +1130,7 @@ static int aie2_set_power_mode(struct 
>> amdxdna_client *client,
>>         power_mode = power_state.power_mode;
>>       if (power_mode > POWER_MODE_TURBO) {
>> -        XDNA_ERR(xdna, "Invalid power mode %d", power_mode);
>> +        XDNA_DBG(xdna, "Invalid power mode %d", power_mode);
>>           return -EINVAL;
>>       }
>>   @@ -1191,7 +1191,7 @@ static int aie2_set_state(struct 
>> amdxdna_client *client,
>>           ret = aie2_set_preempt_state(client, args);
>>           break;
>>       default:
>> -        XDNA_ERR(xdna, "Not supported request parameter %u", 
>> args->param);
>> +        XDNA_DBG(xdna, "Not supported request parameter %u", 
>> args->param);
>>           ret = -EOPNOTSUPP;
>>           break;
>>       }
>> diff --git a/drivers/accel/amdxdna/aie4_ctx.c 
>> b/drivers/accel/amdxdna/aie4_ctx.c
>> index 25c801a89488c..b3cb347c00b78 100644
>> --- a/drivers/accel/amdxdna/aie4_ctx.c
>> +++ b/drivers/accel/amdxdna/aie4_ctx.c
>> @@ -366,14 +366,14 @@ static int aie4_hwctx_umq_init(struct 
>> amdxdna_hwctx *hwctx)
>>       /* Queue lives in user-allocated BO so device can access it 
>> under PASID. */
>>       umq_bo = amdxdna_gem_get_obj(hwctx->client, hwctx->umq_bo_hdl, 
>> AMDXDNA_BO_SHARE);
>>       if (!umq_bo) {
>> -        XDNA_ERR(xdna, "cannot find umq_bo handle %d", 
>> hwctx->umq_bo_hdl);
>> +        XDNA_DBG(xdna, "cannot find umq_bo handle %d", 
>> hwctx->umq_bo_hdl);
>>           return -ENOENT;
>>       }
>>         /* Ensure user BO can hold queue header and direct/indirect 
>> packet arrays. */
>>       if (umq_bo->mem.size < sizeof(*qhdr) ||
>>           (umq_bo->mem.size < sizeof(*qhdr) + pkts_sz + 
>> indir_pkts_sz)) {
>> -        XDNA_ERR(xdna, "umq_bo size %zu is too small",
>> +        XDNA_DBG(xdna, "umq_bo size %zu is too small",
>>                (size_t)umq_bo->mem.size);
>>           ret = -EINVAL;
>>           goto put_umq_bo;
>> @@ -728,7 +728,7 @@ static int fill_indirect_pkt(struct 
>> amdxdna_hwctx_priv *priv, u64 slot_idx,
>>       u16 i;
>>         if (!entries || entries > HSA_MAX_LEVEL1_INDIRECT_ENTRIES) {
>> -        XDNA_ERR(priv->hwctx->client->xdna, "Invalid indirect 
>> entries %u", entries);
>> +        XDNA_DBG(priv->hwctx->client->xdna, "Invalid indirect 
>> entries %u", entries);
>>           return -EINVAL;
>>       }
>>   @@ -742,11 +742,11 @@ static int fill_indirect_pkt(struct 
>> amdxdna_hwctx_priv *priv, u64 slot_idx,
>>             /* Validate uc_index against indirect packet bounds 
>> before publication. */
>>           if (uci >= HSA_MAX_LEVEL1_INDIRECT_ENTRIES) {
>> -            XDNA_ERR(priv->hwctx->client->xdna, "Invalid uc index 
>> %d", uci);
>> +            XDNA_DBG(priv->hwctx->client->xdna, "Invalid uc index 
>> %d", uci);
>>               return -EINVAL;
>>           }
>>           if (upper_32_bits(dtrace_buf) > U16_MAX) {
>> -            XDNA_ERR(priv->hwctx->client->xdna,
>> +            XDNA_DBG(priv->hwctx->client->xdna,
>>                    "Invalid dtrace buffer address 0x%llx", dtrace_buf);
>>               return -EINVAL;
>>           }
>> @@ -813,19 +813,19 @@ static int validate_cmd_abo(struct amdxdna_dev 
>> *xdna, struct amdxdna_gem_obj *cm
>>         op = amdxdna_cmd_get_op(cmd_abo);
>>       if (op != ERT_START_DPU) {
>> -        XDNA_ERR(xdna, "Invalid exec buf op, %d", op);
>> +        XDNA_DBG(xdna, "Invalid exec buf op, %d", op);
>>           return -EINVAL;
>>       }
>>         dpu = amdxdna_cmd_get_payload(cmd_abo, &payload_size);
>>       if (!dpu || payload_size < sizeof(*dpu)) {
>> -        XDNA_ERR(xdna, "Invalid DPU payload, size %u", payload_size);
>> +        XDNA_DBG(xdna, "Invalid DPU payload, size %u", payload_size);
>>           return -EINVAL;
>>       }
>>       chained = READ_ONCE(dpu->chained);
>>       if (chained >= HSA_MAX_LEVEL1_INDIRECT_ENTRIES ||
>>           payload_size < (u32)(chained + 1) * sizeof(*dpu)) {
>> -        XDNA_ERR(xdna, "Invalid DPU chained entries %u, payload %u",
>> +        XDNA_DBG(xdna, "Invalid DPU chained entries %u, payload %u",
>>                chained, payload_size);
>>           return -EINVAL;
>>       }
>> @@ -834,7 +834,7 @@ static int validate_cmd_abo(struct amdxdna_dev 
>> *xdna, struct amdxdna_gem_obj *cm
>>           u64 dtrace_buf = READ_ONCE(dpu->dtrace_buffer);
>>             if (upper_32_bits(dtrace_buf) > U16_MAX) {
>> -            XDNA_ERR(xdna, "Invalid dtrace buffer address 0x%llx", 
>> dtrace_buf);
>> +            XDNA_DBG(xdna, "Invalid dtrace buffer address 0x%llx", 
>> dtrace_buf);
>>               return -EINVAL;
>>           }
>>       } else {
>> @@ -843,11 +843,11 @@ static int validate_cmd_abo(struct amdxdna_dev 
>> *xdna, struct amdxdna_gem_obj *cm
>>               u64 dtrace_buf = READ_ONCE(dpu[i].dtrace_buffer);
>>                 if (uci >= HSA_MAX_LEVEL1_INDIRECT_ENTRIES) {
>> -                XDNA_ERR(xdna, "Invalid uc index %u", uci);
>> +                XDNA_DBG(xdna, "Invalid uc index %u", uci);
>>                   return -EINVAL;
>>               }
>>               if (upper_32_bits(dtrace_buf) > U16_MAX) {
>> -                XDNA_ERR(xdna, "Invalid dtrace buffer address 
>> 0x%llx", dtrace_buf);
>> +                XDNA_DBG(xdna, "Invalid dtrace buffer address 
>> 0x%llx", dtrace_buf);
>>                   return -EINVAL;
>>               }
>>           }
>> @@ -1273,14 +1273,14 @@ static int get_cmd_bos(struct amdxdna_hwctx 
>> *hwctx, struct amdxdna_sched_job *jo
>>         payload = amdxdna_cmd_get_payload(job->cmd_bo, &payload_len);
>>       if (!payload) {
>> -        XDNA_ERR(xdna, "Invalid cmd payload for chained cmd");
>> +        XDNA_DBG(xdna, "Invalid cmd payload for chained cmd");
>>           return -EINVAL;
>>       }
>>       ccnt = READ_ONCE(payload->command_count);
>>       /* A command chain cannot exceed queue capacity. */
>>       if (!ccnt || ccnt > CTX_MAX_CMDS ||
>>           payload_len < struct_size(payload, data, ccnt)) {
>> -        XDNA_ERR(xdna, "Invalid command count %u", ccnt);
>> +        XDNA_DBG(xdna, "Invalid command count %u", ccnt);
>>           return -EINVAL;
>>       }
>>   @@ -1293,7 +1293,7 @@ static int get_cmd_bos(struct amdxdna_hwctx 
>> *hwctx, struct amdxdna_sched_job *jo
>>             abo = amdxdna_gem_get_obj(hwctx->client, boh, 
>> AMDXDNA_BO_SHARE);
>>           if (!abo) {
>> -            XDNA_ERR(xdna, "Failed to find cmd BO %u at index %u", 
>> boh, i);
>> +            XDNA_DBG(xdna, "Failed to find cmd BO %u at index %u", 
>> boh, i);
>>               ret = -ENOENT;
>>               goto put_bos;
>>           }
>> @@ -1483,13 +1483,13 @@ int aie4_cmd_submit(struct amdxdna_hwctx 
>> *hwctx, struct amdxdna_sched_job *job,
>>       XDNA_DBG(xdna, "ctx %s job %p received", hwctx->name, job);
>>         if (!job->cmd_bo) {
>> -        XDNA_ERR(xdna, "No command BO in job");
>> +        XDNA_DBG(xdna, "No command BO in job");
>>           return -EINVAL;
>>       }
>>         op = amdxdna_cmd_get_op(job->cmd_bo);
>>       if (op != ERT_START_DPU && op != ERT_CMD_CHAIN) {
>> -        XDNA_ERR(xdna, "Invalid cmd opcode %d", op);
>> +        XDNA_DBG(xdna, "Invalid cmd opcode %d", op);
>>           return -EINVAL;
>>       }
>>   diff --git a/drivers/accel/amdxdna/aie4_pci.c 
>> b/drivers/accel/amdxdna/aie4_pci.c
>> index ebb87afa6afb3..3222cc8b92550 100644
>> --- a/drivers/accel/amdxdna/aie4_pci.c
>> +++ b/drivers/accel/amdxdna/aie4_pci.c
>> @@ -964,7 +964,7 @@ static int aie4_get_info(struct amdxdna_client 
>> *client, struct amdxdna_drm_get_i
>>           ret = aie4_query_resource_info(client, args);
>>           break;
>>       default:
>> -        XDNA_ERR(xdna, "Not supported request parameter %u", 
>> args->param);
>> +        XDNA_DBG(xdna, "Not supported request parameter %u", 
>> args->param);
>>           ret = -EOPNOTSUPP;
>>       }
>>   @@ -990,7 +990,7 @@ static int aie4_set_power_mode(struct 
>> amdxdna_client *client,
>>         if (copy_from_user(&power_state, u64_to_user_ptr(args->buffer),
>>                  sizeof(power_state))) {
>> -        XDNA_ERR(xdna, "Failed to copy power mode request into 
>> kernel");
>> +        XDNA_DBG(xdna, "Failed to copy power mode request into 
>> kernel");
>>           return -EFAULT;
>>       }
>>   @@ -999,7 +999,7 @@ static int aie4_set_power_mode(struct 
>> amdxdna_client *client,
>>         power_mode = power_state.power_mode;
>>       if (power_mode > POWER_MODE_TURBO) {
>> -        XDNA_ERR(xdna, "Invalid power mode %d", power_mode);
>> +        XDNA_DBG(xdna, "Invalid power mode %d", power_mode);
>>           return -EINVAL;
>>       }
>>   @@ -1031,7 +1031,7 @@ static int aie4_set_state(struct 
>> amdxdna_client *client,
>>           ret = aie4_set_power_mode(client, args);
>>           break;
>>       default:
>> -        XDNA_ERR(xdna, "Not supported request parameter %u", 
>> args->param);
>> +        XDNA_DBG(xdna, "Not supported request parameter %u", 
>> args->param);
>>           ret = -EOPNOTSUPP;
>>           break;
>>       }
>> diff --git a/drivers/accel/amdxdna/amdxdna_ctx.c 
>> b/drivers/accel/amdxdna/amdxdna_ctx.c
>> index 8601655cecdb5..1be859b7baa76 100644
>> --- a/drivers/accel/amdxdna/amdxdna_ctx.c
>> +++ b/drivers/accel/amdxdna/amdxdna_ctx.c
>> @@ -241,7 +241,7 @@ int amdxdna_drm_create_hwctx_ioctl(struct 
>> drm_device *dev, void *data, struct dr
>>           return -ENOMEM;
>>         if (copy_from_user(&hwctx->qos, u64_to_user_ptr(args->qos_p), 
>> sizeof(hwctx->qos))) {
>> -        XDNA_ERR(xdna, "Access QoS info failed");
>> +        XDNA_DBG(xdna, "Access QoS info failed");
>>           kfree(hwctx);
>>           return -EFAULT;
>>       }
>> @@ -369,7 +369,7 @@ int amdxdna_drm_config_hwctx_ioctl(struct 
>> drm_device *dev, void *data, struct dr
>>       case DRM_AMDXDNA_HWCTX_REMOVE_FW_BUF:
>>           /* For those types that param_val is pointer */
>>           if (buf_size > PAGE_SIZE) {
>> -            XDNA_ERR(xdna, "Config param buffer too large");
>> +            XDNA_DBG(xdna, "Config param buffer too large");
>>               return -E2BIG;
>>           }
>>   @@ -615,7 +615,7 @@ int amdxdna_cmd_submit(struct amdxdna_client 
>> *client,
>>       if (cmd_bo_hdl != AMDXDNA_INVALID_BO_HANDLE) {
>>           job->cmd_bo = amdxdna_gem_get_obj(client, cmd_bo_hdl, 
>> AMDXDNA_BO_SHARE);
>>           if (!job->cmd_bo) {
>> -            XDNA_ERR(xdna, "Failed to get cmd bo from %d", cmd_bo_hdl);
>> +            XDNA_DBG(xdna, "Failed to get cmd bo from %d", cmd_bo_hdl);
>>               ret = -EINVAL;
>>               goto free_job;
>>           }
>> @@ -633,7 +633,7 @@ int amdxdna_cmd_submit(struct amdxdna_client 
>> *client,
>>         ret = amdxdna_arg_bos_lookup(client, job, arg_bo_hdls, 
>> arg_bo_cnt);
>>       if (ret) {
>> -        XDNA_ERR(xdna, "Argument BOs lookup failed, ret %d", ret);
>> +        XDNA_DBG(xdna, "Argument BOs lookup failed, ret %d", ret);
>>           goto cmd_put;
>>       }
>>   @@ -709,13 +709,13 @@ static int amdxdna_drm_submit_execbuf(struct 
>> amdxdna_client *client,
>>       int ret;
>>         if (args->arg_count > MAX_ARG_COUNT) {
>> -        XDNA_ERR(xdna, "Invalid arg bo count %d", args->arg_count);
>> +        XDNA_DBG(xdna, "Invalid arg bo count %d", args->arg_count);
>>           return -EINVAL;
>>       }
>>         /* Only support single command for now. */
>>       if (args->cmd_count != 1) {
>> -        XDNA_ERR(xdna, "Invalid cmd bo count %d", args->cmd_count);
>> +        XDNA_DBG(xdna, "Invalid cmd bo count %d", args->cmd_count);
>>           return -EINVAL;
>>       }
>>   @@ -759,7 +759,7 @@ int amdxdna_drm_submit_cmd_ioctl(struct 
>> drm_device *dev, void *data, struct drm_
>>           return amdxdna_drm_submit_execbuf(client, args);
>>       }
>>   -    XDNA_ERR(client->xdna, "Invalid command type %d", args->type);
>> +    XDNA_DBG(client->xdna, "Invalid command type %d", args->type);
>>       return -EINVAL;
>>   }
>>   diff --git a/drivers/accel/amdxdna/amdxdna_gem.c 
>> b/drivers/accel/amdxdna/amdxdna_gem.c
>> index 8454f3780d737..3de8e1b55aea4 100644
>> --- a/drivers/accel/amdxdna/amdxdna_gem.c
>> +++ b/drivers/accel/amdxdna/amdxdna_gem.c
>> @@ -123,7 +123,7 @@ amdxdna_gem_heap_alloc(struct amdxdna_gem_obj *abo)
>>       mutex_lock(&client->mm_lock);
>>         if (!mem->size || mem->size > 
>> xdna->dev_info->dev_heap_max_size) {
>> -        XDNA_ERR(xdna, "Invalid dev bo size 0x%lx, max heap 0x%lx",
>> +        XDNA_DBG(xdna, "Invalid dev bo size 0x%lx, max heap 0x%lx",
>>                mem->size, xdna->dev_info->dev_heap_max_size);
>>           ret = -EINVAL;
>>           goto unlock_out;
>> @@ -1111,7 +1111,7 @@ amdxdna_gem_create_cbuf_object(struct 
>> drm_device *dev, struct amdxdna_drm_create
>>       u64 align;
>>         if (!size) {
>> -        XDNA_ERR(xdna, "Invalid BO size 0x%llx", args->size);
>> +        XDNA_DBG(xdna, "Invalid BO size 0x%llx", args->size);
>>           return ERR_PTR(-EINVAL);
>>       }
>>   @@ -1220,7 +1220,7 @@ amdxdna_drm_create_dev_heap_bo(struct 
>> drm_device *dev,
>> WARN_ON(!is_power_of_2(xdna->dev_info->dev_mem_size));
>>       XDNA_DBG(xdna, "Requested dev heap size 0x%llx", args->size);
>>       if (!args->size || !IS_ALIGNED(args->size, 
>> xdna->dev_info->dev_mem_size)) {
>> -        XDNA_ERR(xdna, "The dev heap size 0x%llx is not multiple of 
>> 0x%lx",
>> +        XDNA_DBG(xdna, "The dev heap size 0x%llx is not multiple of 
>> 0x%lx",
>>                args->size, xdna->dev_info->dev_mem_size);
>>           return ERR_PTR(-EINVAL);
>>       }
>> @@ -1235,14 +1235,14 @@ amdxdna_drm_create_dev_heap_bo(struct 
>> drm_device *dev,
>>         if (!xdna->dev_info->ops->hwctx_heap_expand &&
>>           client->dev_heap_nid > 0) {
>> -        XDNA_ERR(xdna, "Heap expansion is not supported");
>> +        XDNA_DBG(xdna, "Heap expansion is not supported");
>>           ret = -EOPNOTSUPP;
>>           goto mm_unlock;
>>       }
>>         if (client->total_heap_size + abo->mem.size >
>>           xdna->dev_info->dev_heap_max_size) {
>> -        XDNA_ERR(xdna, "Heap size 0x%lx + 0x%lx exceeds max 0x%lx",
>> +        XDNA_DBG(xdna, "Heap size 0x%lx + 0x%lx exceeds max 0x%lx",
>>                client->total_heap_size, abo->mem.size,
>>                xdna->dev_info->dev_heap_max_size);
>>           ret = -ENOSPC;
>> @@ -1282,7 +1282,7 @@ amdxdna_drm_create_dev_bo(struct drm_device *dev,
>>       int ret;
>>         if (!aligned_sz) {
>> -        XDNA_ERR(xdna, "Invalid BO size 0x%llx", args->size);
>> +        XDNA_DBG(xdna, "Invalid BO size 0x%llx", args->size);
>>           return ERR_PTR(-EINVAL);
>>       }
>>   @@ -1541,7 +1541,7 @@ int amdxdna_drm_sync_bo_ioctl(struct 
>> drm_device *dev,
>>         gobj = drm_gem_object_lookup(filp, args->handle);
>>       if (!gobj) {
>> -        XDNA_ERR(xdna, "Lookup GEM object failed");
>> +        XDNA_DBG(xdna, "Lookup GEM object failed");
>>           return -ENOENT;
>>       }
>>       abo = to_xdna_obj(gobj);
>> @@ -1572,7 +1572,7 @@ int amdxdna_drm_sync_bo_ioctl(struct drm_device 
>> *dev,
>>       } else {
>>           ret = amdxdna_gem_pin(abo);
>>           if (ret) {
>> -            XDNA_ERR(xdna, "Pin BO %d failed, ret %d", args->handle, 
>> ret);
>> +            XDNA_DBG(xdna, "Pin BO %d failed, ret %d", args->handle, 
>> ret);
>>               goto put_obj;
>>           }
>
