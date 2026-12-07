Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B57606A334
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=r84XXWDF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D381E10E8EC;
	Mon,  7 Dec 2026 05:48:47 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011041.outbound.protection.outlook.com [52.101.52.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D036510E8EC;
 Mon,  7 Dec 2026 05:48:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PAaOJ7Ckz0xq/NyUS5T3UPcppKkoL3NI86VRDwxNzmNX4wr6a0R0WvL0TN+a8x5AtlW48j6GgQ6ya3zVNVbS6d984jY2X+oEit2JFi4jgNA+MWqalfm9NY6wgocwNaRvFSvcPVPKl/ognd7pbzymhm+w6XrXkszm2J3atRxByYA7Z4ei9W/HfK/zG53qHIdsRGfO1CbSBB5UbDZSdOEG1vhkAkKmu8O8EWdDKLCWSaUhqNQ79ledrT/Efo0yUljV/cfRl7EU6MK40EeCcf6dgpyJj6Ky71AhjutnD7GlT/kR7CBUj2lfuSbLlV8u6O+SnEBRHAGsAPSn/arJKbVoaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O9dnsPhL+MUNUEBo+Aa5qQHkovKeJ/4NiJOOJB8NWlI=;
 b=nHauRCZgsyI1X1YNK7e6iuissrAVqikOAyGA8NSleVksS2+738oeiUFMX46elHQwMXO2XaKXelS6hvM3xHMDKWJlIxylIhwlpmpO2mZUA+i31VVT/ILZ3ui31HI99rDPI0F1dfvAu7ptY42Rdcwyc0sxzEKahVc6/taPjL0qyuEV70AUN/DOszbnCoSgVVaGjXadhfR+pbPieNMX7FO9JfLm7YFJSz1++XX5GljxLpSnW2MkpP7nOKIcZdBEH75KldmtQm8Zs+IIxX6exj1+L50tvjtLbECd0uiQDh9NWpJ4j+mfpPCdHQptRxFWFEe98ORLOk3xyORFZEwK84Gasw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O9dnsPhL+MUNUEBo+Aa5qQHkovKeJ/4NiJOOJB8NWlI=;
 b=r84XXWDFBpxr8+da6Ac8C+sOudbjimS6InHu/lEoTZRkGpqCEDUIPWbceSE/k7GS31fV6DLGxhQ7LhJrQL30tdSkZ3OnlHjDuf6hROJ3v6vvtJiCiDmE2YhGlk4EPWzC0JqiMQh66klz6kZl4Bg9Ti5mCpLw0yE7OBbR5twU5CcnuyQ8G6yqoW8M4iyceKzyYbtw5y4F4hjYRCYgvediJ1elbH2ONSxF5ZCaNPDmui/qYnPYjwK0mYS1TZZxy6gG8vB84ZuSvpCZ8kOw8YqjYyI3k0kZXSW6+Ee9BpLpntr12slnMh6U0wpyrjmVRMQofVCwlpW5/tfCxBIv4UtdTA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH0PR12MB5606.namprd12.prod.outlook.com (2603:10b6:510:141::16)
 by LV2PR12MB5871.namprd12.prod.outlook.com (2603:10b6:408:174::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:48:37 +0000
Received: from PH0PR12MB5606.namprd12.prod.outlook.com
 ([fe80::2ac1:c264:1493:a057]) by PH0PR12MB5606.namprd12.prod.outlook.com
 ([fe80::2ac1:c264:1493:a057%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 05:48:37 +0000
Message-ID: <286ba5e4-6358-44b6-92a7-63f08bbf8184@nvidia.com>
Date: Sun, 6 Dec 2026 21:48:35 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/3] nova-core: only bind to GPUs when explicitly
 requested
To: airlied@redhat.com, Lyude Paul <lyude@redhat.com>,
 Danilo Krummrich <dakr@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 nova-gpu@lists.linux.dev
References: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
 <20261207-nova-nouveau-gsp-v5-3-44e7c28a72a5@redhat.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <20261207-nova-nouveau-gsp-v5-3-44e7c28a72a5@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0272.namprd03.prod.outlook.com
 (2603:10b6:303:b5::7) To PH0PR12MB5606.namprd12.prod.outlook.com
 (2603:10b6:510:141::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR12MB5606:EE_|LV2PR12MB5871:EE_
X-MS-Office365-Filtering-Correlation-Id: 938a9d5d-9118-44fe-98bb-08df5425bd29
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|366016|23010399003|1800799024|5023799004|11063799006|4143699003|6133799003|261009223027099003|3023799007|18002099003|22082099003|56012099006|261102123227099003|261022105027099003|261022113327099003|261021121427099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 729AFldVRvWWTvP8O55qGFl4xMqsYJwNu7b405eKvpyj3qJjnYqYn4NOI6t3zfoVJvhBP5x20d1FNROUhoIUH18FJVSVs/a8JM4XnvLwouHgxXDTmDfEMpU3Z4BdRGWbM2pVcw0vsBnpjjTdybcByiO7yOt05f5V3woPuDel8b7N/qLqhI4Eaf8qqGYXZmU8BUKN8zsvYIo30bqG6ZzJHuHv6OwDPD+sye4nv7xA44Ju1VyN4mhRLiEzn4caOLnd8C85eMqChEBP2BTkrmRHqZfVU7M1L/QGPAe1NOCppqHTQiOFZ42XCxNLsixn0JEskdf0SRrrdB32FNXaxRO2ven9NqDli+krfDffcoA5smMTlRIQe5GdlSr9CGT26Nk6P3A1rOSKrwkBwlsZ0ANqGZFszEdvMEjaLLZF40NcA+WDh60liGVcGLD2hquIng39B1p+s5gsVhVDuv8K5LGK025Ff7kr+GMn7JZSP7KkGu7tWhuKm45FqkCmer+9TjHJM3hq1TjPP12YG3p0HmK9a/bffYlORUS3FIHecedbRc2n6Hl+ZiXxs/vDs9H1QOp0OpaqY9ZzdMnpQ/M6UV8/yBnOaPu+QKuZC1SHMqxxkSLxhZ78yiA4WWufVQIfcwOlkFlViRPCvATQdseapdkCEH4DggcHgiIks2e1ks+gSZI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR12MB5606.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(4143699003)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022105027099003)(261022113327099003)(261021121427099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RGRiSDZZaTZBbTJNREJUd1QzV3ZqcEdFanp2dHZGSks1aG4yRm5pOGpPK1RO?=
 =?utf-8?B?MVJWNGE4S1pxWmRMdGcrV3FhUlU5Q2JNNFBVaU9BVm4yQ3BaVnJURzdqdkgw?=
 =?utf-8?B?dnZYakdTaG1vZDZ6UHc1bTZCMFdJYlZnZVV2TDJGbjU5VEFGMnAwbjUzdmFi?=
 =?utf-8?B?UE40UlhrQ2N1a01pUktLTDhTSVRMSUJpQjl2YStzSno5cUV5aCszaE1BKzdL?=
 =?utf-8?B?Y2R0SDh0UzE2TWxDUHk4ZkJhWXBQYmt4Z0tHUzhySnhOMVJhc2srMjhMbnZs?=
 =?utf-8?B?SDQ2TmVlZ3M4NnJNV2d2WGhjSVNtMXd3MWQydHdKMk9OYlJmT2NhVXFwZHZE?=
 =?utf-8?B?Q2VoaTVyY1MvUEt4b1ljd1RQRlR0THZmQnNZYUlydGlsS2RTNkUxWll5YjNj?=
 =?utf-8?B?RDdYVDRPT3RYVXJiWUNuS2NtVnNaREl0d01CeDlrMzZUNnVXbTExNlU2eDU2?=
 =?utf-8?B?Z2s0QTYyYzBCM05jejR1dTZtaTN5NFIzT29UZjBTRzlmRWEzTEpVb3VGRjU1?=
 =?utf-8?B?OTVJKzl4UUhlQ0hsVWQ5TUJNUGxPSzdRVTlpaVEyczBxanhTM1dGbUcybkhr?=
 =?utf-8?B?MHVDNDBuUHVYQmd5ZjFzaFdYcEhXdCtJMjdoaUJxZCszemtCUUZhcUh1bTRs?=
 =?utf-8?B?L2tlOXZhaHBnV1ozckFnUHkybENaRHc0RVJFRDZpbFJIcFVEZFlmQkJWcFFw?=
 =?utf-8?B?WG1LZnVZd1lCcllFb3VESFVEZjRuK0Zrek51ay9KWmwwcVQ3L3ZaLzQwVnd1?=
 =?utf-8?B?b2NNRzVvQmt1cUhlQkh4eDE2MmNvWGFqWTZhLzJJQ0t3LytPbVJSNis4cUV3?=
 =?utf-8?B?UWtUa1I0REk3SGhNb1ZJYSs5bkk1Y0RkbjV6NGhieExsQThXQitTWUttUjFa?=
 =?utf-8?B?ZGIxbUtiK01LZUJGMW5VR1E4bGtVeEVUNW4rUmY2amMrUyt4WTZ4UksyaGdm?=
 =?utf-8?B?SVNMSWFSb25Qam5zaEM1T011RFJvZE11U280OFBmalNvRWFmTUp1d0o0K1l4?=
 =?utf-8?B?NS94QXFQSU5tQXRsNHRBSjc3N0p0OExybFF4NFBuMERVWllQZEgvVkFvbDRS?=
 =?utf-8?B?VTFhYnFYL01QakViUy9ybEc0elQxUnNUNzg0TG5QQkUwUEs1bXJ2YVdrcnd1?=
 =?utf-8?B?UjNkTVR3MGt3TERRM0oyTmxUWGVZMmJJR0xLVDhYWXdUV3VHOXNFMExHWnUw?=
 =?utf-8?B?bVR2emFvRVBYMmFDYWNWR1VFSWRSQ1dCR0ZiTnJDV1RUQ2hsRWdvM01sWElY?=
 =?utf-8?B?K2kxR0h4SzQ4TXdJcEtFaEE2YkZlczFuVktnV3JPdGFRQ0V0MnlpNHZGNjBw?=
 =?utf-8?B?V1dFMWpTYWZGdmQ5RUlOaUZpbjlVbUU5VS9GZUhOSXIzWDlMV0hpRjJIVzNJ?=
 =?utf-8?B?MWJSb1FhbDF2NGV4KzlVKzFiZC9tbkFyWDgwVVR2am1VZE9QSGQ5UnNJOG1r?=
 =?utf-8?B?NGY3TnZTWFBTdjRUeXdwMk85Z2ZJdUJ4emxvZURBRCtXV1RwL1JvZFZXWEgx?=
 =?utf-8?B?cjJtUGVURys2ME44TjVUcmFjVDZITUR5VXpCWmZZMGdZOTdsalVNREF0WlN3?=
 =?utf-8?B?V1JJRmQyWUVCWGp6eC9vK2RvZmY2ZzlWWVR2bW9ORU9BSHV4bG8rOHBTSXFw?=
 =?utf-8?B?TU5YZTRYMFh1QmVTYjhZUmttWk1Cd3c4TWhQUXNEcmdEMThzQ3JRcFJCMFJR?=
 =?utf-8?B?MVFHSFdSbENhWDZqdjRGb1ZHaEh3RWhSR21qeTdVRjJqQlZHR1lxS0ExTklp?=
 =?utf-8?B?YkpFbjdwZTA5NnIrejMybmJuOHdsNWZaNld3NitRaVQwbUNSL3crTDJjc25J?=
 =?utf-8?B?NTRKR3h0dGM0VkllcmZzN1Ftc2hhSktudENRb2Zva1RDSVBHUGN3OHoyVWFt?=
 =?utf-8?B?VzJIK2VSUXAwdmo0U0lJYmR5ZTFYQ3pGd1pXd21zVHdTSTdYY091S3FjcVFx?=
 =?utf-8?B?TEZraGljc29udG92RzFLQlYvbStQMC8rU0ZmTkIrd0hSNDJya1Nib05hakdU?=
 =?utf-8?B?dDBpazRaS3pGa290MlN5UTlQaVJ6TEJQbTlMNnhPQ25vUmh3R21PSFF6am9J?=
 =?utf-8?B?Sm5jTGJtTnRUYWpKWDEwdzN3YjBLUHNpamdyaWpYUEN0cTNocEFlYnNHMWxx?=
 =?utf-8?B?Tm1tRHBrRENKdFFCZVVmQVp0M2pCT3VKUHUzUDdLSStSbVZUSVUyaGpGQlhF?=
 =?utf-8?B?dTg5cWorUVRxMC9BWVF2WWEyK1NOTS92YXNYeFREVXJFeUNvZUNKNkpSaVlC?=
 =?utf-8?B?bXcyNGFNZ05uK0VCanVseVZ1dEZzS2VIdW5ZMHVJakh0bm5GV3dHdXBVaEZK?=
 =?utf-8?B?OVhpbUkrMVoyUnVPenBEVy9RTjJnRnZzQ3NwZU5aempOWWFDQXFHdk9oWVdF?=
 =?utf-8?Q?tSvbBTVrdKc7wVV8=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 938a9d5d-9118-44fe-98bb-08df5425bd29
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB5606.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:48:37.5116 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iixmzdM//jqKhvfGRTTJKN1qKZtHNL9/cypXMsb3TN1z4x9UFyv2DGocUn6pR63c0IcxplHAJ7KTwrjcNMD+2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5871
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/6/26 4:56 PM, Dave Airlie via B4 Relay wrote:
> From: Dave Airlie <airlied@redhat.com>
> 
> nova-core currently binds to every NVIDIA GPU it supports
> (GSP-capable, Turing and later GPUs), competing with nouveau for the
> same devices.

I do appreciate your fixing up this situation!

> 
> Add a bind_gsp module parameter, defaulting to true unless nouveau is
> built and configured to claim GSP-capable GPUs itself
> (DRM_NOUVEAU_BIND_GSP, default Y). Unless binding is allowed, probe()
> rejects the GPU with -ENODEV and leaves the device to other drivers,
> such as nouveau. The PCI driver still registers, so module autoloading
> via modalias keeps working when binding is disabled.
> 
> Configurations that do not build nouveau are unaffected: nova-core
> binds automatically, as it is the only NVIDIA driver.
> 
> As nova-core is work in progress, the default (with nouveau built) is
> to not bind at all. Developers can make nova-core the default NVIDIA
> driver with nouveau's DRM_NOUVEAU_BIND_GSP=N, or boot with
> nova-core.bind_gsp=1 on the kernel command line.


I should have mentioned in v4 that we really have no business trying
to override the users' wishes. If a barking mad distro wants to override
"default to n", that is their prerogative. It's even crazier to have
one's own kernel running code that tries to outwit what you configure...

And now, we have ended up with a worse situation because in order to
make nova-core bind by default, we must first locate a Nouveau option
(!) and set it to "n".

Also, the commit message (and the bind_gsp parameter description) say
that nova-core.bind_gsp=1 alone switches the driver, but we actually
have to set two boot args, right?

     nouveau.bind_gsp=0 nova-core.bind_gsp=1

(or the reverse when switching back to nouveau).

Can we please go back to the old days (v4 of this series, to be exact),
and let NOVA_CORE_BIND_GSP default to "n", with "depends on NOVA_CORE &&
DRM_NOUVEAU" and the nova-core default set to:

     !cfg!(CONFIG_DRM_NOUVEAU) || cfg!(CONFIG_NOVA_CORE_BIND_GSP)

so that nova-only builds keep binding?

thanks,
-- 
John Hubbard

> 
> Signed-off-by: Dave Airlie <airlied@redhat.com>
> ---
>   drivers/gpu/nova-core/driver.rs    |  4 ++++
>   drivers/gpu/nova-core/nova_core.rs | 22 ++++++++++++++++++++++
>   2 files changed, 26 insertions(+)
> 
> diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
> index bea1b1b0844c..89f53944597c 100644
> --- a/drivers/gpu/nova-core/driver.rs
> +++ b/drivers/gpu/nova-core/driver.rs
> @@ -106,6 +106,10 @@ fn probe<'bound>(
>           dev_dbg!(pdev, "Probe Nova Core GPU driver.\n");
>   
>           try_pin_init!(NovaCore {
> +            _: {
> +                crate::NovaCoreModule::check_bind_allowed(pdev)?;
> +            },
> +
>               _: {
>                   pdev.enable_device_mem()?;
>                   pdev.set_master();
> diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/nova_core.rs
> index 84f777844592..f5481112d49e 100644
> --- a/drivers/gpu/nova-core/nova_core.rs
> +++ b/drivers/gpu/nova-core/nova_core.rs
> @@ -4,6 +4,7 @@
>   
>   use kernel::{
>       device,
> +    device::Core,
>       driver::Registration,
>       pci,
>       prelude::*,
> @@ -68,6 +69,23 @@ pub(crate) fn debugfs_data<'a>(_dev: &'a device::Device<device::Bound>) -> &'a D
>       }
>   }
>   
> +impl NovaCoreModule {
> +    /// Check whether nova-core is allowed to bind to GPUs.
> +    ///
> +    /// Binding is allowed by default unless nouveau is built and configured
> +    /// to claim GSP-capable GPUs itself (DRM_NOUVEAU_BIND_GSP, default Y);
> +    /// the `bind_gsp` module parameter can override this in both directions.
> +    /// Otherwise, NVIDIA GPUs are left to other drivers, such as nouveau.
> +    pub(crate) fn check_bind_allowed(pdev: &pci::Device<Core<'_>>) -> Result {
> +        if crate::module_parameters::bind_gsp.value() {
> +            return Ok(());
> +        }
> +
> +        dev_info!(pdev, "Not binding to GPU; (bind_gsp=0)\n");
> +        Err(ENODEV)
> +    }
> +}
> +
>   impl InPlaceModule for NovaCoreModule {
>       fn init(module: &'static kernel::ThisModule) -> impl PinInit<Self, Error> {
>           try_pin_init!(Self {
> @@ -97,6 +115,10 @@ fn init(module: &'static kernel::ThisModule) -> impl PinInit<Self, Error> {
>               default: false,
>               description: "Keep the GSP-RM log buffers in debugfs after their GPU is unbound",
>           },
> +        bind_gsp: bool {
> +            default: !cfg!(CONFIG_DRM_NOUVEAU) || !cfg!(CONFIG_DRM_NOUVEAU_BIND_GSP),
> +            description: "Bind to GSP-capable GPUs, making nova-core the default NVIDIA driver",
> +        },
>       },
>   }
>   
> 


