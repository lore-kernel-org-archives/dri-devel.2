Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8342606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=K4fkLILr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24F1C10F4E5;
	Mon, 30 Nov 2026 22:21:02 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012045.outbound.protection.outlook.com
 [40.93.195.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FC6F10F4E5
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 22:20:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ONxg0mBRG/qqzAM8D+Onloi7v8PBUcvCpAPewaER6OO/Q+Va9rVReBbH9joNAYZm4FXQzgHTPD3V/CVharBv7LDWjGtRm25ikBxN09DdXVFojoiQHtit+EWbMUQ+bZ6iEwVvxQCUV9JIW8AoPa0Im1gnxjij2xa0PD2Bmw/+DVnEHZ7CPd4HzCMUJqruz3RIv0zoMptOojUiMO+NU609h7r6sfb+vzd2LZV6EupJWpiLguXfrzrJKnYZ9JxTSHcKW/wPILtmQDamMr22IiqkDqpAW5s9Cbv8Ow5T4J2Q2V0PvCOp/oAsalpzJUag+TXe4nWnQr1m/1lKnCVxJhM18w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jbEtHbsecvgAZkpYmc4dolBe3b5DHrq/tIweZ710eZM=;
 b=p5/dRZbmX9AidL93rctAZTke6cznJ6oHDOg+QXeODOgpyCXHpzuQknfPiqwmQuyd6afG3iFdtCvdqRX608pybJ0LkQm53zrAA7fzRP9Hs3879CrJJxOsXpTd5mnmUXF/C6WvWhHt7OLrnoKnY+/hORt731RZ31BjSZ7HkTKCECf+n9QUfsiYtplf5TRyf5GS+RvMezDTvukagiBiVv+LZLZDOl3qSoqMLoUIKYQ1sXGgTQEUqa8WjIiPjpr7hkfoH3RN3e0tMmH5TIlczQ92C8IbOWgtj5Ey8qmWR49HMQM7660T56e96vs3wwf+wFHRXDwxIikXOCDQ8e/E4EXe4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=126.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jbEtHbsecvgAZkpYmc4dolBe3b5DHrq/tIweZ710eZM=;
 b=K4fkLILrCfl9Oodjb4kObPfkFXXkOYbneOZjNyRYA7e2gMZSf0pHJUfqeEEappEek0LlARFSfO5/e1TDF777dwEPbW9kgobMOVP7OsfCF1k243n8oDajYeOPVtqrnNoexN37k108koleg8hpSTaIqaMkKZQGdJ0QB/cUE3Xrh3w=
Received: from BL1PR13CA0228.namprd13.prod.outlook.com (2603:10b6:208:2bf::23)
 by LV2PR12MB5944.namprd12.prod.outlook.com (2603:10b6:408:14f::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 22:20:50 +0000
Received: from BN3PEPF00022BCC.namprd03.prod.outlook.com
 (2603:10b6:208:2bf:cafe::53) by BL1PR13CA0228.outlook.office365.com
 (2603:10b6:208:2bf::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon,
 30 Nov 2026 22:20:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF00022BCC.mail.protection.outlook.com (10.167.248.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 22:20:49 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 16:20:48 -0600
Received: from [172.19.71.207] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 16:20:48 -0600
Message-ID: <c8160bac-bd77-a532-3b48-f51cd9277910@amd.com>
Date: Mon, 30 Nov 2026 14:20:48 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.11.0
Subject: Re: [PATCH] accel/amdxdna: Validate command BO size and payload in
 amdxdna_ctx
Content-Language: en-US
To: Bilal Hashim <AeeSec@126.com>, Min Ma <mamin506@gmail.com>, Oded Gabbay
 <ogabbay@kernel.org>
CC: <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
References: <20261128140537.1325-1-AeeSec@126.com>
 <20261128140537.1325-2-AeeSec@126.com>
From: Lizhi Hou <lizhi.hou@amd.com>
In-Reply-To: <20261128140537.1325-2-AeeSec@126.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCC:EE_|LV2PR12MB5944:EE_
X-MS-Office365-Filtering-Correlation-Id: 60853c49-c546-49e3-ec20-08df4f30300f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|4143699003|22082099003|18002099003|261021123027099003|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: mGQiApdm9gpFm2i2AWmIFqZBFr9cbowmq9KFnn98mCVjrOGyG43ZsGzMnEbkfQ2eSyi02SlPNkn2LWIKvTBgCxDcjW2e5nmpvTAOKVqW94d2l3KmqGBjddDJHb1eGzp9H06z7eJ+em/aH83AAwKjvlBzEz9JPOfT97DxiIugZPhzMhA3L8KRToPPOGVkVq1C03SRfx+PT1NiJ/e+AQqHeTi7EJcHF1wkxS2IAZFlZmSt70cx5mEhdnMGRgOaxWNVcVuXsNe2sAgpGb4r71UyZE1gekZhNyabTCOHsM5EPqV9IV2BnrBwJiNY1LSFrL/wl7ozTPRU8UaQvczwzrkHvjqgeySfzzMiVJRgAyMhf6jtzbpgB5lV5PF4PF9s/rQxaljmn7zY/HdGWe37cuUpmK33fsvTuzFJJvVcMIYI8dRw1RUtva5JzKCFB9GUNVutBt/AT+Elk64YDl0nVOepS4PVIkCTC+J7GqchZ6cRYeBzTLL0IejFhSW6FkodvYPXcs8fkH7qSWIEK7lrBhqxfZsDd+JMuQQQLpEpnsmXx9ngNlYYoFfxRP7I1cojOeO+EK/3jwQDioNkY+2p2RG3pTi8jjcv88T0uAqxatLunXAfsbKm8grpWrxZAg8jXZhPTcphBrkFOy6I2UsSFRFnuaPv8M70tXDZJ0rvYF2P66SwLylJe1hakGaG7sqMVPQ00pqsX+1dxDBKTNNgaxfsIw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(4143699003)(22082099003)(18002099003)(261021123027099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: eFjdHiLsYOwPY0qyhJBRq+tTbqenOtFicAiumG3jjP2Bo0BLJaM/ZQIJ9pu0+KncNx9R1Fylo6JZa0FIC69qOrbe+8HTMMQdZoY6SuHInI5lcLb1wg6b72QyXkPW2BvN2rXjgVwKR8zmbH542cdT0X827fy0UAmIINWnczKuQyUewlcSAMHZFBUVtdV9uEGJZ6UUX4QfGw+cIQhPU9rQDKjHcL02XFwJ76Br4RUAEm2Y/R2xd4OKAz4Xn1sFglDz3YbyHXeBZ/j3JhMYGcBHr1EjHo4zKxqm/YdguvFfHLRVPR/7n3xeeLSv7kuoDKBpMJXsh2F4LZqTLfwa1HtLqIJ0w98zzHLuhLzN40pZ9ArvO/GccHlGpQOQXiVJm4Sd3Jc7vju8ztWq068M/WH7GEFeJaA1LnP63IsW5CS3mDWr+xqHXa22HDBN8eybJrYN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:20:49.2835 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 60853c49-c546-49e3-ec20-08df4f30300f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BCC.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5944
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
> Command BOs (`AMDXDNA_BO_SHARE`) are mapped into userspace and their
> contents can be modified by userspace at any time before or during
> command execution. Three helpers in `amdxdna_ctx.c` access `struct
> amdxdna_cmd` fields in the mapped BO without complete bounds checks:
>
> 1. `amdxdna_cmd_get_cu_idx()` computes `num_masks = 1 +
>     FIELD_GET(AMDXDNA_CMD_EXTRA_CU_MASK, cmd->header)` (up to 4 `u32`
>     words) and reads `cmd->data[0..num_masks - 1]` without verifying that
>     `struct_size(cmd, data, num_masks) <= abo->mem.size`.
AMDXDNA_CMD_EXTRA_CU_MASK is GENMASK(11, 10), so num_masks <= 4 and the loop
reads cmd->data[0..3]
> 2. `amdxdna_cmd_set_error()` calls `amdxdna_cmd_get_payload(abo, NULL)`
>     when `amdxdna_cmd_get_op(abo) == ERT_CMD_CHAIN`. Passing `size = NULL`
>     bypasses the payload length validation in `amdxdna_cmd_get_payload()`,
>     and `amdxdna_cmd_set_error()` then writes `cc->error_index` and reads
>     `cc->data[0]` without verifying that the payload is large enough to
>     hold a `struct amdxdna_cmd_chain` with at least one `data` entry.
>     Furthermore, `memset(cmd->data, 0xff, abo->mem.size - sizeof(*cmd))`
>     assumes `abo->mem.size >= sizeof(*cmd)`.
It is true that the payload *length* is not validated on this path. That is
not the same as an out-of-bounds access, which is what matters here.

For ERT_CMD_CHAIN, num_masks is 0, so cc == &cmd->data[0], at offset 4.
struct amdxdna_cmd_chain is 24 bytes plus a u64 flex array, so 
cc->error_index
is a write at offset 12 and cc->data[0] is an 8-byte read at offset 28 --
both comfortably inside a >= 4096-byte mapping. There is no OOB read and 
no OOB write.

sizeof(*cmd) is 4 and mem.size is page-aligned and non-zero at that point.
No underflow is reachable.

> 3. `amdxdna_cmd_get_payload()` only validates `count` against
>     `abo->mem.size` when `size != NULL`. If called with `size == NULL`,
>     it returns `&cmd->data[num_masks]` without checking that the offset
>     lies within `abo->mem.size`.
The returned offset is offsetof(struct amdxdna_cmd, data[0]) + num_masks 
* 4,

which is at most 20. It is always within mem.size.


Lizhi

>
> Harden `amdxdna_cmd_get_payload()`, `amdxdna_cmd_get_cu_idx()`, and
> `amdxdna_cmd_set_error()` by validating the command BO size and payload
> length before reading or writing `cmd->data` and `amdxdna_cmd_chain`.


Lizhi

>
> Signed-off-by: Bilal Hashim <AeeSec@126.com>
> ---
>   drivers/accel/amdxdna/amdxdna_ctx.c | 25 ++++++++++++++++++-------
>   1 file changed, 18 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/accel/amdxdna/amdxdna_ctx.c b/drivers/accel/amdxdna/amdxdna_ctx.c
> index 123456789abc..23456789abcd 100644
> --- a/drivers/accel/amdxdna/amdxdna_ctx.c
> +++ b/drivers/accel/amdxdna/amdxdna_ctx.c
> @@ -117,74 +117,82 @@ void *amdxdna_cmd_get_payload(struct amdxdna_gem_obj *abo, u32 *size)
>   	struct amdxdna_cmd *cmd = amdxdna_gem_vmap(abo);
>   	u32 num_masks, count;
>   
> -	if (!cmd)
> +	if (!cmd || abo->mem.size < sizeof(*cmd))
>   		return NULL;
>   
>   	if (amdxdna_cmd_get_op(abo) == ERT_CMD_CHAIN)
>   		num_masks = 0;
>   	else
>   		num_masks = 1 + FIELD_GET(AMDXDNA_CMD_EXTRA_CU_MASK, cmd->header);
>   
> -	if (size) {
> -		count = FIELD_GET(AMDXDNA_CMD_COUNT, cmd->header);
> -		if (unlikely(count <= num_masks ||
> -			     count * sizeof(u32) +
> -			     offsetof(struct amdxdna_cmd, data[0]) >
> -			     abo->mem.size)) {
> +	count = FIELD_GET(AMDXDNA_CMD_COUNT, cmd->header);
> +	if (unlikely(count <= num_masks ||
> +		     struct_size(cmd, data, count) > abo->mem.size)) {
> +		if (size)
>   			*size = 0;
> -			return NULL;
> -		}
> -		*size = (count - num_masks) * sizeof(u32);
> +		return NULL;
>   	}
> +
> +	if (size)
> +		*size = (count - num_masks) * sizeof(u32);
> +
>   	return &cmd->data[num_masks];
>   }
>   
>   u32 amdxdna_cmd_get_cu_idx(struct amdxdna_gem_obj *abo)
>   {
>   	struct amdxdna_cmd *cmd = amdxdna_gem_vmap(abo);
>   	u32 num_masks, i;
>   	u32 *cu_mask;
>   
> -	if (!cmd)
> +	if (!cmd || abo->mem.size < sizeof(*cmd))
>   		return INVALID_CU_IDX;
>   
>   	if (amdxdna_cmd_get_op(abo) == ERT_CMD_CHAIN)
>   		return INVALID_CU_IDX;
>   
>   	num_masks = 1 + FIELD_GET(AMDXDNA_CMD_EXTRA_CU_MASK, cmd->header);
> +	if (unlikely(struct_size(cmd, data, num_masks) > abo->mem.size))
> +		return INVALID_CU_IDX;
> +
>   	cu_mask = cmd->data;
>   	for (i = 0; i < num_masks; i++) {
>   		if (cu_mask[i])
>   			return ffs(cu_mask[i]) - 1;
>   	}
>   
>   	return INVALID_CU_IDX;
>   }
>   
>   int amdxdna_cmd_set_error(struct amdxdna_gem_obj *abo,
>   			  struct amdxdna_sched_job *job, u32 cmd_idx,
>   			  enum ert_cmd_state error_state,
>   			  void *err_data, size_t size)
>   {
>   	struct amdxdna_client *client = job->hwctx->client;
>   	struct amdxdna_cmd *cmd = amdxdna_gem_vmap(abo);
>   	struct amdxdna_cmd_chain *cc = NULL;
> +	u32 payload_len;
>   
> -	if (!cmd)
> +	if (!cmd || abo->mem.size < sizeof(*cmd))
>   		return -ENOMEM;
>   
>   	cmd->header &= ~AMDXDNA_CMD_STATE;
>   	cmd->header |= FIELD_PREP(AMDXDNA_CMD_STATE, error_state);
>   
>   	if (amdxdna_cmd_get_op(abo) == ERT_CMD_CHAIN) {
> -		cc = amdxdna_cmd_get_payload(abo, NULL);
> +		cc = amdxdna_cmd_get_payload(abo, &payload_len);
> +		if (!cc || !cc->command_count ||
> +		    payload_len < struct_size(cc, data, cc->command_count))
> +			return -EINVAL;
> +
>   		cc->error_index = (cmd_idx < cc->command_count) ? cmd_idx : 0;
>   		abo = amdxdna_gem_get_obj(client, cc->data[0], AMDXDNA_BO_SHARE);
>   		if (!abo)
>   			return -EINVAL;
>   		cmd = amdxdna_gem_vmap(abo);
> -		if (!cmd) {
> +		if (!cmd || abo->mem.size < sizeof(*cmd)) {
>   			amdxdna_gem_put_obj(abo);
>   			return -ENOMEM;
>   		}
>   	}
