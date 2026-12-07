Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1428606A690
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qAHMSqix
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 233C710EFD6;
	Mon,  7 Dec 2026 05:36:44 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010058.outbound.protection.outlook.com
 [52.101.193.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A94A10EFD6;
 Mon,  7 Dec 2026 05:36:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QDsYQX8XbMw5bdxllneQcjJaj+c30Oah7W/vWGuuopJErTvNF48iSBBMe4UID3umfhKOW0mYz4I7i3gbLqk4kF0lyCqfjDh1OGxfa4geZf+XUfbTVDjUik3iI9dxe6EX/PNXw+LNEisVUp5Pn03s8ShhpMz45wN0CV4hsV6kRPGps/+/0HJcl1QXlcvh9IUB3P1gje0LcmyTSQL2cgWUIueCE5xNjKp7pO5ZDt0z56TiJgZaUddRTfYgkSdQk5yRkgGkcyYT+lD/vesexVorOU4XpIrRY0b/PQ0WvyNwZ64y6dMI9Jballj5+tAVsfQgkSoegS195KBUno6t1bhLHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/dJDMSofzYhdyTtuchQHyYDx47s5JoF5RVNyfQ8z6x8=;
 b=c/tWM1INX3ZpYqyn0yW+qj5sN0mEMsCufXYhF6xEAc9uBI/OA7efSYnP6UgCjZ9ZFDStVFenA3jPuMEGfvwwzj9WIHo1bDx4dPMBAuX7Z8R5lcKcQGU7Fd46CM9HN8uiXUG3WDBTk2jZ1viPL5seCk6GhOgDye6mxfQjBoCfTGHxAp5e7DAksGGlyxSoKRcFBaipCCzo+tOqJQewPunLJttX6yEw3kYgZVJNQe0Q/hO8IQxvCWoTt/Ql14M/EdN5FQsIjvrtQaJmSjNonZKxw2hClsUNIdUb07fBaLz2xxOGa00/WMCZBCAOA+iRZhWwLCvKpatSN5OUKNRCCK7Rlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/dJDMSofzYhdyTtuchQHyYDx47s5JoF5RVNyfQ8z6x8=;
 b=qAHMSqixldDrgcpU0X8AsY1kuN6eCxwXQ7gg/kaIZjI92B0QRrujjKYRaGdizUM8OiRFMOg60Za1mFwQC5CXmlVYTPAkf1HurUqkwApQx6Wt6dqLnQaLLM+iQPSgFQ0DCFSrNTpejj75Vu7v9hbgUXmrH8sigXQRD6pPrybRaO5+FVfsRygrLTHe51zodUjrro44V3EDQ+4qxXmYLpf7FrPE2WP5VYiURgeh8ATuveegf4TpFq+orep7ir5JrU/z8t2EB0ugCzSCdyBiosaiANfQkuZJTJouPLtw75fe/yNr/028CbAj5XZTf1S00z8g18S7mrYF7XhoOhns47ttWw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH0PR12MB5606.namprd12.prod.outlook.com (2603:10b6:510:141::16)
 by SA3PR12MB7880.namprd12.prod.outlook.com (2603:10b6:806:305::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:36:33 +0000
Received: from PH0PR12MB5606.namprd12.prod.outlook.com
 ([fe80::2ac1:c264:1493:a057]) by PH0PR12MB5606.namprd12.prod.outlook.com
 ([fe80::2ac1:c264:1493:a057%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 05:36:32 +0000
Message-ID: <c82e3ff1-a0f9-4138-bd9d-c532d94d5b7b@nvidia.com>
Date: Sun, 6 Dec 2026 21:36:30 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/5] gpu: nova-core: gsp: boot: ignore events that are not
 load-and-execute
To: Eliot Courtney <ecourtney@nvidia.com>,
 Alexandre Courbot <acourbot@nvidia.com>, Danilo Krummrich <dakr@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Benno Lossin <lossin@kernel.org>,
 Gary Guo <gary@garyguo.net>
Cc: Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>,
 Zhi Wang <zhiw@nvidia.com>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org,
 dri-devel <dri-devel-bounces@lists.freedesktop.org>
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
 <20261204-r000-followups-v1-5-17164ae87e31@nvidia.com>
 <DNE94DDQMTCC.AN7CTITP65WM@nvidia.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <DNE94DDQMTCC.AN7CTITP65WM@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BYAPR05CA0016.namprd05.prod.outlook.com
 (2603:10b6:a03:74::26) To PH0PR12MB5606.namprd12.prod.outlook.com
 (2603:10b6:510:141::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR12MB5606:EE_|SA3PR12MB7880:EE_
X-MS-Office365-Filtering-Correlation-Id: d68593c2-adc3-4335-3ff9-08df54240d1b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|10070799003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: vjo94M9B7Ml6GngcVosJgBSCn510M8KJjemSSgqthDjBR2ppOxbTibGRDas20WbktRWs9A7DBkYVtuqybcY6Dsogc2fHrVr58F2iHLfmmsEbKMw3AhEhgIoeGqlDWeiFKmN3dJ1AIbruYlECyD/tvJG7q1sopu8BSsgInkz44oy6gF91619vNGB1MSxOPJp44B+D6j7Yl3056WatKdBuDFYvCjK8ucYX0wT+wUvrr5EHE667y7v3Vua/A9E7fPf4ZgI828iCTe7m+oqiaZGHu3UspdkinHMYSEeoynZXMggltdfPYLImBqhsSeED8HMbIIl2E2uUVNxiubjCZWLzIehxVTyQmRD3ZTY4nwDeWmUKqncQ+BFyXc0cINq0Fs7Hg6RYc8YhV6M47NCcksmUpWayzD77uVEDuA33DgODe7MqI9C0VmQHYiYwX040r+BEzPFF+YQOfbc7/6kIMTXGEzo2NTpZotVPWeFzUPtZKnjJ2Exk+UBpLEqEY9eAHe8GwJ6aIa3ZhmwP4JMjF8xFqEqNDINUwMO9bCb72Qdb9ONX7+0FTw4e1qej/mfzs0eBDXpxfuOYiqoZlqmunIA6Idg5Q/S4t8ZIEs+Hj3kSdiUwerIWfuISDX52k1E/Gy8/IRCsN7rsLHgpXmuIYmkH+B6BvkXw7/NqlvTFuwK988I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR12MB5606.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(10070799003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M2lQNFF2VkpVbWxFSEtGcHJUblp3WXRkeDR5ZUIrb2dzQ2FZeDBJT1plSmxE?=
 =?utf-8?B?M3A1MytNeEM5ZE5HK2F0VDBHdCtmT2Z0bG1NMkpWQ1Y2ZG5RamxjOUdrVXVl?=
 =?utf-8?B?UWtuaDA3RlRvYk1vRFNXMEJ3TGZWWEtoTEZkTEtpMFFleWVSWkl5OGN1N0tK?=
 =?utf-8?B?bmZUbk9ILzdmbUljR243VXc2bmhZY010NCtPRisvbHRCaFlwaytGdU4wT3Fk?=
 =?utf-8?B?SXZtc2pqSWlSUHRYQ3dmc0tOUzMvOExYOVBjZlRXWjh2RXFDU2t5c0R5cVl2?=
 =?utf-8?B?QzN4MGQvcGxldk9IMjR1VE5GcUd2ajZrK0VFMm1PdXdCUVZuelA5Q1FnZm5w?=
 =?utf-8?B?NHNZZjlvK3FWMEs1cVhkeU1kQmtLeVNXaDlPNldsYzN0dm9FKzBCT1IvSTEx?=
 =?utf-8?B?Rk1tdUFSMS9HcVlxVlpleDhJUkN6cWtUNWZjbG9HUXphNGZDOGZzejBmeXNh?=
 =?utf-8?B?dmluTGVodkVxR3BKenlBd2JqanRLMlduc1NvZ0JpR0xKSjRZb0FZdzBuM0R4?=
 =?utf-8?B?VlhZQkl6MDdwdTBrWmthUWFneEs3NGNvZjcvN3IxMEIvcnl4MDhNYkloVEox?=
 =?utf-8?B?d2tOeG5MNUp4dGZQamtQbS9JY0pqYkwzdEVwQmxoMU1yRVh4cHRaaURIb2dt?=
 =?utf-8?B?TTFxSmNVMk5OM3FkRlJjQTF6RGIxNXBxVVRtV3YydDdWNWNyOEh6d2VUbHkx?=
 =?utf-8?B?ZmprcUhwWUd1RzNqOElkREtVUVlZY04rK3hTdTlSbUgzM3IwS0Vmd3FlLzNN?=
 =?utf-8?B?SVFRVTBCcnVvNm4xclNrdzArUldFSURhUGZLZDJDNWpicmVQaWNka0JScVVl?=
 =?utf-8?B?WmVQVFVOeloyZ0xTakt6YU1NcVM2L0RPK1BPWXEzTjVvRk5LWTc5a21sYTJS?=
 =?utf-8?B?V3BZY05JSGlTNVhib0twRVBsd0c3Zm8wSWtxTmJheFpDUloxUS9WdzFkZU85?=
 =?utf-8?B?MVR1QWQ4SGRYNGR6YnMyeSt0aXJxamhJdDNkYkRUdi9WTU4zcGM2ckE4djg0?=
 =?utf-8?B?VTVIQ2N3bngrR001OTFGM1ZlNjM4SHhBckRaWVVtM3B6K1VCbXdYdy9oVXpu?=
 =?utf-8?B?RTBac1g5QXIzK0dZY0tXTTNad2RDRkV3MTMraUFKcnNxY09TS1NZUHMwSlJh?=
 =?utf-8?B?eFdxdCtRdlJBd2RjZ3BQVUg2UXlJVWpqQ2xqRDVWMklITmJkaGVwcVVkdGxk?=
 =?utf-8?B?OXkwdHVtQVRnUlFBV01Cbkh6RTRkL3ZUMVN6VkhVMzZ3OTZwV1prems5dHBj?=
 =?utf-8?B?UmlWNUpYVnJ6c2xwYnYxZ0ZKOXJwWWJ1WXZoNlNCN2xOaHU4MTEwSmhadXg2?=
 =?utf-8?B?R0VKbWkvSDhmbk1XM0h4eFNsL3hDVTRDbG5pRW5xamphb3FHRmF1M3doK0x2?=
 =?utf-8?B?MVArM3RiaFFER1ZMZmczc1N4Zmh1V1JPQmF6WFdrcGplbEtzS3QyMFplNmwr?=
 =?utf-8?B?dk45SEc0U0E2Y2krNTFSYjRsRTA5Ni9na2hqckZDRHAyVHQvRVVqQ3NrVksv?=
 =?utf-8?B?RjFqQWF5OTIwbEdUVlFvODhLS1E5ak1kcEdhOGN2c0FKLzVjZ2RFeHhhdHpw?=
 =?utf-8?B?Q1dqM1E0RUFDbTdsNFlBSWtwU2N1ZHc3MHVUbHRXKzc0ckV0SlBjT3JUazRz?=
 =?utf-8?B?Z2JCREoyZ0ZVQm5TNHl2WnF3RGRUUGFjUVpWdWJralRkYkpoay84cVU5UmNq?=
 =?utf-8?B?K21Nejd4WWR2cXM2YjZ5bHNYWDFrNDN2TlNQNEx5R0JTZ2VkeitydmY5Rnd3?=
 =?utf-8?B?TExjWkN2VlRGNVVGZjN6YkV0QUFnL1BRbkg1QXAxWWFTZVZYREdqYTlxdDVt?=
 =?utf-8?B?Y21YaGg5TFlIZTVQNWVUL1JSTTZwWFQ5OVp5eEo1Z2h4T0ZxZ3NmNTU4Q1o1?=
 =?utf-8?B?UVNFUC82SUJEUmkzbjRSRzY2WFMza1IzS0ZvUE5KRzZjVzdMSEZpdDAwbEpO?=
 =?utf-8?B?N0FNZnBsRStUVjlvbnRqaGJQK3l0WDZCMEtPWmFKUDBpNloreWhyMlRGcDFo?=
 =?utf-8?B?ZDd4UGJxaHEvR1BjT1VSSC9NcGhnb1FtK0owb2FxRDdxUmxMamhpRWhSUE9Y?=
 =?utf-8?B?KzZXOXkraWFFV1NzeTBZNnQ3UGVvQ3hwa0hXQ0Z6dCtWeXRLTmRjR1ZmUHhQ?=
 =?utf-8?B?aHhhOEVtcTkrSjFQL1lTOWlycjlmRGt1bEx6WkFmdTdoUXRuV0FPMDdJYXFH?=
 =?utf-8?B?VUlBYmU4THI1UDNZcXd4bFZvZUVSVGRVK2Fhdk5ZTmI5TkU4WkJhdG1vTWYx?=
 =?utf-8?B?Wms4ajMzdXBYd3ZRNkQzZWNFK1lnWFpROWZNQVJDNktuNjZndmhtUDNZVnpZ?=
 =?utf-8?B?d2ovblErQVZ0VkxBeGFaMGNQaWNQYlBKTW41cVFqa0djMGlBTnhkZXVwcUd6?=
 =?utf-8?Q?6NQGFRwImPD0zVps=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d68593c2-adc3-4335-3ff9-08df54240d1b
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB5606.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:36:32.7490 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +whHQ3Roi7kG2M86e/Nb6xFTR5dGDXuPug76kDBOA9+KGELbMd7p5KXCOdShm6sRC19+QYjF5+AI8/3jD3dWWg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7880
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

On 12/6/26 9:29 PM, Eliot Courtney wrote:
> On Fri Dec 4, 2026 at 1:16 PM JST, Alexandre Courbot wrote:
>> Every GMC event received while waiting for the GSP_INIT reply currently
>> goes to the load-and-execute dispatcher, which rejects anything else
>> with EINVAL. An unrelated event thus fails the boot, where OpenRM
>> carries on.
>>
>> Rename the dispatcher to try_handle_load_exec_event() and return None on
>> unrelated events so boot() logs and ignores them instead. A failing
>> load-and-execute handler remains fatal, as it leaves the GSP halted.
>>
>> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
>> ---
>>   drivers/gpu/nova-core/gsp/boot.rs      |  6 +++++-
>>   drivers/gpu/nova-core/gsp/cmdq/gmc.rs  |  2 +-
>>   drivers/gpu/nova-core/gsp/load_exec.rs | 20 +++++++++-----------
>>   3 files changed, 15 insertions(+), 13 deletions(-)
>>
>> diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/gsp/boot.rs
>> index 763dbe1f8fdb..1f5a6682b768 100644
>> --- a/drivers/gpu/nova-core/gsp/boot.rs
>> +++ b/drivers/gpu/nova-core/gsp/boot.rs
>> @@ -92,7 +92,11 @@ pub(crate) fn boot(
>>           let static_info = self
>>               .cmdq
>>               .send_gmc_command(GspInit::new(pdev, chipset, ctx.vgpu.state())?, |event| {
>> -                ctx.handle_load_exec_event(libos_dma_address, bootloader_app_version, event)
>> +                ctx.try_handle_load_exec_event(libos_dma_address, bootloader_app_version, event)
>> +                    .unwrap_or_else(|| {
>> +                        event.log(dev);
>> +                        Ok(())
>> +                    })
> 
> What if we just call event.log() in `await_gmc_reply` before calling
> `on_event`? Then we don't need to handle this here, we don't need to
> widen visibility of `log` and we don't need to make
> `handle_load_exec_event` return Option (just have it return Ok(()) for
> unrelated events). Because `log` only logs for weird/error states like
> unmatched response / unknown id. If we can maintain the invariant that
> it's ok to call `log` on correct messages and that it won't print
> anything in that case, then I think it's simpler this way.

So it's really acting more like

     event.maybe_log(dev);

? I don't have a strong opinion about code structure, but I don't think
we want code that seems to say "log this", and have it not log anything.

thanks,
-- 
John Hubbard

