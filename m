Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE86606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:59:47 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0123112CFD;
	Fri,  4 Dec 2026 07:59:46 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11022096.outbound.protection.outlook.com
 [40.107.200.96])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 31CCF10E0DB
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 18:22:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=huWXEQwCAEOsktHEoiwFDcnEiAjY7wR9RpaljA8CR8XDqAGNtUU/ftg5PDaHYqJBuLyfdRchqwJCoHApw4IYofu6swdbwi0s4u86uh/QLhDb+AXZx1wDCDkAinPFiITwe+K9s9y4RlkpQLxzmqBcQ2B8rF5byOnfPZ/y5QGyAxFKTAEmajCPsEo51Us6OZI4GSkFoa3WpGb+WpW8b7U4PjCuwTnWM8g2fMF/RLSVrzJ/ZlfmTNV2LHpW0mWCtu6JKxq6LrNq5LQprEBCbntWG2xZ8KuBRXfCj5FS7INbh4n9mHBH6UQLaVbziZIAtiCJ38mE+e8R6q/fmfCVQL0V0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zX8aiOYDVtxorw0rm+wiR3frauUOkMp9/lNs7UIwnrI=;
 b=XrD6coRagdCpsPRnxPZ2Gf/SzZp4aCiu/212DERElHGM828stugRe43uikjTSxcedABr/T+9slqRFpP7/wncpatmc1CVTGk7jwiaB7xCMOviCOOjDj+bguhIpR5KPSkKGacZcMkFB4s19EgciOW1XNX58du1d5E69emr/r9qol0Qh6ctpGLjiX66Wl7CKNR+5vGr+/EOVsxk0QZ/4bXx+sayAvkw4FB8GDGR83tTfOPxZ8KwWMv8Ls+FW5yDFjjGzm+AEDI2I+Uok3F+0DTVIuGIhbbje9eRxT4svVH/v3imUdJkwfS7qKltKPbQy0lvqSJEx8jLXMyBRfbzxXbwvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=elyanlabs.ai; dmarc=pass action=none header.from=elyanlabs.ai;
 dkim=pass header.d=elyanlabs.ai; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=elyanlabs.ai;
