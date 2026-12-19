Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F164606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 03:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pejNlaC+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9D7310E032;
	Sat, 19 Dec 2026 03:40:08 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010052.outbound.protection.outlook.com [52.101.46.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3612C10E032
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 03:40:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UPHTHgGJcRXZNzM+8ciU014X8+XoswSaAuiWQiNz5FKUAPsIDqFeeR7is3nCEAA1jJcsiE6ycTNUkebMyEx+KmkJA5WZcph2JIPgIpndhus03zR781H3LoM+FAHrA0ttpeHi1UT9n7Bg0wIzOXW2q1He2cEdQeE4wc4jspVkptRQG0GuwKSJ3+EinRYM7mSCGw2DwvBZ7Ojj9V3SDi+DQr04WMkVoEyOylLUasGIZbH62E8ABZtqlLu0bIjtVMMo0PjhJqRmgW6V2PSg9X6VYmUKTKaRghvaG94a9NqlqK+2QdvLkXHQf1KB+GmipnKVeAfhpm8C//G+3VTzQlia/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nlx6E5iwbEsJKnRmx9f/3/E2+6nikkGHYEIdDiRc5gU=;
 b=STxqXI1put4iNJMyCVGZIUV0FdeH5LQwC2h5iv2a+FVfuBanA9yavyASpHLUAjOMlU8Z8jZ7hOkvM8FPppkAh89vjY8tMyX+A3kdFUtJ8MFklZ1ZBAeeRifr5ZwlqHIVpxRQqq3zMeM+zBAHOEHycexQGWuWelHusnYK3n68K4DayD/COaFw1Dkrs+tIOKt6wQCPMmMZkQJdhz0tS5pBdOf5ZbzAjNwM9kHN8SAk8Jdfq0ptVo+n/Bd9A+P4rRBz18Lj8QFV5RKdEzu4kY8MOBuc+uGbhujj0lTW/Bk2qbWw/Ht/5nfCofm9EeSG1aiAUBu/VXRrLHyTx5WhdSjPbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nlx6E5iwbEsJKnRmx9f/3/E2+6nikkGHYEIdDiRc5gU=;
 b=pejNlaC+NCjpBaN1tZgKbm7OTpTXAckbg37LpkfL2zMIfBX1MoR4wsBOkUqaVs7/s0GfCPCG2RGapm43Xk5yAF20YqWFpT8YyS/+GdJmuAAFVNpDonjlngZNGpF9MuvHOrzVPgwi5xN7jh0AJgGf05EyC6c+PU5rius4YnbeR/0FEYIgdP5cXg7/NVhVkZ3PY1eefx5hXUeV/V2JRxC3N/gj3G7JmGQiDHzXh0jqt9LpQ5c8T0UDNhGAfs0sI665CrZ3CNxY0AxlhhI/mZg+fMdDfH5RJu6R8GV4eO9dTmxRtd352n5Q1QXNQiYVGoLtPvHg6cbmpAtSmp0Isdmasg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by CYXPR12MB9388.namprd12.prod.outlook.com (2603:10b6:930:e8::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Sat, 19 Dec
 2026 03:39:58 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Sat, 19 Dec 2026
 03:39:58 +0000
Message-ID: <9a189fb0-b0fb-442d-880c-e6c310c89f7e@nvidia.com>
Date: Fri, 18 Dec 2026 19:39:56 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 6/8] gpu: nova-core: gsp: use dev_dbg for unknown
 message functions
To: Alexandre Courbot <acourbot@nvidia.com>,
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>,
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
References: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
 <20261218-r000-followups-v2-6-208594460e07@nvidia.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <20261218-r000-followups-v2-6-208594460e07@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0220.namprd03.prod.outlook.com
 (2603:10b6:a03:39f::15) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|CYXPR12MB9388:EE_
X-MS-Office365-Filtering-Correlation-Id: 5127d690-d637-4d0f-527b-08df5d81c14d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|1800799024|23010399003|366016|4143699003|5023799004|11063799006|56012099006|3023799007|18002099003|22082099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261022113327099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: sKWbur2UZ4Nd+9kmnWpSgcbxt77Fi94TEmDBwiRNFMwe0Hldo/rCp4xX0479Il6wiFRk3gN3iVAGeM+jE4qjB0EpwDw7zycxMHBGmznh9BO/effw89WMosPRlV3KYHb9qbbVjSl+adDkm+SVvYO+jIgFM+1k4Vw2sHxeIfHFhPMOQvPTMYL8/v8ZgvitJ7tnz9IWJoCgNbeDnMpom5MlzKe9Npz43YAbL+0NQnxW48/wPBJbtHBRKxx3lxlt0TyBYk2JQ3efWBRWjy+OuoxQ+FZuMJni03SHZNFH4zJltngEFHGWox58HLudOjasbRTBdqAD9/hDCRQTz72Fu1gLvp5OyDTuW9nBkePvS1LZ09/FaQmyj1QAX5LjvIe9z/HqYuZgoV2WVMVQQNULGilhssTMGSuKunLCbH7rsPiveSgxsSHsbM0neM2bR+ZlyuGGqjg/QB6+i9tuXnGE9+LgtIpkKAMOmtDdSLA50mUZ96KPJ0gP9/zKRx9/78kwqlIt0xf4iXqcX7xOVZBoGx7JhrTCgbAqjAy+lKefeyBtGCHDwpTi6FW9ZWdg0+xQI/vgvgEGUCSKF+GwomfIpvZ4Aii3WUKyPP1WSV8+FP/cbQqwLWA9Z9bwwO0SgIaOi3XLbza5uBCVodu/nO2TWx41QJrwBgPF45h20b4UEwoGH0Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR12MB5614.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(4143699003)(5023799004)(11063799006)(56012099006)(3023799007)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022113327099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WFl2Rkx0YjRUczdQRkJoOEVyQXBjeGo1bjI2RS9UTzlObUVwOUtlWUVqNHEr?=
 =?utf-8?B?Y2ZyK0dyUC9FYUhpOEJNMlJCQktLeCtjUTZ5QU1vSE1tRFdOeTdIYWI4bnBR?=
 =?utf-8?B?YW4zWC9FS0VLa3ZSTVFmUHh3Vi9HR0Fjc04wSUlBMDNwY0ZoNGJQUmNtbm9F?=
 =?utf-8?B?MGd0KzZXSDdsa2IvMjJvUCs5RnMzdXBkdElKbElVSHlOUlR3WklpLzVibWdW?=
 =?utf-8?B?RzM5SzY2UzBQRVlLQjIrOXFSWHpEMWdoR1ljOENhQTliYnVXUnp4WEhUa2do?=
 =?utf-8?B?VlRLR0htVFVTNWswWkZubnVCQkl4VXFTbmhxWG0zZFIrUkFkbmdtbkl0WlhQ?=
 =?utf-8?B?bWh2TjFsSm1RK01Rc0VTTExnQlFTVWFlTGdxN3BnV1o0Qml3SWs5cDJYQXgv?=
 =?utf-8?B?MnIrV1QwTThOdzl1c0pyU0JiUE5QMnZySUVjU0VZY0pYTHQ0UG1TbTBxejFp?=
 =?utf-8?B?Q3hYaGZmbEZqbEljd2Y0Q0hCYmdiZHF1UlJKc0hSdDNkUDRZU1IwcTJNSUY0?=
 =?utf-8?B?V3gwaFpTNG9aOU5Xbjd3TyszTGlPaVgvU1hJWEJZb1ptWXNxcjdHekxveWxU?=
 =?utf-8?B?Q3ErbzBkOFErQUk0WUQxbC9NeGxKaWFoNmEvUXN2dkNqL21OandQM1ZFOXkw?=
 =?utf-8?B?ZlVzaDEzbHFyS09PcUhUTEFQMTVOTDlyRktWaGk3OFBVcjBMM0xuYWhmeG1M?=
 =?utf-8?B?REwzM1dwOWVQeWI5NlErVElLbjMzTkJsZVFMMWZVVzZqSCthM2Z4ZDFnS0JF?=
 =?utf-8?B?SFovWEtxeFd5WWh2cjRjMkc3dE5JVmFyQUFFWm12U0RyeElocmhSZE56d25h?=
 =?utf-8?B?RkJwVHR0bFFRSE9BSWt2a29DOUowSUU1ekc3VE9OVm8rdHNOUzc4T2U2ZXcv?=
 =?utf-8?B?YkkycDdtTmc3cXZ3Q0dUamtJNXlZSTBVQXp4eXFQd0NoZUhCMnZjNTFsRlhF?=
 =?utf-8?B?UDZMMVFYQ2huL1Eyd1dzMzVNYVg1R3U5Zk1TNGQzOUsreWN2elVBRkFVRC9a?=
 =?utf-8?B?L3BROHZDTEJsczRrYi9VUFU0N0ZRK09tMmswdHdqSHVrT20yUnhzS0dobVQ3?=
 =?utf-8?B?aXZBR2VhMnVDRTgwYmU0Uis4azVrNzIyTjhHSGJKeGJXeFpONWZNM21QWlNx?=
 =?utf-8?B?SnFBUmtnQjJlNTVPUHhHbHNMcDMxaWdObVFkdUZWbm8rRTl0TzkwN0FBVjhj?=
 =?utf-8?B?R3dhTVdjUDBzenFuWHNCNm1ldVBVSG1xTlBIeEZhc09RQzJPR3hIS0ltTTZF?=
 =?utf-8?B?cC9zVG1FZjNReFUrV2dDM1RNMzF0U3N6U2xheExTbDRQRGgwb05rRXE3UDNS?=
 =?utf-8?B?TGNrUDdUYzZYZUdYd2R6ZlMzT1E3akUzUVF5LzYwMlZQSjN2WXAySEw5S2pX?=
 =?utf-8?B?ek5YKzFPaU9mcWcwM0NkZ01rdTdqNU0xM2w3NDcyemlJRnV6NitRNUJNQU02?=
 =?utf-8?B?WmdlVmJwdkc4L3h5UXozZER0VHJ3VGNwbmtlNVZFcXM1MnQ2NlQ5anA4VlJF?=
 =?utf-8?B?aGNjL2ZGYm4zejV6SHRzdk5LVUVEOXpDOTNKL1Bibkt1U3lydWVnWGk1UGNT?=
 =?utf-8?B?ZFlNT0JNMGo4bENaV0hzNTJaQjNpQlFnY0hYbWNmeGhKTXhWd005Mk11cUJZ?=
 =?utf-8?B?Ymx2ZloxUEZwQ3BGNnl1QU9LOGJMSDhZcXlWQkIxZlYyTjNHZzlOZVZGTVR6?=
 =?utf-8?B?dWFNYjJDOXc1T0JyTk5QMmVoWERzY3Z0R1NlWGZoQnd1cldWWEplMWY3WEtP?=
 =?utf-8?B?SWdjZjJvVnNHVjhCemZ0b2JEUTI3aElEVXl4aC9pcE5HdHZqemx5NVFRN3pk?=
 =?utf-8?B?V1RZSzNHelRKSG05MmlDM1lUeVREeVQvdGNPQUl0L3ZNM0oraTZLeS9QbWVj?=
 =?utf-8?B?U2ZkakdNVUtpKzRFRFBudTBzemk4bnpVcCs3REpQRjF2VVVaNGpsODFFTGNo?=
 =?utf-8?B?T083WitHdGFqM3dka1ZIR1dCMERuamFQaldvai9salRjeGpSWWJTdDF3OVN1?=
 =?utf-8?B?UEpuT3M4bS9QelROck9WM2IvTWlETktYUm84N0Eyd0xheUhpQ0xWd2p3YkN0?=
 =?utf-8?B?cndJUnZkbWpGVHptOEhTalpJVHo4Y2ZmVXZGTm1ra21tSlI2LzAramdUb2Uy?=
 =?utf-8?B?ZUV6UWxsWEpoL21wUDlEN29oSGdhbytYQnkyKzlnS0pZdU5sRFpxb1l3YWpn?=
 =?utf-8?B?R01tcVBaUldNTjdyUE5iWVZXTDJIaDJQMTYyRVlEQWNSckxkWFlHWGc4Y2lh?=
 =?utf-8?B?TVdOUW1JM0JjMWl0MjUyd2FsZ0Jkd2ZOM1VGN3RHYVNwMWtYb3dtUzFRMGpD?=
 =?utf-8?B?S1d3aW0yM0ZmOG5KMFptOURBZ2lPSTFXR0ZsbkxvNmp4L2dWajNuUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5127d690-d637-4d0f-527b-08df5d81c14d
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 03:39:58.6841 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7bdYMpoaJLVliMIwH0UBjHN4yh0QKQJAX16e8vbMcWhQNBXtKtrpOrbctnGS9YICt30nNu30xdK29gFQ26xM3g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9388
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 4:37 AM, Alexandre Courbot wrote:
> GSP message types may be added in the future in a backward-compatible
> way. Thus an unknown message is not necessarily an error.
> 
> Log these at `dev_dbg` level to avoid potentially flooding the log when
> a newer firmware is used with an older kernel.
> 

Very good point. A note below about this:

> Suggested-by: Eliot Courtney <ecourtney@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  Documentation/gpu/nova/core/interrupts.rst | 7 ++++---
>  drivers/gpu/nova-core/gsp/cmdq/gmc.rs      | 6 +++---
>  drivers/gpu/nova-core/gsp/cmdq/rpc.rs      | 4 ++--
>  3 files changed, 9 insertions(+), 8 deletions(-)
> 
> diff --git a/Documentation/gpu/nova/core/interrupts.rst b/Documentation/gpu/nova/core/interrupts.rst
> index 505a51cdf6a1..eb7aa8da8733 100644
> --- a/Documentation/gpu/nova/core/interrupts.rst
> +++ b/Documentation/gpu/nova/core/interrupts.rst
> @@ -573,15 +573,16 @@ reply or an unsolicited event:
>  * A function code that matches the awaited reply: the message is decoded and
>    returned to the caller that sent the command.
>  * Anything else is an event. An OS error record and a robust-channel record
> -  are logged at error level, and an unrecognized function code at warning
> +  are logged at error level, and an unrecognized function code at debug
>    level. The other known events (GSP logs, libos prints, assertion records,
>    lifecycle notices) need no action and get no line of their own, because the
>    receive trace at debug level already records every message's arrival with
>    its sequence number, function code, and length.
>  
>  GMC replies match on command ID and sequence number, and GMC events arriving
> -during a wait go to the caller's handler; unclaimed replies and unknown command
> -IDs are logged at warning level, and other GMC events are dropped.
> +during a wait go to the caller's handler; unclaimed replies are logged at
> +warning level and unknown command IDs at debug level, and other GMC events are
> +dropped.
>  
>  RPC replies match on function code and sequence number, whereas unsolicited
>  events match on function code alone.
> diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
> index cfcf3944b1db..d38cd1af751e 100644
> --- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
> +++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
> @@ -284,8 +284,8 @@ fn reply_status(&self, command: GmcCommandId, seq: u32) -> Option<u32> {
>  
>      /// Logs an event, meaning a message that no caller was waiting for.
>      ///
> -    /// A reply that nobody claimed (e.g. one that arrived after its request timed out) and an
> -    /// unknown command id are logged at warning level. Other events are not logged.
> +    /// Unclaimed replies to known commands are logged at warning level and unknown command IDs
> +    /// at debug level. Other events are not logged.
>      pub(super) fn log(&self, dev: &device::Device) {
>          let command = self.header.command();
>          let seq = self.header.sequence();
> @@ -297,7 +297,7 @@ pub(super) fn log(&self, dev: &device::Device) {
>              // Nothing to do for the remaining known command ids.
>              Ok(_) => {}
>              Err(_) => {
> -                dev_warn!(dev, "unknown GSP GMC command {:?} (seq {})\n", command, seq);
> +                dev_dbg!(dev, "unknown GSP GMC command {:?} (seq {})\n", command, seq);

Actually, we don't want to flood the logs even at debug log level.
So here, let's use rate-limited printing, so that we get an indication
of this behavior, but keep the logs manageable.

>              }
>          }
>      }
> diff --git a/drivers/gpu/nova-core/gsp/cmdq/rpc.rs b/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
> index af8de8a02ab5..78308c9382ac 100644
> --- a/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
> +++ b/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
> @@ -227,7 +227,7 @@ pub(super) fn parse(dev: &device::Device, element: GspMessage<'a>) -> Result<Rpc
>      /// Logs an event, meaning a message that no caller was waiting for.
>      ///
>      /// An OS error or robust-channel record is logged at error level and an unknown function code
> -    /// at warning level. Other events are not logged.
> +    /// at debug level. Other events are not logged.
>      pub(super) fn log(&self, dev: &device::Device) {
>          let function = self.header.function();
>          let seq = self.header.sequence();
> @@ -242,7 +242,7 @@ pub(super) fn log(&self, dev: &device::Device) {
>              // Nothing to do for the remaining known function codes.
>              Ok(_) => {}
>              Err(raw) => {
> -                dev_warn!(
> +                dev_dbg!(
>                      dev,
>                      "unknown GSP message function {:#x} (seq {})\n",

Here, too.

thanks,
-- 
John Hubbard

>                      raw,
> 


