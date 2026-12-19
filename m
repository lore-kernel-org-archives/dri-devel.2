Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A73606A6A5
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 04:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=orga8i54
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB1A910E109;
	Sat, 19 Dec 2026 04:08:23 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010056.outbound.protection.outlook.com [52.101.46.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32C9A10E109
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 04:08:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DZAUXkGky4EJRYHAMlVZvsowsXVSgBxcQ/n4SMGAW21HX5Y05t67ZUIdx2WzCUF+9wcsz8QHfUJ5fvMosSBkflkwUNk8Ti9kDePcxdfWOtdmE5TAHmuFyE9yTeZUpo1AKX1ax6FrJk595Ra8ch+h9WRSM/bp0J6yo/IuLWeruFlj0TZsahewMqihAdHAtDi803zYd2HdYC8iRQabvrNpRpCKq3T0Bob/xETZjawh3yn+dT49f2dam+pLwsloByjWRSrP9rsAxWFjC3E3TDdzrV9utL/nO1sgvx5VrmQL4LeJF3fQqCviBPFuXECBLnap8oJXUKXlgdWfnTpYhSLCVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ExnUNvXwAE+/5kKw04xEYf1CzEd/KuHjb7/YSnn9C20=;
 b=uS2QPruQDwKvq8IaTifh41ZRUrzc3tYaq9bFjsML+50q+OS8huJOckHWgabB/o7mYrU8PbGxAz65aLuwQkpoJPwnLEKJBDYgNeciI7gIaghynFgv/R/uLxLB3HyPgoihqAjIs/EululR25nfSE0AvxtxwDkVswtPhQDosrQ0DRb9mj3REBAexympiUbZZyBjkmeTd5XrqE3+I7g2tQ+C4bunr/C3eny2UEebRcGjWkxNrkDfO62lY6gXR7UmrcBXx/oGYPLJPpAGfTKJhQFc9Ac1Tpo4I8RkG4nkw65UlhgyBnKgS6l5QX1ah8ced4oe53Sf6Dms0cdZvwioiUbMTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ExnUNvXwAE+/5kKw04xEYf1CzEd/KuHjb7/YSnn9C20=;
 b=orga8i54scIfh2qPeYejgcHQowhY13M9arE3on23XnHFwGabuVL3Hx5an4tyUiTDZLWrPcTqK4bOzCMro0VQZpuHkXl09kUl3RC+BYxfF96PBC0GRmu++mhqr3ZLyBz4DAUW1/mO4vPowlnQLw2Ly2oUiRrJSVUiSsdHjg8rjkhPQgq2JPoV2VUpKAmHZTyH8LGabrmglI1BfMucaUThXfgvvemLTxYveI29HHbi67DAkK+yJbfnYxUaPemWIlg4lNIu6XPYSsovpa0jVx7tg4DLiYxtTg8KJyqbykKSH9R/aP0E10EE/joEcLfB4lFj/s30Pz/m33vdW5FD1GnbLQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by CH1PR12MB9574.namprd12.prod.outlook.com (2603:10b6:610:2ae::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 04:08:12 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Sat, 19 Dec 2026
 04:08:12 +0000
Message-ID: <58eaca47-4fa1-4cd8-a0fe-995676f63bf9@nvidia.com>
Date: Fri, 18 Dec 2026 20:08:11 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 8/8] gpu: nova-core: gsp: boot: ignore events that are
 not load-and-execute
To: Alexandre Courbot <acourbot@nvidia.com>,
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>,
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
References: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
 <20261218-r000-followups-v2-8-208594460e07@nvidia.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <20261218-r000-followups-v2-8-208594460e07@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY5PR13CA0026.namprd13.prod.outlook.com
 (2603:10b6:a03:180::42) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|CH1PR12MB9574:EE_
X-MS-Office365-Filtering-Correlation-Id: 16795bea-921a-45b1-2c39-08df5d85b318
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|4143699003|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|261026140227099003|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: b8b9gj5ARgHCnFZ31a27lPFCdljBABXeYYSSvN4Tj8M9cXntwHNcJIn2HrzpUWpsPR7lrAijMwv1bX0R/dhxWCHCFzim3/Bdb6nTWLMg/Gx1LXQgtV3N8NhCWWiaLiY3gMpcE0yAf7hSvP6AQFkGmi+dynnBwKtoMQc1+V8fZK3nvQcHkpXu0yfe+zwFq01UV8nQdwKmCszjIP4fBcruBjgH2mQlxVvlIi4otq0RtEQ/xgoJUp+mR7nfuiHuSPLig9P7bfTzfU96sO+F+O6zTs5I/3XGoS+G4BjlMMKrpM6dnk5CoKwzNsdixO6ugo7CCLM8I7KM/M4LYXKplrm3JWOXwyYWpMufUIFuPiNpyMlQvZAMHRSMuXfYOpX3NOxiNVhMJsy/Re3U8lPmYf1VDGBWShlmgepADuuBVD0JDbVQMTom1lTUUvB8/00mNF/0/edboO7DVdgKvkBbxXK5grpgVSmcr64eywvnUewqa3goSpzZryC4cBBeg7RP3siqGauBB9HOjY31NTp4zbpFweK2cO4AwKD6gq6OHpsxZDoA7A/rb9bbZUgOYLt0exb1kkK+h9iqBWwOcfeTFjWjHtao7ibUEK5amJhVLtlYVqlzJriOQb/Lt/mZ6GJS22SrerAGd+k7+HQneKTSXA/N2L8Tz+Gpi3alty5gs9D2rm8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR12MB5614.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(4143699003)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UFVKZHIwQnRpU3lwQWtmTU1CdUJsMThHbVd2RFNtd1Z4VUIrNzBJcE92cXpj?=
 =?utf-8?B?NFhVQklicjU0ZUxrQjB2bHZGc0ZoSlpLTXd4NHo2Q3NVS0RQVXJmeXJxRS9n?=
 =?utf-8?B?UDdWWVlRTEpmQnIzaXd4amRDZG15ZnZSNklqcG9Zcm1MdUNrYTIzbHVyWFVl?=
 =?utf-8?B?S0I4Zkp5TmJlTmZaSWs3dmVYLyttTTM4TmVqT3AvSU5ReVpUQllHenk5dE5F?=
 =?utf-8?B?aTBlamdja2NWWlptWElCRE5sZmJUTTZZYlM5anozQ2Q4M25SaGp2Q1g1VVlK?=
 =?utf-8?B?YkxvQ3M2UXh1UFRDbDZ2c2l2bW5vaWFRK1ZZeDBUaW1VcEJTQmxtQlBjME9G?=
 =?utf-8?B?bVhyUFlMUzNPQVpwb2U3ampNUFpzWElGV2J5K0dNbGZBOVdEVFhXRHFoaDNG?=
 =?utf-8?B?QmdMcXNtUHVNYnNvaC94SFVvKzlqclZVVlR6YTBZQVhRbW5oSmdUbUFLSEli?=
 =?utf-8?B?VmhqYW9TMXhFUlZlTk9KL2gyUTNYUmUyTlc4Vk9EbmhBZk5FUndlRUpRbTJD?=
 =?utf-8?B?N21RcTFNbjhWSEJhTDN4YS9UekZRdEpOOEpnbTg2QUg5cnBBdjJBZWJOdVJ5?=
 =?utf-8?B?N2xGL1ZLSmtYVmlQU1hPRFBQQzF5Y3NZd21xeVYzMENHSXlpRDdqWTRDSU9Q?=
 =?utf-8?B?ZDJwRy9pUW4vNnVuWUxrdFF4dklDZEhMK1BUUHpETEFvNXVFOWgwYnNhTXdC?=
 =?utf-8?B?eGQ1TXAwdVF1STA4OStQRVBDY0duUCtzVWthYTg1cjhDTFR2WmZhSWpoZGkz?=
 =?utf-8?B?NUtjdVFxelhaVWNpaXJFeXNZdy9VV1B6RTFsR1FRRTVxUnFkcSs3SlhvRUh4?=
 =?utf-8?B?WSt5MGtZbEVuMHpMSExZK1V3cVVVWTBXaHJRcFRSTXJzQXhwNzZKaU5vV3hU?=
 =?utf-8?B?SFJYN3ZQUCtOUTA1ZmxLYkF2OEJ4UVZVKzlGSCtCamNjTCs4RU9TUFJFYU5J?=
 =?utf-8?B?OENVcXRrbzFORTJsRExrWEw5T2NwaXFIMkxtekJPbWRSc1JLTmU4R0tGTlUy?=
 =?utf-8?B?a2JHdGRyY3ZTdzdyWDd4YmdCelpvNSsvcXUrRTBHRVdXNGFjZ1ZWNFZXYWVm?=
 =?utf-8?B?TG1VNktxSEtlYjRFanNsU3B3TjZTckw1b3p4M2J2RUZHM0IzSnlWcDR3dlBB?=
 =?utf-8?B?YXBwU1ZKTFZrM2c4cUNSRDFjcDNqNDl4OUhaZHZ0OG5paDhEemNERHBJKzd2?=
 =?utf-8?B?UHFFbzQ2N0ZCMm1QMjBld1gxZldWS3VNTzVTL0x3YnYzYVhBaEhJclppdGFZ?=
 =?utf-8?B?TEJqSHlvN1N4RWoxL0I1K2FWd0ZzNmFuMVpkZlV0dis0YW9KZ2JLRkR5SWFw?=
 =?utf-8?B?KzRCVGFUWE0yTFBFeHA1Z3FnU0lvdlI0cWE4bG9vdDFzZWxPQlZpWGVOMXVw?=
 =?utf-8?B?dlZjbkxsNWpKRUtjZEFHNGlUSHlLQUdWLzdSd2JRRjhoS21wbkY0bUlCRFlI?=
 =?utf-8?B?TUxJOHJ1MWtQY2REMWJGVkVWYmxRKzdkUTlqNlg2OE9CRUlrRkoxYWF6YlJT?=
 =?utf-8?B?cG9LUWlIWXhzYVFsNlJjNm5icVJkeG1uUHB6aDUwZTIrMVNIRTNEeEJ1bnVq?=
 =?utf-8?B?RDRaUVQ0L3Q2T09wYXdSZFhWVFpxL0FLSmV0VTc4a0FnSEdrbGM4VWltZC8r?=
 =?utf-8?B?NFQyQTU0NE83VVRHbWNuY3huaTJZdUVzSDRqWkFZNzU2Q3RqaWJyN05VYU5K?=
 =?utf-8?B?aVB2VjViaDFQcWVvM3BiQmxRakg5Z2M2eEJhZnFrK3U4TndXVnQrcjFwTnVz?=
 =?utf-8?B?UlFiRU5mUkw0MERsWHBmRFZkWEI3UW9LR05ianpDdTRUQ2EvVmJndSttMi9s?=
 =?utf-8?B?bkl0Q296U0Q5UWRPNE1VdC9xRGhTa0x0TkxJemVtNnQ3ZmlmdjA0bWVWclhh?=
 =?utf-8?B?cDdGM2lQMUIweHpLcko2WHdIY2NOZnp5R2lvejNMa3A5dE02NmN3UllMd1JC?=
 =?utf-8?B?S0ZDNEl2TGsxRllZRTVBdUgxbnJLYWp6aVJTUXlvQjRpK1VneDhRZjYyNDVK?=
 =?utf-8?B?VktpdldlWFp1WFAvSVU5T2hPVGdwcllIUkxqb1JNdmNOVmNYL002M3FMMVl2?=
 =?utf-8?B?TjFBcm1nenlVbzJlL3k3OWZUYlVBbG5GUUNCOUVRZjkyQ1dlT05FT2VFendu?=
 =?utf-8?B?aExPVkk0Y0R4TlN0YkdmZXliNzNnN0ppN0FyNjJkbk92N2dScXNLd1o3MXV0?=
 =?utf-8?B?K0NBSkdDVWNEa1BOMlZwMytWbGt3eDhBSVg2Y3dpZ2FVT1VZWXNuYUF3MStk?=
 =?utf-8?B?eGxTSEUxMzZGbzVzeit0MHlFVG4yaTRFTTJrTmxIbHVjQjc3SnVIRExLcVJr?=
 =?utf-8?B?KzR3dEQ5OHhweHdzcFhockhodVBUbTBXTUlTOHdDWXZqYXZUTkhDdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16795bea-921a-45b1-2c39-08df5d85b318
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 04:08:12.7941 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SqfnKruTGsan/cLLjayHH3TK0Y9E/5bF7UkJnfH6qGDY4JLyejKKlkbB08yQYGd2vLuh+1WPm127iS3xBsIRJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PR12MB9574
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
> Every GMC event received while waiting for the GSP_INIT reply currently
> goes to the load-and-execute dispatcher, which rejects anything else
> with EINVAL. An unrelated event thus fails the boot, where OpenRM
> carries on.
> 
> Make the dispatcher ignore unrelated events, and log them instead by
> unconditionally calling `log` on all incoming GMC events. A failing
> load-and-execute handler remains fatal, as it leaves the GSP halted.
> 
> Fixes: f22436b834a7 ("gpu: nova-core: switch to the r000 GSP firmware")
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/gsp/cmdq/gmc.rs  |  3 ++-
>  drivers/gpu/nova-core/gsp/load_exec.rs | 13 ++++++-------
>  2 files changed, 8 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
> index d38cd1af751e..c0945652a7d7 100644
> --- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
> +++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
> @@ -440,8 +440,9 @@ fn await_gmc_reply<C: CommandToGsp>(
>                      );
>                      return Ok(None);
>                  }
> -                // Regular event, pass to handler.
> +                // Regular event, log (if unknown) and pass to handler.

