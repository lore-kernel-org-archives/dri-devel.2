Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A12606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 18:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5sNo05Xo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F81D10E0C6;
	Fri,  4 Dec 2026 18:38:17 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013030.outbound.protection.outlook.com
 [40.93.196.30])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 853A210E0C6
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 18:38:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pcc0wBiRYa4nyKQnHSEUncz1uocS/ppQSif0HmE23nXJGhB6ZQZAnfMhqvBcSTbS4mUhVjoaSEPaRnCVM0H64QlhRHEpUCxEW6xlVpfHIHL0NQ92XQVJmxfJNzPe45M/3oHq/4vHDH3HtWvvxg+93UyEmgxQ4F4DGJ8bH90JysRS80IdnEXZmOGd8pU+1l+5qxZd20TfRolnEhdfu0dY6MuM03hShhE74XC9HmuRluwGqVfk2RH2pU5YUheiIha3ia/afsTtg1d149B9r8EtQYU3XOXoURKb5xrsHZRKyHFoBEKIY+mn8CIidWjMbGtf7QMmNYO4lvlegp3TjfAXyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r342HlM5a7qalMgJdVaKvh5L/Mu87oJWiMXB+CasVMQ=;
 b=k+T22rM5+oBXhbtNYrka3WTagCUl7N/Yw+9PwJtkZLUJpqybLkm0sdUKChIKu96OHZfshvFLN3sx5C+mkwO9K456ztJYWT2iYidBHukAJXJYi6H0R0lNPbYtzZuP4C1K9SKPP9mnCYTJN6Rj92VCkKb7TRNHPHzUCFERxDGKo8W1FPMt1ZBdPNPrqNZ1RjCdLx6fCDv+1mZujLnrZoGStpNSZxP/o4gJ/1hZpFL/y25/tphYg5ZR040938OQbPNG3OGyIDuXCUvQaPQs9b0uc1haeVSijRCreh6RhmgVl7tynRBwPqxnmtqkpFItmch9F9wbcEJVS/WNe9Mfqzd2uA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=elyanlabs.ai smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r342HlM5a7qalMgJdVaKvh5L/Mu87oJWiMXB+CasVMQ=;
 b=5sNo05Xom5aNcqHNIu/F7h+0S+U/PtW++wDNs0K+yOa7gZ+10VDeO9+AgfmasDCubUpxgtIPNhMYw9ftpBoiLwdBOUL94w0QJFLqwqLEjIkPBJxYwruvHwBxYL7mNPgoEX5Q5FbPGJkJPzN4jD6dxDvx+nZ9foEz6UgwnAlwkwg=
