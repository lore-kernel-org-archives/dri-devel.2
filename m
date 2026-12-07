Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 689CD606A324
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 02:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HGPFrR+Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0A3110E48A;
	Mon,  7 Dec 2026 02:00:36 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012023.outbound.protection.outlook.com [52.101.53.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8505910E48A;
 Mon,  7 Dec 2026 02:00:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jy7RaU9Kf9tPPXkMyZVitSl16UEqVv+ruY3R/Y746Obd5vZHya6Wckz4K4KRilhuEO//o55DopRg1p6gNSJDBZzXFslp1TXoQMFKLjXtAvkj5ulbyX2/rT32arR4wkDqbGcaoI3nkeHmFaS2tn4bKn11VHI5WrNDMZQQxwbgM2JgzgPuKPyjHIq9kqnLu2//gcnrcbHwiYmCL3nTG8E5FaO7nwI1hsA0scoPf7rQFXpGD3rkb3Ebav3gJouzRZ/FWfoYS+e8mj0Qu0pCsPT89fvDrFVtZVs8GZIkFZBGwxHN9hB76EpvJNyrQKhl4jLK2UJi2pYONWEI+m/otwoIWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0ffbKleRrH08WmyDbR2H7DTvLGQyjbtzYOG03abDEo4=;
 b=Lu/OnZm26vSFJH0Z2wUIuAKzsivU/o4mdBxgN0D/vqwajbURlb8lfbbk6KsrnE50QPvW/I7tSyhwgwcIoBU3HK+mQ61Q/+yOAiWdi/K0wX3kw8NM6zbZyUTxl8onA0ihqFfFNgmIQMswCjAM/8jTv1xlxvFxWQT2JrdploEUrrwqOFQoMdYfpfuY+f1FmSW0Jndxjwynp8XhagQf+PgRyIKjFENe47nqxVkNhKaFVLQ4vzlLheczFArwCeuIz2ZeXWIYXkdIyrAeHCw6YxbFXS163ITH86AImO08QDRzOH13CGOAwOjX7cIuzsYxjZgjK00rqgYDbV7Y2vshu1TtIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0ffbKleRrH08WmyDbR2H7DTvLGQyjbtzYOG03abDEo4=;
 b=HGPFrR+YaMxrb8KwXq2KaOWrtCyH70UxAbrO0CxrR1S/PeOQ2LPN5cUnVqH2+qdM3hXsfvxcb9UyFQCzjY4fXltYkpCZjcVTvAfzIVWJsgekRrIBkE1tI0KsWtaqtjc7RcqS23KHtJMq+Rlou0Okuj8wfIDlpMCPjksqbGM6HF27OUVZx8nsts5H6UG4qoIsqvmFn5qKPOZzUSmQASXnuwQLo1lDjiN1RM97qktSEjAzd0Ivzi2HghLfk3OvdNCd1jeol3zEiGfWa1OqyrhzHR59EcK1iAMCrSo+a8CfDzwwMw8oMKMELK81upiWGY9TEF9lgBHyq1o9tXzjVM24pQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by IA3PR12MB951235.namprd12.prod.outlook.com (2603:10b6:208:709::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 02:00:27 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 02:00:27 +0000
Message-ID: <e45d8c53-f041-4898-b143-4f1b4097ec18@nvidia.com>
Date: Sun, 6 Dec 2026 18:00:25 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/5] gpu: nova-core: fsp: compute the FRTS offset like
 OpenRM 615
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
 <20261204-r000-followups-v1-1-17164ae87e31@nvidia.com>
 <DNE44F620LXC.A2OBQ98DK3QM@nvidia.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <DNE44F620LXC.A2OBQ98DK3QM@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR07CA0024.namprd07.prod.outlook.com
 (2603:10b6:a03:414::17) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|IA3PR12MB951235:EE_
X-MS-Office365-Filtering-Correlation-Id: e2419f51-32de-4a2b-223b-08df5405dd1f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|10070799003|11063799006|4143699003|6133799003|261009223027099003|261021121427099003|3023799007|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: K5RBvqEziCY0BfctNXQPACcopIKUjYIdKk08FrqWG/EzDVNHo3kHYooxN1jRKc/xbFzbveUsCqCBK3u+MHqF8YTnOcVfWvyNykH3V5T5z4FBliT8LgNsUW9MpAzsaTb/QkBZ3u2gydDX4nwfnG0uGC3pwL/bDiELQT/rs00pwpgEbq5KlKhnPhZnSIxGnenLaHwXgMOGyIJ+DceetkzhzgkCZiEe5KLd1F86BKsv/xCJJPPk3puTZp8+W8fVIzbLxZ6mOWOfMwmDJfZB40ZxOzYLYy5X8b2v2BggNi+Zlg8lPaMVzXtThLFwGlHaIqXZrYoKbLyBrwvd1fEfD0AZlCZ3iWLYvopvVQSvKHvkYXvxAqk5lBPC0Zdb+8vMwXtPHFAgcDZBu2kR4P/BuX6saqU9/+x105TF9cYXeJhL9ea/OZKRu3KWglltiwG/oKRi3HNlM2V2C6KfLmiKI+GF6CUZpkEnGCtmQ8WCJ5lPAfCKaSZ7a+JWI6IsJ/Y0mrnexKTkfqdeBH+x/lcZauAjgcZMkVDlPvy2uG3LoBldjX8VEULSQV6BO56IvzhiUS8ZpkffwDi7IS9+ha2BWzkUgUuVfLgZ3LovYuJFuxaMqWcTN79gwPpFLhZQshpd6VNSaDxLRSwdBEamD/LjPQfV+EvLyYmoOon5kQS5bPVVzI4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR12MB5614.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(10070799003)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021121427099003)(3023799007)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MGlicHNTV2ZQTnFHN2pZMUVVSEtvUFViZUtabnpzd0Y0T1dvSytrblJRa3JT?=
 =?utf-8?B?OUVYRWsxQXhhZ2pJcUs5RzZOY2h5VSsvT0l6cjNJdkhZdm45MW5Db0twcUxG?=
 =?utf-8?B?WDl2aVV2WnN6emxDajVzSi9VdDExZ1FhbVlKWEdCWFBsT2hsOHBGQVNTMFpp?=
 =?utf-8?B?ODNIcDU1cHFQL1E4WEhzVEVoTmI2RGZ3ZzF6MHVlVVhGVkZ5KzNQQ04zT2JV?=
 =?utf-8?B?cmxiZHdyQ3BmR0NJM1BiQUlpT0x1Ym04eVREUDhIZ3NhTkUzcUpMWWtURVIz?=
 =?utf-8?B?ZDJteVA1T1JoZDZHc2RveWVXcTBCeUpiNFZWNkpVWjRWRWI0YlgrRTRJSTAr?=
 =?utf-8?B?RTdidzBqRThIUkt1L2s3c2FLdzNlUzQ0SzIybXZ4MDl1L3dmczJ6a1ZzbUU2?=
 =?utf-8?B?a3RwUk9WbExGYkk2N1crNzNFcGwyL1VDZ2Q4M05sbmZHSm5SZGE5QzJmRWpw?=
 =?utf-8?B?elMxVCtWbHpESGlYR2s4SzEwcnYzdHRXL1llQk90YnFXbTZ4S1RULzlGdTE5?=
 =?utf-8?B?NUhJTjkrQnk5dmR3YUM5ZUZuNVVLUlpzR2FtRFd2bTJHeE1kZWhKQWttaExH?=
 =?utf-8?B?eVNndnloZWpuK2cwK2lwZlpWUmxxenBQbjdjRTU5VnN1WFJWZSt4VGpqSnZt?=
 =?utf-8?B?T2l2aExXb0o5a2JXbEdjUlpKUUxBOURNajFTL1EzUkVyM1BRNDFCTE9XRWcw?=
 =?utf-8?B?QkxtZytTTzg4THJDUW5tS0VnOWt4Nnh1dHNkeUZFakw3eUZ2SXdEMlo0ZG1L?=
 =?utf-8?B?WEtwV0VLL05XUjQxc3kyUUZBRTJCWFcwakZCUnJaa0dzZ1FjMThqNnMyOVRX?=
 =?utf-8?B?bndjbUVEazQva2JrY0RCNmNSWEozclNMa3ZyS2VPcCtVcFYvaVV1UEdvM0RO?=
 =?utf-8?B?Y0FyVkZHQkEyUjhIYi9ySDVpZSttVHdjVkJCL25aSU1LZ0xBT1BOREtXK3RV?=
 =?utf-8?B?ckxnVmhobEp4dFNxZFZYUmF4VitnVnRZRkQ4Q1MwOUZhcnRLeGJHOG1kUFl1?=
 =?utf-8?B?emNlNmNjbnpSMHhYSTE5QkJyT3daL28rOEhBMEFKcEJyM0JEbHNCMnp5VE1t?=
 =?utf-8?B?TmpmSHR5NFo4eVNldTB2OExPenFkbkdGR04rcVFIc3ZzamtYejk5eU0xbTAv?=
 =?utf-8?B?UEJ2Q25rU3VIQjNZTW9YTm9xcWNtMTRIWURCaGRyN3FJVDdaR2RaVkFWOEVs?=
 =?utf-8?B?dUVLd2FWNyszRzlIMmhHaXgrdkU4QnRHLzlHZExTQytlL2xEWHV2emNBOWVG?=
 =?utf-8?B?cVB3bUxFbWhYU2lYYmtVZ2dJY283MkRHUGpQODZNYjFzTU1kS1FNcDdoTjJE?=
 =?utf-8?B?T3JKYlNJeDgxbndtdytJSHpJbFo1Z3kxVlNYVm0xRXBLYXNEbk91L2Vnc0VI?=
 =?utf-8?B?ZDRqZGVGQTBhS0RLY1B1RFZlL2pJRG0zZEYvMzVneEE0dUFQbnR2MkhhbkN0?=
 =?utf-8?B?YmEvNUUrQ2d6OS8rTFh5cFd2djF1UmlHdGc4VW1GSTFWNytiaHBmYXN4SVc4?=
 =?utf-8?B?S2U4MEpIOU1SdnN2R2kzb0ZNQVVVK1ZPS1hGTm1DWnhWT0F5NHFjNVVaTGRI?=
 =?utf-8?B?cW4xa0dkNWpKUFR4OWZBcTJ1NTViWnN6MEhqMlJHakJ6ZDdhMXQybnhxN1JR?=
 =?utf-8?B?YjEvRkdaOEZ1SzBFNHFIZVhnaVNaTzZSNHoyQ2d1cHFzYXZXMWJUTTVxeTVw?=
 =?utf-8?B?enpZMXRnN2dnc1lSRDhOUTYxc3EwanU2TE14bHQ3djR2VjVLUmZGM0JhVlNw?=
 =?utf-8?B?blJ3WmJna3B3Z0dpWEFKNnlDTVl1NVNraXFTbVZoVjE0eFcrSFk1RWx2NndV?=
 =?utf-8?B?K0VhYWd4REFiem1hL0NtV1BObDBaRkZEdktwSXRIeDlVNmNJbnliM250TFUx?=
 =?utf-8?B?OVVaZDdJZTlvVjc2K1JBMVg2d2dUNTFMd21PYzlwTTFURFdQa3g5eUI3UENj?=
 =?utf-8?B?RENTWXZXYUZUeVNSdWFwTGpmYnJSUDlJQzEvZjFUcmt0WE9mUGlDVVlVVDdX?=
 =?utf-8?B?V1V5R3cwblE0MERNdm5rNzJBczV1RjVaMC9QTVdrRjJWTnhmYmN3ZGJXY3ND?=
 =?utf-8?B?Nys2akxKUWRVcjNPUWhpT0dLTXl1d3BFdmlnNlpjVnp6V0VnS3JuWWQrMEc1?=
 =?utf-8?B?R1J3YWZiaXM4MUdqcm1DVlJRdkZycGVPazhpd0NaZU9kaWRKb2x5aW9MS0xU?=
 =?utf-8?B?YllhamJWdjYvcXJoWEVoTWdIdVFSdy9TT1ZNa1lnd204S2o2a3ZMOG93SHJs?=
 =?utf-8?B?Mzk0dUNSQXFSM0V6ZC9qWWN1TXhyV0srR2V6cmE0UTJSZEJSUG80VGEzaTVI?=
 =?utf-8?B?K0VrUVRiam9DTlVSckpYc2Y5MDRuQ1lVb1oyMkJsWFdrZjBYQUVpb3ZLSEg2?=
 =?utf-8?Q?2HJuAMa98fbWZ9aE=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e2419f51-32de-4a2b-223b-08df5405dd1f
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 02:00:27.3517 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J7snxtOqw4b/Tk49C5Et+B2FYPf1sG0IoF4Wg8VGL3CyeC5iLx/RZ49RBsEYPEstcqAfk9aNLEPQGTGs0picFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB951235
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/6/26 5:34 PM, Eliot Courtney wrote:
> On Fri Dec 4, 2026 at 1:16 PM JST, Alexandre Courbot wrote:
...
>> diff --git a/drivers/gpu/nova-core/fsp.rs b/drivers/gpu/nova-core/fsp.rs
>> index 5976a1730981..23150b5f7648 100644
>> --- a/drivers/gpu/nova-core/fsp.rs
>> +++ b/drivers/gpu/nova-core/fsp.rs
>> @@ -253,19 +253,12 @@ struct FspCotMessage {
>>   impl FspCotMessage {
>>       /// Computes the FRTS vidmem offset for the Chain-of-Trust message. It is measured backwards
>>       /// from the end of the framebuffer.
>> -    fn frts_vidmem_offset(hal: &dyn hal::FspHal, fb_info: &FbSizes) -> Result<u64> {
>> -        let mut offset = hal.fb_end_reserved_size();
>> -
>> +    fn frts_vidmem_offset(fb_info: &FbSizes) -> Result<u64> {
>>           // As per OpenRM's `kfspPrepareBootCommands_GH100`.
>> -        if fb_info.pmu_reserved_size != 0 {
>> -            offset = (offset + u64::from(fb_info.pmu_reserved_size))
>> -                // This must be aligned to WPR alignment (128 KiB) and be at least 128 KiB in size.
>> -                // 2 MiB satisfies both.
>> -                .align_up(Alignment::SZ_2M)
>> -                .ok_or(EINVAL)?;
>> -        }
>> -
>> -        Ok(offset)
>> +        (FbSizes::VGA_WORKSPACE_SIZE + u64::from(fb_info.pmu_reserved_size))
>> +            // FRTS must start on a WPR boundary.
>> +            .align_up(Alignment::SZ_128K)
>> +            .ok_or(EINVAL)
>>       }
> 
> Patch itself LGTM and is a definite improvement. But I wonder if these
> values are still firmware dependent. For example,
> kfspPrepareBootCommands_GH100 changed several times in openrm releases
> (alignment changed from 2 MiB to 128 KiB; fb_end_reserved_size ->
> replaced with vga_workspace_size based computation). Is it safe for
> fw stability to do this? Another part of this patch removes a TODO to
> consider storing the relevant values in firmware TLV. WDYT?

Now is definitely the right time to move items that change around like
that, into .tlv files, yes. Well, either now, or last month, is the
ideal time I guess. haha :)

Timur, have you already thought about these particular bits of data,
as .tlv candidates?

thanks,
-- 
John Hubbard