I think you can just revert the above change to the comment, and let
the code say it (what is happening with logging) instead. And it
avoids the confusing "log (if unknown)" part, that way.

Anyway,

Reviewed-by: John Hubbard <jhubbard@nvidia.com>


thanks,
-- 
John Hubbard

>                  None => {
> +                    gmc_message.log(dev);
>                      on_event(&gmc_message)?;
>                      return Ok(None);
>                  }
> diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-core/gsp/load_exec.rs
> index 624f314af8f2..1ac6b415e35a 100644
> --- a/drivers/gpu/nova-core/gsp/load_exec.rs
> +++ b/drivers/gpu/nova-core/gsp/load_exec.rs
> @@ -120,17 +120,18 @@ fn resume_gsp_rm(
>  }
>  
>  impl GspBootContext<'_, '_> {
> -    /// Runs the handler of the load-and-execute event `event`.
> +    /// Runs the handler of `event` if it is a load-and-execute event.
>      ///
>      /// The command ID of `event` selects the handler, and the payload of `event`
>      /// holds the parameters of that handler. Each handler is followed by
>      /// [`resume_gsp_rm`], which receives `libos_dma_address` and
>      /// `bootloader_app_version`.
>      ///
> +    /// Returns `Ok(())` if `event` is not a load-and-execute event.
> +    ///
>      /// # Errors
>      ///
> -    /// - `EINVAL` if the command ID of `event` is not that of a load-and-execute
> -    ///   event, or if the payload of `event` is shorter than the parameters of
> +    /// - `EINVAL` if the payload of `event` is shorter than the parameters of
>      ///   the handler.
>      /// - `EIO` if the binary did not start or reported a non-zero status in
>      ///   `MAILBOX0`.
> @@ -159,10 +160,8 @@ pub(super) fn handle_load_exec_event(
>                  HsBinaryParams::read(&mut payload)
>                      .and_then(|params| self.handle_hs_binary(&params)),
>              ),
> -            _ => {
> -                dev_err!(dev, "Not a load-and-execute event: {:?}\n", command);
> -                return Err(EINVAL);
> -            }
> +            // Unhandled event; just keep going.
> +            _ => return Ok(()),
>          };
>  
>          result
> 



