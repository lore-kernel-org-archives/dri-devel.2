Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26732606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fEBKrQ7h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82D70112350;
	Tue, 15 Dec 2026 21:58:56 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011010.outbound.protection.outlook.com [40.107.208.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82EEF112349
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 21:58:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HLAu7sLv4ezXSRAACi2M7jduZMMuiEqcFl/BGk8qpZK+R3XmdT4hm0lMQphp1nP+uItU7qJ7F7Mbcxw9TIxsRamsJm8p26k0lH5rCUjuEXigbgUFN0/SdRIP6ZQY4qPAWlBeFobD/SmBlXZuWWd0ldtoib8fLT9HgMGfo1thhCIV9+cr+kN+STgTmdA0TjkaBLiZkfGHNN3OSG7Oq7CIkLSfOzBHnirxdOqmiLpGttVnYMyzpYnqrttxNhZvthdDqHEgRvuu+BTMYG8yy60en27R2j/PWQBjgNPKsm1zEAZBaF09oLunMgnvDK+jzoTzVVGdIaYLWZUXGguOuYOiUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VOx++OZO0hJoKbiJTD0poAhEy7ijaKxWwwoWXOvpsHQ=;
 b=E1iPQ+z84FyvCCcs5z6hRmLyPva9v6Mn29mVcOkRrcshvz+POYrkmMx1srGjlmYaT8A7Y8fCpAnp9pqRkHTl1lmtMEM9zWiwLCO3hNPJDK2xaEfEZTEl5qNiK37H0Vnbb+ToPiLV5mb7FEnwVCf040Ln9D1AL6C55DbyesNTImdHJLzB6GDNQbK8qh+qnYHr0UtW7v7272Y+520lsgaYGwnR54zJTaxQa5FlO1nNhAPNAS1V5myt+ZYRuFuxkQQE8O6vzlEfSA1Ouc/OhZokx3rP2QEI1TszGuMabnGIW1b+Zz9KRTjnve8bBcXhb0FrBNAlJwX3ePWQcgpuBeWszQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=163.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VOx++OZO0hJoKbiJTD0poAhEy7ijaKxWwwoWXOvpsHQ=;
 b=fEBKrQ7hPe/ehwVIHtabDkMH4EnjKdgfsVyRgfxDROvTl4oidn+nas5hMrgPoiQS39+1QXN0vEXXxWQ1ZGk8/qvb9nZCjTeD39h0hKG3r5XZM3/GcKJC2FwAnCiffnoreLjNSkRp04v4HZFa1aGHBjwFdcQrcn6fXcv+s/UZ7lo=
Received: from MN0P222CA0009.NAMP222.PROD.OUTLOOK.COM (2603:10b6:208:531::10)
 by PH8PR12MB999295.namprd12.prod.outlook.com (2603:10b6:510:408::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 21:58:45 +0000
Received: from BN1PEPF0001806F.namprd04.prod.outlook.com
 (2603:10b6:208:531:cafe::11) by MN0P222CA0009.outlook.office365.com
 (2603:10b6:208:531::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:58:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN1PEPF0001806F.mail.protection.outlook.com (10.167.245.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:58:45 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:58:44 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Tue, 15 Dec
 2026 13:58:44 -0800
Received: from [172.19.71.207] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 15 Dec 2026 15:58:44 -0600
Message-ID: <aa655d0b-8884-c8a3-112b-76ecb8afa86d@amd.com>
Date: Tue, 15 Dec 2026 13:58:44 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.11.0
Subject: Re: [PATCH v2] accel/amdxdna: Fix hwctx use-after-free in
 amdxdna_cmd_submit()
Content-Language: en-US
To: ZiYue Luo <yyymoon3@163.com>, <mamin506@gmail.com>, <ogabbay@kernel.org>
CC: <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
References: <20261212064524.165914-1-yyymoon3@163.com>
From: Lizhi Hou <lizhi.hou@amd.com>
In-Reply-To: <20261212064524.165914-1-yyymoon3@163.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF0001806F:EE_|PH8PR12MB999295:EE_
X-MS-Office365-Filtering-Correlation-Id: fb9887d1-0235-4c6c-cd2e-08df5af6970f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|1800799024|36860700016|23010399003|5023799004|56012099006|11063799006|261009223027099003|18002099003|22082099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261026121527099003|261028144727099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: hslHTMc5CwGf5rS5oOACSpWubI73CqQ50xpaDDtim9U8INbzDH72V8xdr17ZqiF5EkZ7aQ6KMebCyUt8rbVk3vD3Ad4US/JuQ/7tA+oWUergkPC1cv+kkiGdi36FKFquzHWzB4pzOjnnXlhIRZ6hojzOKiy+79m5h0YwhEMRveYkHKXtXvqItUHrQQW6sd1JKoO232zUrqAAvZI6BwMqL432t8mQczIf7+xi9nREylI9hGDzk5N2TryX2Gaj+w6DeYyb8M0TjyXYB8909SCADiIUzAGgHVdpTmBUMieeMcGf84aUsMC13ibARk9E7qYcaetG+1BeI50+v4IiHFNsFIck+LT1BzBx89BI3gEzhDZTa1O4wsLFS7rucm58fe3z/2lQ+7uNUTQxNYdw4Qm6VRYak2/UTBf1JhW2JxrVdRKNY2d69pgNygvaYaWEY41Tf0Jto6BioAOVjU5TlJf6oVomaGkXrdBCvvr4ngEKzsFEjDLILH19fQe0HrNK3w5mDulyz3CyoDGV/oeiGk3RvWn2TNjkzF3ee8yij/s9S4HIGpEcVZ63V6dgd0Mdjt8ZKK/RH7pcUI1LaFsWpyuZPOWdwHByprhkTtbkQQYnW/c6qa9G2VxKjOwtsDKeask/m2S5lIicgzcJhe8iy5Ovh6cejlJRiaSVsMww0b+RJbSWRzDLk4g+CgaawL3pd+iB00cmjb2v5LnfjeC6+QxRIQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(1800799024)(36860700016)(23010399003)(5023799004)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HMDtKSkWHHyKCRpGVAYuLkAA39u8lBD5OM6dhL/IOJOs0oZtjQUTPKyR38p67kQjAOb9d09KsoX2tpXNAFvr8bEkyqkvTUdy6Ye1U3JHHKMe1ppSfZ0Ea3BjB8EU5nORVb9dXPjionLqZW0wuzBCHRUmq1C7oif4Vjmu1BbdJbv+8GmEfYmPjSyDSWBdj6eqDOkdjbopX2Q8vxryboamT5LkqvIUxX1mqC2ueNY1O+Ea4j1omf0x+5zrIsNLVJQXIvknRVXsCgZZrlbsEm3KHLBoIZNuS0TGh0dSi5ZweKahIp13yuymVCpmW14+bFTCUk7YeXWwBw0aqSQhiBFgFS41t6JKVe9daIOcb7aZ5V2ZQRC2oQHqvjBJILz2+mvVNUpnqIXpbsbc7Zy7uT233WcJlIh+I30ZGn8Bff6XmfDrP6WKZkxzuYOv73ZtoaT0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:58:45.2326 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fb9887d1-0235-4c6c-cd2e-08df5af6970f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF0001806F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB999295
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/11/26 22:45, ZiYue Luo wrote:
> From: Ziyue Luo <yyymoon3@163.com>
>
> In amdxdna_cmd_submit(), trace_amdxdna_debug_point(hwctx->name, *seq,
> "job pushed") is called right after srcu_read_unlock(&client->hwctx_srcu,
> idx).
>
> Once srcu_read_unlock() returns, a concurrent
> DRM_IOCTL_AMDXDNA_DESTROY_HWCTX ioctl running amdxdna_hwctx_destroy_rcu()
> can pass synchronize_srcu(), tear down the hardware context, and free both
> hwctx->name and hwctx. Tracing hwctx->name after unlocking SRCU therefore
> causes a use-after-free.
>
> Move trace_amdxdna_debug_point() before srcu_read_unlock() so hwctx->name
> is accessed while still protected by the SRCU read-side critical section,
> which is safe since trace_amdxdna_debug_point() does not sleep.
>
> Fixes: aac243092b70 ("accel/amdxdna: Add command execution")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziyue Luo <yyymoon3@163.com>
> ---
> v2:
> - Drop inaccurate reference to amdxdna_drm_wait_cmd_ioctl() from the
>    commit message. (Sashiko)
>
> Note: This issue was identified during an AI-assisted static code audit.
> The full call chain and preconditions (including amdxdna_hwctx_destroy_rcu()
> freeing hwctx->name and hwctx after synchronize_srcu(), and the tracepoint
> being safe inside the SRCU read-side critical section) were manually traced
> and verified against drm-misc-fixes and torvalds/linux. Compile-tested on
> x86_64 with W=1 and checked with Sparse (C=2); no hardware runtime testing
> was performed.
>
>   drivers/accel/amdxdna/amdxdna_ctx.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/accel/amdxdna/amdxdna_ctx.c b/drivers/accel/amdxdna/amdxdna_ctx.c
> index 888e857ec..0a8ac086b 100644
> --- a/drivers/accel/amdxdna/amdxdna_ctx.c
> +++ b/drivers/accel/amdxdna/amdxdna_ctx.c
> @@ -659,6 +659,8 @@ int amdxdna_cmd_submit(struct amdxdna_client *client,
>   	if (ret)
>   		goto put_fence;
>   
> +	trace_amdxdna_debug_point(hwctx->name, *seq, "job pushed");
> +
>   	/*
>   	 * The amdxdna_hwctx_destroy_rcu() will release hwctx and associated
>   	 * resource after synchronize_srcu(). The submitted jobs should be
> @@ -666,7 +668,6 @@ int amdxdna_cmd_submit(struct amdxdna_client *client,
>   	 * For here we can unlock SRCU.
>   	 */
>   	srcu_read_unlock(&client->hwctx_srcu, idx);
> -	trace_amdxdna_debug_point(hwctx->name, *seq, "job pushed");
Reviewed-by: Lizhi Hou <lizhi.hou@amd.com>
>   
>   	return 0;
>   