Received: from BY3PR05CA0050.namprd05.prod.outlook.com (2603:10b6:a03:39b::25)
 by MW5PR12MB5650.namprd12.prod.outlook.com (2603:10b6:303:19e::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 18:38:03 +0000
Received: from CO1PEPF00018860.namprd02.prod.outlook.com
 (2603:10b6:a03:39b:cafe::21) by BY3PR05CA0050.outlook.office365.com
 (2603:10b6:a03:39b::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.7 via Frontend Transport; Fri, 4
 Dec 2026 18:38:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CO1PEPF00018860.mail.protection.outlook.com (10.167.249.249) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 18:38:02 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 12:38:02 -0600
Received: from [172.19.71.207] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 12:38:01 -0600
Message-ID: <28b063c8-d801-c8fd-81a6-9d60df306d26@amd.com>
Date: Fri, 4 Dec 2026 10:38:01 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.11.0
Subject: Re: [BUG] accel/amdxdna: Phoenix NPU unusable after a TDR, and
 unbinding it then deadlocks on dev_lock
Content-Language: en-US
To: Scott Boudreaux <scott@elyanlabs.ai>
CC: Andrei Rusu de Castro <arc@empyreal.works>, Min Ma <mamin506@gmail.com>,
 <dri-devel@lists.freedesktop.org>
References: <20261125-amdxdna-tdr-dev-lock-report-3b8e51c2@empyreal.works>
 <de5658ab-a8e4-5ef3-26a0-b7e56058f785@amd.com>
 <10c35cc4-5420-42e3-ba64-0892d215649c@elyanlabs.ai>
From: Lizhi Hou <lizhi.hou@amd.com>
In-Reply-To: <10c35cc4-5420-42e3-ba64-0892d215649c@elyanlabs.ai>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018860:EE_|MW5PR12MB5650:EE_
X-MS-Office365-Filtering-Correlation-Id: 7974d37c-0e6f-4b00-5f6c-08df5235baa4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|18002099003|11063799006|4143699003|6133799003|261009223027099003|3023799007|22082099003|56012099006|10067099003|261022075727099003|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: LPr8zZk1a4HJT17uHU9VxnALrfa1s5mcGo8vARGDrFcQA5ZZFfK2IahICUUkxFoqxsOtGoWVhxoyLe49ekjYbHNDzWtMquL2mYWWtBRINXXlYGpwA2NK4FhbNcTrg0u7o6Hy4flMiLr/7cK3O8hZuqEfg273ltniCwA3MLpJJwf6RW4zEd6MXVWsk4XWjRFKcDLaxLrrvIz6POQAPzzSK3Ya+L3Eene8FRysz1MzsRPuHYFsE+bYUeDPlEvy1Ca5UR7BphBAO+vlNLlZXAOzbGka/KdDbWESB3BWsJZM0FyDB+yaa40WS2Um5HOnlahhCSiu5Mf1YT8rkbH6Ut3+KwVYeiqqrX9kp8CkmuCw1SdaAnL7cJFzS6DKN86mUdsgZwQ9Rno4dRwx98fxYlnwUwf56qRTptK8HYoS0fJoUrwO4BnYxzvwkDP8bK22YtX9p0pTcAh1Ckn1JErL1qxNOUWhGO2IjBIIwHNw6Q7pbUf4eTWnqMfdLahdCwcDauWm8pHjmbniGXvRGmjmWIeJEJkqAtyKBcZ6vzg2bnw/Z9ADbCItAWWSe88MrIHSb0csARSSvyk62hdLRwZWnmOCt6jUiZ2F+XMcSh+7mCpaiNqeXqwHHBqI4bD+IIJtIoZVSyw6IyHXfyUkveG+X24hPqahRfw5a88q+ZO8FW375gr9iWMIETkygcAzc8eXjz4CHXQQLjmGKH4effMyB8/pbw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(18002099003)(11063799006)(4143699003)(6133799003)(261009223027099003)(3023799007)(22082099003)(56012099006)(10067099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021121427099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: tQ5BxdHaxVE0n0/HEW+AMQO+nTZXw8fMi4UDJSl9BIEX/oY6cQDltUQu9h98MzgthYyaLX+DLO3Oy/UtGw1LwKydU6vCRgrRr1goSb2zV5ZMvlFL/BewfFe5ZXotbKWWW3nSua3eCTkjET2ePXg/PZ1jolaFrKeUrHUkauqCNQQCgfkM2G1Md4M5K6hYEkcVDNbNscHbOiiMNE3knIkwWcGq9mRKN+Y4A6TNInIORRsczKbT7dr2aa/BZUEkhVNF0zVWNSjBJHFKiUe5k/9ktKYtSHQ2gbndqB+fAkaxHeUYj2P9+8l5q+bw/JayqZmzDWEoBDiRt90vTMOlZxvkQ/bb0tz5nylfrsR6qp1LCf5fuK+0cjk1ACZhxZiwo3j0pqIbpytILM2KirxQEOurTuNIdNKUNbZwj54PcKj3WYtyaUxMzLeUL/yj8YZMc7iM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:38:02.6887 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7974d37c-0e6f-4b00-5f6c-08df5235baa4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CO1PEPF00018860.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR12MB5650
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
X-Spam-Status: No, score=-8.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Glad to know the fix seems working fine. Thanks a lot for verifying this 
so quickly.

Lizhi

On 12/3/26 10:22, Scott Boudreaux wrote:
> On Mon, Nov 30, 2026 at 19:37 UTC, Lizhi Hou wrote:
>> We tried to resolve the similar issue on Phoenix recently. The fixes
>> were merged to drm-misc-next (Not in upstream linux yet).
>> Could you get the latest drm-misc-next and see if it works?
>
> Hi Lizhi,
>
> Thanks for the pointer to drm-misc-next.
>
> TL;DR: I'm not the original reporter, but I have a Hawk Point (npu1)
> laptop and ran the drm-misc-next amdxdna driver on it.
>
>   - 3 out of 3 forced TDRs recovered. The command came back as
>     timed out, the NPU kept working afterwards, and there were no
>     SMU or resume errors.
>   - The TDR now cuts off a long command after about 1x
>     tdr_timeout_ms (2 s). The DKMS 2.25.0 driver allowed about 2x.
>     That matches the new "no progress" check in aie2_tdr_detect. It
>     may matter to anyone running long single commands.
>   - What this does NOT show: my trigger is a busy core, not
>     Andrei's DMA that never completes. I never reached the dead
>     state, so the dev_lock unbind deadlock is untested. It is also
>     one machine with different firmware (npu.sbin 1.5.5.391, not
>     npu_7.sbin), on an out-of-tree build for 6.17.
>
> Details, steps and limits are below.
>
> Machine:
>   HP Victus 16, AMD Ryzen 7 8845HS (Hawk Point), NPU 1022:1502 (npu1)
>   at 0000:06:00.1
>   Ubuntu 25.10, kernel 6.17.0-6-generic, Secure Boot on
>   Firmware: amdnpu/1502_00/npu.sbin -> npu.sbin.1.5.5.391
>   (npu_7.sbin is not installed here, so not the reporter's firmware)
>   Userspace: XRT 2.25.0
>
> Driver under test:
>   drivers/accel/amdxdna from drm-misc-next at 664e5c7e766d, built as
>   an out-of-tree module against 6.17.0-6 headers. To build on 6.17 I
>   reverted 41b545859 ("Use drm_gpusvm_pages for user mapping
>   tracking") and added small compat shims (kzalloc_obj family,
>   dma_fence_init flags, dma_buf map_sgt_unlocked names,
>   zap_special_vma_range, hmm_range_fault_unlocked_timeout via
>   hmm_range_fault under mmap_read_lock, amd_pmf_get_npu_data stubbed to
>   -EOPNOTSUPP). srcversion 76586BF06094D47B25CFE19. As far as I can
>   tell from the source it includes a8aa0954a2f7, 42d1787a575d,
>   fac7a5f16230 and 8e2afcd2b579.
>   Module parameter tdr_timeout_ms left at the default 2000.
>
> Trigger:
>   Not the reporter's stalled DMA. Mine is one long-running command: the
>   mlir-aie passthrough_pykernel example with its copy loop repeated
>   REPEAT times (about 20 us per iteration, so the run time scales with
>   REPEAT). REPEAT=1000000 runs far past any TDR period.
>
> Steps:
>   1. modprobe -r amdxdna (distro DKMS 2.25.0), insmod the test module.
>   2. REPEAT=1 and REPEAT=20000: both pass.
>   3. REPEAT=1000000: forced TDR.
>   4. REPEAT=1 and REPEAT=20000 again as a recovery check.
>   5. Steps 3-4 three times in total.
>   6. Cutoff: REPEAT=50000, 100000, 150000.
>   7. rmmod the test module, modprobe the DKMS 2.25.0 module back.
>
> Results:
>   - Module loaded and probed cleanly:
>       [drm] Load firmware amdnpu/1502_00/npu.sbin
>       [drm] Initialized amdxdna_accel_driver 1.0.0 for 0000:06:00.1
>             on minor 0
>   - Each of the 3 forced TDRs: the command returns
>     ERT_CMD_STATE_TIMEOUT and the kernel logs exactly one
>       amdxdna 0000:06:00.1: [drm] *ERROR* aie2_tdr_detect: TDR timeout
>       detected
>   - After each TDR both recovery runs passed. 3 of 3 recovered.
>   - No "smu cmd ... failed" and no "Resume failed" lines in the boot
>     log.
>   - Cutoff: REPEAT=50000 passes, 100000 and 150000 time out. Those
>     REPEAT values take about 1.3 s, 2.4 s and 3.4 s on this machine
>     (wall time measured earlier with the DKMS driver). So one command
>     now gets about 1 x tdr_timeout_ms. For comparison, xdna-driver
>     DKMS 2.25.0 on the same machine let REPEAT=190000 (about 4.2 s)
>     pass and timed out at about 4 s, i.e. about 2 x tdr_timeout_ms.
>     That change matches the new "no progress for tdr_timeout_ms"
>     check in aie2_tdr_detect; I did not time the cutoff on the new
>     module more finely than that.
>   - rmmod of the test module after the runs (device healthy, NPU
>     recovered) was clean, and the DKMS module loaded and passed again.
>
> Limits:
>   - One machine, one firmware (1.5.5.391 as npu.sbin), not npu_7.sbin.
>   - The trigger is a busy core, not a DMA that never completes. On
>     this machine DKMS 2.25.0 also recovers from this trigger, so this
>     result alone does not show that the reporter's case is fixed. I
>     have not written a stalled-DMA reproducer.
>   - Out-of-tree build on 6.17 with 41b545859 reverted, not a full
>     drm-misc-next kernel. Behaviour changes in the DRM scheduler,
>     runtime PM or IOMMU between 6.17 and 7.4 that keep the same
>     function signatures are not covered.
>   - I did not reach the dead state, so I did not exercise the
>     remove-path deadlock on dev_lock; the clean rmmod above was from a
>     healthy device only.
>
> I can rerun with a different trigger or debug options if that helps.
> Thanks to you and Min for turning the fixes around so quickly, and to
> Andrei for such a careful report; it made this easy to chase.
>
> Scott Boudreaux
>
>
