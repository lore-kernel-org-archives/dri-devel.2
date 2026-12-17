Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3DAB606A685
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5jVrEt8F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6357610E613;
	Thu, 17 Dec 2026 21:13:02 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012046.outbound.protection.outlook.com
 [40.107.200.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABD0410E613
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 21:12:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qOjqmu7ShtPqUaeX+3xrwxMKC7dL1KVsLGs/V5TuWjt5ownxZkw3TcMoWXNrbQ75kFVv4zmDePlLDZ4hVAlbONg1RxqJtq52Sy5SXFI01Hv1vS9/eAzkqr0EGb4o/HFqMjFke7d14JAe3Elavq4OesmaxwMT8RdzXA29TlT7X+onE3d/aWNUChphq7Md6e6uxbQu0ZgGm1wnPLF0B/cmAyZHlODzYy1kT/5n/wPL+V7GDLBeSRzewcw2CGjJMWngHf6qoNysQ8xU8GOZaTVYrUe1JUwUX0CCWmVu1Cmg9k9Zxq55axqtJmBcsrnBWFnJhGofRUQZmKQv1hKtw8v7LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9BzrxoZ6oWqsD61JCItgBDfD/0+h/yUNCSzxQeKF4mg=;
 b=TEl1pzhONbZx9XYb6lJx2d0XkoatXgj4mZEI4cdPGFsCSgDMqJ/8zPkxOr7IzuMgLiM84prmVALNfAJZ6t7KytrXFtenEhRLg0W9mKh6L67SF8mPhtdWQGAiKTtAqs48kDXW5SD+Cg8+1Rflk7nipdzYtZ9K8oAo34UQhBwHplb5ljK+1FL1Eb+ylLrqwe//TLiq9IRXEZvaug+oZHGuz4nqZ7SC3WC5oDzynQpeqBPOxj0rjgnL9o0kM6YEBykEvp2gDnlLEorwU0K6OIDvrT5xxWSSOZ5OCKqjfmgU+nUv/xcWibJfBpXflt0uGrd1XHCqCEF4mPfkvdpsqAlIaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=163.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9BzrxoZ6oWqsD61JCItgBDfD/0+h/yUNCSzxQeKF4mg=;
 b=5jVrEt8FD1WrKp+VC+czSDdec9WQ4aCJIQUcShvsVlNA/J2TjOjJd12CxkKB2ke3kuw+bTW5MK6QZWTu2CXwWcjg/qnlVCs1o/hdLpjmsU+70TFuje04DHzfTZs3wtWtxsLl59bezfIgVeRY+w0iuGjbaU2u9m1ECl4Vwd4aTeU=
Received: from PH8PR07CA0024.namprd07.prod.outlook.com (2603:10b6:510:2cd::8)
 by SA1PR12MB6703.namprd12.prod.outlook.com (2603:10b6:806:253::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 21:12:43 +0000
Received: from BY1PEPF0001AE1C.namprd04.prod.outlook.com
 (2603:10b6:510:2cd:cafe::8f) by PH8PR07CA0024.outlook.office365.com
 (2603:10b6:510:2cd::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 21:12:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BY1PEPF0001AE1C.mail.protection.outlook.com (10.167.242.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 21:12:39 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 15:12:39 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 13:12:39 -0800
Received: from [172.19.71.207] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 15:12:38 -0600
Message-ID: <116e9067-72e2-96b6-be81-e2182b215cfb@amd.com>
Date: Thu, 17 Dec 2026 13:12:38 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.11.0
Subject: Re: [PATCH v2] accel/amdxdna: Fix hwctx use-after-free in
 amdxdna_cmd_submit()
Content-Language: en-US
From: Lizhi Hou <lizhi.hou@amd.com>
To: ZiYue Luo <yyymoon3@163.com>, <mamin506@gmail.com>, <ogabbay@kernel.org>
CC: <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
References: <20261212064524.165914-1-yyymoon3@163.com>
 <aa655d0b-8884-c8a3-112b-76ecb8afa86d@amd.com>
In-Reply-To: <aa655d0b-8884-c8a3-112b-76ecb8afa86d@amd.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE1C:EE_|SA1PR12MB6703:EE_
X-MS-Office365-Filtering-Correlation-Id: cc8ee9f2-c945-47c0-d3f7-08df5c827b70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|36860700016|376014|23010399003|22082099003|18002099003|261009223027099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261022075727099003|261026121527099003|11063799006|5023799004|4143699003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: n+96W1mBudbWuhyH4qr3khjjCZJEy9ovdnEjw6+IUP7yPTJdAhUERy0cMZyS87ln+HNs5MlDvLu4hjR0929o5C6oozF7f2/l9t0wfi9SXpVA9xkxE93LJvu6Txe6Pw9T00180U5Kcc3S0xGZvcb+rLjqZ0dbSTJIgLSzqK2x83h85gvE4qVgygvuOXfcJ3xfrm0767VoJxzR8Bc12RDBs79sAVaaPHloztjQ3tLNQQCi5XGr5f26Jst4hJrtMwaNdwKDiXQcwCua9Gvn3ut2bqtyTEjKiTAP76+sf73Nr3lfHpkr2q0TwSotI15lG6AmFpjzYpiHn8p6PydgPWGetJ3iBgZG26oGOgRwTAXES5CGh0RvqyrY9em31Ay4mI/euq5KEf5Jxtcrs7stLBnDDVkLyDxvejLRt1RKARfQgzCtDeSsix0aMOHMCn6B7jCFJuD3HOeX7glSbSvJCP4SfmaMQ+0438+kIcbVNnYd9lxBR3+KRZcvCvOwkpVdX+J8ZbpMR2Zxu5DXm++NhEFiyAQPO/YA7uwhhuJV9J2RFuxC20TbliEAoNBmEc9g65rZ+uZxXxQ2wPSzIv5Na0ddATUjxRHaHU8qjv/Clt65ow7EZVY69hYU3xESPSMPhzQ/Xs7nVhJk2JssTerjtoGPjL93ScqhP8qZygIjp8K7rj8POjbqpciFurJjiVIanygmMNu1q2w1crozYv74VEY13Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(23010399003)(22082099003)(18002099003)(261009223027099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(11063799006)(5023799004)(4143699003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Qt3a4SHrRGCevMjuH0d1OAOgnBAes4ddN9UsPTHzr9noL0NGFdARxIy+21wSKXpqbqzhjZwgI7LDnc9kB8mINSQ5i9Sjj5Kdc3SLF+21T1bqLtLYtMd1RGFCh9gE3SZeCtf55n7wWzSYdeR5g1BNyXWB/BCJjdPtqHu5FgFV+BZFyYOY+S5fdVJ9fTS1Zpk0LbU/NNJzaB5MfJ1M6v9BraFYBfzeUiYadkwLRJWHIRaS+F9uLM6U/jsPwv3L55jwUUc7cZD1iMrHFceZLfTV/3LgEiYnzlJfXbTbgn7aMzyjdzqL3vra5edljof2bsv6N19ClOCHRU+LoiJTQHImEmN5+zqO1rMZcaTkRjGsLk0Or0Q4oylOyy5fVM9MhRcB0S4P7guDshmBX+Ryt+dDynFZURDoWJIrsvYpHosg3vqOqqMQWW5pzO1TGozif7nD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:12:39.5388 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cc8ee9f2-c945-47c0-d3f7-08df5c827b70
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0001AE1C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6703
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

Applied to drm-misc-fixes

On 12/15/26 13:58, Lizhi Hou wrote:
>
> On 12/11/26 22:45, ZiYue Luo wrote:
>> From: Ziyue Luo <yyymoon3@163.com>
>>
>> In amdxdna_cmd_submit(), trace_amdxdna_debug_point(hwctx->name, *seq,
>> "job pushed") is called right after 
>> srcu_read_unlock(&client->hwctx_srcu,
>> idx).
>>
>> Once srcu_read_unlock() returns, a concurrent
>> DRM_IOCTL_AMDXDNA_DESTROY_HWCTX ioctl running 
>> amdxdna_hwctx_destroy_rcu()
>> can pass synchronize_srcu(), tear down the hardware context, and free 
>> both
>> hwctx->name and hwctx. Tracing hwctx->name after unlocking SRCU 
>> therefore
>> causes a use-after-free.
>>
>> Move trace_amdxdna_debug_point() before srcu_read_unlock() so 
>> hwctx->name
>> is accessed while still protected by the SRCU read-side critical 
>> section,
>> which is safe since trace_amdxdna_debug_point() does not sleep.
>>
>> Fixes: aac243092b70 ("accel/amdxdna: Add command execution")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Ziyue Luo <yyymoon3@163.com>
>> ---
>> v2:
>> - Drop inaccurate reference to amdxdna_drm_wait_cmd_ioctl() from the
>>    commit message. (Sashiko)
>>
>> Note: This issue was identified during an AI-assisted static code audit.
>> The full call chain and preconditions (including 
>> amdxdna_hwctx_destroy_rcu()
>> freeing hwctx->name and hwctx after synchronize_srcu(), and the 
>> tracepoint
>> being safe inside the SRCU read-side critical section) were manually 
>> traced
>> and verified against drm-misc-fixes and torvalds/linux. 
>> Compile-tested on
>> x86_64 with W=1 and checked with Sparse (C=2); no hardware runtime 
>> testing
>> was performed.
>>
>>   drivers/accel/amdxdna/amdxdna_ctx.c | 3 ++-
>>   1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/accel/amdxdna/amdxdna_ctx.c 
>> b/drivers/accel/amdxdna/amdxdna_ctx.c
>> index 888e857ec..0a8ac086b 100644
>> --- a/drivers/accel/amdxdna/amdxdna_ctx.c
>> +++ b/drivers/accel/amdxdna/amdxdna_ctx.c
>> @@ -659,6 +659,8 @@ int amdxdna_cmd_submit(struct amdxdna_client 
>> *client,
>>       if (ret)
>>           goto put_fence;
>>   +    trace_amdxdna_debug_point(hwctx->name, *seq, "job pushed");
>> +
>>       /*
>>        * The amdxdna_hwctx_destroy_rcu() will release hwctx and 
>> associated
>>        * resource after synchronize_srcu(). The submitted jobs should be
>> @@ -666,7 +668,6 @@ int amdxdna_cmd_submit(struct amdxdna_client 
>> *client,
>>        * For here we can unlock SRCU.
>>        */
>>       srcu_read_unlock(&client->hwctx_srcu, idx);
>> -    trace_amdxdna_debug_point(hwctx->name, *seq, "job pushed");
> Reviewed-by: Lizhi Hou <lizhi.hou@amd.com>
>>         return 0;
