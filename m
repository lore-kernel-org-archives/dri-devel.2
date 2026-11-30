Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A32606A32E
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VbO+uqvf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D6BB610E0D9;
	Mon, 30 Nov 2026 21:36:54 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013018.outbound.protection.outlook.com
 [40.93.201.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F225E10E162
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 21:36:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FqeBfShS5Z0Isqk66Vl9Mdl2nwI+UBxPKBafm+b2pb5hK7Z5StyVT7AEU+wbdeCYIzsVCiF6Q7Xa9k4SPTk1WRo82Pfn52O+q2jUtf3WR7ciNyhReHdH4pqZGB3U9MkHot8guRXid/rFhxhpV+WFDa6vvpPl9lLn8zCvMC4XbjzFS94hFZZpscfnhu6OB03sA8uSO5/hX3S85eiyuc5ck/6arjBbSO9eyYGDj/pI19PRo0cbVpMubG7X57kS5tX3LJhXXe96j5S0SN960g39fQTU/FO/Z126emLQ7DXdiPgZx9rCRZGDuVdmWWOEwMWckmJ09rcoYCPsePhvn5qfTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ab9Z+3ECr0fFRtlqykOxw8K8XT2rfV0tbeNO7zIZAbA=;
 b=LQh//xkqTVSNkcwz0wM+SHBRRzGVJMA1Q+e78Pst+SfQ05Zu5QvICWqNuAhBCC/Ak9KOjxtmVt9OpK/50HQP6WbuXZbkOmi3Mu2YcznupSUsXrkr19Sooyz3htb0iXPToNalrazn/t3wwlKIa/M1RbiJlYCZXOK4z8/25f0nksSu/OGWcyBCz8bqQrhFD21dKW7HxAVGNmftjRfCpzJYsN7Ww4KIXRo5BscjKOyTYj8EphQ4cCgTse0FEJRxW3E0Q7I7RySptBC7NfIpvZZ+vVwY7Pk6C4nlweVFkOM99/+N7DuMI87Qbwr7M8LDxz6Dq0axFWATIdDD2xqeBHu/Zg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=126.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ab9Z+3ECr0fFRtlqykOxw8K8XT2rfV0tbeNO7zIZAbA=;
 b=VbO+uqvf/curjSwSGJODANXIB0sEjCEueZF5Ae516EjslTIX//++oZ39LUN0M+KwFFhwchykjicCz4KECaTGOUwXfUI9O0L4RWh8rK4L5cVSacndF29Acg6PCOTmwVpaEZLC6cAWJ/X5cnpyiAzDC6EPi4T0PowAJZ/dtIoWG3E=
Received: from DS7PR05CA0080.namprd05.prod.outlook.com (2603:10b6:8:57::18) by
 CY8PR12MB7540.namprd12.prod.outlook.com (2603:10b6:930:97::15) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.13; Mon, 30 Nov 2026 21:36:42 +0000
Received: from CH3PEPF00024581.namprd04.prod.outlook.com
 (2603:10b6:8:57:cafe::82) by DS7PR05CA0080.outlook.office365.com
 (2603:10b6:8:57::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon,
 30 Nov 2026 21:36:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH3PEPF00024581.mail.protection.outlook.com (10.167.252.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 21:36:40 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 15:36:40 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 15:36:40 -0600
Received: from [172.19.71.207] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 15:36:40 -0600
Message-ID: <ea50e9fe-1240-2699-e298-dd0520ab3037@amd.com>
Date: Mon, 30 Nov 2026 13:36:39 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.11.0
Subject: Re: [PATCH] accel/amdxdna: Fix NULL pointer dereference and u32
 underflow in aie2_message
Content-Language: en-US
To: Bilal Hashim <AeeSec@126.com>, Min Ma <mamin506@gmail.com>, Oded Gabbay
 <ogabbay@kernel.org>
CC: <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
References: <20261128140537.1325-1-AeeSec@126.com>
From: Lizhi Hou <lizhi.hou@amd.com>
In-Reply-To: <20261128140537.1325-1-AeeSec@126.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF00024581:EE_|CY8PR12MB7540:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c31f17d-951a-452c-2efe-08df4f2a0588
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|261021123027099003|261026130827099003|261102123227099003|261021135927099003|261021121427099003|261026140227099003|261026121527099003|261021133027099003|261028144727099003|10067099003|261022105027099003|261022113327099003|261021130227099003|261026135527099003|261022115727099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: hhsAJPLykOxW+dV1SN9zpw8qxSd+f7bHLUg3HmoY8J2vqsrFsb56ybh5q8RNRsbBFpDQY9RipVt1DJ5gKEK8IPrKDLH41444u36sgOu+B7PwP/Hl6zWeKdNM68YxHiXFFDm5SsYYZK4qa7g9SdDWV6bEF+Bx9mRIpvLhf2cOQhMxt/4BXhzYJ72bPSxEpr849gaRmQ9FqYbI2lsQwtShxKapUYBBFBLJudQHAGRb/020LKJDDQZNyxnPp/FdKXkzUnhwnq2HB2gzg56sRJPB3RMNswEDBZZPa1w6+c81lZitJVJzTuLQ5ISztikGxNRTQ53UXNimScNM4nb8SesEioIbW+5cR9n1PxQlmHXw2nt3DF0BWrbA+GWPciJ9ex2yXREdGM+BK6owiBa4D1Lm/YHIlw+EBQG46vaC3AymnBm77d5oaMbkk/ewEC5oFy7VAoDq0Q+5217xXXzX1AqLa8Ypp1h5wh4tN99uMVuJ5+WLqR1DBp5SPoVXYpP4RL2hP68uzJC6YSqOT9xue+Cx+xb0FRBP6XKhCZ4RpEUUtigbELYpLYCAZEWmcEJXtTJBAUkgjpKnTWD4lk8Mwqr6vHEg8NSJQFURjrMICWLTQT3jJafoCHX4R3zMu235XOK9XL+JHeUxxeFcQ2XFevaWBcoBpZP3BaxkWe51mpS57UZ9AbSPn7BsXbXpnxcFadLgQeqID5ouORDHSfQyWLEzFg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261021123027099003)(261026130827099003)(261102123227099003)(261021135927099003)(261021121427099003)(261026140227099003)(261026121527099003)(261021133027099003)(261028144727099003)(10067099003)(261022105027099003)(261022113327099003)(261021130227099003)(261026135527099003)(261022115727099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: r4yVBZK3mDmQ3hQIXBSkba+6YPeNVo+Ti0pEviF8rT57IckGAtTv7Kzr70USKOfEwT27XXck2U/oGwHqqeSFJ3Erg/olS7p51C3yF2tWBucbdtyWeTdqb3GOTP3//MP4FVilPFjpktUzqQor1EW6txNiZlmw7WYU+vRpIJgfxpGrftLCN0+RH/fPTM+mwmoa3Zu7/KSygkAE2fNgT+HHL2dxSlpBXh15BFk7aWISoOY0a8rE3vhO1bxilE0AfDVvK+arTa9zE4G+ZW0ECULT3dH78n4hhV4NsX7qzVp1eAE8Y7iYka4TzjUXSG5/yH2ViGXCO0GKBIv/yHkC6FdUxKiS6HHKbMZM+6FcSA3L3AoQRarVZrAOcFG2A4WjA8D+hH//NhhIbASFTK77d/f0yL96aqCPqvZZbVHB9MGo6ZRPRoJDW6lmyW0Vg60f5+Wo
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 21:36:40.9664 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c31f17d-951a-452c-2efe-08df4f2a0588
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF00024581.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7540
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


On 11/28/26 06:05, Bilal Hashim wrote:
> amdxdna_cmd_get_payload() returns NULL and sets *size = 0 when the
> user-supplied command header in the shared command BO has an invalid
> AMDXDNA_CMD_COUNT (for example, count <= num_masks or exceeding the BO
> size), or if amdxdna_gem_vmap() fails.
>
> However, the eight command payload helpers in aie2_message.c do not
> check the return value of amdxdna_cmd_get_payload() for NULL before
> dereferencing it or passing it to memcpy():
>
> 1. In aie2_init_exec_dpu_req():
>     - `if (cmd_len - sizeof(*sn) > sizeof(dpu_req->payload))` performs an
>       unsigned 32-bit subtraction (`u32 cmd_len - sizeof(*sn)`). If
>       `cmd_len < sizeof(*sn)` (for instance, `cmd_len == 4`), on 64-bit
>       architectures `sizeof(*sn)` is `size_t`, so `(size_t)cmd_len -
>       sizeof(*sn)` wraps around and is rejected, unless `cmd_len` is 0
>       (when `sn == NULL`) or if `sn` is dereferenced when `cmd_len` is
>       valid for the check on 32-bit platforms. More importantly, when
>       `cmd_len < sizeof(*sn)` or `sn == NULL`, `cmd_len < sizeof(*sn)`
>       is not explicitly checked first.
> 2. In aie2_init_exec_cu_req(), aie2_cmdlist_fill_cf(), and
>     aie2_cmdlist_fill_npu_cf():
>     - When `amdxdna_cmd_get_payload()` returns `NULL` with `cmd_len == 0`,
>       the size check (`cmd_len > ...` or `*size < sizeof(...) + cmd_len`)
>       passes, and if `amdxdna_cmd_get_cu_idx()` succeeds (because the CU
>       mask word in the command BO is non-zero), `cmd` (`NULL`) is passed
>       to `memcpy()`, or in future/non-zero paths dereferenced directly.
> 3. Similarly, in aie2_cmdlist_fill_dpu(), aie2_cmdlist_fill_npu_dpu(),
>     aie2_cmdlist_fill_npu_preempt(), and aie2_cmdlist_fill_npu_elf(),
>     checking `!sn` / `!pd` right after `amdxdna_cmd_get_payload()` makes
>     the error handling explicit and consistent with
>     aie2_cmdlist_multi_execbuf().
>
> Add explicit NULL checks after every amdxdna_cmd_get_payload() call and
> check `cmd_len < sizeof(*sn)` in aie2_init_exec_dpu_req() before
> subtracting `sizeof(*sn)`.
The commit message doesn't match the code. All eight call sites are reached
via aie2_init_exec_req() / aie2_cmdlist_fill_slot(), both of which call
amdxdna_cmd_get_op() first that vmaps the BO and returns ERT_INVALID_CMD
on failure, so the vmap in amdxdna_cmd_get_payload() always hits the cached
abo->mem.kva. The only NULL return left is the bad-AMDXDNA_CMD_COUNT path,
which sets *size = 0, and every site that dereferences the pointer already
rejects cmd_len == 0 via cmd_len < sizeof(*sn).

The cmd_len - sizeof(*sn) subtraction promotes to size_t and wraps to a huge

value, which makes the check reject the command. That's the safe direction,

not an underflow bug.


Lizhi

>
> Signed-off-by: Bilal Hashim <AeeSec@126.com>
> ---
>   drivers/accel/amdxdna/aie2_message.c | 18 ++++++++++++++++--
>   1 file changed, 16 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/accel/amdxdna/aie2_message.c b/drivers/accel/amdxdna/aie2_message.c
> index 8fa123456789..9ab234567890 100644
> --- a/drivers/accel/amdxdna/aie2_message.c
> +++ b/drivers/accel/amdxdna/aie2_message.c
> @@ -556,7 +556,7 @@ static int aie2_init_exec_cu_req(struct amdxdna_gem_obj *cmd_bo, void *req,
>   	void *cmd;
>   
>   	cmd = amdxdna_cmd_get_payload(cmd_bo, &cmd_len);
> -	if (cmd_len > sizeof(cu_req->payload))
> +	if (!cmd || cmd_len > sizeof(cu_req->payload))
>   		return -EINVAL;
>   
>   	cu_req->cu_idx = amdxdna_cmd_get_cu_idx(cmd_bo);
> @@ -578,7 +578,7 @@ static int aie2_init_exec_dpu_req(struct amdxdna_gem_obj *cmd_bo, void *req,
>   	u32 cmd_len;
>   
>   	sn = amdxdna_cmd_get_payload(cmd_bo, &cmd_len);
> -	if (cmd_len - sizeof(*sn) > sizeof(dpu_req->payload))
> +	if (!sn || cmd_len < sizeof(*sn) || cmd_len - sizeof(*sn) > sizeof(dpu_req->payload))
>   		return -EINVAL;
>   
>   	dpu_req->cu_idx = amdxdna_cmd_get_cu_idx(cmd_bo);
> @@ -623,6 +623,8 @@ aie2_cmdlist_fill_cf(struct amdxdna_gem_obj *cmd_bo, void *slot, size_t *size)
>   	void *cmd;
>   
>   	cmd = amdxdna_cmd_get_payload(cmd_bo, &cmd_len);
> +	if (!cmd)
> +		return -EINVAL;
>   	if (*size < sizeof(*cf_slot) + cmd_len)
>   		return -EINVAL;
>   
> @@ -646,6 +648,8 @@ aie2_cmdlist_fill_dpu(struct amdxdna_gem_obj *cmd_bo, void *slot, size_t *size)
>   	u32 arg_sz;
>   
>   	sn = amdxdna_cmd_get_payload(cmd_bo, &cmd_len);
> +	if (!sn)
> +		return -EINVAL;
>   	arg_sz = cmd_len - sizeof(*sn);
>   	if (cmd_len < sizeof(*sn) || arg_sz > MAX_DPU_ARGS_SIZE)
>   		return -EINVAL;
> @@ -706,6 +710,8 @@ aie2_cmdlist_fill_npu_cf(struct amdxdna_gem_obj *cmd_bo, void *slot, size_t *siz
>   	void *cmd;
>   
>   	cmd = amdxdna_cmd_get_payload(cmd_bo, &cmd_len);
> +	if (!cmd)
> +		return -EINVAL;
>   	if (*size < sizeof(*npu_slot) + cmd_len)
>   		return -EINVAL;
>   
> @@ -731,6 +737,8 @@ aie2_cmdlist_fill_npu_dpu(struct amdxdna_gem_obj *cmd_bo, void *slot, size_t *si
>   	u32 arg_sz;
>   
>   	sn = amdxdna_cmd_get_payload(cmd_bo, &cmd_len);
> +	if (!sn)
> +		return -EINVAL;
>   	arg_sz = cmd_len - sizeof(*sn);
>   	if (cmd_len < sizeof(*sn) || arg_sz > MAX_NPU_ARGS_SIZE)
>   		return -EINVAL;
> @@ -763,6 +771,8 @@ aie2_cmdlist_fill_npu_preempt(struct amdxdna_gem_obj *cmd_bo, void *slot, size_t
>   	u32 arg_sz;
>   
>   	pd = amdxdna_cmd_get_payload(cmd_bo, &cmd_len);
> +	if (!pd)
> +		return -EINVAL;
>   	arg_sz = cmd_len - sizeof(*pd);
>   	if (cmd_len < sizeof(*pd) || arg_sz > MAX_NPU_ARGS_SIZE)
>   		return -EINVAL;
> @@ -799,6 +809,8 @@ aie2_cmdlist_fill_npu_elf(struct amdxdna_gem_obj *cmd_bo, void *slot, size_t *si
>   	u32 arg_sz;
>   
>   	pd = amdxdna_cmd_get_payload(cmd_bo, &cmd_len);
> +	if (!pd)
> +		return -EINVAL;
>   	arg_sz = cmd_len - sizeof(*pd);
>   	if (cmd_len < sizeof(*pd) || arg_sz > MAX_NPU_ARGS_SIZE)
>   		return -EINVAL;