Received: from SA1PR17MB6456.namprd17.prod.outlook.com (2603:10b6:806:325::17)
 by MW3PR17MB4187.namprd17.prod.outlook.com (2603:10b6:303:51::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 18:22:05 +0000
Received: from SA1PR17MB6456.namprd17.prod.outlook.com
 ([fe80::868:842f:a2df:8a66]) by SA1PR17MB6456.namprd17.prod.outlook.com
 ([fe80::868:842f:a2df:8a66%7]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 18:22:05 +0000
Message-ID: <10c35cc4-5420-42e3-ba64-0892d215649c@elyanlabs.ai>
Date: Thu, 3 Dec 2026 12:22:02 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] accel/amdxdna: Phoenix NPU unusable after a TDR, and
 unbinding it then deadlocks on dev_lock
To: Lizhi Hou <lizhi.hou@amd.com>
Cc: Andrei Rusu de Castro <arc@empyreal.works>, Min Ma <mamin506@gmail.com>,
 dri-devel@lists.freedesktop.org
References: <20261125-amdxdna-tdr-dev-lock-report-3b8e51c2@empyreal.works>
 <de5658ab-a8e4-5ef3-26a0-b7e56058f785@amd.com>
Content-Language: en-US
From: Scott Boudreaux <scott@elyanlabs.ai>
In-Reply-To: <de5658ab-a8e4-5ef3-26a0-b7e56058f785@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA9PR13CA0113.namprd13.prod.outlook.com
 (2603:10b6:806:24::28) To SA1PR17MB6456.namprd17.prod.outlook.com
 (2603:10b6:806:325::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR17MB6456:EE_|MW3PR17MB4187:EE_
X-MS-Office365-Filtering-Correlation-Id: 5694481c-8f9d-408b-395a-08df516a54d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|261028144727099003|56012099006|261026140227099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|261022105027099003|261026121527099003|18002099003|22082099003|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 3bCeT84hnyGttt0CtIYp+mjLmkf7EWf/tsYbpo8f1MR6eCAxN54Xtb2VuEEKZKAHJrqild/1m4KRBg1F2zP3Z8HADGmZ5RD61rPDEJgki6OyJUZyA5LlhPAOYNkWqM9MTX+807FtEidZQGuWsZvCmkywqTEoEBMYiWcweGgU0nDgqTFTOhDckEIZvq2MXhSH9oKQloef3i7S6P5bZ6DxgRH1G8iqloF9SdKWRIevNdJFCfOr2RKJimSzJT9XOb0FyBrH1hD1ygTSZGBcOpUscko0UQ7+wXLndUi2lfm3SPDwksq0PWwysvQnEgmaCqZoWaBKZxkIj35NkYci1LQM5++HRp417yb1pFHqJDq1+PFM2bTajw4y7tT48pwMObzw+E19ZnYnY5er6Yd/IB+tWeHEcbpPOcjGhtJgvfvzLBoLL98U//rYhIWsJzQCwFf+8MH3Z30uApJsfHzCbOoMmkzuFMxei6EcDClHQnVZtRlW321mGtGwRHMYe9XG3r4k8LXswE5gwlyB64/r8wqz8ITtgjHVTDNq5NkZGENvcePMARqP6L4557YDOsq3p4igstEM9QCoYHHUjV9wt83UroM0S2dqbTd4InlFOtrS81//x1HIO4fFqPjyd5Yq/2cNuSBbqtztBoSeyr8hnZNcYhl5ofGJcBoBaR5qpGlw7Zk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR17MB6456.namprd17.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N3o5SElIK0IwTjNCY3RJMjE2YVVqOHRaSm93djZ4TU1uNk1uV2ozay9yNW9N?=
 =?utf-8?B?MkMrYUQxQzJjUUthT284NGJwUnkwd0piamF4c3RYamJIdHZOSW0ySktsK2tk?=
 =?utf-8?B?cXBOZzZTaHlHZXYrb3JLbU5BRG82a3ZLbWRNbVBJY0x2SHN5MU9mTEkxcytY?=
 =?utf-8?B?emgwQWJ1OG92a0pUTWhlYUR6cUJTS3EvaWNVeUpXNGE1Y0hFL2xIeHVZd2Ur?=
 =?utf-8?B?bEVqSUxxc0hmRVpkellNTEZXdEp0eGVia0xjTk9ITkQ5ZFhPQ1lsZFFWY3Qw?=
 =?utf-8?B?akUyZEowZENoVVJ0VUdQQlhMbXhDakxvOE5wOGdUc2h2YktNa0RVbHNSUDZw?=
 =?utf-8?B?WThsZGt5aTA0ZnBKOVU0T2tSTU9NVWdsa3VvNWs0RHF0c0Roc0hVUVJjSFBy?=
 =?utf-8?B?V1ZWUmMxNDByL21JQk9za2hmOXNwQXBTWFdKZ2Ntc0N0blFHOXpVUUMxbS9p?=
 =?utf-8?B?WldnNFkzY3d5YW9NYlBYeVo0ZzFFQWU2ZmJRVnBtc0x2bmNscHh4OWtsUDlB?=
 =?utf-8?B?WW5Qd1lsMHZmSVhsazFjVFIzN0FNdDVtdHJUeDNTbm5hNmE3blhxSzZwOFI2?=
 =?utf-8?B?RHRrVEZZMHlrNm9BenZSZm1JTldodjNITFdubGxnbGZ6a1ZPYXBYT0hVek9w?=
 =?utf-8?B?UkhCWS8zbTEzdkFqSjdzK0YvSGQwY3QrRm5nc2RTdzYvdVVQclZsR3FrYXhZ?=
 =?utf-8?B?d3dDNm9IQ1QvanYwUTZ1S1VZV0loNVB1aHNhQ0cyUTB4cDY5V0ZTU0JCVUlv?=
 =?utf-8?B?NUxpUm52VVlGVUNocU01UzRYOXhPSkpocHRsNlNwMEpFY3JRL0I2ZUpLcU1k?=
 =?utf-8?B?TklQdGtTbTdCeWRJOExML3VhTWdNQkF5V2o3YlI4N2FhTVlXT0dIcXJscTZG?=
 =?utf-8?B?YjY4cWlGSmpDWldkeDQ0Smg3NFIzaWxnNjN0YkROTTVYMkxKRTN5SGwrdkpF?=
 =?utf-8?B?b3dhZEVZUmNsTllrdWc1QW0xa1J6TDVHQW5xMHl6QjNHbThocE9xc2I4UlpR?=
 =?utf-8?B?YloyU2ptZXk5YVJTcnNaVSttRWNOcGlILzZ2Snd1dlErNGVKWjQ1OFVubGZ1?=
 =?utf-8?B?QjBnUWRtclN6VkZ1K1VHeFFqL0hQMEl2dUlzbWVDVU8vUFltZURaTHB2SCtt?=
 =?utf-8?B?YnM4MCtOQ0tSNlpnUUFsTTBaRmh0SWRkNnFpd3N4ZnQxSTBQbFRTMXR1TVVq?=
 =?utf-8?B?b0h6aHNNVG9iRmNqMFlzcXBzU0pLek1YQ1RKazJjTUtNaHAwdXkxdnZTRVo4?=
 =?utf-8?B?Z0V5UXpEbE9RQW5jY1BjNFNBbmRFdjdZWFJEOTQrNEJ6UzQ3SzdXcnRCOWFp?=
 =?utf-8?B?a3FObUhQZm1PSUVsSXRUZkkxS1JReVVXQTVyQmUvam1hUUxTdDNWN2lsdk5i?=
 =?utf-8?B?cVFqVzBCS2xyMlcrU2FEcHNQVGFRZEt4alRUQk1mTVluaDB1UjZ1b1ZZdWlJ?=
 =?utf-8?B?aStOYXVTQXdOYWRSZ1RKTEtMQ3VnK0xWMXFZOG03OFpNWXJZcnhhUUFPUGRk?=
 =?utf-8?B?RUlMemw4YXJCZlhQbkQzMTJNNXZIUUN6aWpvRHdsVXI5UXZma3owQWYxOWR6?=
 =?utf-8?B?c20vVmpIaW9ONmdZQjNkbXpBdDlkV2lvZUFhTEtIbmNuK3NIcFljOS9qazRl?=
 =?utf-8?B?R3VxaFlac28reG1obFJpNWhVallDTGR4ZEZ1aWw4V28ySkpVTWRidkFLNDhL?=
 =?utf-8?B?VkMyYXZSMDhPVUZyTURXY1Z2SVVoVmFVZFhMcUp0dHVDRU1iV1dqQW9Zekl1?=
 =?utf-8?B?UVJOaVhnMDk4UHhwbU5GM0g2RVI5NVJhUzBJbkhYR3lTbVdZNGtDZTlIV2xU?=
 =?utf-8?B?YVFBeUFyY1czVHNZeExkbk43d2ZXckY4WDZoeUJLQzYyZDJuV05iS0I0c0ZG?=
 =?utf-8?B?dVNlSU9TeDExTDM5ZUpvVVV4c01xVkt2T1JjcWdLeFV6S3V6SXpvSzZXZG5G?=
 =?utf-8?B?QkhxaENwSTJIQ0I1N1NuRjZOc2QyUzhDYWtYY0N2WUQ4RFExbEY2VkhYb3V6?=
 =?utf-8?B?eStVcUtKNm8vL1lOckN6ckd2ZjR4dmQ5UGVtYk9ydGhReDhoWUcwMFpuN2ds?=
 =?utf-8?B?WmQ5UFRRZy9LOE13TXFtdWRVYVp0ZEpiZTk2T3hYN2E2bjlLTHo5UmhUaTFD?=
 =?utf-8?B?bzl3UkJRbXJKTEtUK1NvSXFKZ29kY0w2SjNTREdjNURvSENoWXNWZnpUY2ZK?=
 =?utf-8?B?WmJ3SlNRQ2w0NHU4QkRYeGpPUUQwT25FTmNNVlJWSlpVaGlXbzg0YloyUmpR?=
 =?utf-8?B?R20xbWs5S2ZTMVRoQkZFUmRZMWlySkcvdDZPS3I3d2JmMk9VcTRuaHpMVzlu?=
 =?utf-8?B?NTEwQ25kaWFBaXNscUUrZ1Z1RnRVcUpOMVJpMXVQc25RRUpRNWk4dz09?=
X-OriginatorOrg: elyanlabs.ai
X-MS-Exchange-CrossTenant-Network-Message-Id: 5694481c-8f9d-408b-395a-08df516a54d4
X-MS-Exchange-CrossTenant-AuthSource: SA1PR17MB6456.namprd17.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:22:04.8287 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7c223c91-c2d5-4a20-8d04-8776ce0cd83c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C6wL/ZT+aCDzHqFr1rSvZUqIzbb7qCIzxVO77k2U4C+EWTxxpIFdXfm4LQDdID7/vzcuEzf9R7bid3SW/gFWZw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR17MB4187
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 19:37 UTC, Lizhi Hou wrote:
> We tried to resolve the similar issue on Phoenix recently. The fixes
> were merged to drm-misc-next (Not in upstream linux yet).
> Could you get the latest drm-misc-next and see if it works?

Hi Lizhi,

Thanks for the pointer to drm-misc-next.

TL;DR: I'm not the original reporter, but I have a Hawk Point (npu1)
laptop and ran the drm-misc-next amdxdna driver on it.

   - 3 out of 3 forced TDRs recovered. The command came back as
     timed out, the NPU kept working afterwards, and there were no
     SMU or resume errors.
   - The TDR now cuts off a long command after about 1x
     tdr_timeout_ms (2 s). The DKMS 2.25.0 driver allowed about 2x.
     That matches the new "no progress" check in aie2_tdr_detect. It
     may matter to anyone running long single commands.
   - What this does NOT show: my trigger is a busy core, not
     Andrei's DMA that never completes. I never reached the dead
     state, so the dev_lock unbind deadlock is untested. It is also
     one machine with different firmware (npu.sbin 1.5.5.391, not
     npu_7.sbin), on an out-of-tree build for 6.17.

Details, steps and limits are below.

Machine:
   HP Victus 16, AMD Ryzen 7 8845HS (Hawk Point), NPU 1022:1502 (npu1)
   at 0000:06:00.1
   Ubuntu 25.10, kernel 6.17.0-6-generic, Secure Boot on
   Firmware: amdnpu/1502_00/npu.sbin -> npu.sbin.1.5.5.391
   (npu_7.sbin is not installed here, so not the reporter's firmware)
   Userspace: XRT 2.25.0

Driver under test:
   drivers/accel/amdxdna from drm-misc-next at 664e5c7e766d, built as
   an out-of-tree module against 6.17.0-6 headers. To build on 6.17 I
   reverted 41b545859 ("Use drm_gpusvm_pages for user mapping
   tracking") and added small compat shims (kzalloc_obj family,
   dma_fence_init flags, dma_buf map_sgt_unlocked names,
   zap_special_vma_range, hmm_range_fault_unlocked_timeout via
   hmm_range_fault under mmap_read_lock, amd_pmf_get_npu_data stubbed to
   -EOPNOTSUPP). srcversion 76586BF06094D47B25CFE19. As far as I can
   tell from the source it includes a8aa0954a2f7, 42d1787a575d,
   fac7a5f16230 and 8e2afcd2b579.
   Module parameter tdr_timeout_ms left at the default 2000.

Trigger:
   Not the reporter's stalled DMA. Mine is one long-running command: the
   mlir-aie passthrough_pykernel example with its copy loop repeated
   REPEAT times (about 20 us per iteration, so the run time scales with
   REPEAT). REPEAT=1000000 runs far past any TDR period.

Steps:
   1. modprobe -r amdxdna (distro DKMS 2.25.0), insmod the test module.
   2. REPEAT=1 and REPEAT=20000: both pass.
   3. REPEAT=1000000: forced TDR.
   4. REPEAT=1 and REPEAT=20000 again as a recovery check.
   5. Steps 3-4 three times in total.
   6. Cutoff: REPEAT=50000, 100000, 150000.
   7. rmmod the test module, modprobe the DKMS 2.25.0 module back.

Results:
   - Module loaded and probed cleanly:
       [drm] Load firmware amdnpu/1502_00/npu.sbin
       [drm] Initialized amdxdna_accel_driver 1.0.0 for 0000:06:00.1
             on minor 0
   - Each of the 3 forced TDRs: the command returns
     ERT_CMD_STATE_TIMEOUT and the kernel logs exactly one
       amdxdna 0000:06:00.1: [drm] *ERROR* aie2_tdr_detect: TDR timeout
       detected
   - After each TDR both recovery runs passed. 3 of 3 recovered.
   - No "smu cmd ... failed" and no "Resume failed" lines in the boot
     log.
   - Cutoff: REPEAT=50000 passes, 100000 and 150000 time out. Those
     REPEAT values take about 1.3 s, 2.4 s and 3.4 s on this machine
     (wall time measured earlier with the DKMS driver). So one command
     now gets about 1 x tdr_timeout_ms. For comparison, xdna-driver
     DKMS 2.25.0 on the same machine let REPEAT=190000 (about 4.2 s)
     pass and timed out at about 4 s, i.e. about 2 x tdr_timeout_ms.
     That change matches the new "no progress for tdr_timeout_ms"
     check in aie2_tdr_detect; I did not time the cutoff on the new
     module more finely than that.
   - rmmod of the test module after the runs (device healthy, NPU
     recovered) was clean, and the DKMS module loaded and passed again.

Limits:
   - One machine, one firmware (1.5.5.391 as npu.sbin), not npu_7.sbin.
   - The trigger is a busy core, not a DMA that never completes. On
     this machine DKMS 2.25.0 also recovers from this trigger, so this
     result alone does not show that the reporter's case is fixed. I
     have not written a stalled-DMA reproducer.
   - Out-of-tree build on 6.17 with 41b545859 reverted, not a full
     drm-misc-next kernel. Behaviour changes in the DRM scheduler,
     runtime PM or IOMMU between 6.17 and 7.4 that keep the same
     function signatures are not covered.
   - I did not reach the dead state, so I did not exercise the
     remove-path deadlock on dev_lock; the clean rmmod above was from a
     healthy device only.

I can rerun with a different trigger or debug options if that helps.
Thanks to you and Min for turning the fixes around so quickly, and to
Andrei for such a careful report; it made this easy to chase.

Scott Boudreaux
