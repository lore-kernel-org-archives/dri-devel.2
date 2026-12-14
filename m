Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E59606A321
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=acEcZEbL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E72110ECA2;
	Mon, 14 Dec 2026 22:29:28 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013018.outbound.protection.outlook.com
 [40.93.201.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A47110ECA2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:29:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D96of+08WnSXRKS6o33TmhIGLXWtcl4WXZvyNzzfjAgC6EDx9E8Y59OfEltljeCUgOKf9yqlMMU6obuTi7X4xbBSRMiT+FKW80gLn8xZRhn3sfMdZj3GQ+34v6dPxV88LDJCw9enEPNEeoZlG3gvuqN20tKm7tQ4dJ/V1/f5k0oI/nBirXOFC46FI0f5HsgL7hbp6KNyv9RQC5ym3+qUE6VTjP4OFPJg08D82zLR0a3z6DvI3+FqkHyzZpcDmdwi/MUDDScmL6oCeXQITi4BCrumbDfecGtcBbOHtiRD+K6IIdrJkSW0CdB7UtIWWucMSVJA1InOF9/ZnIKnFfWo1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qUJlL7niEIkke9cwdhrAnP9Ym6UTooXsW8mlCim/5a8=;
 b=LeHAT4BneCWWQusOsCw2cP35R3qu44eRd89ofsH621FPxRwXw3LEErU5l/2AN31lDjQH6WcYSdUfXm+/GcRcajSFjH1eg3CSz4+gdU97NoWlfhTmTcxDaykQFrl98CZ/AT9mMKh6LsKbzhH6PChP+p+rT/LrRXAQ68UuQCvHzvJcGru2sLKTplG0KK7X6qI1/9kbkO5Jcnl4v4BfDZ+rhHXVHIMsuJ/ltv8aNB4p7m03L2lm3uOscvTuL6MR2GchvLm7PxPyR5WpSmHxzpQrhrogdHbIh7EQc8R1QToadyTrFKYvtXO9Oy8Hqgry0d1mMWKgfEX9pHCWjWutgxy6QQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=empyreal.works smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qUJlL7niEIkke9cwdhrAnP9Ym6UTooXsW8mlCim/5a8=;
 b=acEcZEbLbcSTzGmomit2iiQcjeO3mJepFB2+cKbbCXG/MEOTU6TVZ/9N/1oRhlMLFqtA9iKlRvk1CTCKFnwNlbj1poxMdMx6wbLrL7qPo56/n8zbJheBSGPwcsOKeJeBGq9POpDcwGD1hR+euMdVpdmZHvOGiE2ej+0OoPHtHec=
Received: from BN0PR07CA0028.namprd07.prod.outlook.com (2603:10b6:408:141::27)
 by SA1PR12MB5639.namprd12.prod.outlook.com (2603:10b6:806:22b::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 22:29:16 +0000
Received: from BN7PEPF00000090.namprd03.prod.outlook.com
 (2603:10b6:408:141:cafe::5c) by BN0PR07CA0028.outlook.office365.com
 (2603:10b6:408:141::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 22:29:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN7PEPF00000090.mail.protection.outlook.com (10.167.245.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 22:29:16 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 16:29:15 -0600
Received: from [172.19.71.207] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 16:29:15 -0600
Message-ID: <63cc3260-1b59-978f-9ba4-bdad256903c1@amd.com>
Date: Mon, 14 Dec 2026 14:29:15 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.11.0
Subject: Re: [BUG] accel/amdxdna: Phoenix NPU unusable after a TDR, and
 unbinding it then deadlocks on dev_lock
Content-Language: en-US
To: Andrei Rusu de Castro <arc@empyreal.works>
CC: Min Ma <mamin506@gmail.com>, Scott Boudreaux <scott@elyanlabs.ai>, Oded
 Gabbay <ogabbay@kernel.org>, "Mario Limonciello (AMD)" <superm1@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
References: <20261125-amdxdna-tdr-dev-lock-report-3b8e51c2@empyreal.works>
 <de5658ab-a8e4-5ef3-26a0-b7e56058f785@amd.com>
 <20261213-amdxdna-drm-misc-next-retest-7f4c91a2@empyreal.works>
From: Lizhi Hou <lizhi.hou@amd.com>
In-Reply-To: <20261213-amdxdna-drm-misc-next-retest-7f4c91a2@empyreal.works>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF00000090:EE_|SA1PR12MB5639:EE_
X-MS-Office365-Filtering-Correlation-Id: c6362cdb-477b-4df6-f1ce-08df5a31b00a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|261022105027099003|10067099003|261028144727099003|261021121427099003|261102123227099003|261026140227099003|261009223027099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 4l6Xhhm7cau5NH+7b2vq2kYha9srTP0BjdSUpWE7u0yOKRIhZBtFLr6WsNepPdGN/JuaMAzkaXHmYySgphCDOOVUy7OCYwT5wRGjPdrTEX220s5yEB9oDNbDwjuz6e6bm9q1nVrk4ynxF/KJohnwdFmhL0wm67mvv01dlwFWwW04FRsy/BLDLQEHZTFSRmjFi1epQDGhLYwGOmtNiZERHrM7WFUFoic61CCP7UlofesFu198Aj2T+v8hAz+0qNtIdUJP9sYo3ukzCkjOrbqmWahyqXZPd2u/Tp5z/DcFLKigfKz7gF4gozO8bfv7vKhUeA4FZttoAH9w0C8OQSA0QMmfZ9r5h2mgT5OSf6bDaVKxMId5dFx0VPiaXl0imhsOEnVzRXU1megWzzQ1lhK+EBiERb2+ww7kt83wrlkwJyOzihQS+DgZDQk+TTSBFPC+/PEc5E61Gg4n2nDLgCHtCeFK9tnSrpi3gW1lUehyBbDt4nlLpiE5GYGpCgranu8lCQqja+0EndTSNwrCCI6CpOffR/tV/CobFun9H8+ueOWN7b114t2tXKLq+6Wo26MDkxknDxfCPlPwDAdtCK4y9Yl188u2owYCQY9MT6bdr7MeQ0AQuQYXw+MWq/aY8NYIuPKIj2/m1Fe5feIz1rkVIQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(261022105027099003)(10067099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261009223027099003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /niWPW8Z4wcRt4Y22zgtUID89VPsp3eU1N/pWAHX/0xiegj1dmT+7+UBY1Xz8hwpdOhTygBoXlTc6WSE369HqgjFVmOGphCvfVpw6c8g2/FBMjgw51evN1WOYf7L24VitrFIbbCVzAz8PdbDeAD+tpA3ym7FlYkhFh+VpjcUDYlTJSpuGIVUuNtkRL3QPxtBtGDOZce5jP8mhZQDPoPh4JzJTS2L1I7jcSOvrBD/fLgDcium6JXZROzQwu9Zjs/XEoo4Mt+gzDRDJ81BFtgD0lpavJrLEsCOHsh7sbRHSSaLKB92GVmPwU1khvV4aPjHHx5l2z8r90dmpnGXs8QGf1p2mQ1dHsSZAv8FcfGAKg82rO2x/dTrOMtspLXwIeZqiI5uhne6ZsTLQIbE3kEc3Ruu7n/kvEi7zLMGv6yorSTquUuUdubd0OM7S+Zxmdqu
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 22:29:16.2867 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c6362cdb-477b-4df6-f1ce-08df5a31b00a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF00000090.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB5639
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrei,


I just posted a bug fix and it might be related to this issue. Could you 
try and see if it helps?

https://lore.kernel.org/dri-devel/20261214221922.1317222-1-lizhi.hou@amd.com/


Thanks,

Lizhi

On 12/13/26 13:34, Andrei Rusu de Castro wrote:
> On Mon, Nov 30, 2026 at 11:37:35AM -0800, Lizhi Hou wrote:
>> We tried to resolve the similar issue on Phoenix recently. The fixes
>> were merged to drm-misc-next (Not in upstream linux yet).
>>
>> Could you get the latest drm-misc-next and see if it works?
> Hi Lizhi,
>
> I tested unmodified drivers/accel/amdxdna from drm-misc-next at
> a7adef83e9f8 (driver 1.0.0, including a8aa0954a2f7, 42d1787a575d,
> fac7a5f16230, 8e2afcd2b579 and 41b5458595c6) on the same Ryzen 7 PRO
> 7840U (1022:1502 at 0000:65:00.1, Linux 7.4.0-rc3, firmware
> amdnpu/1502_00/npu_7.sbin version 1.5.5.391, XRT 2.27.0,
> tdr_timeout_ms=2000).
>
> Whether the NPU recovers depends on where in the transaction the shim
> DMA stalls:
>
> - If shim S2MM_0 is armed on an empty stream FIFO (1 to 5 BDs pushed to
>    S2MM_0_START_QUEUE 0x1d204: 1 active plus up to 4 in the 4-deep start
>    queue) and the transaction reaches XAIE_IO_CUSTOM_OP_TCT (0x80), 4 out
>    of 4 forced TDRs recovered cleanly. Each returned ERT_CMD_STATE_TIMEOUT
>    after ~2.05 s, logged only "aie2_tdr_detect: TDR timeout detected",
>    runtime-suspended and resumed without SMU errors, and subsequent jobs
>    passed.
>
> - If the transaction pushes more than 5 BDs onto S2MM_0_START_QUEUE
>    (0x1d204) while S2MM_0 is waiting on an empty stream FIFO (with
>    XAIE_IO_MASKPOLL 0x04 polling S2MM_0_STATUS 0x1d220 mask 0x400000
>    before each push past 4, which was the bug in my test stream from the
>    original report), pushes 0..4 fill the active channel and the 4-deep
>    queue without setting Task_Queue_Overflow (0x400000), and the 6th push
>    stalls mid-transaction before reaching TCT.
>
>    In that case fac7a5f16230 now aborts queued jobs on that hwctx with
>    ERT_CMD_STATE_ABORT, while MSG_OP_DESTROY_CONTEXT still times out
>    after 5 s and leaves the NPU wedged on SMU power-off until reboot:
>
>    [214455.979367] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_tdr_detect: TDR timeout detected
>    [214461.291307] amdxdna 0000:65:00.1: [drm] *ERROR* xdna_send_msg_wait: Wait for completion timeout
>    [214461.291515] amdxdna 0000:65:00.1: [drm] aie2_destroy_context_req: Destroy context failed, ret -62
>    [214461.291586] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_hwctx_restart: Create hwctx failed, ret -19
>    [214467.541822] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_set_runtime_cfg: Failed to set runtime config, ret -19
>    [214467.541833] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_runtime_cfg: Set type 1 value 1 failed
>    [214467.541836] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_suspend_fw: Failed to suspend fw, ret -19
>    [214467.541838] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_mgmt_fw_fini: Suspend_fw failed
>    [214467.611442] amdxdna 0000:65:00.1: [drm] *ERROR* smu cmd 4 failed, 0xff
>    [214467.611456] amdxdna 0000:65:00.1: [drm] *ERROR* Power off failed, ret -22
>    [214468.028519] amdxdna 0000:65:00.1: [drm] *ERROR* smu cmd 4 failed, 0xff
>    [214468.028528] amdxdna 0000:65:00.1: [drm] *ERROR* Access power failed, ret -22
>    [214468.028530] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_hw_start: failed to init smu, ret -22
>    [214468.028611] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_hw_resume: Start hardware failed, -22
>    [214468.028622] amdxdna 0000:65:00.1: [drm] *ERROR* amdxdna_pm_resume_get: Resume failed: -22
>
> I avoided modprobe -r in that wedged state since amdxdna_remove() still
> holds dev_lock across pm_runtime_forbid(), and a normal reboot recovered
> the NPU cleanly.
>
> Thanks,
> Andrei
>
