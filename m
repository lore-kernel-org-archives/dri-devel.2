Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B86606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=c2vjr9Nv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D1DE10E184;
	Mon, 14 Dec 2026 22:34:37 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013071.outbound.protection.outlook.com
 [40.107.201.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29CE110E184
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:34:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hSdenJp3nLN5EdNWkYG6R1qTFCT73ehh1QVRD42I5sluul//hR0nP2kR1IoXrQQsGGoJUa+EECpenDXvSx7gQ7MQRh0tyfTjRbz0+GMviuYjBIvLWKaksHB1O3kVg0e+JDlUmONbPAXpzOIfBs8wXI5ncRRbxyBraArevp1alBKSycEJh92PfaAH/TSojBfeO9Q/Q8wbLoKcgM8JdRo6BECPgrhlDGkghFClVvY/Ss7mMn4GWSldPJVXY1eYizFQ4xHVQurnGbPUBeMU00lzcUCCx3BHy78cBipR44NmxtTfLFYS1g4iLNJGIFCvMPHz7Q4pbOc6NXmdAUQvkleVeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FwNFhMpzS8vX6w+jFDg+PehN172pO6xLVquXMNnGtF8=;
 b=xztTaUdrl+ayfX+ilcQc24aSj2XTiUdtkSuVqdWXMGAki7XkEPPay7Sjg9gVxgW7ETO5AAGcBOjoaBjTOKddoIY8gKj7bW4ctMkt8DftF7QwpI9S8VxpjEjR07omAzrrQFKirdPCJrKAIhUyG/+Pyq9yD/cvY5UU/KoZaUieyBxK8UUkMkEnCtgfHXnkrv1MMUJXnGjq8NGNq3lsXh+jZ4ZVABBfv38qyqTQOrWzYigfTD2f4MaaOGtZtwaM1r3VGdXDq39+doZxIpYlbnrrLKMVCalBMNFDmgT2iMWFe37mF0sBhg6+80msdflLsTKlbWuWnKnV4M9Pj+y0za6Z0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FwNFhMpzS8vX6w+jFDg+PehN172pO6xLVquXMNnGtF8=;
 b=c2vjr9NvxbJ0lwH2aYSBY9aQ5tFI6T8na9zc4gElKRxC9RUUZNnq2OV50QYTnEYhG0bYR4xzWFNT4HWRGss7i9joRWOswQ3zrdL8Pn9AXtpRN37nVSdnpapLbIzcS6bBPQBX2ynkr3sxt++sijGjoY2vvQ5Cqs7fD0O2QDtPKms=
Received: from SJ0PR03CA0214.namprd03.prod.outlook.com (2603:10b6:a03:39f::9)
 by LV3PR12MB9354.namprd12.prod.outlook.com (2603:10b6:408:211::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Mon, 14 Dec
 2026 22:34:26 +0000
Received: from SJ1PEPF000026C8.namprd04.prod.outlook.com
 (2603:10b6:a03:39f:cafe::a) by SJ0PR03CA0214.outlook.office365.com
 (2603:10b6:a03:39f::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 22:34:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000026C8.mail.protection.outlook.com (10.167.244.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 22:34:25 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 16:34:25 -0600
Received: from [172.19.68.128] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 16:34:24 -0600
Message-ID: <5e6ea8b2-a86b-4e2a-8a0f-847f91f55222@amd.com>
Date: Mon, 14 Dec 2026 14:34:24 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V1] accel/amdxdna: Abort in-flight jobs after the firmware
 context is gone
To: Lizhi Hou <lizhi.hou@amd.com>, <ogabbay@kernel.org>,
 <quic_jhugo@quicinc.com>, <dri-devel@lists.freedesktop.org>,
 <mario.limonciello@amd.com>, <karol.wachowski@linux.intel.com>
CC: <linux-kernel@vger.kernel.org>, <sonal.santan@amd.com>
References: <20261214221922.1317222-1-lizhi.hou@amd.com>
Content-Language: en-US
From: Max Zhen <max.zhen@amd.com>
In-Reply-To: <20261214221922.1317222-1-lizhi.hou@amd.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C8:EE_|LV3PR12MB9354:EE_
X-MS-Office365-Filtering-Correlation-Id: efe81ade-f4cb-40a8-8013-08df5a326855
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: ZNCO4lQkkmlCbdYYzB6uOD/buUKGgb+NihhNcW7vWWyZxHxC41Vt3OemFXeWdHKRGO6bRT2gYYapRHXKGgSYwGWc+fzG9UWdSiaSZL92zS3SZAibIoh7QHk0QjGvQvZw8xxEWrZV4HrYC4Rd0ndcPNornMsnUgWtHSRlyI9KlVfvsLS0FdAUZMjCsXtCC5eeZHp3Jzl0V3RdzZqvWg0RmNe4fZ52ic7DlkeSem/BLsy5342G0hJoO7D8qXreAAQP2Xd47CFcK2DwLKI3vk2CxOVm0eQBeSVgDUfdr5js4DFsrxk+EUKSZawdA8i4OGIQHO7bVTwcJl3HdTdRno7v5BP+2d/2BwDqSHu31ZoWVE6iEfYmK9GbWhCRzj5xtlw9KLIXBronn1HREbVPimUQcSb6wICnwKQtASndtHAbUlKbkvnYx8iLOuOLLB7nMXPghJ5W8qXhp9VfVGDiAR7MLLsN95ftPMl8MC7+BKc/ELnGPRH0IWzkRTIlX8GbbmwqxkLlLAHSjPy2PPo2eoLrf8XSXKWdaZwHVAim1HS1PQPiIMVAmzte/6iy7F4damL/F3AppQrn+3EM7bZH2f646Ek6U7QmLaB9jhcRRPl4pnESHCF0uYV+omESYliwFyvnOyppco2jRfovDUgmYiSTf5+Si64o+rS9wnJ0NUMi5b566JADXidOYyKRGq2aFZkCt1AHAbFGPwSSSid0GyGspg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YHDCibxoveX6Gr85uDMVYIE0ES/dKX+4D7o4X/W40assDq3cVG8YcuHGNlXhy21L/IprjGK1uJ26V0JY31gill6b2m7bEy/zoGaiKZfIsVZzVlILvCdXoiemTadMeLN5GtzozDOnY49CChVsw70nuUq3/wOPwMbK5Lk0pPvLtJWzVUa/oR0LyTXQ0xgzPFCruN0H5XtFOe3ixgdWdKkkJmphVl7AP27CPabkrTWrJ8vRLKtKH8o4vdLezwDoQsrCdtBjeL/vyKLfuppylZaS8NlK/RoqrLKU3Wgb0zi2LqTFsE96+tFJib7RcH20sMUs4aDrvv1Cn+gWIb9mYV8pqWsYePE7kbjSrNHgQqd4G+zBbNXBh2FsuYU16OEtiFObrOgR6S5iW+Wq8qpGT8tngGGOpokT5bHzi8nqzsMHN2XRZdo+bJXriELWU74UxQgN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 22:34:25.4555 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: efe81ade-f4cb-40a8-8013-08df5a326855
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C8.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9354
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/2026 Mon 14:19, Lizhi Hou wrote:
> aie2_destroy_context() stops the context mailbox channel before it sends
> the DESTROY_CONTEXT message. Stopping the channel completes every message
> still in flight with no data, which makes the scheduler mark the commands
> aborted, signal their fences and drop the last reference to the jobs. The
> buffers those jobs own are released at that point, while the firmware
> context is still alive and may still be executing the very same commands.
> 
> Split the channel stop into a quiesce step, which releases the irq and
> drains the RX worker, and an abort step, which completes the messages that
> are left pending. xdna_mailbox_stop_channel() keeps its behaviour by
> calling both, so the management channel users are unchanged.
> 
> Destroy the context between the two steps. The responses the firmware had
> already posted are consumed before DESTROY_CONTEXT is sent, so jobs that
> did complete still report their real status, and the jobs that did not are
> only aborted once the firmware can no longer touch their buffers. The
> abort runs even when DESTROY_CONTEXT fails, since the channel is going
> away either way and the jobs must not be left pending.
> 
> Fixes: d5b8b0347fa8 ("accel/amdxdna: Split mailbox channel create function")
> Signed-off-by: Lizhi Hou <lizhi.hou@amd.com>
Reviewed-by: Max Zhen <max.zhen@amd.com>
> ---
>   drivers/accel/amdxdna/aie2_message.c    |  3 ++-
>   drivers/accel/amdxdna/amdxdna_mailbox.c | 25 +++++++++++++++++++++----
>   drivers/accel/amdxdna/amdxdna_mailbox.h | 23 +++++++++++++++++++++++
>   3 files changed, 46 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/accel/amdxdna/aie2_message.c b/drivers/accel/amdxdna/aie2_message.c
> index 078a53586e84..0feee7578354 100644
> --- a/drivers/accel/amdxdna/aie2_message.c
> +++ b/drivers/accel/amdxdna/aie2_message.c
> @@ -292,8 +292,9 @@ int aie2_destroy_context(struct amdxdna_dev_hdl *ndev, struct amdxdna_hwctx *hwc
>   	if (!hwctx->priv->mbox_chann)
>   		return 0;
>   
> -	xdna_mailbox_stop_channel(hwctx->priv->mbox_chann);
> +	xdna_mailbox_quiesce_channel(hwctx->priv->mbox_chann);
>   	ret = aie2_destroy_context_req(ndev, hwctx->fw_ctx_id);
> +	xdna_mailbox_abort_msgs(hwctx->priv->mbox_chann);
>   	xdna_mailbox_free_channel(hwctx->priv->mbox_chann);
>   	XDNA_DBG(xdna, "Destroyed fw ctx %d", hwctx->fw_ctx_id);
>   	hwctx->priv->mbox_chann = NULL;
> diff --git a/drivers/accel/amdxdna/amdxdna_mailbox.c b/drivers/accel/amdxdna/amdxdna_mailbox.c
> index cd65ca74077b..35773478f790 100644
> --- a/drivers/accel/amdxdna/amdxdna_mailbox.c
> +++ b/drivers/accel/amdxdna/amdxdna_mailbox.c
> @@ -628,11 +628,8 @@ xdna_mailbox_start_channel(struct mailbox_channel *mb_chann,
>   	return 0;
>   }
>   
> -void xdna_mailbox_stop_channel(struct mailbox_channel *mb_chann)
> +void xdna_mailbox_quiesce_channel(struct mailbox_channel *mb_chann)
>   {
> -	struct mailbox_msg *mb_msg;
> -	u32 i;
> -
>   	if (!mb_chann)
>   		return;
>   
> @@ -642,6 +639,17 @@ void xdna_mailbox_stop_channel(struct mailbox_channel *mb_chann)
>   	/* Cancel RX work and wait for it to finish */
>   	drain_workqueue(mb_chann->work_q);
>   
> +	MB_DBG(mb_chann, "Mailbox channel quiesced, irq: %d", mb_chann->msix_irq);
> +}
> +
> +void xdna_mailbox_abort_msgs(struct mailbox_channel *mb_chann)
> +{
> +	struct mailbox_msg *mb_msg;
> +	u32 i;
> +
> +	if (!mb_chann)
> +		return;
> +
>   	/* Release any in-flight messages in the pool
>   	 *
>   	 * Drain in submission order: next_slot points to the slot after
> @@ -658,6 +666,15 @@ void xdna_mailbox_stop_channel(struct mailbox_channel *mb_chann)
>   		       mb_msg->pkg.header.id, mb_msg->pkg.header.opcode);
>   		mailbox_msg_done(mb_msg, NULL, 0);
>   	}
> +}
> +
> +void xdna_mailbox_stop_channel(struct mailbox_channel *mb_chann)
> +{
> +	if (!mb_chann)
> +		return;
> +
> +	xdna_mailbox_quiesce_channel(mb_chann);
> +	xdna_mailbox_abort_msgs(mb_chann);
>   
>   	MB_DBG(mb_chann, "Mailbox channel stopped, irq: %d", mb_chann->msix_irq);
>   }
> diff --git a/drivers/accel/amdxdna/amdxdna_mailbox.h b/drivers/accel/amdxdna/amdxdna_mailbox.h
> index cf06bc8c6c09..8aad934bddff 100644
> --- a/drivers/accel/amdxdna/amdxdna_mailbox.h
> +++ b/drivers/accel/amdxdna/amdxdna_mailbox.h
> @@ -126,10 +126,33 @@ void xdna_mailbox_set_async_cb(struct mailbox_channel *mb_chann, void *async_han
>    */
>   void xdna_mailbox_free_channel(struct mailbox_channel *mailbox_chann);
>   
> +/*
> + * xdna_mailbox_quiesce_channel() -- shut down the receive path of a channel
> + *
> + * @mailbox_chann: the handle return from xdna_mailbox_create_channel()
> + *
> + * Release the irq and drain the RX worker, so that no more responses are
> + * consumed from the channel. Messages that are still in flight are left
> + * pending; use xdna_mailbox_abort_msgs() to complete them.
> + */
> +void xdna_mailbox_quiesce_channel(struct mailbox_channel *mailbox_chann);
> +
> +/*
> + * xdna_mailbox_abort_msgs() -- complete the messages still in flight
> + *
> + * @mailbox_chann: the handle return from xdna_mailbox_create_channel()
> + *
> + * Call each pending message's notify_cb with no data, which tells the caller
> + * that the message was aborted. The channel must be quiesced first.
> + */
> +void xdna_mailbox_abort_msgs(struct mailbox_channel *mailbox_chann);
> +
>   /*
>    * xdna_mailbox_stop_channel() -- stop mailbox channel
>    *
>    * @mailbox_chann: the handle return from xdna_mailbox_create_channel()
> + *
> + * Quiesce the channel and abort the messages still in flight.
>    */
>   void xdna_mailbox_stop_channel(struct mailbox_channel *mailbox_chann);
>   

