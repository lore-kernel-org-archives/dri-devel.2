Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4B7606A68D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Gsh1t+Dl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E4B0310E281;
	Mon, 14 Dec 2026 22:22:43 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010033.outbound.protection.outlook.com [52.101.61.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3D7110E281
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:22:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=evAcy7mGWEBs4KdZg+XEpqDNBeSu1GhddcdWAbkwPtyTFP3oaxDKvLKb3a5ikua8opBAxLULbB2/FbBKBwrLpTW7GtKQZcjPhMGfj5w8sayXfyqSXPjl1mKHOX1Fl/WJA937P3nmmOCoTQC2Hv6rCK+ajFHgQhArMBP1/u1t/EFD8jhjKfD5AIO1peX9uWyIVyKy8UTHrbZqOy1dEOT43226TKxErTxYoPkM9VZZ3DvdFasugMVfgbhM2NuV0p7wx8GrWtI+bN/6IZiJdUeGz1u3kpEKKZgacSfyiId8KWvNyQn5PIrFOa75wKX2uUN2ieD8B/zDldbDD2PovTm09g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/QNFjRp5XCH5P8hT+jSovgvkNOOXJHVDBzZingBL5hQ=;
 b=tEyK/GqtdOVRD8/RLmdGiepvRPQAOogCwLVJp9M+dVEfVPbN2K/nP9QbAcSc7JK2zXq+6M60Ofo5lxNyH8g14TLm4szZu1DSTTNk5yKr4VvmGYhR8XqD2G8p/1hhXxLJZIquyK11TWaT0eWcJKK36GqI3DAHRWcMAQKdf0rpv9FHEC/YK6xGSG0K0oKGAnZCnh98ZGoWosz0v+Ma37h4jIIC+M2yYq8y9io0Y4c7B+cV0nhcrtfUwnitGnf4ZwbKxpKRmlf34UdUD6UN2macaiGTl2karOupuUG3KqMqJZd05y1qJ6j8Vf7egbFa3HnAVyZu9RqTBCnVugA3TEmndA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/QNFjRp5XCH5P8hT+jSovgvkNOOXJHVDBzZingBL5hQ=;
 b=Gsh1t+Dl9TulK5BSbjN5+KpAeWFoD6uxyovJQbNqYDoTQDSZ5Jmn35Xk0pat6OPDrxYVK7kvXYFBdLSiY5gE1Fwi3ggzAzJb3p8TTFeiB/7N1EUK9zCrf7h9oAmQD+eMhlfc+mh1lhKi96/nvMxRzIrTgZLU8SUlgc7eunrG21A=
Received: from CH0PR03CA0065.namprd03.prod.outlook.com (2603:10b6:610:cc::10)
 by SN7PR12MB8171.namprd12.prod.outlook.com (2603:10b6:806:322::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 22:22:33 +0000
Received: from BL6PEPF0006C3E0.namprd02.prod.outlook.com
 (2603:10b6:610:cc:cafe::36) by CH0PR03CA0065.outlook.office365.com
 (2603:10b6:610:cc::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 22:22:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BL6PEPF0006C3E0.mail.protection.outlook.com (10.167.249.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 22:22:32 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 16:22:32 -0600
Received: from [172.19.71.207] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 16:22:31 -0600
Message-ID: <19d3de66-a83c-7e8f-446c-64598bf1fec4@amd.com>
Date: Mon, 14 Dec 2026 14:22:26 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.11.0
Subject: Re: [PATCH RFC] accel/amdxdna: Require CAP_SYS_NICE for real-time
 hardware contexts
Content-Language: en-US
To: <shyckless@gmail.com>, <mamin506@gmail.com>, <ogabbay@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <superm1@kernel.org>
References: <20261209-amdxdna-rt-prio-v1-1-0771c08130a3@gmail.com>
From: Lizhi Hou <lizhi.hou@amd.com>
In-Reply-To: <20261209-amdxdna-rt-prio-v1-1-0771c08130a3@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3E0:EE_|SN7PR12MB8171:EE_
X-MS-Office365-Filtering-Correlation-Id: c6aa447b-1dfb-426d-8cb6-08df5a30bf96
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|22082099003|18002099003|10067099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261022105027099003|261021135927099003|261028144727099003|261026140227099003|6133799003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info: ZZohoWAB51WlMWTrRJfUGAz+oln2exIY/Q5oE5bfZDLZddUSoq1IBdUS8KZgQe9pkHvUZZZspDBU84MORyd68VDNHF/BVSVQp+MUJgADi82u9Px2Iz8m+000nsoOAVFTJAcLZ2n7PDj29AVpr318rOGm4dFmeh2TLP4HUMxvdWnCJh/HsSgLych8zVnqe4QQY8KkDf1hSVAwQLqOlc1Qw3xoVqd+9Gdn2GspRm3V74ceCzp47Z09SvnVslVBcCg+uUdLc6wAyverKpae6ebDSNlc/sDObaFMhMXggy4Ca5FoSvJHiduuK6uaU+2ZG6nP2uwMmEnYMM0OxcWa677XLlWDOm40Q5G9cWQgMv/67Kwa19+MX9WmUJ68zQKN6NMy0SV3eAvAO4VYiUpc0Mu012otNj5voLH7IgTRQIlCyidGAz0MBwiydmRXx9aHfgdNpK5TNJq7OrCBzdxV8z4QlJ9AZ+C8P0ZgsC7nnEOYn0OzHO1dmyFp5C1RTyCKmrt4wrVwr8ALjQtW2jnNz3R5RpxQHZc+LOY+irpnpHBNNLTD2sCMOilvJ5Yd5059cASO6aUajfe0ItF9QQilTEBcnks0R8PigWEq64VfSN1bA7qpk8jFfAcVsMFeoSHMe3lrea0dxtVAJHHAf2jbyzsaQA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(22082099003)(18002099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261022105027099003)(261021135927099003)(261028144727099003)(261026140227099003)(6133799003)(11063799006)(5023799004)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: dmrcm9zJmPPMP8OUQgJr0p3GN9nW8FRJTATmhzAUdmJhG78yXoRUhealWxhaz0Cayf/g861BDONbqxZIzP71BrytW/HfD1KmkKzA3fGjvk49iIW2/dP2CIJdbbzdblOuNEs1xRX5djIun5f/USnMVH/rv4bsD0hmMmWvlb7nsXmyPHxJUVLkNvZz2B7V8ECp0yyuLH21D6O+8Bkc7imIUdK0PoiaPPPaM1OJBgFz7cp7327ZsCCEmRH3KTRwqn/DNOgI7+lCwYx7bdYQSbBkUyD+VkjHSElZ0covbFZb8elbmtKGTfpcSM0QerzKhsSk2+bh6VO5Q7MyrghOkPWaXHUQiOJ80+3fTS81lOoOK1OeQR0yQLuftzYI0SByWi5lEix2QPHhH0HlvbWrD1+ctgP2ER9JOn+u1ehOKtfGiG6+3M8iGTkzn78SUS+Mc3sn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 22:22:32.8697 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c6aa447b-1dfb-426d-8cb6-08df5a30bf96
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3E0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8171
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/9/26 11:40, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
>
> amdxdna_drm_create_hwctx_ioctl() copies the QoS settings, including the
> priority, from the caller and uses them as they are:
>
> 	if (copy_from_user(&hwctx->qos, u64_to_user_ptr(args->qos_p),
> 			   sizeof(hwctx->qos))) {
>
> On AIE2 firmware with the AIE2_PREEMPT feature, the priority mapping
> introduced by commit 332070795bd9 ("accel/amdxdna: Enable hardware
> context priority") translates AMDXDNA_QOS_REALTIME_PRIORITY to
> PRIORITY_REALTIME. AIE4 maps the same request to
> AIE4_CONTEXT_PRIORITY_BAND_REAL_TIME.
>
> Neither path requires an additional privilege check, so an
> unprivileged caller with access to the accel node can request the
> firmware's real-time scheduling class.
>
> GPU drivers keep elevated scheduling priorities for privileged users,
> for example commit 5f7762042f8a ("drm/panthor: Restrict high
> priorities on group_create") requires CAP_SYS_NICE or DRM master. An
> accel node has no DRM master, so require CAP_SYS_NICE for real-time
> contexts and return -EPERM otherwise. AMDXDNA_QOS_HIGH_PRIORITY is
> what AIE2 uses when no priority is given, so it is left alone.
>
> Found with a static analysis tool and checked by hand.
>
> Fixes: 332070795bd9 ("accel/amdxdna: Enable hardware context priority")
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> This is an RFC because I can't tell from the driver how the firmware
> schedules real-time contexts against the others, and because it is a
> policy choice:
>
> - The check applies to the requested priority on all devices. It also
>    rejects explicit REALTIME requests on AIE2 firmware without
>    AIE2_PREEMPT, where those requests used to fall back to HIGH.
> - I only restricted REALTIME. On AIE4, HIGH maps to the focus band,
>    which is above the default NORMAL; if that should need CAP_SYS_NICE
>    too, I can add it.
>
> The missing privilege check for AIE4 REALTIME contexts was also raised
> during review of the firmware 6.0 support patch:
> https://lore.kernel.org/all/sashiko-outbox-166174@kernel.org/
>
> Found by code inspection; compile tested only (W=1, sparse), not tested
> on hardware.
> ---
>   drivers/accel/amdxdna/amdxdna_ctx.c | 9 +++++++++
>   1 file changed, 9 insertions(+)
>
> diff --git a/drivers/accel/amdxdna/amdxdna_ctx.c b/drivers/accel/amdxdna/amdxdna_ctx.c
> index 341392139bab..97ef6f2a4f32 100644
> --- a/drivers/accel/amdxdna/amdxdna_ctx.c
> +++ b/drivers/accel/amdxdna/amdxdna_ctx.c
> @@ -11,6 +11,7 @@
>   #include <drm/drm_gem_shmem_helper.h>
>   #include <drm/drm_print.h>
>   #include <drm/gpu_scheduler.h>
> +#include <linux/capability.h>
>   #include <linux/xarray.h>
>   #include <trace/events/amdxdna.h>
>   
> @@ -246,6 +247,14 @@ int amdxdna_drm_create_hwctx_ioctl(struct drm_device *dev, void *data, struct dr
>   		return -EFAULT;
>   	}
>   
> +	/* Reserve real-time priority for privileged callers */
> +	if (hwctx->qos.priority == AMDXDNA_QOS_REALTIME_PRIORITY &&
> +	    !capable(CAP_SYS_NICE)) {
> +		XDNA_DBG(xdna, "Real-time priority needs CAP_SYS_NICE");
> +		kfree(hwctx);
> +		return -EPERM;
> +	}
> +
Reviewed-by: Lizhi Hou <lizhi.hou@amd.com>
>   	hwctx->client = client;
>   	hwctx->fw_ctx_id = -1;
>   	hwctx->num_tiles = args->num_tiles;
>
>
>
>
